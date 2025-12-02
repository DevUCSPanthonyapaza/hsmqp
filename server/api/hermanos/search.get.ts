// api/hermanos/search.get.ts
import { executeQuery, executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const q = getQuery(event)
    const searchTerm = (q.q as string) || ''
    const estado = (q.estado as string) || ''
    const categoriaId = (q.categoria_id as string) || ''
    const cuadrillaId = (q.cuadrilla_id as string) || ''
    const page = parseInt((q.page as string) || '1')
    const limit = parseInt((q.limit as string) || '20')

    const offset = (Math.max(1, page) - 1) * limit

    const whereParts: string[] = []
    const params: any[] = []

    // Búsqueda libre por código, DNI, nombres, apellidos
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
    console.log('Search Term:', searchTerm, 'Estado:', estado, 'CategoriaId:', categoriaId, 'CuadrillaId:', cuadrillaId, 'Page:', page, 'Limit:', limit)
    // Filtrado por estado (de la tabla estados)
    if (estado && estado !== 'todos' && estado !== '') {
      whereParts.push('cd.estado__id = ?')
      params.push(estado)
    }

    // Filtrado por categoría principal
    if (categoriaId && categoriaId !== 'todos' && categoriaId !== '') {
      whereParts.push(`EXISTS (
        SELECT 1 FROM colegiado_asignaciones a 
        WHERE a.colegiado_id = cd.colegiado_id 
        AND a.categoria_id = ? 
        AND a.activa = 1
      )`)
      params.push(categoriaId)
    }

    // Filtrado por cuadrilla
    if (cuadrillaId && cuadrillaId !== 'todos' && cuadrillaId !== '') {
      whereParts.push(`EXISTS (
        SELECT 1 FROM colegiado_asignaciones a 
        WHERE a.colegiado_id = cd.colegiado_id 
        AND a.cuadrilla_id = ? 
        AND a.activa = 1
      )`)
      params.push(cuadrillaId)
    }

    const whereSql = whereParts.length > 0 ? `WHERE ${whereParts.join(' AND ')}` : ''

    // Consulta principal - ORDENADA POR ÚLTIMO REGISTRO (created_at DESC)
    const sql = `
      SELECT 
        cd.colegiado_id,
        cd.codigo AS codigo_hermano,
        CONCAT(cd.nombres, ' ', cd.apellidos) AS nombre,
        cd.nombres,
        cd.apellidos,
        cd.dni,
        COALESCE(cd.celular, cd.telefono) as telefono,
        cd.pic_user AS foto,
        cd.estado,
        cd.contacto_emergencia_nombre,
        cd.telefono_emergencia,
        cd.created_at,
        ce.habilitado,
        ce.incorrecto,
        ce.vitalicio,
        ce.fallecido,
        ce.compromiso,
        ce.ultima_fecha_pago,
        (SELECT GROUP_CONCAT(cc.nombre SEPARATOR ', ') 
         FROM colegiado_asignaciones a 
         JOIN colegiado_categorias cc ON a.categoria_id = cc.id 
         WHERE a.colegiado_id = cd.colegiado_id AND a.activa = 1 
         LIMIT 3) AS categorias,
        (SELECT cc.nombre
         FROM colegiado_asignaciones a 
         JOIN colegiado_categorias cc ON a.categoria_id = cc.id 
         WHERE a.colegiado_id = cd.colegiado_id AND a.activa = 1
         ORDER BY a.id DESC
         LIMIT 1) AS estado_nombre,
        (SELECT cu.nombre 
         FROM colegiado_asignaciones a 
         JOIN colegiado_cuadrillas cu ON a.cuadrilla_id = cu.id 
         WHERE a.colegiado_id = cd.colegiado_id AND a.activa = 1 
         LIMIT 1) AS cuadrilla
      FROM colegiado_data cd
      LEFT JOIN colegiado_estado ce ON ce.colegiado_id = cd.colegiado_id
      ${whereSql}
      AND cd.estado_actual != 'eliminado'
      ORDER BY cd.created_at DESC, cd.nombres ASC, cd.apellidos ASC
      LIMIT ${limit} OFFSET ${offset}
    `
    
    const rows = await executeQuery(sql, params)

    // Contar total para paginación
    const countSql = `
      SELECT COUNT(DISTINCT cd.colegiado_id) AS total
      FROM colegiado_data cd
      LEFT JOIN colegiado_estado ce ON ce.colegiado_id = cd.colegiado_id
      ${whereSql}
    `
    
    const countResult: any = await executeQuerySingle(countSql, params)
    const total = Number(countResult?.total || 0)

    return {
      success: true,
      message: 'Búsqueda de hermanos realizada',
      data: rows,
      total,
      page,
      limit
    }
  } catch (err) {
    console.error('Error en /api/hermanos/search:', err)
    return { success: false, message: 'Error interno del servidor', data: [], total: 0 }
  }
})
