// server/api/secretaria/documentos/[id]/anexos/[anexoId]/historial.get.ts
import { executeQuery } from '../../../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const anexoId = getRouterParam(event, 'anexoId')

    if (!id || !anexoId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento y anexo son requeridos'
      })
    }

    // Verificar que el anexo existe y pertenece al documento
    const anexoExiste = await executeQuery(`
      SELECT id FROM secretaria_documentos_anexos 
      WHERE id = ? AND documento_id = ?
    `, [anexoId, id])

    if (anexoExiste.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Anexo no encontrado'
      })
    }

    // Obtener historial del anexo
    const historial = await executeQuery(`
      SELECT 
        id,
        anexo_id,
        estado,
        observaciones,
        usuario_id,
        usuario_nombre,
        fecha_cambio,
        metadata
      FROM secretaria_documentos_anexos_estados
      WHERE anexo_id = ?
      ORDER BY fecha_cambio DESC
    `, [anexoId])

    return {
      success: true,
      data: historial.map((item: any) => ({
        id: item.id,
        anexo_id: item.anexo_id,
        estado: item.estado,
        observaciones: item.observaciones,
        usuario_id: item.usuario_id,
        usuario_nombre: item.usuario_nombre,
        fecha_cambio: item.fecha_cambio,
        metadata: item.metadata ? JSON.parse(item.metadata) : null
      })),
      total: historial.length
    }

  } catch (error: any) {
    console.error('Error al obtener historial del anexo:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener historial del anexo'
    })
  }
})