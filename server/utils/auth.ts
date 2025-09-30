import bcrypt from 'bcryptjs'
import jwt from 'jsonwebtoken'
import type { SignOptions } from "jsonwebtoken";
import { v4 as uuidv4 } from 'uuid'
import { getHeader } from "h3";
import { useRuntimeConfig } from "#imports";
import type { User, JWTPayload, UserSession } from '~/shared/types/auth'
import { executeQuery, executeQuerySingle } from './database'

//const JWT_SECRET = process.env.JWT_SECRET!
const SALT_ROUNDS = 12

export async function hashPassword(password: string): Promise<string> {
  return await bcrypt.hash(password, SALT_ROUNDS)
}

export async function verifyPassword(password: string, hash: string): Promise<boolean> {
  return await bcrypt.compare(password, hash)
}

export function generateToken(payload: JWTPayload, rememberMe: boolean = false): string {
  const config = useRuntimeConfig()
  const secret = config.jwtSecret
  const expiresIn = rememberMe
    ? (config.jwtRememberExpiresIn || '30d')
    : (config.jwtExpiresIn || '24h')

  const options: SignOptions = { expiresIn: expiresIn as string }

  return jwt.sign(payload, secret, options)
}

export function verifyToken(token: string): JWTPayload | null {
  const config = useRuntimeConfig()
  try {
    return jwt.verify(token, config.jwtSecret) as JWTPayload
  } catch {
    return null
  }
}

export async function createUserSession(
  userId: string,
  tokenHash: string,
  rememberMe: boolean,
  ipAddress?: string,
  userAgent?: string,
  providedSessionId?: string
): Promise<string> {
  const sessionId = providedSessionId || uuidv4()
  const config = useRuntimeConfig()
  
  // Calcular expiración usando la misma lógica que el JWT
  const expiresIn = rememberMe 
    ? (config.jwtRememberExpiresIn || '30d')
    : (config.jwtExpiresIn || '24h')
  
  // Convertir a milisegundos y crear fecha
  const now = Date.now()
  let expirationMs: number
  
  if (expiresIn.endsWith('d')) {
    const days = parseInt(expiresIn.slice(0, -1))
    expirationMs = now + (days * 24 * 60 * 60 * 1000)
  } else if (expiresIn.endsWith('h')) {
    const hours = parseInt(expiresIn.slice(0, -1))
    expirationMs = now + (hours * 60 * 60 * 1000)
  } else {
    // Fallback: 24 horas
    expirationMs = now + (24 * 60 * 60 * 1000)
  }
  
  const expiresAt = new Date(expirationMs)

  await executeQuery(`
    INSERT INTO user_sessions (id, user_id, token_hash, expires_at, remember_me, ip_address, user_agent) 
    VALUES (?, ?, ?, ?, ?, ?, ?)
  `, [sessionId, userId, tokenHash, expiresAt, rememberMe ? 1 : 0, ipAddress, userAgent])

  return sessionId
}

export async function getUserByToken(token: string): Promise<User | null> {
  const payload = verifyToken(token)
  if (!payload) return null

  // Verificar que la sesión existe
  const session = await executeQuerySingle<UserSession>(`
    SELECT * FROM user_sessions 
    WHERE id = ?
  `, [payload.sessionId])

  if (!session) return null

  // Verificar expiración en JavaScript (más confiable que depender de NOW() del servidor DB)
  const now = new Date()
  const expiresAt = new Date(session.expires_at)
  
  if (expiresAt <= now) {
    // Sesión expirada, eliminarla
    await executeQuery(`DELETE FROM user_sessions WHERE id = ?`, [payload.sessionId])
    return null
  }

  // Obtener usuario con rol
  const user = await executeQuerySingle<User & { role_name: string, role_permissions: string }>(`
    SELECT u.*, r.name as role_name, r.permissions as role_permissions
    FROM users u
    JOIN roles r ON u.role_id = r.id
    WHERE u.id = ? AND u.active = 1
  `, [payload.userId])

  if (!user) return null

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

  return {
    ...user,
    role: {
      id: user.role_id,
      name: user.role_name,
      permissions,
      created_at: new Date()
    }
  }
}

export async function invalidateSession(sessionId: string): Promise<void> {
  await executeQuery(`
    DELETE FROM user_sessions WHERE id = ?
  `, [sessionId])
}

export async function cleanExpiredSessions(): Promise<void> {
  // Usar timestamp UTC para evitar problemas de zona horaria
  const now = new Date().toISOString().slice(0, 19).replace('T', ' ')
  await executeQuery(`
    DELETE FROM user_sessions WHERE expires_at < ?
  `, [now])
}

export function hashToken(token: string): string {
  return bcrypt.hashSync(token, 10)
}

export function getClientIPAddress(event: any): string {
  // Intentar obtener la IP real del cliente
  const forwarded = getHeader(event, 'x-forwarded-for')
  const realIP = getHeader(event, 'x-real-ip')
  const remoteAddress = event.node?.req?.socket?.remoteAddress
  const connection = event.node?.req?.connection?.remoteAddress

  // x-forwarded-for puede contener múltiples IPs, tomar la primera
  if (forwarded) {
    const ips = forwarded.split(',')
    return ips[0].trim()
  }

  return realIP || remoteAddress || connection || 'unknown'
}