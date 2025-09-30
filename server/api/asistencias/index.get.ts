import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    
    let baseQuery = `
      SELECT 
        ea.*,
        cd.nombres,
        cd.apellidos,
        cd.dni,
        cd.telefono,
        ca.email,
        e.asunto as evento_nombre,
        e.fecha as evento_fecha,
        e.lugar as evento_lugar,
        et.tipo_evento as evento_tipo
      FROM evento_asistencia ea
      JOIN colegiado_data cd ON ea.id_hermano = cd.colegiado_id
      JOIN colegiado_auth ca ON cd.colegiado_id = ca.id
      JOIN evento e ON ea.id_evento = e.id
      LEFT JOIN evento_tipo et ON e.codigo_tipo_evento = et.id
      WHERE 1=1
    `
    const params: any[] = []

    // Filtro por evento específico
    if (query.id_evento) {
      baseQuery += ' AND ea.id_evento = ?'
      params.push(query.id_evento)
    }

    // Filtro por asistencia (true/false)
    if (query.asistencia !== undefined) {
      baseQuery += ' AND ea.asistencia = ?'
      params.push(query.asistencia === 'true' ? '1' : '0')
    }

    // Filtro por búsqueda (nombre, apellido, DNI)
    if (query.search) {
      baseQuery += ' AND (cd.nombres LIKE ? OR cd.apellidos LIKE ? OR cd.dni LIKE ?)'
      const searchTerm = `%${query.search}%`
      params.push(searchTerm, searchTerm, searchTerm)
    }

    // Filtro por fecha de evento
    if (query.fecha_desde) {
      baseQuery += ' AND e.fecha >= ?'
      params.push(query.fecha_desde)
    }

    if (query.fecha_hasta) {
      baseQuery += ' AND e.fecha <= ?'
      params.push(query.fecha_hasta)
    }

    // Filtro por tipo de evento
    if (query.tipo_evento) {
      baseQuery += ' AND e.codigo_tipo_evento = ?'
      params.push(query.tipo_evento)
    }

    baseQuery += ' ORDER BY ea.created_at DESC'

    // Paginación
    const page = parseInt(query.page?.toString() || '1')
    const limit = parseInt(query.limit?.toString() || '20')
    const offset = (page - 1) * limit

    // Consulta para contar el total
    const countQuery = `
      SELECT COUNT(*) as total
      FROM evento_asistencia ea
      JOIN colegiado_data cd ON ea.id_hermano = cd.colegiado_id
      JOIN colegiado_auth ca ON cd.colegiado_id = ca.id
      JOIN evento e ON ea.id_evento = e.id
      LEFT JOIN evento_tipo et ON e.codigo_tipo_evento = et.id
      WHERE 1=1 ${baseQuery.split('WHERE 1=1')[1].split('ORDER BY')[0]}
    `
    
    const totalResult = await executeQuery(countQuery, params)
    const total = totalResult[0]?.total || 0

    const paginatedQuery = baseQuery + ` LIMIT ${limit} OFFSET ${offset}`
    const asistencias = await executeQuery(paginatedQuery, params)

    return {
      success: true,
      message: 'Asistencias obtenidas exitosamente',
      data: asistencias,
      total,
      page,
      limit,
      totalPages: Math.ceil(total / limit)
    }

  } catch (error) {
    console.error('Error al obtener asistencias:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})