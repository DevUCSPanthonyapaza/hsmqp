// server/api/eventos/solicitudes/[id].delete.ts
import { executeQuery, executeQuerySingle } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  const solicitudId = getRouterParam(event, 'id')

  if (!solicitudId) {
    throw createError({
      statusCode: 400,
      message: 'ID de solicitud es requerido'
    })
  }

  try {
    // Verificar que la solicitud existe y está pendiente
    const solicitudExistente = await executeQuerySingle(
      'SELECT * FROM eventos_solicitudes WHERE id = ? AND estado = "pendiente"',
      [solicitudId]
    )

    if (!solicitudExistente) {
      throw createError({
        statusCode: 404,
        message: 'Solicitud no encontrada o no se puede cancelar (ya fue procesada)'
      })
    }

    // Eliminar la solicitud
    await executeQuery(
      'DELETE FROM eventos_solicitudes WHERE id = ?',
      [solicitudId]
    )

    return {
      success: true,
      message: 'Solicitud cancelada exitosamente'
    }
  } catch (error: any) {
    console.error('Error al cancelar solicitud:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      message: error.message || 'Error al cancelar solicitud'
    })
  }
})