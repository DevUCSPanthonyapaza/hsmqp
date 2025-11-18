// server/api/secretaria/documentos/[id]/pasos/[pasoId]/comentarios.get.ts
import { executeQuery } from '../../../../../../../server/utils/database'

export default defineEventHandler(async (event) => {
  try {
    const documentoId = getRouterParam(event, 'id')
    const pasoId = getRouterParam(event, 'pasoId')

    if (!documentoId || !pasoId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento y paso son requeridos'
      })
    }

    // Obtener comentarios del historial para este paso específico
    const comentarios = await executeQuery(`
      SELECT 
        id,
        documento_id,
        paso_id,
        usuario_id,
        usuario_nombre as usuario,
        texto,
        tipo,
        created_at as fecha
      FROM secretaria_documentos_comentarios
      WHERE documento_id = ?
        AND paso_id = ?
      ORDER BY created_at DESC
    `, [documentoId, pasoId])

    return {
      success: true,
      data: comentarios.map((comentario: any) => ({
        id: comentario.id,
        usuario: comentario.usuario,
        texto: comentario.texto,
        fecha: comentario.fecha,
        tipo: comentario.tipo
      })),
      total: comentarios.length
    }

  } catch (error: any) {
    console.error('Error al obtener comentarios:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener comentarios del paso'
    })
  }
})