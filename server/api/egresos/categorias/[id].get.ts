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

    const categorias = await executeQuery(
      'SELECT * FROM egreso_categorias WHERE id = ?',
      [id]
    )

    if (categorias.length === 0) {
      return {
        success: false,
        message: 'Categoría de egreso no encontrada'
      }
    }

    return {
      success: true,
      message: 'Categoría de egreso obtenida exitosamente',
      data: categorias[0]
    }

  } catch (error: any) {
    console.error('Error al obtener categoría de egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})
