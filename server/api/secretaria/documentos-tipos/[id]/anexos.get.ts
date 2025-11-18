// server/api/secretaria/documentos-tipos/[id]/anexos.get.ts
import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const documentoTipoId = getRouterParam(event, 'id')

    if (!documentoTipoId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del tipo de documento es requerido'
      })
    }

    const tiposAnexos = await executeQuery(`
      SELECT 
        id,
        codigo,
        nombre,
        descripcion,
        paso_orden,
        obligatorio,
        rol_responsable_upload,
        rol_responsable_revision,
        orden
      FROM secretaria_documentos_tipos_anexos
      WHERE documento_tipo_id = ? AND activo = 1
      ORDER BY paso_orden ASC, orden ASC
    `, [documentoTipoId])

    return {
      success: true,
      data: tiposAnexos,
      total: tiposAnexos.length
    }

  } catch (error: any) {
    console.error('Error al obtener tipos de anexos:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener tipos de anexos'
    })
  }
})