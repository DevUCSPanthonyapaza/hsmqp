// api/secretaria/notificaciones/[id]/leer.put.ts
import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const notificacionId = getRouterParam(event, 'id')
    
    if (!notificacionId) {
      return createError({
        statusCode: 400,
        statusMessage: 'Se requiere el ID de la notificación'
      })
    }

    await executeQuery(
      'UPDATE secretaria_documentos_notificaciones SET leido = 1, fecha_leido = NOW() WHERE id = ?',
      [notificacionId]
    )

    return {
      success: true,
      message: 'Notificación marcada como leída'
    }
  } catch (error) {
    console.error('Error al marcar notificación como leída:', error)
    return createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})