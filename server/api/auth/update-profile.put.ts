import type { UpdateProfileRequest, AuthResponse } from '~/shared/types/auth'
import { executeQuery, executeQuerySingle } from '../../utils/database'
import { getUserByToken } from '../../utils/auth'

export default defineEventHandler(async (event) => {
  try {
    const authHeader = getHeader(event, 'authorization')
    
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return {
        success: false,
        message: 'Token de autorización requerido'
      } as AuthResponse
    }

    const token = authHeader.substring(7)
    const currentUser = await getUserByToken(token)

    if (!currentUser) {
      return {
        success: false,
        message: 'Token inválido o expirado'
      } as AuthResponse
    }

    const body = await readBody<UpdateProfileRequest>(event)

    // Validaciones básicas
    if (!body.username && !body.email && !body.name && !body.pic_user) {
      return {
        success: false,
        message: 'Debe proporcionar al menos un campo para actualizar'
      } as AuthResponse
    }

    // Validar formato de email si se proporciona
    if (body.email) {
      const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
      if (!emailRegex.test(body.email)) {
        return {
          success: false,
          message: 'Formato de email inválido'
        } as AuthResponse
      }
    }

    // Verificar si el username o email ya existen (excluyendo el usuario actual)
    if (body.username || body.email) {
      const conditions = []
      const params = []

      if (body.username) {
        conditions.push('username = ?')
        params.push(body.username)
      }

      if (body.email) {
        conditions.push('email = ?')
        params.push(body.email)
      }

      params.push(currentUser.id)

      const existingUser = await executeQuerySingle(`
        SELECT id FROM users 
        WHERE (${conditions.join(' OR ')}) AND id != ?
      `, params)

      if (existingUser) {
        return {
          success: false,
          message: 'El usuario o email ya existe'
        } as AuthResponse
      }
    }

    // Construir query de actualización dinámicamente
    const updateFields = []
    const updateParams = []

    if (body.username) {
      updateFields.push('username = ?')
      updateParams.push(body.username)
    }

    if (body.email) {
      updateFields.push('email = ?')
      updateParams.push(body.email)
    }

    if (body.name) {
      updateFields.push('name = ?')
      updateParams.push(body.name)
    }

    if (body.pic_user !== undefined) {
      updateFields.push('pic_user = ?')
      updateParams.push(body.pic_user)
    }

    updateFields.push('updated_at = CURRENT_TIMESTAMP')
    updateParams.push(currentUser.id)

    // Actualizar usuario
    await executeQuery(`
      UPDATE users SET ${updateFields.join(', ')} WHERE id = ?
    `, updateParams)

    // Obtener usuario actualizado con rol
    const updatedUser = await executeQuerySingle<any>(`
      SELECT u.id, u.username, u.email, u.name, u.pic_user, u.active, 
             u.email_verified, u.role_id, u.created_at, u.updated_at,
             r.name as role_name, r.permissions as role_permissions
      FROM users u
      JOIN roles r ON u.role_id = r.id
      WHERE u.id = ?
    `, [currentUser.id])

    // Parsear permisos JSON
    let permissions = {}
    try {
      permissions = typeof updatedUser.role_permissions === 'string' 
        ? JSON.parse(updatedUser.role_permissions) 
        : updatedUser.role_permissions || {}
    } catch (error) {
      permissions = {}
    }

    const userResponse = {
      ...updatedUser,
      role: {
        id: updatedUser.role_id,
        name: updatedUser.role_name,
        permissions,
        created_at: updatedUser.created_at
      }
    }

    return {
      success: true,
      message: 'Perfil actualizado exitosamente',
      user: userResponse
    } as AuthResponse

  } catch (error) {
    console.error('Error actualizando perfil:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as AuthResponse
  }
})