// api/secretaria/documentos/[id]/solicitudes/[solicitudId].delete.ts
import { executeQuery } from '../../../../../../server/utils/database'

export default defineEventHandler(async (event) => {
  const documentoId = getRouterParam(event, 'id')
  const solicitudId = getRouterParam(event, 'solicitudId')

  if (!documentoId || !solicitudId) {
    throw createError({
      statusCode: 400,
      statusMessage: 'ID de documento y solicitud son requeridos'
    })
  }

  try {
    // Marcar la solicitud como leída (en lugar de eliminarla)
    const result = await executeQuery(`
      UPDATE secretaria_documentos_notificaciones 
      SET leido = 1, fecha_leido = ?
      WHERE id = ? AND documento_id = ?
    `, [new Date().toISOString(), solicitudId, documentoId])

    if (result.affectedRows === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Solicitud no encontrada'
      })
    }

    return {
      success: true,
      message: 'Solicitud marcada como completada'
    }

  } catch (error: any) {
    console.error('Error completando solicitud:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al completar solicitud'
    })
  }
})