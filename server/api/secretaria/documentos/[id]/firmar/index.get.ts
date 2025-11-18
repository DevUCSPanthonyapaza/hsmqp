/**
 * GET /api/secretaria/documentos/:id/firmar
 * Obtener información para firmar documento
 */

import { executeQuery } from '../../../../../../server/utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const query = getQuery(event)
    const { usuario_id } = query

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento es requerido'
      })
    }

    // Obtener información del documento
    const documentos = await executeQuery(`
      SELECT 
        d.id,
        d.folio,
        d.asunto,
        d.descripcion,
        d.estado,
        d.documento_tipo_id,
        dt.nombre as tipo_documento,
        dt.requiere_firma,
        dt.requiere_aprobacion,
        dt.flujo_tipo_id,
        h.nombre_completo as solicitante
      FROM secretaria_documentos d
      INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
      LEFT JOIN hermanos h ON d.hermano_id = h.id
      WHERE d.id = ?
    `, [id])

    if (documentos.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }

    const documento = documentos[0] as any

    // Verificar si requiere firma
    if (documento.requiere_firma === 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Este tipo de documento no requiere firma'
      })
    }

    // Verificar estado del documento
    if (!['pendiente_aprobacion', 'aprobado', 'en_proceso'].includes(documento.estado)) {
      throw createError({
        statusCode: 400,
        statusMessage: `No se puede firmar un documento en estado ${documento.estado}`
      })
    }

    // Verificar si el usuario ya firmó
    let yaFirmo = false
    if (usuario_id) {
      const firmasUsuario = await executeQuery(`
        SELECT id FROM secretaria_documentos_firmas
        WHERE documento_id = ? AND usuario_id = ?
      `, [id, usuario_id])

      yaFirmo = firmasUsuario.length > 0
    }

    // Obtener firmas existentes
    const firmas = await executeQuery(`
      SELECT 
        f.id,
        f.tipo_firma,
        f.fecha_firma,
        f.comentario,
        u.nombre_completo as firmante,
        r.nombre as rol
      FROM secretaria_documentos_firmas f
      LEFT JOIN usuarios u ON f.usuario_id = u.id
      LEFT JOIN roles r ON u.rol_id = r.id
      WHERE f.documento_id = ?
      ORDER BY f.fecha_firma ASC
    `, [id])

    return {
      success: true,
      data: {
        documento: {
          id: documento.id,
          folio: documento.folio,
          asunto: documento.asunto,
          descripcion: documento.descripcion,
          estado: documento.estado,
          tipo_documento: documento.tipo_documento,
          requiere_firma: documento.requiere_firma === 1,
          requiere_aprobacion: documento.requiere_aprobacion === 1,
          solicitante: documento.solicitante
        },
        puede_firmar: !yaFirmo && ['pendiente_aprobacion', 'aprobado', 'en_proceso'].includes(documento.estado),
        ya_firmo: yaFirmo,
        firmas_existentes: (firmas as any[]).map(f => ({
          id: f.id,
          tipo: f.tipo_firma,
          firmante: f.firmante,
          rol: f.rol,
          fecha: f.fecha_firma,
          comentario: f.comentario
        })),
        total_firmas: firmas.length
      }
    }

  } catch (error: any) {
    console.error('Error al obtener información para firma:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener información para firma',
      data: { message: error.message }
    })
  }
})
