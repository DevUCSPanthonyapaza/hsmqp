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
    const usuarios = await executeQuery(
      `SELECT 
        u.id, u.name, u.email, u.username,
        u.active, u.role_id, u.created_at, u.updated_at,
        r.id as role_id, r.name as role_name, r.description as role_description, 
        r.permissions as role_permissions
       FROM usuarios u
       LEFT JOIN roles r ON u.role_id = r.id
       WHERE u.id = ?`,
      [usuarioId]
    )

    if (!usuarios || usuarios.length === 0) {
      throw createError({
        statusCode: 404,
        message: 'Usuario no encontrado'
      })
    }

    const usuario = usuarios[0]
    const usuarioFormatted = {
      id: usuario.id,
      name: usuario.name,
      email: usuario.email,
      username: usuario.username,
      active: usuario.active,
      role_id: usuario.role_id,
      created_at: usuario.created_at,
      updated_at: usuario.updated_at,
      role: usuario.role_id ? {
        id: usuario.role_id,
        name: usuario.role_name,
        description: usuario.role_description,
        permissions: usuario.role_permissions ? JSON.parse(usuario.role_permissions) : []
      } : null
    }

    return {
      success: true,
      data: usuarioFormatted
    }
  } catch (error: any) {
    console.error('Error al obtener usuario:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      message: error.message || 'Error al obtener usuario'
    })
  }
})
