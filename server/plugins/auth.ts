// server/plugins/auth.ts
export default defineEventHandler(async (event) => {
  // Solo aplicar a rutas API que necesiten autenticación
  if (!event.path?.startsWith('/api/') || event.path?.startsWith('/api/auth/')) {
    return
  }

  try {
    const authHeader = getHeader(event, 'Authorization')
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      throw createError({
        statusCode: 401,
        statusMessage: 'Token de autenticación requerido'
      })
    }

    const token = authHeader.slice(7)
    const decoded = verifyToken(token)
    
    if (!decoded) {
      throw createError({
        statusCode: 401,
        statusMessage: 'Token inválido o expirado'
      })
    }

    event.context.user = decoded

  } catch (error: any) {
    if (error.statusCode) {
      throw error
    }
    throw createError({
      statusCode: 401,
      statusMessage: 'No autorizado'
    })
  }
})

function verifyToken(token: string): any {
  try {
    // Tu lógica de verificación JWT
    return { id: 1, email: 'user@example.com' }
  } catch (error) {
    return null
  }
}