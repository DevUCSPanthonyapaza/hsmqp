import { executeQuery } from './database'
import { v4 as uuidv4 } from 'uuid'

// Tipos de eventos de auditoría
export enum AuditEventType {
  LOGIN = 'LOGIN',
  LOGOUT = 'LOGOUT',
  LOGIN_FAILED = 'LOGIN_FAILED',
  REGISTER = 'REGISTER',
  PASSWORD_CHANGE = 'PASSWORD_CHANGE',
  PROFILE_UPDATE = 'PROFILE_UPDATE',
  USER_CREATE = 'USER_CREATE',
  USER_UPDATE = 'USER_UPDATE',
  USER_DELETE = 'USER_DELETE',
  COLEGIADO_CREATE = 'COLEGIADO_CREATE',
  COLEGIADO_UPDATE = 'COLEGIADO_UPDATE',
  COLEGIADO_DELETE = 'COLEGIADO_DELETE',
  VENTA_CREATE = 'VENTA_CREATE',
  VENTA_UPDATE = 'VENTA_UPDATE',
  VENTA_DELETE = 'VENTA_DELETE',
  CLIENTE_CREATE = 'CLIENTE_CREATE',
  CLIENTE_UPDATE = 'CLIENTE_UPDATE',
  CLIENTE_DELETE = 'CLIENTE_DELETE',
  PERMISSION_DENIED = 'PERMISSION_DENIED',
  SUSPICIOUS_ACTIVITY = 'SUSPICIOUS_ACTIVITY',
  DATA_EXPORT = 'DATA_EXPORT',
  BACKUP_CREATE = 'BACKUP_CREATE',
  SYSTEM_CONFIG_CHANGE = 'SYSTEM_CONFIG_CHANGE'
}

// Niveles de severidad
export enum AuditSeverity {
  LOW = 'LOW',
  MEDIUM = 'MEDIUM',
  HIGH = 'HIGH',
  CRITICAL = 'CRITICAL'
}

// Interfaz para eventos de auditoría
export interface AuditEvent {
  id?: string
  event_type: AuditEventType
  user_id?: string
  user_email?: string
  ip_address?: string
  user_agent?: string
  resource_type?: string
  resource_id?: string
  action: string
  details?: Record<string, any>
  severity: AuditSeverity
  success: boolean
  error_message?: string
  timestamp?: Date
}

// Función para crear la tabla de auditoría si no existe
export async function createAuditTable() {
  try {
    await executeQuery(`
      CREATE TABLE IF NOT EXISTS audit_logs (
        id VARCHAR(36) PRIMARY KEY,
        event_type VARCHAR(50) NOT NULL,
        user_id VARCHAR(36),
        user_email VARCHAR(255),
        ip_address VARCHAR(45),
        user_agent TEXT,
        resource_type VARCHAR(50),
        resource_id VARCHAR(36),
        action VARCHAR(100) NOT NULL,
        details JSON,
        severity ENUM('LOW', 'MEDIUM', 'HIGH', 'CRITICAL') DEFAULT 'LOW',
        success BOOLEAN NOT NULL,
        error_message TEXT,
        timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        INDEX idx_event_type (event_type),
        INDEX idx_user_id (user_id),
        INDEX idx_timestamp (timestamp),
        INDEX idx_severity (severity),
        INDEX idx_success (success)
      ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
    `)
  } catch (error) {
    console.error('Error creando tabla de auditoría:', error)
  }
}

// Función principal para registrar eventos de auditoría
export async function logAuditEvent(event: AuditEvent): Promise<void> {
  try {
    const auditId = event.id || uuidv4()
    
    await executeQuery(`
      INSERT INTO audit_logs (
        id, event_type, user_id, user_email, ip_address, user_agent,
        resource_type, resource_id, action, details, severity, success, error_message
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `, [
      auditId,
      event.event_type,
      event.user_id || null,
      event.user_email || null,
      event.ip_address || null,
      event.user_agent || null,
      event.resource_type || null,
      event.resource_id || null,
      event.action,
      event.details ? JSON.stringify(event.details) : null,
      event.severity,
      event.success,
      event.error_message || null
    ])

    // Log crítico también en consola
    if (event.severity === AuditSeverity.CRITICAL || event.severity === AuditSeverity.HIGH) {
      console.warn(`[AUDIT ${event.severity}] ${event.event_type}: ${event.action}`, {
        user: event.user_email || event.user_id,
        ip: event.ip_address,
        success: event.success,
        error: event.error_message
      })
    }
  } catch (error) {
    console.error('Error registrando evento de auditoría:', error)
    // En caso de error, al menos logear en consola
    console.warn(`[AUDIT FALLBACK] ${event.event_type}: ${event.action}`, event)
  }
}

