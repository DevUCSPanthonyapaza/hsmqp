import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Obtener ID del parámetro
    const id = getRouterParam(event, 'id')
    
    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID es requerido'
      })
    }
    
    // Verificar que el tipo existe
    const existingTipo = await executeQuery(
      'SELECT id, nombre FROM inventario_tipos WHERE id = ?',
      [id]
    )
    
    if (existingTipo.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de inventario no encontrado'
      })
    }
    
    // Verificar que no esté siendo usado en inventarios
    const inventariosUsandoTipo = await executeQuery(
      'SELECT COUNT(*) as count FROM inventario WHERE tipo_id = ?',
      [id]
    )
    
    if ((inventariosUsandoTipo[0] as any).count > 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'No se puede eliminar el tipo porque está siendo usado en inventarios'
      })
    }
    
    // Eliminar tipo
    await executeQuery(
      'DELETE FROM inventario_tipos WHERE id = ?',
      [id]
    )
    
    return {
      success: true,
      message: 'Tipo de inventario eliminado correctamente'
    }
  } catch (error: any) {
    console.error('Error al eliminar tipo de inventario:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})