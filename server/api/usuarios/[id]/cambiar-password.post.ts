import { executeQuerySingle, executeQuery } from '../../../utils/database'
import bcrypt from 'bcryptjs'

export default defineEventHandler(async (event) => {
  const usuarioId = getRouterParam(event, 'id')
  const body = await readBody(event)

  const { current_password, new_password } = body

  if (!usuarioId || !current_password || !new_password) {
    throw createError({
      statusCode: 400,
      message: 'Usuario, contraseña actual y nueva contraseña son requeridos'
    })
  }

  // Validar longitud de nueva contraseña
  if (new_password.length < 6) {
    throw createError({
      statusCode: 400,
      message: 'La nueva contraseña debe tener al menos 6 caracteres'
    })
  }

  try {
    // Obtener usuario
    const usuario = await executeQuerySingle(
      'SELECT password FROM usuarios WHERE id = ?',
      [usuarioId]
    )

    if (!usuario) {
      throw createError({
        statusCode: 404,
        message: 'Usuario no encontrado'
      })
    }

    // Verificar contraseña actual
    const passwordMatch = await bcrypt.compare(current_password, usuario.password)
    
    if (!passwordMatch) {
      throw createError({
        statusCode: 401,
        message: 'Contraseña actual incorrecta'
      })
    }

    // Encriptar nueva contraseña
    const hashedPassword = await bcrypt.hash(new_password, 10)

    // Actualizar contraseña
    await executeQuery(
      'UPDATE usuarios SET password = ?, updated_at = NOW() WHERE id = ?',
      [hashedPassword, usuarioId]
    )

    return {
      success: true,
      message: 'Contraseña actualizada exitosamente'
    }
  } catch (error: any) {
    console.error('Error al cambiar contraseña:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      message: error.message || 'Error al cambiar contraseña'
    })
  }
})
