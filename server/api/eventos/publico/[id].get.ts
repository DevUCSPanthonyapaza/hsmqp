import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID del evento es requerido'
      }
    }

    // Obtener evento (vista pública - sin auth)
    const eventos = await executeQuery(`
      SELECT 
        e.id,
        e.asunto,
        e.descripcion,
        e.fecha,
        e.lugar,
        e.inicio,
        e.organizado_por,
        e.tipo_evento,
        et.codigo_evento,
        et.descripcion as descripcion_tipo
      FROM evento e
      LEFT JOIN evento_tipo et ON e.codigo_tipo_evento = et.id
      WHERE e.id = ? AND e.fecha >= CURDATE()
    `, [id])

    if (eventos.length === 0) {
      return {
        success: false,
        message: 'Evento no encontrado o ya finalizado'
      }
    }

    return {
      success: true,
      message: 'Evento obtenido exitosamente',
      data: eventos[0]
    }

  } catch (error) {
    console.error('Error al obtener evento público:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})