import { v4 as uuidv4 } from 'uuid'
import type { LoginRequest, AuthResponse, JWTPayload } from '~/shared/types/auth'
import { executeQuerySingle } from '../../utils/database'
import { verifyPassword, generateToken, createUserSession, hashToken, cleanExpiredSessions, getClientIPAddress } from '../../utils/auth'
import { authSchemas, validateData } from '../../utils/validation'
import { logLoginAttempt } from '../../utils/auditLogger'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody<LoginRequest>(event)
    const ipAddress = getClientIPAddress(event)
    const userAgent = getHeader(event, 'user-agent')

    // Validación con Zod
    const validation = validateData(authSchemas.login, body)
    if (!validation.success) {
      await logLoginAttempt(
        body.username || 'unknown',
        false,
        ipAddress,
        userAgent,
        undefined,
        `Datos de entrada inválidos: ${validation.errors.join(', ')}`
      )
      
      return {
        success: false,
        message: 'Datos de entrada inválidos',
        errors: validation.errors
      } as AuthResponse
    }

    const validatedData = validation.data

    // Limpiar sesiones expiradas
    await cleanExpiredSessions()

    // Buscar usuario con rol
    const user = await executeQuerySingle<any>(`
      SELECT u.id, u.username, u.email, u.password, u.name, u.pic_user, 
             u.active, u.email_verified, u.role_id, u.created_at, u.updated_at,
             r.name as role_name, r.permissions as role_permissions
      FROM users u
      JOIN roles r ON u.role_id = r.id
      WHERE (u.username = ? OR u.email = ?) AND u.active = 1
    `, [validatedData.username, validatedData.username])

    if (!user) {
      await logLoginAttempt(
        validatedData.username,
        false,
        ipAddress,
        userAgent,
        undefined,
        'Usuario no encontrado'
      )
      
      return {
        success: false,
        message: 'Credenciales inválidas'
      } as AuthResponse
    }

    // Verificar contraseña
    const isValidPassword = await verifyPassword(validatedData.password, user.password)
    if (!isValidPassword) {
      await logLoginAttempt(
        validatedData.username,
        false,
        ipAddress,
        userAgent,
        user.id,
        'Contraseña incorrecta'
      )
      
      return {
        success: false,
        message: 'Credenciales inválidas'
      } as AuthResponse
    }

    // Obtener información de la solicitud ya declarada arriba

    // Parsear permisos JSON
    let permissions = {}
    try {
      permissions = typeof user.role_permissions === 'string' 
        ? JSON.parse(user.role_permissions) 
        : user.role_permissions || {}
    } catch (error) {
      console.error('Error parsing permissions:', error)
      permissions = {}
    }
    // Crear sessionId primero
    const sessionId = uuidv4()

    // Crear payload JWT
    const payload: JWTPayload = {
      userId: user.id,
      username: user.username,
      email: user.email,
      roleId: user.role_id,
      permissions,
      sessionId
    }

    // Generar token
    const token = generateToken(payload, body.rememberMe || false)
    const tokenHash = hashToken(token)

    // Crear sesión con el hash correcto desde el inicio
    await createUserSession(
      user.id,
      tokenHash,
      body.rememberMe || false,
      ipAddress,
      userAgent,
      sessionId // Pasar el sessionId que ya generamos
    )

    // Preparar respuesta del usuario (sin contraseña)
    const userResponse = {
      id: user.id,
      username: user.username,
      email: user.email,
      name: user.name,
      pic_user: user.pic_user,
      active: user.active,
      email_verified: user.email_verified,
      role_id: user.role_id,
      created_at: user.created_at,
      updated_at: user.updated_at,
      role: {
        id: user.role_id,
        name: user.role_name,
        permissions,
        created_at: user.created_at
      }
    }

    // Log del login exitoso
    await logLoginAttempt(
      validatedData.username,
      true,
      ipAddress,
      userAgent,
      user.id,
      'Login exitoso'
    )

    return {
      success: true,
      message: 'Login exitoso',
      token,
      user: userResponse
    } as AuthResponse

  } catch (error) {
    console.error('Error en login:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as AuthResponse
  }
})