import { executeQuery, executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    
    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del requerimiento es requerido'
      })
    }
    
    // Verificar que el requerimiento existe
    const existingRequerimiento = await executeQuerySingle(
      'SELECT id, estado FROM requerimientos WHERE id = ?',
      [id]
    )
    
    if (!existingRequerimiento) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Requerimiento no encontrado'
      })
    }
    
    // Verificar si el requerimiento puede ser eliminado
    // Por ejemplo, no permitir eliminar requerimientos aprobados
    if (existingRequerimiento.estado === 'Aprobado') {
      throw createError({
        statusCode: 400,
        statusMessage: 'No se puede eliminar un requerimiento aprobado'
      })
    }
    
    // Eliminar el requerimiento
    await executeQuery(
      'DELETE FROM requerimientos WHERE id = ?',
      [id]
    )
    
    return {
      success: true,
      message: 'Requerimiento eliminado exitosamente'
    }
  } catch (error: any) {
    console.error('Error al eliminar requerimiento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})