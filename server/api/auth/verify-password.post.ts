import { executeQuery } from '../../utils/database'
import { verifyPassword } from '../../utils/auth'
import type { AuthResponse } from '~/shared/types/auth'

export default defineEventHandler(async (event) => {
  try {
    // Verificar autenticación
    const authHeader = getHeader(event, 'authorization')
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return {
        success: false,
        message: 'Token de autorización requerido'
      } as AuthResponse
    }

    const token = authHeader.substring(7)
    
    // Obtener usuario del token
    const user = await executeQuery<Array<{ id: string, username: string, email: string }>>(
      `SELECT u.id, u.username, u.email, u.password 
       FROM users u 
       JOIN user_sessions us ON u.id = us.user_id 
       WHERE us.token_hash = SHA2(?, 256) AND us.expires_at > NOW()`,
      [token]
    )

    if (!user || user.length === 0) {
      return {
        success: false,
        message: 'Token inválido o expirado'
      } as AuthResponse
    }

    const currentUser = user[0]

    // Leer contraseña del body
    const body = await readBody(event)
    const { password } = body

    if (!password) {
      return {
        success: false,
        message: 'Contraseña requerida'
      } as AuthResponse
    }

    // Obtener hash de contraseña del usuario
    const [userData]: any = await executeQuery(
      'SELECT password FROM users WHERE id = ?',
      [currentUser.id]
    )

    if (!userData) {
      return {
        success: false,
        message: 'Usuario no encontrado'
      } as AuthResponse
    }

    // Verificar contraseña usando tu función existente
    const isPasswordValid = await verifyPassword(password, userData.password)

    return {
      success: isPasswordValid,
      message: isPasswordValid ? 'Contraseña válida' : 'Contraseña incorrecta'
    } as AuthResponse

  } catch (error: any) {
    console.error('Error verificando contraseña:', error)
    return {
      success: false,
      message: `Error verificando contraseña: ${error.message}`
    } as AuthResponse
  }
})