import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    
    let whereClause = 'WHERE 1=1'
    const params: any[] = []

    // Filtros opcionales
    if (query.estado) {
      whereClause += ' AND estado = ?'
      params.push(query.estado)
    }

    if (query.requiere_aprobacion !== undefined) {
      whereClause += ' AND requiere_aprobacion = ?'
      params.push(query.requiere_aprobacion === 'true' ? 1 : 0)
    }

    if (query.permite_invitados !== undefined) {
      whereClause += ' AND permite_invitados = ?'
      params.push(query.permite_invitados === 'true' ? 1 : 0)
    }

    if (query.search) {
      whereClause += ' AND (tipo_evento LIKE ? OR descripcion LIKE ? OR codigo_evento LIKE ?)'
      const searchTerm = `%${query.search}%`
      params.push(searchTerm, searchTerm, searchTerm)
    }

    // Consulta para obtener tipos de evento
    const tiposEvento = await executeQuery(`
      SELECT 
        id,
        codigo_evento,
        tipo_evento,
        descripcion,
        estado,
        color,
        icono,
        requiere_aprobacion,
        dias_anticipacion,
        permite_invitados,
        created_at,
        updated_at
      FROM evento_tipo
      ${whereClause}
      ORDER BY 
        CASE estado 
          WHEN 'ACTIVO' THEN 1
          ELSE 2
        END,
        tipo_evento
    `, params)

    // Formatear la respuesta
    const tiposFormateados = tiposEvento.map((tipo: any) => ({
      id: tipo.id,
      codigo_evento: tipo.codigo_evento,
      tipo_evento: tipo.tipo_evento,
      descripcion: tipo.descripcion,
      estado: tipo.estado,
      color: tipo.color || 'blue',
      icono: tipo.icono || 'event',
      requiere_aprobacion: tipo.requiere_aprobacion === 1,
      dias_anticipacion: tipo.dias_anticipacion || 7,
      permite_invitados: tipo.permite_invitados === 1,
      created_at: tipo.created_at,
      updated_at: tipo.updated_at
    }))

    return {
      success: true,
      message: 'Tipos de evento obtenidos exitosamente',
      data: tiposFormateados
    }

  } catch (error: any) {
    console.error('Error al obtener tipos de evento:', error)
    return {
      success: false,
      message: 'Error interno del servidor: ' + error.message
    }
  }
})