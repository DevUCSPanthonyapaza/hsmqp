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
    if (query.nro_documento) {
      conditions.push('nro_documento LIKE ?')
      params.push(`%${query.nro_documento}%`)
    }
    
    if (query.remitente) {
      conditions.push('remitente LIKE ?')
      params.push(`%${query.remitente}%`)
    }
    
    if (query.asunto) {
      conditions.push('asunto LIKE ?')
      params.push(`%${query.asunto}%`)
    }
    
    if (query.tipo_codigo) {
      conditions.push('tipo_codigo = ?')
      params.push(query.tipo_codigo)
    }
    
    if (query.estado) {
      conditions.push('estado = ?')
      params.push(query.estado)
    }
    
    if (query.fecha_desde) {
      conditions.push('fecha_recepcion >= ?')
      params.push(query.fecha_desde)
    }
    
    if (query.fecha_hasta) {
      conditions.push('fecha_recepcion <= ?')
      params.push(query.fecha_hasta)
    }
    
    // Construir query base
    const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : ''
    
    // Contar total de registros
    const countQuery = `
      SELECT COUNT(*) as total 
      FROM documentos_recibidos 
      ${whereClause}
    `
    
    const countResult = await executeQuery(countQuery, params)
    const total = countResult[0].total
    
    // Obtener registros paginados
    const dataQuery = `
      SELECT 
        id,
        nro_documento,
        fecha_recepcion,
        remitente,
        asunto,
        tipo_codigo,
        tipo_nombre,
        archivo_url,
        estado,
        observaciones,
        created_at,
        updated_at
      FROM documentos_recibidos 
      ${whereClause}
      ORDER BY fecha_recepcion DESC, created_at DESC
      LIMIT ? OFFSET ?
    `
    
    // Crear array de parámetros para la consulta de datos
    const dataParams = [...params, limit.toString(), offset.toString()]
    
    const rows = await executeQuery(dataQuery, dataParams)
    
    // Formatear fechas
    const documentos = rows.map((doc: any) => ({
      ...doc,
      fecha_recepcion: doc.fecha_recepcion ? new Date(doc.fecha_recepcion).toISOString().split('T')[0] : null,
      created_at: doc.created_at ? new Date(doc.created_at).toISOString() : null,
      updated_at: doc.updated_at ? new Date(doc.updated_at).toISOString() : null
    }))
    
    return {
      data: documentos,
      pagination: {
        page,
        limit,
        total,
        totalPages: Math.ceil(total / limit)
      }
    }
    
  } catch (error: any) {
    console.error('Error al obtener documentos recibidos:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      statusMessage: error.message || 'Error interno del servidor'
    })
  }
})