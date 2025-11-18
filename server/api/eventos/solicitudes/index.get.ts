import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  const query = getQuery(event)

  const page = parseInt(query.page as string) || 1
  const limit = parseInt(query.limit as string) || 10
  const offset = (page - 1) * limit
  const estado = query.estado as string
  const usuario_id = query.usuario_id as string
  const busqueda = query.busqueda as string

  try {
    const conditions: string[] = []
    const params: any[] = []

    // Filtros - USANDO NOMBRES CORRECTOS DE COLUMNAS
    if (estado) {
      conditions.push('es.estado = ?')
      params.push(estado)
    }

    if (usuario_id) {
      conditions.push('es.usuario_id = ?')
      params.push(usuario_id)
    }

    if (busqueda) {
      conditions.push('(es.asunto LIKE ? OR es.descripcion LIKE ? OR es.observaciones LIKE ?)')
      params.push(`%${busqueda}%`, `%${busqueda}%`, `%${busqueda}%`)
    }

    const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : ''

    // Contar total - CORREGIDO
    const countResult = await executeQuery(
      `SELECT COUNT(*) as total FROM eventos_solicitudes es ${whereClause}`,
      params
    ) as any[]
    const total = countResult[0]?.total || 0

    // Obtener solicitudes con datos relacionados - CORREGIDO
    const solicitudes = await executeQuery(
      `SELECT 
        es.*,
        u.id as usuario_id, 
        u.name as usuario_name, 
        u.email as usuario_email,
        sa.id as salon_id, 
        sa.nombre as salon_nombre, 
        sa.capacidad as salon_capacidad,
        et.codigo_evento as tipo_evento_codigo,
        et.tipo_evento as tipo_evento_nombre
       FROM eventos_solicitudes es
       LEFT JOIN users u ON es.usuario_id = u.id
       LEFT JOIN salones sa ON es.salon_id = sa.id
       LEFT JOIN evento_tipo et ON es.tipo_evento_id = et.id
       ${whereClause}
       ORDER BY es.created_at DESC
       LIMIT ${limit} OFFSET ${offset}`,
      [...params]
    )
    // Formatear respuesta
    const formattedData = solicitudes.map((s: any) => ({
      id: s.id,
      asunto: s.asunto,
      descripcion: s.descripcion,
      fecha: s.fecha,
      inicio: s.inicio,
      fin: s.fin,
      estado: s.estado,
      observaciones: s.observaciones,
      requiere_asistencia: s.requiere_asistencia,
      es_publico: s.es_publico,
      capacidad_maxima: s.capacidad_maxima,
      created_at: s.created_at,
      updated_at: s.updated_at,
      usuario: s.usuario_id ? {
        id: s.usuario_id,
        name: s.usuario_name,
        email: s.usuario_email
      } : null,
      salon: s.salon_id ? {
        id: s.salon_id,
        nombre: s.salon_nombre,
        capacidad: s.salon_capacidad
      } : null,
      tipo_evento: s.tipo_evento_id ? {
        id: s.tipo_evento_id,
        codigo: s.tipo_evento_codigo,
        nombre: s.tipo_evento_nombre
      } : null
    }))

    return {
      success: true,
      data: formattedData,
      total,
      page,
      limit,
      total_pages: Math.ceil(total / limit)
    }
  } catch (error: any) {
    console.error('Error al obtener solicitudes:', error)
    throw createError({
      statusCode: 500,
      message: error.message || 'Error al obtener solicitudes'
    })
  }
})