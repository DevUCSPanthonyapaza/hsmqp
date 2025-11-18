import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  const eventoId = getRouterParam(event, 'id')

  if (!eventoId) {
    throw createError({
      statusCode: 400,
      message: 'ID de evento requerido'
    })
  }

  try {
    // Eliminar asistencias primero (integridad referencial)
    await executeQuery('DELETE FROM evento_asistencias WHERE evento_id = ?', [eventoId])

    // Eliminar el evento
    const result = await executeQuery('DELETE FROM eventos WHERE id = ?', [eventoId])

    return {
      success: true,
      message: 'Evento eliminado exitosamente',
      data: { id: eventoId }
    }
  } catch (error: any) {
    console.error('Error al eliminar evento:', error)
    throw createError({
      statusCode: 500,
      message: error.message || 'Error al eliminar evento'
    })
  }
})
