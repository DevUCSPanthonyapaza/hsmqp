/**
 * GET /api/secretaria/documentos/:id/firmas
 * Listar todas las firmas de un documento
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
      SELECT id, folio, asunto FROM secretaria_documentos WHERE id = ?
    `, [id])

    if (docExiste.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }

    const documento = docExiste[0] as any

    // Obtener firmas
    const firmas = await executeQuery(`
      SELECT 
        f.id,
        f.tipo_firma,
        f.ruta_firma,
        f.hash_firma,
        f.ip_address,
        f.fecha_firma,
        f.comentario,
        u.nombre_completo as firmante,
        u.email as firmante_email,
        r.nombre as rol,
        h.numero_colegiatura
      FROM secretaria_documentos_firmas f
      LEFT JOIN usuarios u ON f.usuario_id = u.id
      LEFT JOIN roles r ON u.rol_id = r.id
      LEFT JOIN hermanos h ON u.hermano_id = h.id
      WHERE f.documento_id = ?
      ORDER BY f.fecha_firma ASC
    `, [id])

    return {
      success: true,
      data: {
        documento: {
          id: documento.id,
          folio: documento.folio,
          asunto: documento.asunto
        },
        firmas: (firmas as any[]).map(f => ({
          id: f.id,
          tipo: f.tipo_firma,
          tipo_display: f.tipo_firma === 'canvas' ? 'Dibujada' : 
                       f.tipo_firma === 'upload' ? 'Subida' : 'Digital',
          ruta: f.ruta_firma,
          hash: f.hash_firma,
          ip_address: f.ip_address,
          fecha_firma: f.fecha_firma,
          comentario: f.comentario,
          firmante: {
            nombre: f.firmante,
            email: f.firmante_email,
            rol: f.rol,
            numero_colegiatura: f.numero_colegiatura
          }
        })),
        total: firmas.length,
        metadata: {
          primera_firma: firmas.length > 0 ? (firmas[0] as any).fecha_firma : null,
          ultima_firma: firmas.length > 0 ? (firmas[firmas.length - 1] as any).fecha_firma : null
        }
      }
    }

  } catch (error: any) {
    console.error('Error al obtener firmas:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener firmas del documento',
      data: { message: error.message }
    })
  }
})
