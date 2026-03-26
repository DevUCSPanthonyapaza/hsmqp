import type { AuthResponse } from '~/shared/types/auth'
import { verifyToken, invalidateSession } from '../../utils/auth'

export default defineEventHandler(async (event) => {
  try {
    const authHeader = getHeader(event, 'authorization')
    
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      console.log('Token de autorización requerido')
      return {
        success: false,
        message: 'Token de autorización requerido'
      } as AuthResponse
    }

    const token = authHeader.substring(7) // Remover 'Bearer '
    const payload = verifyToken(token)

    if (!payload) {
      console.log('Token inválido')
      return {
        success: false,
        message: 'Token inválido'
      } as AuthResponse
    }

    // Invalidar sesión
    await invalidateSession(payload.sessionId)
    console.log('Sesión invalidada:', payload.sessionId)

    return {
      success: true,
      message: 'Logout exitoso'
    } as AuthResponse

  } catch (error) {
    console.error('Error en logout:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as AuthResponse
  }
})