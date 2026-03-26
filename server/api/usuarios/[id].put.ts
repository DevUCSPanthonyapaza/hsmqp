import { executeQuery, executeQuerySingle } from '../../utils/database'
import bcrypt from 'bcryptjs'

export default defineEventHandler(async (event) => {
  const usuarioId = getRouterParam(event, 'id')
  const body = await readBody(event)

  if (!usuarioId) {
    throw createError({
      statusCode: 400,
      message: 'ID de usuario requerido'
    })
  }

  const { 
    name, 
    username, 
    email, 
    password, 
    role_id,
    active
  } = body

  try {
    const updateFields: string[] = []
    const updateValues: any[] = []

    if (name) {
      updateFields.push('name = ?')
      updateValues.push(name.trim())
    }

    if (username) {
      updateFields.push('username = ?')
      updateValues.push(username.toLowerCase().trim())
    }

    if (email) {
      // Validar formato de email
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      if (!emailRegex.test(email)) {
        throw createError({
          statusCode: 400,
          message: 'Formato de email inválido'
        })
      }

      // Verificar si el email ya existe en otro usuario
      const existingUser = await executeQuerySingle(
        'SELECT id FROM users WHERE email = ? AND id != ?',
        [email.toLowerCase().trim(), usuarioId]
      )

      if (existingUser) {
        throw createError({
          statusCode: 400,
          message: 'El email ya está registrado en otro usuario'
        })
      }

      updateFields.push('email = ?')
      updateValues.push(email.toLowerCase().trim())
    }

    if (password) {
      // Validar longitud de contraseña
      if (password.length < 6) {
        throw createError({
          statusCode: 400,
          message: 'La contraseña debe tener al menos 6 caracteres'
        })
      }
      const hashedPassword = await bcrypt.hash(password, 10)
      updateFields.push('password = ?')
      updateValues.push(hashedPassword)
    }

    if (role_id !== undefined) {
      updateFields.push('role_id = ?')
      updateValues.push(role_id)
    }

    if (active !== undefined) {
      updateFields.push('active = ?')
      updateValues.push(active ? 1 : 0)
    }

    updateFields.push('updated_at = NOW()')
    updateValues.push(usuarioId)

    await executeQuery(
      `UPDATE users SET ${updateFields.join(', ')} WHERE id = ?`,
      updateValues
    )

    // Obtener usuario actualizado con role
    const usuarios = await executeQuery(
      `SELECT 
        u.id, u.name, u.email, u.username, 
        u.active, u.role_id, u.created_at, u.updated_at,
        r.id as role_id, r.name as role_name, r.description as role_description, 
        r.permissions as role_permissions
       FROM users u
       LEFT JOIN roles r ON u.role_id = r.id
       WHERE u.id = ?`,
      [usuarioId]
    )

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
        permissions: parsePermissions(usuario.role_permissions)
      } : null
    }

    return {
      success: true,
      message: 'Usuario actualizado exitosamente',
      data: usuarioFormatted
    }
  } catch (error: any) {
    console.error('Error al actualizar usuario:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      message: error.message || 'Error al actualizar usuario'
    })
  }
})

function parsePermissions(permissionsString: string): any[] {
  if (!permissionsString) return []
  
  try {
    // Intentar parsear como JSON
    return JSON.parse(permissionsString)
  } catch {
    // Si falla, intentar como string separado por comas
    if (typeof permissionsString === 'string') {
      return permissionsString.split(',').map(p => p.trim()).filter(p => p)
    }
    return []
  }
}