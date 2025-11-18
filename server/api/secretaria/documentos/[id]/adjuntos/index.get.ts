/**
 * GET /api/secretaria/documentos/:id/adjuntos
 * Listar adjuntos de un documento - CORREGIDO
 */

import { executeQuery } from '../../../../../../server/utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento es requerido'
      })
    }

    // Verificar que el documento existe
    const docExiste = await executeQuery(`
      SELECT id FROM secretaria_documentos WHERE id = ?
    `, [id])

    if (docExiste.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }

    // Obtener adjuntos - CORREGIDO con campos reales de la tabla
    const adjuntos = await executeQuery(`
      SELECT 
        id,
        documento_id,
        nombre_archivo,
        nombre_original,
        ruta_archivo,
        tipo_mime,
        tamano_bytes,
        es_requerido,
        uploaded_by,
        created_at
      FROM secretaria_documentos_adjuntos 
      WHERE documento_id = ?
      ORDER BY created_at DESC
    `, [id])

    return {
      success: true,
      data: (adjuntos as any[]).map(adj => ({
        id: adj.id,
        documento_id: adj.documento_id,
        nombre_archivo: adj.nombre_archivo,
        nombre_original: adj.nombre_original,
        ruta_archivo: adj.ruta_archivo,
        tipo_mime: adj.tipo_mime,
        tamano_bytes: adj.tamano_bytes,
        es_requerido: Boolean(adj.es_requerido),
        uploaded_by: adj.uploaded_by,
        created_at: adj.created_at,
        // Campos calculados para compatibilidad
        tamano_mb: adj.tamano_bytes ? (adj.tamano_bytes / 1024 / 1024).toFixed(2) : '0.00'
      })),
      total: adjuntos.length
    }

  } catch (error: any) {
    console.error('Error al obtener adjuntos:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener adjuntos',
      data: { message: error.message }
    })
  }
})