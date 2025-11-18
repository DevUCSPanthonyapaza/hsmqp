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
    
    // Verificar que la categoría existe
    const existingCategoria = await executeQuery(
      'SELECT id, nombre FROM inventario_categorias WHERE id = ?',
      [id]
    )
    
    if (existingCategoria.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Categoría de inventario no encontrada'
      })
    }
    
    // Verificar que no esté siendo usada en inventarios
    const inventariosUsandoCategoria = await executeQuery(
      'SELECT COUNT(*) as count FROM inventario WHERE categoria_id = ?',
      [id]
    )
    
    if ((inventariosUsandoCategoria[0] as any).count > 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'No se puede eliminar la categoría porque está siendo usada en inventarios'
      })
    }
    
    // Eliminar categoría
    await executeQuery(
      'DELETE FROM inventario_categorias WHERE id = ?',
      [id]
    )
    
    return {
      success: true,
      message: 'Categoría de inventario eliminada correctamente'
    }
  } catch (error: any) {
    console.error('Error al eliminar categoría de inventario:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})