import { v4 as uuidv4 } from 'uuid'
import type { RegisterRequest, AuthResponse } from '~/shared/types/auth'
import { executeQuery, executeQuerySingle } from '../../utils/database'
import { hashPassword, getClientIPAddress } from '../../utils/auth'
import { authSchemas, validateData } from '../../utils/validation'
import { logUserRegistration } from '../../utils/auditLogger'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody<RegisterRequest>(event)
    const ipAddress = getClientIPAddress(event)
    const userAgent = getHeader(event, 'user-agent')
    
    // Validación con Zod
    const validation = validateData(authSchemas.register, body)
    if (!validation.success) {
      await logUserRegistration(
        body.email || 'unknown',
        'unknown',
        ipAddress,
        userAgent,
        false,
        `Datos de entrada inválidos: ${validation.errors.join(', ')}`
      )
      
      return {
        success: false,
        message: 'Datos de entrada inválidos',
        errors: validation.errors
      } as AuthResponse
    }

    const validatedData = validation.data

    // Verificar si el usuario ya existe
    const existingUser = await executeQuerySingle(`
      SELECT id FROM users WHERE username = ? OR email = ?
    `, [validatedData.username, validatedData.email])

    if (existingUser) {
      await logUserRegistration(
        validatedData.email,
        'unknown',
        ipAddress,
        userAgent,
        false,
        'Usuario o email ya existe'
      )
      
      return {
        success: false,
        message: 'El usuario o email ya existe'
      } as AuthResponse
    }

    // Obtener rol por defecto (user)
    const defaultRole = await executeQuerySingle<{ id: string }>(`
      SELECT id FROM roles WHERE name = 'user'
    `)

    if (!defaultRole) {
      await logUserRegistration(
        validatedData.email,
        'unknown',
        ipAddress,
        userAgent,
        false,
        'Error de configuración: rol por defecto no encontrado'
      )
      
      return {
        success: false,
        message: 'Error de configuración: rol por defecto no encontrado'
      } as AuthResponse
    }

    // Crear usuario
    const userId = uuidv4()
    const hashedPassword = await hashPassword(validatedData.password)
    const roleId = validatedData.role_id || defaultRole.id

    await executeQuery(`
      INSERT INTO users (id, username, email, password, name, role_id) 
      VALUES (?, ?, ?, ?, ?, ?)
    `, [userId, validatedData.username, validatedData.email, hashedPassword, validatedData.name, roleId])

    // Log del registro exitoso
    await logUserRegistration(
      validatedData.email,
      userId,
      ipAddress,
      userAgent,
      true,
      'Usuario registrado exitosamente'
    )

    // Obtener usuario creado con rol
    const newUser = await executeQuerySingle<any>(`
      SELECT u.id, u.username, u.email, u.name, u.pic_user, u.active, 
             u.email_verified, u.role_id, u.created_at, u.updated_at,
             r.name as role_name, r.permissions as role_permissions
      FROM users u
      JOIN roles r ON u.role_id = r.id
      WHERE u.id = ?
    `, [userId])

    // Los permisos ya vienen como objeto desde MySQL
    const permissions = newUser.role_permissions || {}

    const user = {
      ...newUser,
      role: {
        id: newUser.role_id,
        name: newUser.role_name,
        permissions,
        created_at: newUser.created_at
      }
    }

    return {
      success: true,
      message: 'Usuario registrado exitosamente',
      user
    } as AuthResponse

  } catch (error) {
    console.error('Error en registro:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as AuthResponse
  }
})