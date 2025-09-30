import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID es requerido'
      })
    }

    // Verificar que el tipo de documento existe
    const existing = await executeQuery(
      'SELECT * FROM documentos_tipos WHERE id = ?',
      [id]
    )

    if (existing.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de documento no encontrado'
      })
    }

    const tipoDocumento = existing[0]

    // Verificar si hay documentos recibidos que usan este tipo
    const documentosRecibidos = await executeQuery(
      'SELECT COUNT(*) as count FROM documentos_recibidos WHERE tipo_codigo = ?',
      [tipoDocumento.codigo]
    )

    if (documentosRecibidos[0]?.count > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'No se puede eliminar el tipo de documento porque está siendo usado en documentos recibidos'
      })
    }

    // Verificar si hay documentos emitidos que usan este tipo
    const documentosEmitidos = await executeQuery(
      'SELECT COUNT(*) as count FROM documentos_emitidos WHERE tipo_codigo = ?',
      [tipoDocumento.codigo]
    )

    if (documentosEmitidos[0]?.count > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'No se puede eliminar el tipo de documento porque está siendo usado en documentos emitidos'
      })
    }

    // Eliminar el tipo de documento
    await executeQuery(
      'DELETE FROM documentos_tipos WHERE id = ?',
      [id]
    )

    return { 
      success: true, 
      message: 'Tipo de documento eliminado correctamente' 
    }
  } catch (error: any) {
    console.error('Error al eliminar tipo de documento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})