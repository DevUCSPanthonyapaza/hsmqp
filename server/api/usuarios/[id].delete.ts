import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  const usuarioId = getRouterParam(event, 'id')

  if (!usuarioId) {
    throw createError({
      statusCode: 400,
      message: 'ID de usuario requerido'
    })
  }

  try {
    // Verificar si el usuario existe antes de eliminar
    const usuarioExistente = await executeQuery(
      'SELECT id FROM users WHERE id = ?',
      [usuarioId]
    )

    if (!usuarioExistente || usuarioExistente.length === 0) {
      throw createError({
        statusCode: 404,
        message: 'Usuario no encontrado'
      })
    }

    // Eliminar físicamente el usuario
    await executeQuery(
      'DELETE FROM users WHERE id = ?',
      [usuarioId]
    )

    return {
      success: true,
      message: 'Usuario eliminado exitosamente',
      data: { id: usuarioId }
    }
  } catch (error: any) {
    console.error('Error al eliminar usuario:', error)
    
    // Si el error es porque el usuario no existe, devolver 404
    if (error.message?.includes('not found') || error.statusCode === 404) {
      throw createError({
        statusCode: 404,
        message: 'Usuario no encontrado'
      })
    }
    
    throw createError({
      statusCode: 500,
      message: error.message || 'Error al eliminar usuario'
    })
  }
})