// api/secretaria/notificaciones/[id].get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    const notificacion = await sql`
      SELECT 
        n.*,
        d.titulo as documento_titulo,
        d.folio as documento_folio,
        d.estado as documento_estado
      FROM notificaciones n
      LEFT JOIN secretaria_documentos d ON n.metadata->>'$.documento_id' = d.id
      WHERE n.id = ?
    `.execute([id])

    if (!notificacion || notificacion.length === 0) {
      return createError({
        statusCode: 404,
        statusMessage: 'Notificación no encontrada'
      })
    }

    return {
      success: true,
      data: notificacion[0]
    }
  } catch (error) {
    console.error('Error al obtener notificación:', error)
    return createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})