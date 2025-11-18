// server/api/secretaria/documentos/[id]/anexos/index.get.ts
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

    // Obtener anexos organizados por paso
    const anexos = await executeQuery(`
      SELECT 
        a.id,
        a.documento_id,
        a.anexo_tipo_id,
        a.paso_orden,
        a.nombre_archivo,
        a.nombre_original,
        a.ruta_archivo,
        a.tipo_mime,
        a.tamano_bytes,
        a.estado_actual,
        a.uploaded_by,
        a.observaciones,
        a.created_at,
        a.updated_at,
        ta.nombre as anexo_nombre,
        ta.descripcion as anexo_descripcion,
        ta.obligatorio,
        ta.rol_responsable_upload,
        ta.rol_responsable_revision
      FROM secretaria_documentos_anexos a
      INNER JOIN secretaria_documentos_tipos_anexos ta ON a.anexo_tipo_id = ta.id
      WHERE a.documento_id = ?
      ORDER BY a.paso_orden ASC, ta.orden ASC
    `, [id])

    return {
      success: true,
      data: anexos.map((anexo: any) => ({
        id: anexo.id,
        documento_id: anexo.documento_id,
        anexo_tipo_id: anexo.anexo_tipo_id,
        paso_orden: anexo.paso_orden,
        nombre: anexo.anexo_nombre,
        descripcion: anexo.anexo_descripcion,
        estado_actual: anexo.estado_actual,
        archivo_adjunto: anexo.nombre_archivo ? {
          nombre_archivo: anexo.nombre_archivo,
          nombre_original: anexo.nombre_original,
          ruta_archivo: anexo.ruta_archivo,
          tipo_mime: anexo.tipo_mime,
          tamano_bytes: anexo.tamano_bytes
        } : null,
        obligatorio: Boolean(anexo.obligatorio),
        rol_responsable_upload: anexo.rol_responsable_upload,
        rol_responsable_revision: anexo.rol_responsable_revision,
        observaciones: anexo.observaciones,
        uploaded_by: anexo.uploaded_by,
        created_at: anexo.created_at,
        updated_at: anexo.updated_at
      })),
      total: anexos.length
    }

  } catch (error: any) {
    console.error('Error al obtener anexos:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener anexos del documento'
    })
  }
})