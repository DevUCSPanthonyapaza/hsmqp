// api/secretaria/notificaciones/documento/[documentoId].get.ts
import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const documentoId = getRouterParam(event, 'documentoId')
    
    if (!documentoId) {
      return createError({
        statusCode: 400,
        statusMessage: 'Se requiere el ID del documento'
      })
    }

    const notificaciones = await executeQuery(
      'SELECT * FROM secretaria_documentos_notificaciones WHERE documento_id = ? ORDER BY created_at DESC',
      [documentoId]
    )

    return {
      success: true,
      data: notificaciones
    }
  } catch (error) {
    console.error('Error al obtener notificaciones del documento:', error)
    return createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})