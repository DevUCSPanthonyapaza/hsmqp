import { executeQuerySingle } from '../../utils/database'
import { applySanitization } from '../../utils/dataSanitization'
import { logResourceAccess, AuditEventType } from '../../utils/auditLogger'
import { getClientIPAddress } from '../../utils/auth'

interface ValidationRequest {
  field: 'email' | 'dni' | 'codigo'
  value: string
  excludeId?: string // Para excluir un ID específico en actualizaciones
}

interface ValidationResponse {
  success: boolean
  available: boolean
  message: string
  field: string
}

export default defineEventHandler(async (event): Promise<ValidationResponse> => {
  try {
    const body = await readBody(event) as ValidationRequest
    const ipAddress = getClientIPAddress(event)
    const userAgent = getHeader(event, 'user-agent') || 'Unknown'

    // Validar que se proporcionen los campos requeridos
    if (!body.field || !body.value) {
      return {
        success: false,
        available: false,
        message: 'Campo y valor son requeridos',
        field: body.field || 'unknown'
      }
    }

    // Sanitizar el valor
    const sanitizedValue = applySanitization(
      { [body.field]: body.value },
      { [body.field]: body.field === 'email' ? 'email' : 'plainText' }
    )[body.field]

    let query = ''
    let params: any[] = [sanitizedValue]
    let available = true
    let message = ''

    // Construir consulta según el campo
    switch (body.field) {
      case 'email':
        query = 'SELECT id FROM colegiado_auth WHERE email = ?'
        if (body.excludeId) {
          query += ' AND id != ?'
          params.push(body.excludeId)
        }
        break

      case 'dni':
        query = 'SELECT colegiado_id FROM colegiado_data WHERE dni = ?'
        if (body.excludeId) {
          query += ' AND colegiado_id != ?'
          params.push(body.excludeId)
        }
        break

      case 'codigo':
        query = 'SELECT colegiado_id FROM colegiado_data WHERE codigo = ?'
        if (body.excludeId) {
          query += ' AND colegiado_id != ?'
          params.push(body.excludeId)
        }
        break

      default:
        return {
          success: false,
          available: false,
          message: 'Campo no válido para validación',
          field: body.field
        }
    }

    // Ejecutar consulta
    const existingRecord = await executeQuerySingle(query, params)

    if (existingRecord) {
      available = false
      switch (body.field) {
        case 'email':
          message = 'Este email ya está registrado'
          break
        case 'dni':
          message = 'Este DNI ya está registrado'
          break
        case 'codigo':
          message = 'Este código ya está registrado'
          break
      }
    } else {
      available = true
      switch (body.field) {
        case 'email':
          message = 'Email disponible'
          break
        case 'dni':
          message = 'DNI disponible'
          break
        case 'codigo':
          message = 'Código disponible'
          break
      }
    }

    // Log de auditoría
    await logResourceAccess(
      AuditEventType.COLEGIADO_CREATE,
      'validate',
      'colegiados',
      'validation',
      undefined,
      sanitizedValue,
      ipAddress,
      userAgent,
      { field: body.field, available, value: sanitizedValue },
      true,
      `Validation check for ${body.field}`
    )

    return {
      success: true,
      available,
      message,
      field: body.field
    }

  } catch (error: any) {
    console.error('Error en validación:', error)
    
    return {
      success: false,
      available: false,
      message: 'Error interno del servidor',
      field: 'unknown'
    }
  }
})