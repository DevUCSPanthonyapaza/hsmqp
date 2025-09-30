import { executeQuery, executeQuerySingle } from '../../utils/database'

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
    const documento = await executeQuerySingle(
      'SELECT * FROM documentos_emitidos WHERE id = ?',
      [id]
    )
    
    if (!documento) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }
    
    // Eliminar el documento
    const result = await executeQuery(
      'DELETE FROM documentos_emitidos WHERE id = ?',
      [id]
    )
    
    return {
      success: true,
      message: 'Documento eliminado correctamente',
      documento: {
        id: documento.id,
        nro_documento: documento.nro_documento,
        destinatario: documento.destinatario,
        asunto: documento.asunto
      }
    }
    
  } catch (error: any) {
    console.error('Error al eliminar documento emitido:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      statusMessage: error.message || 'Error interno del servidor'
    })
  }
})