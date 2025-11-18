import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID de categoría requerido'
      }
    }

    // Verificar que la categoría existe
    const categoriaExistente = await executeQuery(
      'SELECT id FROM egreso_categorias WHERE id = ?',
      [id]
    )

    if (categoriaExistente.length === 0) {
      return {
        success: false,
        message: 'Categoría de egreso no encontrada'
      }
    }

    // Verificar si hay egresos usando esta categoría
    const egresosConCategoria = await executeQuery(
      'SELECT COUNT(*) as total FROM egreso WHERE categoria = (SELECT codigo FROM egreso_categorias WHERE id = ?)',
      [id]
    )

    if (egresosConCategoria[0]?.total > 0) {
      // Soft delete - desactivar en lugar de eliminar
      await executeQuery(
        'UPDATE egreso_categorias SET activo = 0, updated_at = CURRENT_TIMESTAMP WHERE id = ?',
        [id]
      )

      return {
        success: true,
        message: 'Categoría desactivada exitosamente (existen egresos asociados)'
      }
    }

    // Si no hay egresos, eliminar permanentemente
    await executeQuery('DELETE FROM egreso_categorias WHERE id = ?', [id])

    return {
      success: true,
      message: 'Categoría de egreso eliminada exitosamente'
    }

  } catch (error: any) {
    console.error('Error al eliminar categoría de egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})
