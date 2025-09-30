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

    // Verificar que el tipo de requerimiento existe
    const existing = await executeQuery(
      'SELECT * FROM requerimientos_tipos WHERE id = ?',
      [id]
    )

    if (existing.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de requerimiento no encontrado'
      })
    }

    const tipoRequerimiento = existing[0]

    // Verificar si hay requerimientos que usan este tipo
    const requerimientos = await executeQuery(
      'SELECT COUNT(*) as count FROM requerimientos WHERE tipo_codigo = ?',
      [tipoRequerimiento.codigo]
    )

    if (requerimientos[0]?.count > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'No se puede eliminar el tipo de requerimiento porque está siendo usado en requerimientos existentes'
      })
    }

    // Eliminar el tipo de requerimiento
    await executeQuery(
      'DELETE FROM requerimientos_tipos WHERE id = ?',
      [id]
    )

    return { 
      success: true, 
      message: 'Tipo de requerimiento eliminado correctamente' 
    }
  } catch (error: any) {
    console.error('Error al eliminar tipo de requerimiento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})