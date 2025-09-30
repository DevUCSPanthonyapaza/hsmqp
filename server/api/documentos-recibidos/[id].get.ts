import { executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    
    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento es requerido'
      })
    }
    
    const documento = await executeQuerySingle(
      'SELECT * FROM documentos_recibidos WHERE id = ?',
      [id]
    )
    
    if (!documento) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }
    
    // Formatear fechas
    const documentoFormateado = {
      ...documento,
      fecha_recepcion: documento.fecha_recepcion ? 
        new Date(documento.fecha_recepcion).toISOString().split('T')[0] : null,
      created_at: documento.created_at ? 
        new Date(documento.created_at).toISOString() : null,
      updated_at: documento.updated_at ? 
        new Date(documento.updated_at).toISOString() : null
    }
    
    return documentoFormateado
    
  } catch (error: any) {
    console.error('Error al obtener documento recibido:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      statusMessage: error.message || 'Error interno del servidor'
    })
  }
})