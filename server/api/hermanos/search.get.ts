import { executeQuery, executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const q = getQuery(event)
    const searchTerm = (q.q as string) || ''
  const estado = (q.estado as string) || ''
    const page = parseInt((q.page as string) || '1')
    const limit = parseInt((q.limit as string) || '6')

    const offset = (Math.max(1, page) - 1) * limit

    const whereParts: string[] = []
    const params: any[] = []

    // Búsqueda libre
    if (searchTerm && searchTerm.length > 0) {
      const like = `%${searchTerm}%`
      whereParts.push(`(
        cd.codigo LIKE ? OR
        cd.dni LIKE ? OR
        CONCAT(cd.nombres, ' ', cd.apellidos) LIKE ? OR
        cd.nombres LIKE ? OR
        cd.apellidos LIKE ?
      )`)
      params.push(like, like, like, like, like)
    }

    // Filtrado por estado (si aplica)
    if (estado && estado !== 'todos') {
      if (estado === 'ACTIVO') {
        whereParts.push('ca.active = 1')
      } else if (estado === 'por_cuadrilla') {
        // filtraremos por existencia de asignaciones activas con cuadrilla
        whereParts.push('EXISTS (SELECT 1 FROM colegiado_asignaciones a WHERE a.colegiado_id = ca.id AND a.cuadrilla_id IS NOT NULL AND a.activa = 1)')
      } else if (estado === 'por_cuadrilla_banda') {
        // miembros asignados a cuadrillas cuya categoría parece 'banda'
        whereParts.push("EXISTS (SELECT 1 FROM colegiado_asignaciones a JOIN colegiado_cuadrillas cu ON a.cuadrilla_id = cu.id JOIN colegiado_categorias cc ON cu.categoria_id = cc.id WHERE a.colegiado_id = ca.id AND a.activa = 1 AND (LOWER(cc.nombre) LIKE '%banda%' OR LOWER(cu.nombre) LIKE '%banda%'))")
      } else if (estado === 'por_cuadrilla_cargadores') {
        // miembros asignados a cuadrillas cuya categoría parece 'cargador' / 'cargadores'
        whereParts.push("EXISTS (SELECT 1 FROM colegiado_asignaciones a JOIN colegiado_cuadrillas cu ON a.cuadrilla_id = cu.id JOIN colegiado_categorias cc ON cu.categoria_id = cc.id WHERE a.colegiado_id = ca.id AND a.activa = 1 AND (LOWER(cc.nombre) LIKE '%cargador%' OR LOWER(cu.nombre) LIKE '%cargador%'))")
      } else if (estado === 'MOROSO') {
        // marcar moroso si no tiene última fecha de pago o la última fecha de pago fue hace más de 365 días
        whereParts.push('(ce.ultima_fecha_pago IS NULL OR DATEDIFF(CURDATE(), ce.ultima_fecha_pago) > 365)')
      } else if (estado === 'PENDIENTE') {
        whereParts.push('ce.compromiso = 1')
      } else {
        // fallback: no filtro extra
      }
    }

    const whereSql = whereParts.length > 0 ? `WHERE ${whereParts.join(' AND ')}` : ''

    // Consulta principal con JOINs para traer información básica
    const sql = `
      SELECT DISTINCT
        ca.id,
        cd.codigo,
        CONCAT(cd.nombres, ' ', cd.apellidos) AS nombre,
        cd.nombres,
        cd.apellidos,
        cd.dni,
        COALESCE(cd.telefono, cd.celular) as telefono,
        cd.pic_user AS foto,
        ca.active AS estado_activo,
        CASE WHEN ca.active = 1 THEN 'ACTIVO' ELSE 'INACTIVO' END AS estado,
        (ce.ultima_fecha_pago IS NULL OR DATEDIFF(CURDATE(), ce.ultima_fecha_pago) > 365) AS is_moroso,
        EXISTS (SELECT 1 FROM colegiado_asignaciones a WHERE a.colegiado_id = ca.id AND a.cuadrilla_id IS NOT NULL AND a.activa = 1) AS has_cuadrilla
      FROM colegiado_auth ca
      JOIN colegiado_data cd ON ca.id = cd.colegiado_id
      LEFT JOIN colegiado_estado ce ON ce.colegiado_id = ca.id
      ${whereSql}
      ORDER BY cd.nombres, cd.apellidos
      LIMIT ${offset}, ${limit}
    `
    // Debug: mostrar SQL y parámetros para depuración (usar console.log para asegurar salida en logs)
    console.log('SQL search:', sql)
    console.log('params search:', params)
    const rows = await executeQuery(sql, params)

    // Contar total (para paginación)
    const countSql = `
      SELECT COUNT(DISTINCT ca.id) AS total
      FROM colegiado_auth ca
      JOIN colegiado_data cd ON ca.id = cd.colegiado_id
      LEFT JOIN colegiado_estado ce ON ce.colegiado_id = ca.id
      ${whereSql}
    `
  console.log('SQL count:', countSql)
  console.log('params count:', params)
  const countResult: any = await executeQuerySingle(countSql, params)
    const total = Number(countResult?.total || 0)

    return {
      success: true,
      message: 'Búsqueda de hermanos realizada',
      data: rows,
      total
    }
  } catch (err) {
    console.error('Error en /api/hermanos/search:', err)
    return { success: false, message: 'Error interno del servidor', data: [], total: 0 }
  }
})
