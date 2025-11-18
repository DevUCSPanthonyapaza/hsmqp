import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    
    let whereClause = 'WHERE 1=1'
    const params: any[] = []

    // Filtros
    if (query.estado && query.estado !== 'todos') {
      whereClause += ' AND s.estado = ?'
      params.push(query.estado)
    }

    if (query.urgencia && query.urgencia !== 'todos') {
      whereClause += ' AND s.urgencia = ?'
      params.push(query.urgencia)
    }

    if (query.tipo_gasto && query.tipo_gasto !== 'todos') {
      whereClause += ' AND s.tipo_gasto = ?'
      params.push(query.tipo_gasto)
    }

    if (query.categoria && query.categoria !== 'todos') {
      whereClause += ' AND s.categoria = ?'
      params.push(query.categoria)
    }

    if (query.solicitante_id) {
      whereClause += ' AND s.solicitante_id = ?'
      params.push(query.solicitante_id)
    }

    if (query.search) {
      whereClause += ' AND (s.codigo LIKE ? OR s.descripcion LIKE ? OR p.razon_social LIKE ?)'
      const searchTerm = `%${query.search}%`
      params.push(searchTerm, searchTerm, searchTerm)
    }

    // Paginación
    const page = parseInt(query.page?.toString() || '1')
    const limit = parseInt(query.limit?.toString() || '20')
    const offset = (page - 1) * limit

    // Contar total
    const countResult = await executeQuery(
      `SELECT COUNT(*) as total FROM egreso_solicitudes s ${whereClause}`,
      params
    )
    const total = countResult[0]?.total || 0

    // Obtener solicitudes - QUERY CORREGIDA
    const solicitudes = await executeQuery(`
      SELECT 
        s.*,
        p.razon_social as proveedor_nombre,
        p.numero_documento as proveedor_ruc,
        us.name as solicitante_nombre,           -- CORREGIDO: desde users
        u_aprobado.name as aprobado_por_nombre,  -- CORREGIDO: nombre -> name
        u_rechazado.name as rechazado_por_nombre -- CORREGIDO: nombre -> name
      FROM egreso_solicitudes s
      LEFT JOIN proveedor p ON s.proveedor_id = p.id
      LEFT JOIN users us ON s.solicitante_id = us.id           -- NUEVO: para obtener nombre del solicitante
      LEFT JOIN users u_aprobado ON s.aprobado_por = u_aprobado.id
      LEFT JOIN users u_rechazado ON s.rechazado_por = u_rechazado.id
      ${whereClause}
      ORDER BY s.created_at DESC
      LIMIT ${limit} OFFSET ${offset}
    `, params)

    return {
      success: true,
      message: 'Solicitudes obtenidas exitosamente',
      data: solicitudes,
      total,
      page,
      limit,
      totalPages: Math.ceil(total / limit)
    }

  } catch (error: any) {
    console.error('Error al obtener solicitudes:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})