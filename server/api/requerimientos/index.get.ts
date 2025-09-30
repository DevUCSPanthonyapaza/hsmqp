import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    
    // Parámetros de paginación
    const page = parseInt(query.page as string) || 1
    const limit = parseInt(query.limit as string) || 10
    const offset = (page - 1) * limit
    
    // Construir condiciones WHERE
    const conditions: string[] = []
    const params: any[] = []
    
    // Filtros
    if (query.solicitante) {
      conditions.push('solicitante LIKE ?')
      params.push(`%${query.solicitante}%`)
    }
    
    if (query.tipo_codigo) {
      conditions.push('tipo_codigo = ?')
      params.push(query.tipo_codigo)
    }
    
    if (query.descripcion) {
      conditions.push('descripcion LIKE ?')
      params.push(`%${query.descripcion}%`)
    }
    
    if (query.estado) {
      conditions.push('estado = ?')
      params.push(query.estado)
    }
    
    if (query.fecha_desde) {
      conditions.push('fecha_solicitud >= ?')
      params.push(query.fecha_desde)
    }
    
    if (query.fecha_hasta) {
      conditions.push('fecha_solicitud <= ?')
      params.push(query.fecha_hasta)
    }
    
    // Construir WHERE clause
    const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : ''
    
    // Contar total de registros
    const countQuery = `SELECT COUNT(*) as total FROM requerimientos ${whereClause}`
    const countResult = await executeQuery(countQuery, params)
    const total = countResult[0].total
    
    // Obtener datos paginados
    const dataQuery = `
      SELECT 
        id,
        solicitante,
        tipo_codigo,
        tipo_nombre,
        descripcion,
        fecha_solicitud,
        estado,
        observaciones,
        created_at,
        updated_at
      FROM requerimientos 
      ${whereClause}
      ORDER BY fecha_solicitud DESC, created_at DESC
      LIMIT ? OFFSET ?
    `
    
    // Crear parámetros para la consulta de datos
    const dataParams = [...params, limit.toString(), offset.toString()]
    const data = await executeQuery(dataQuery, dataParams)
    
    // Formatear fechas
    const formattedData = data.map((item: any) => ({
      ...item,
      fecha_solicitud: item.fecha_solicitud ? new Date(item.fecha_solicitud).toISOString().split('T')[0] : null,
      created_at: item.created_at ? new Date(item.created_at).toISOString() : null,
      updated_at: item.updated_at ? new Date(item.updated_at).toISOString() : null
    }))
    
    return {
      data: formattedData,
      pagination: {
        page,
        limit,
        total,
        totalPages: Math.ceil(total / limit)
      }
    }
  } catch (error) {
    console.error('Error al obtener requerimientos:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})