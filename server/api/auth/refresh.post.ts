import { executeQuery } from '../../utils/database'
import { generateToken } from '../../utils/auth'
import type { AuthResponse } from '~/shared/types/auth'

export default defineEventHandler(async (event) => {
  try {
    const authHeader = getHeader(event, 'authorization')
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return {
        success: false,
        message: 'Token de autorización requerido'
      } as AuthResponse
    }

    const oldToken = authHeader.substring(7)

    // Verificar token antiguo
    const userResult = await executeQuery<any[]>(`
      SELECT u.id, u.username, u.email, u.name, r.name as role_name
      FROM users u
      JOIN roles r ON u.role_id = r.id
      JOIN user_sessions us ON u.id = us.user_id 
      WHERE us.token_hash = SHA2(?, 256)
        AND u.active = 1
    `, [oldToken])

    if (!userResult || userResult.length === 0) {
      return {
        success: false,
        message: 'Token inválido'
      } as AuthResponse
    }

    const user = userResult[0]

    // Generar nuevo token
    const newToken = await generateToken({
      id: user.id,
      username: user.username,
      email: user.email,
      name: user.name,
      role: user.role_name
    })

    // Registrar nuevo token en sesiones
    await executeQuery(
      `INSERT INTO user_sessions (user_id, token_hash, expires_at, created_at) 
       VALUES (?, SHA2(?, 256), DATE_ADD(NOW(), INTERVAL 24 HOUR), NOW()) 
       ON DUPLICATE KEY UPDATE 
         token_hash = SHA2(?, 256), 
         expires_at = DATE_ADD(NOW(), INTERVAL 24 HOUR),
         updated_at = NOW()`,
      [user.id, newToken, newToken]
    )

    // Eliminar sesiones expiradas
    await executeQuery('DELETE FROM user_sessions WHERE expires_at < NOW()')

    return {
      success: true,
      message: 'Token refrescado exitosamente',
      token: newToken,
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
    console.error('Error refrescando token:', error)
    return {
      success: false,
      message: `Error refrescando token: ${error.message}`
    } as AuthResponse
  }
})