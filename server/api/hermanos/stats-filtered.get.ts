import { executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const q = getQuery(event)
    const estado = (q.estado as string) || ''
    const categoriaId = (q.categoria_id as string) || ''
    const cuadrillaId = (q.cuadrilla_id as string) || ''

    const whereParts: string[] = []
    const params: any[] = []
    // Aplicar el mismo filtrado que en search
    if (estado && estado !== 'todos' && estado !== '') {
      whereParts.push('cd.estado_id = ?')
      params.push(estado)
      whereParts.push(`EXISTS (
        SELECT 1 FROM colegiado_asignaciones a 
        WHERE a.colegiado_id = cd.colegiado_id 
        AND a.estado_id = ? 
      )`)
      params.push(estado)
    }
    if (categoriaId && categoriaId !== 'todos' && categoriaId !== '') {
      whereParts.push(`EXISTS (
        SELECT 1 FROM colegiado_asignaciones a 
        WHERE a.colegiado_id = cd.colegiado_id 
        AND a.categoria_id = ? 
        AND a.activa = 1
      )`)
      params.push(categoriaId)
    }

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

    // Total con filtro aplicado
    const totalRes: any = await executeQuerySingle(`
      SELECT 
        COUNT(DISTINCT cd.colegiado_id) AS total,
        SUM(CASE WHEN cd.estado = 'activo' THEN 1 ELSE 0 END) AS activos
      FROM colegiado_data cd
      LEFT JOIN colegiado_estado ce ON ce.colegiado_id = cd.colegiado_id
      ${whereSql}
    `, params)

    // Habilitados y suspendidos con filtro
     const estadosRes: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT cd.colegiado_id) AS cnt
      FROM colegiado_data cd
      WHERE EXISTS (
        SELECT 1 FROM colegiado_asignaciones a
        JOIN estados cc ON a.categoria_id = cc.id
        WHERE a.colegiado_id = cd.colegiado_id 
        AND (UPPER(cc.codigo) LIKE '%HABILITADO%' OR UPPER(cc.nombre) LIKE '%HABILITADO%')
        OR (UPPER(cc.codigo) LIKE '%SUSPENDIDO%' OR UPPER(cc.nombre) LIKE '%SUSPENDIDO%')
      )
      ${whereParts.length > 0 ? `AND ${whereParts.join(' AND ')}` : ''}
    `, params)


    // Morosos con filtro
    const morosoRes: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT cd.colegiado_id) AS morosos
      FROM colegiado_data cd
      LEFT JOIN colegiado_estado ce ON ce.colegiado_id = cd.colegiado_id
      ${whereSql}
      AND (ce.ultima_fecha_pago IS NULL OR DATEDIFF(CURDATE(), ce.ultima_fecha_pago) > 365)
    `, params)

    // Nuevos este mes con filtro
    const nuevosRes: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT cd.colegiado_id) AS nuevos
      FROM colegiado_data cd
      LEFT JOIN colegiado_estado ce ON ce.colegiado_id = cd.colegiado_id
      ${whereSql}
      AND MONTH(cd.created_at) = MONTH(CURDATE()) AND YEAR(cd.created_at) = YEAR(CURDATE())
    `, params)

    // Aspirantes con filtro
     const aspirantesRes: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT cd.colegiado_id) AS cnt
      FROM colegiado_data cd
      WHERE EXISTS (
        SELECT 1 FROM colegiado_asignaciones a
        JOIN colegiado_categorias cc ON a.categoria_id = cc.id
        WHERE a.colegiado_id = cd.colegiado_id 
        AND (UPPER(cc.nombre) LIKE '%ASPIRANTE%' OR UPPER(cc.denominacion) LIKE '%ASPIRANTE%')
        AND a.activa = 1
      )
      ${whereParts.length > 0 ? `AND ${whereParts.join(' AND ')}` : ''}
    `, params)

    // Hermanos activos con filtro
   
    const hermanosActivosRes: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT cd.colegiado_id) AS cnt
      FROM colegiado_data cd
      WHERE EXISTS (
        SELECT 1 FROM colegiado_asignaciones a
        JOIN colegiado_categorias cc ON a.categoria_id = cc.id
        WHERE a.colegiado_id = cd.colegiado_id 
        AND (UPPER(cc.nombre) LIKE '%HERMANO ACTIVO%' OR UPPER(cc.denominacion) LIKE '%HERMANO ACTIVO%'
      )
      ${whereParts.length > 0 ? `AND ${whereParts.join(' AND ')}` : ''}
    `, params)

    return {
      success: true,
      data: {
        total: Number(totalRes?.total || 0),
        activos: Number(totalRes?.activos || 0),
        habilitados: Number(estadosRes?.habilitados || 0),
        suspendidos: Number(estadosRes?.suspendidos || 0),
        vitalicios: Number(estadosRes?.vitalicios || 0),
        fallecidos: Number(estadosRes?.fallecidos || 0),
        morosos: Number(morosoRes?.morosos || 0),
        nuevos_mes: Number(nuevosRes?.nuevos || 0),
        aspirantes: Number(aspirantesRes?.cnt || 0),
        hermanos_activos: Number(hermanosActivosRes?.cnt || 0)
      }
    }
  } catch (err) {
    console.error('Error en /api/hermanos/stats-filtered:', err)
    return { success: false, message: 'Error interno', data: {} }
  }
})
