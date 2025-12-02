import { executeQuery, getConnection } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)
    const { motivo = 'Eliminación por usuario' } = body

    if (!id) {
      return {
        success: false,
        message: 'ID del ingreso es requerido'
      }
    }

    // Verificar si el ingreso existe
    const ingresoExistente = await executeQuery(
      'SELECT id, serie, numero, estado FROM ingreso WHERE id = ?',
      [id]
    ) as any[]

    if (ingresoExistente.length === 0) {
      return {
        success: false,
        message: 'Ingreso no encontrado'
      }
    }

    const ingreso = ingresoExistente[0]

    // Si ya está anulado, no hacer nada
    if (ingreso.estado === 'ANULADO') {
      return {
        success: true,
        message: 'El ingreso ya estaba anulado',
        data: { id }
      }
    }

    // Obtener información del usuario (debes adaptar esto según tu sistema de autenticación)
    const user = event.context.user || {
      id: 'system',
      nombre: 'Sistema',
      email: 'system@localhost'
    }

    // Obtener conexión para transacción
    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // 1. Anular el ingreso (eliminación pasiva)
      await connection.execute(
        `UPDATE ingreso 
         SET estado = 'ANULADO', 
             anulado_motivo = ?,
             anulado_fecha = NOW(),
             anulado_por = ?
         WHERE id = ?`,
        [motivo, user.id, id]
      )

      // 2. Registrar en actividades_log
      await connection.execute(
        `INSERT INTO actividades_log 
         (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, entidad_nombre, descripcion, datos_previos, ip_address, user_agent)
         VALUES (?, ?, ?, 'ingreso', 'DELETE', 'ingreso', ?, ?, ?, ?, ?, ?)`,
        [
          uuidv4(),
          user.id,
          user.nombre,
          id,
          `Ingreso ${ingreso.serie}-${ingreso.numero}`,
          `Ingreso anulado: ${motivo}`,
          JSON.stringify(ingreso),
          getHeader(event, 'x-forwarded-for') || getHeader(event, 'x-real-ip') || 'unknown',
          getHeader(event, 'user-agent') || 'unknown'
        ]
      )

      // 3. Registrar en audit_logs
      await connection.execute(
        `INSERT INTO audit_logs 
         (id, event_type, user_id, user_email, ip_address, user_agent, resource_type, resource_id, action, details, severity, success)
         VALUES (?, ?, ?, ?, ?, ?, 'ingreso', ?, 'DELETE', ?, 'MEDIUM', 1)`,
        [
          uuidv4(),
          'INGRESO_DELETED',
          user.id,
          user.email,
          getHeader(event, 'x-forwarded-for') || getHeader(event, 'x-real-ip') || 'unknown',
          getHeader(event, 'user-agent') || 'unknown',
          id,
          JSON.stringify({
            motivo,
            serie: ingreso.serie,
            numero: ingreso.numero,
            estado_anterior: ingreso.estado,
            usuario: user.nombre,
            timestamp: new Date().toISOString()
          })
        ]
      )

      await connection.commit()

      return {
        success: true,
        message: 'Ingreso anulado correctamente',
        data: { 
          id,
          serie: ingreso.serie,
          numero: ingreso.numero
        }
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (err: any) {
    console.error('Error en DELETE /api/ingresos/[id]:', err)
    
    return {
      success: false,
      message: err.message || 'Error al anular el ingreso',
      error: process.env.NODE_ENV === 'development' ? err.stack : undefined
    }
  }
})