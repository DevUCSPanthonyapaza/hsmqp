import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    console.log('Query parameters recibidos:', query)

    // Construir condiciones WHERE
    const conditions: string[] = []
    const params: any[] = []

    // Filtros
    if (query.fecha_desde) {
      conditions.push('e.fecha >= ?')
      params.push(query.fecha_desde)
    }

    if (query.fecha_hasta) {
      conditions.push('e.fecha <= ?')
      params.push(query.fecha_hasta)
    }

    if (query.tipo_evento) {
      conditions.push('e.codigo_tipo_evento = ?')
      params.push(query.tipo_evento)
    }

    if (query.estado) {
      conditions.push('e.estado = ?')
      params.push(query.estado)
    }

    if (query.search) {
      conditions.push('(e.asunto LIKE ? OR e.descripcion LIKE ? OR e.lugar LIKE ? OR s.nombre LIKE ?)')
      const searchTerm = `%${query.search}%`
      params.push(searchTerm, searchTerm, searchTerm, searchTerm)
    }

    const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : ''

    // Query principal
    const baseQuery = `
      SELECT 
        e.id,
        e.codigo_tipo_evento,
        e.tipo_evento,
        e.asunto,
        e.descripcion,
        e.fecha,
        e.inicio,
        e.finalizado,
        e.lugar,
        e.organizado_por,
        e.requiere_registro,
        e.es_publico,
        e.capacidad_maxima,
        e.codigo_acceso,
        e.estado,
        e.created_at,
        e.updated_at,
        et.descripcion as descripcion_tipo,
        s.nombre as nombre_salon,
        s.capacidad as capacidad_salon,
        COALESCE(
          (SELECT COUNT(*) FROM eventos_asistencias ea WHERE ea.evento_id = e.id), 0
        ) as total_registrados,
        COALESCE(
          (SELECT COUNT(*) FROM eventos_asistencias ea WHERE ea.evento_id = e.id AND ea.asistencia = 1), 0
        ) as total_asistentes
      FROM eventos e
      LEFT JOIN evento_tipo et ON e.codigo_tipo_evento = et.codigo_evento
      LEFT JOIN salones s ON e.lugar = s.id
      ${whereClause}
      ORDER BY e.fecha DESC, e.inicio DESC
    `

    // Consulta para contar el total
    const countQuery = `
      SELECT COUNT(*) as total 
      FROM eventos e
      LEFT JOIN salones s ON e.lugar = s.id
      ${whereClause}
    `
    
    // Ejecutar consulta de conteo
    const totalResult = await executeQuery(countQuery, params)
    const total = totalResult[0]?.total || 0

    // Paginación - SIN PARÁMETROS para LIMIT/OFFSET
    const page = parseInt(query.page?.toString() || '1')
    const limit = parseInt(query.limit?.toString() || '10')
    const offset = (page - 1) * limit

    // Query paginado CON concatenación directa
    const paginatedQuery = `${baseQuery} LIMIT ${limit} OFFSET ${offset}`
    
    console.log('Query paginado:', paginatedQuery)
    console.log('Parámetros (sin paginación):', params)

    const eventos = await executeQuery(paginatedQuery, params)
    console.log('Eventos obtenidos:', eventos.length)

    return {
      success: true,
      message: 'Eventos obtenidos exitosamente',
      data: eventos,
      pagination: {
        total,
        page,
        limit,
        total_pages: Math.ceil(total / limit)
      }
    }

  } catch (error: any) {
    console.error('Error al obtener eventos:', error)
    return {
      success: false,
      message: 'Error interno del servidor: ' + error.message
    }
  }
})