import { executeQuery } from '../../utils/database'
import type { AuthResponse } from '~/shared/types/auth'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const { token } = body
    console.log('🔍 Verificando token:', token)
    if (!token) {
      return {
        success: false,
        message: 'Token requerido'
      } as AuthResponse
    }

    // Verificar token en la base de datos
    const userResult = await executeQuery<any[]>(`
      SELECT u.id, u.username, u.email, u.name, r.name as role_name
      FROM users u
      JOIN roles r ON u.role_id = r.id
      JOIN user_sessions us ON u.id = us.user_id 
      WHERE us.token_hash = SHA2(?, 256) 
        AND us.expires_at > NOW()
        AND u.active = 1
    `, [token])

    if (!userResult || userResult.length === 0) {
      return {
        success: false,
        message: 'Token inválido o expirado'
      } as AuthResponse
    }

    const user = userResult[0]

    return {
      success: true,
      message: 'Token válido',
      user: {
        id: user.id,
        username: user.username,
        email: user.email,
        name: user.name,
        role: {
          name: user.role_name
        }
      }
    } as AuthResponse

  } catch (error: any) {
    console.error('Error verificando token:', error)
    return {
      success: false,
      message: `Error verificando token: ${error.message}`
    } as AuthResponse
  }
})