// Funciones helper para eventos comunes
export async function logLoginAttempt(
  email: string, 
  success: boolean, 
  ipAddress?: string, 
  userAgent?: string, 
  userId?: string,
  errorMessage?: string
) {
  await logAuditEvent({
    event_type: success ? AuditEventType.LOGIN : AuditEventType.LOGIN_FAILED,
    user_id: userId,
    user_email: email,
    ip_address: ipAddress,
    user_agent: userAgent,
    action: success ? 'Usuario inició sesión exitosamente' : 'Intento de login fallido',
    severity: success ? AuditSeverity.LOW : AuditSeverity.MEDIUM,
    success,
    error_message: errorMessage
  })
}

export async function logUserRegistration(
  email: string,
  userId: string,
  ipAddress?: string,
  userAgent?: string,
  success: boolean = true,
  errorMessage?: string
) {
  await logAuditEvent({
    event_type: AuditEventType.REGISTER,
    user_id: userId,
    user_email: email,
    ip_address: ipAddress,
    user_agent: userAgent,
    action: 'Usuario registrado',
    severity: AuditSeverity.LOW,
    success,
    error_message: errorMessage
  })
}

export async function logPasswordChange(
  userId: string,
  email: string,
  ipAddress?: string,
  userAgent?: string,
  success: boolean = true,
  errorMessage?: string
) {
  await logAuditEvent({
    event_type: AuditEventType.PASSWORD_CHANGE,
    user_id: userId,
    user_email: email,
    ip_address: ipAddress,
    user_agent: userAgent,
    action: 'Contraseña cambiada',
    severity: AuditSeverity.MEDIUM,
    success,
    error_message: errorMessage
  })
}

export async function logResourceAccess(
  eventType: AuditEventType,
  action: string,
  resourceType: string,
  resourceId: string,
  userId?: string,
  email?: string,
  ipAddress?: string,
  userAgent?: string,
  details?: Record<string, any>,
  success: boolean = true,
  errorMessage?: string
) {
  await logAuditEvent({
    event_type: eventType,
    user_id: userId,
    user_email: email,
    ip_address: ipAddress,
    user_agent: userAgent,
    resource_type: resourceType,
    resource_id: resourceId,
    action,
    details,
    severity: AuditSeverity.LOW,
    success,
    error_message: errorMessage
  })
}

export async function logPermissionDenied(
  userId: string,
  email: string,
  action: string,
  resourceType?: string,
  resourceId?: string,
  ipAddress?: string,
  userAgent?: string
) {
  await logAuditEvent({
    event_type: AuditEventType.PERMISSION_DENIED,
    user_id: userId,
    user_email: email,
    ip_address: ipAddress,
    user_agent: userAgent,
    resource_type: resourceType,
    resource_id: resourceId,
    action: `Acceso denegado: ${action}`,
    severity: AuditSeverity.HIGH,
    success: false
  })
}

export async function logSuspiciousActivity(
  description: string,
  ipAddress?: string,
  userAgent?: string,
  userId?: string,
  email?: string,
  details?: Record<string, any>
) {
  await logAuditEvent({
    event_type: AuditEventType.SUSPICIOUS_ACTIVITY,
    user_id: userId,
    user_email: email,
    ip_address: ipAddress,
    user_agent: userAgent,
    action: `Actividad sospechosa: ${description}`,
    details,
    severity: AuditSeverity.HIGH,
    success: false
  })
}

// Función para obtener logs de auditoría con filtros
export async function getAuditLogs(filters: {
  startDate?: string
  endDate?: string
  eventType?: AuditEventType
  userId?: string
  severity?: AuditSeverity
  success?: boolean
  limit?: number
  offset?: number
}) {
  let query = 'SELECT * FROM audit_logs WHERE 1=1'
  const params: any[] = []

  if (filters.startDate) {
    query += ' AND timestamp >= ?'
    params.push(filters.startDate)
  }

  if (filters.endDate) {
    query += ' AND timestamp <= ?'
    params.push(filters.endDate)
  }

  if (filters.eventType) {
    query += ' AND event_type = ?'
    params.push(filters.eventType)
  }

  if (filters.userId) {
    query += ' AND user_id = ?'
    params.push(filters.userId)
  }

  if (filters.severity) {
    query += ' AND severity = ?'
    params.push(filters.severity)
  }

  if (filters.success !== undefined) {
    query += ' AND success = ?'
    params.push(filters.success)
  }

  query += ' ORDER BY timestamp DESC'

  if (filters.limit) {
    query += ' LIMIT ?'
    params.push(filters.limit)
    
    if (filters.offset) {
      query += ' OFFSET ?'
      params.push(filters.offset)
    }
  }

  return await executeQuery(query, params)
}

// Inicializar la tabla de auditoría al importar el módulo
createAuditTable().catch(console.error)