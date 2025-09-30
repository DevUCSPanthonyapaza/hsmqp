import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    
    let baseQuery = `
      SELECT 
        e.*,
        et.codigo_evento,
        et.tipo_evento as nombre_tipo_evento,
        COUNT(ea.id) as total_registrados,
        COUNT(CASE WHEN ea.asistencia = 1 THEN 1 END) as total_asistentes
      FROM evento e
      LEFT JOIN evento_tipo et ON e.codigo_tipo_evento = et.id
      LEFT JOIN evento_asistencia ea ON e.id = ea.id_evento
      WHERE 1=1
    `
    const params: any[] = []

    // Filtros
    if (query.fecha_desde) {
      baseQuery += ' AND e.fecha >= ?'
      params.push(query.fecha_desde)
    }

    if (query.fecha_hasta) {
      baseQuery += ' AND e.fecha <= ?'
      params.push(query.fecha_hasta)
    }

    if (query.tipo_evento) {
      baseQuery += ' AND e.codigo_tipo_evento = ?'
      params.push(query.tipo_evento)
    }

    if (query.search) {
      baseQuery += ' AND (e.asunto LIKE ? OR e.descripcion LIKE ? OR e.lugar LIKE ?)'
      const searchTerm = `%${query.search}%`
      params.push(searchTerm, searchTerm, searchTerm)
    }

    baseQuery += ' GROUP BY e.id ORDER BY e.fecha DESC'

    // Paginación
    const page = parseInt(query.page?.toString() || '1')
    const limit = parseInt(query.limit?.toString() || '10')
    const offset = (page - 1) * limit

    // Consulta para contar el total
    const countQuery = `
      SELECT COUNT(DISTINCT e.id) as total
      FROM evento e
      LEFT JOIN evento_tipo et ON e.codigo_tipo_evento = et.id
      WHERE 1=1 ${baseQuery.split('WHERE 1=1')[1].split('GROUP BY')[0]}
    `
    
    const totalResult = await executeQuery(countQuery, params)
    const total = totalResult[0]?.total || 0

    const paginatedQuery = baseQuery + ` LIMIT ${limit} OFFSET ${offset}`
    const eventos = await executeQuery(paginatedQuery, params)

    return {
      success: true,
      message: 'Eventos obtenidos exitosamente',
      data: eventos,
      total,
      page,
      limit
    }

  } catch (error) {
    console.error('Error al obtener eventos:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})