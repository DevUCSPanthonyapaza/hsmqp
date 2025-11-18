// server/api/secretaria/documentos-tipos/[id]/anexos.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del tipo de documento es requerido'
      })
    }

    const anexos = await executeQuery(`
      SELECT 
        id,
        documento_tipo_id,
        paso_orden,
        codigo,
        nombre,
        descripcion,
        obligatorio,
        paso_obligatorio,
        rol_responsable_upload,
        rol_responsable_revision,
        estado_default,
        tipo_archivo,
        tamano_maximo,
        orden,
        validar_contenido,
        activo
      FROM secretaria_documentos_tipos_anexos
      WHERE documento_tipo_id = ? AND activo = 1
      ORDER BY paso_orden ASC, orden ASC
    `, [id])

    return {
      success: true,
      data: anexos.map((anexo: any) => ({
        id: anexo.id,
        documento_tipo_id: anexo.documento_tipo_id,
        paso_orden: anexo.paso_orden,
        codigo: anexo.codigo,
        nombre: anexo.nombre,
        descripcion: anexo.descripcion,
        obligatorio: Boolean(anexo.obligatorio),
        paso_obligatorio: Boolean(anexo.paso_obligatorio),
        rol_responsable_upload: anexo.rol_responsable_upload,
        rol_responsable_revision: anexo.rol_responsable_revision,
        estado_default: anexo.estado_default,
        tipo_archivo: anexo.tipo_archivo,
        tamano_maximo: anexo.tamano_maximo,
        orden: anexo.orden,
        validar_contenido: Boolean(anexo.validar_contenido),
        activo: Boolean(anexo.activo)
      })),
      total: anexos.length
    }

  } catch (error: any) {
    console.error('Error al obtener tipos de anexos:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener tipos de anexos'
    })
  }
})