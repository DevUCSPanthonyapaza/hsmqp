import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  let params: any[] = []
  let dataParams: any[] = []
  let countQuery = ''
  let dataQuery = ''
  
  try {
    const query = getQuery(event)
    
    // Parámetros de paginación
    const page = parseInt(query.page as string) || 1
    const limit = parseInt(query.limit as string) || 10
    const offset = (page - 1) * limit
    
    // Construir consulta base
    let baseQuery = 'FROM documentos_emitidos WHERE 1=1'
    params = []
    
    // Filtros
    if (query.nro_documento) {
      baseQuery += ' AND nro_documento LIKE ?'
      params.push(`%${query.nro_documento}%`)
    }
    
    if (query.destinatario) {
      baseQuery += ' AND destinatario LIKE ?'
      params.push(`%${query.destinatario}%`)
    }
    
    if (query.asunto) {
      baseQuery += ' AND asunto LIKE ?'
      params.push(`%${query.asunto}%`)
    }
    
    if (query.tipo_codigo) {
      baseQuery += ' AND tipo_codigo = ?'
      params.push(query.tipo_codigo)
    }
    
    if (query.estado) {
      baseQuery += ' AND estado = ?'
      params.push(query.estado)
    }
    
    if (query.fecha_desde) {
      baseQuery += ' AND fecha_emision >= ?'
      params.push(query.fecha_desde)
    }
    
    if (query.fecha_hasta) {
      baseQuery += ' AND fecha_emision <= ?'
      params.push(query.fecha_hasta)
    }
    
    // Construir consultas finales
    countQuery = 'SELECT COUNT(*) as total ' + baseQuery
    dataQuery = 'SELECT * ' + baseQuery + ' ORDER BY created_at DESC LIMIT ? OFFSET ?'
    
    // Parámetros para la consulta de datos (incluye limit y offset como strings)
    dataParams = [...params, limit.toString(), offset.toString()]
    
    // Ejecutar consultas
    const countResult = await executeQuery(countQuery, params)
    const rows = await executeQuery(dataQuery, dataParams)
    
    const total = countResult[0]?.total || 0
    const totalPaginas = Math.ceil(total / limit)
    
    // Formatear fechas en los resultados
    const documentosFormateados = rows.map((doc: any) => ({
      ...doc,
      fecha_emision: doc.fecha_emision ? 
        new Date(doc.fecha_emision).toISOString().split('T')[0] : null,
      created_at: doc.created_at ? 
        new Date(doc.created_at).toISOString() : null,
      updated_at: doc.updated_at ? 
        new Date(doc.updated_at).toISOString() : null
    }))
    
    return {
      data: documentosFormateados,
      pagination: {
        page,
        limit,
        total,
        totalPaginas,
        hayAnterior: page > 1,
        haySiguiente: page < totalPaginas
      }
    }
    
  } catch (error: any) {
    console.error('Error al obtener documentos emitidos:', error)
    console.error('Error stack:', error.stack)
    console.error('Error message:', error.message)
    console.error('Error code:', error.code)
    console.error('Query params:', params)
    console.error('Data params:', dataParams)
    console.error('Count query:', countQuery)
    console.error('Data query:', dataQuery)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})