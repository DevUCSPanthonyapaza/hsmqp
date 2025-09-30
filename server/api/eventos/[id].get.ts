import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID del evento es requerido'
      }
    }

    const eventos = await executeQuery(`
      SELECT 
        e.*,
        et.codigo_evento,
        et.tipo_evento as nombre_tipo_evento,
        et.descripcion as descripcion_tipo,
        COUNT(ea.id) as total_registrados,
        COUNT(CASE WHEN ea.asistencia = 1 THEN 1 END) as total_asistentes
      FROM evento e
      LEFT JOIN evento_tipo et ON e.codigo_tipo_evento = et.id
      LEFT JOIN evento_asistencia ea ON e.id = ea.id_evento
      WHERE e.id = ?
      GROUP BY e.id
    `, [id])

    if (eventos.length === 0) {
      return {
        success: false,
        message: 'Evento no encontrado'
      }
    }

    return {
      success: true,
      message: 'Evento obtenido exitosamente',
      data: eventos[0]
    }

  } catch (error) {
    console.error('Error al obtener evento:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})