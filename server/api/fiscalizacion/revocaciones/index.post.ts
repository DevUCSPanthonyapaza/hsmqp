import { executeQuery } from '../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const {
      sancion_id,
      hermano_id,
      motivo,
      argumentos,
      solicitante_nombre,
      solicitante_telefono,
      solicitante_email,
      evidencia_adjunta = false,
      evidencia_nombre = '',
      prioridad = 'media'
    } = body

    // Validaciones
    if (!sancion_id || !hermano_id || !motivo || !argumentos || !solicitante_nombre) {
      return {
        success: false,
        message: 'Faltan campos requeridos: sancion_id, hermano_id, motivo, argumentos, solicitante_nombre'
      }
    }

    // Verificar que la sanción existe y está vigente
    const sancionQuery = `
      SELECT id, estado 
      FROM fiscalizacion_sanciones 
      WHERE id = ? AND estado = 'vigente'
    `
    const sancionResult = await executeQuery(sancionQuery, [sancion_id])
    
    if (sancionResult.length === 0) {
      return {
        success: false,
        message: 'La sanción no existe o no está vigente'
      }
    }

    // Verificar que no hay revocación pendiente para esta sanción
    const revocacionPendienteQuery = `
      SELECT id 
      FROM fiscalizacion_revocaciones 
      WHERE sancion_id = ? AND estado = 'pendiente'
    `
    const revocacionPendiente = await executeQuery(revocacionPendienteQuery, [sancion_id])
    
    if (revocacionPendiente.length > 0) {
      return {
        success: false,
        message: 'Ya existe una solicitud de revocación pendiente para esta sanción'
      }
    }

    const revocacionId = uuidv4()
    const fechaSolicitud = new Date().toISOString().split('T')[0]

    // Insertar revocación
    const insertQuery = `
      INSERT INTO fiscalizacion_revocaciones (
        id, sancion_id, hermano_id, motivo, argumentos, fecha_solicitud,
        estado, prioridad, evidencia_adjunta, evidencia_nombre,
        solicitante_nombre, solicitante_telefono, solicitante_email,
        created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, 'pendiente', ?, ?, ?, ?, ?, ?, NOW(), NOW())
    `

    await executeQuery(insertQuery, [
      revocacionId, sancion_id, hermano_id, motivo, argumentos, fechaSolicitud,
      prioridad, evidencia_adjunta ? 1 : 0, evidencia_nombre,
      solicitante_nombre, solicitante_telefono || '', solicitante_email || ''
    ])

    // Registrar actividad
    await executeQuery(
      `INSERT INTO fiscalizacion_actividades 
       (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, entidad_nombre, descripcion, created_at)
       VALUES (?, ?, ?, 'fiscalizacion_revocaciones', 'CREATE', 'revocacion', ?, ?, 'Nueva solicitud de revocación creada', NOW())`,
      [uuidv4(), hermano_id, solicitante_nombre, revocacionId, `Revocación para sanción ${sancion_id}`]
    )

    return {
      success: true,
      data: { id: revocacionId },
      message: 'Solicitud de revocación creada exitosamente'
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al crear revocación: ${error.message}`
    }
  }
})