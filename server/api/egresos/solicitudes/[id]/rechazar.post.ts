import { executeQuery, getConnection } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  let connection
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    if (!id) {
      return {
        success: false,
        message: 'ID de solicitud requerido'
      }
    }

    if (!body.rechazado_por || !body.motivo_rechazo) {
      return {
        success: false,
        message: 'Usuario y motivo de rechazo son requeridos'
      }
    }

    // Obtener conexión directa para transacciones
    connection = await getConnection()
    await connection.beginTransaction()

    try {
      // Verificar que la solicitud existe usando connection
      const [solicitud] = await connection.execute(
        'SELECT id, estado, codigo FROM egreso_solicitudes WHERE id = ?',
        [id]
      )

      if (!solicitud || solicitud.length === 0) {
        await connection.rollback()
        return {
          success: false,
          message: 'Solicitud no encontrada'
        }
      }

      if (solicitud[0].estado === 'aprobado' || solicitud[0].estado === 'pagado') {
        await connection.rollback()
        return {
          success: false,
          message: 'No se puede rechazar una solicitud ya aprobada o pagada'
        }
      }

      // Obtener información del usuario que rechaza
      const [usuarioRechazador] = await connection.execute(
        'SELECT name FROM users WHERE id = ?',
        [body.rechazado_por]
      )

      // Actualizar solicitud usando connection.execute
      await connection.execute(`
        UPDATE egreso_solicitudes 
        SET 
          estado = 'rechazado',
          rechazado_por = ?,
          fecha_rechazo = NOW(),
          motivo_rechazo = ?,
          updated_at = CURRENT_TIMESTAMP
        WHERE id = ?
      `, [body.rechazado_por, body.motivo_rechazo, id])

      // Registrar en log de actividades - ESTRUCTURA CORREGIDA
      await connection.execute(`
        INSERT INTO actividades_log (
          id, usuario_id, usuario_nombre, tabla, accion, 
          entidad_tipo, entidad_id, entidad_nombre, descripcion,
          ip_address, user_agent
        ) VALUES (UUID(), ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        body.rechazado_por,                                    // usuario_id
        usuarioRechazador?.[0]?.name || 'Sistema',             // usuario_nombre
        'egreso_solicitudes',                                  // tabla
        'rechazo',                                             // accion
        'solicitud_egreso',                                    // entidad_tipo
        id,                                                    // entidad_id
        `Solicitud ${solicitud[0].codigo}`,                    // entidad_nombre
        `Solicitud rechazada. Motivo: ${body.motivo_rechazo}`, // descripcion
        event.node.req.socket.remoteAddress || '127.0.0.1',    // ip_address
        event.node.req.headers['user-agent'] || ''             // user_agent
      ])

      // Crear notificación para el solicitante
      const [solicitudData] = await connection.execute(
        'SELECT solicitante_id, codigo FROM egreso_solicitudes WHERE id = ?',
        [id]
      )

      if (solicitudData.length > 0) {
        await connection.execute(`
          INSERT INTO notificaciones (
            id, destinatario_id, titulo, mensaje, tipo, url_accion
          ) VALUES (UUID(), ?, ?, ?, 'error', ?)
        `, [
          solicitudData[0].solicitante_id,
          'Solicitud Rechazada',
          `Tu solicitud ${solicitudData[0].codigo} ha sido rechazada: ${body.motivo_rechazo}`,
          `/finanzas/egresos/solicitudes/${id}`
        ])
      }

      await connection.commit()

      // Obtener solicitud actualizada usando executeQuery normal (fuera de la transacción)
      const solicitudActualizada = await executeQuery(
        'SELECT * FROM egreso_solicitudes WHERE id = ?',
        [id]
      )

      return {
        success: true,
        message: 'Solicitud rechazada exitosamente',
        data: solicitudActualizada[0]
      }

    } catch (error) {
      if (connection) await connection.rollback()
      throw error
    }

  } catch (error: any) {
    console.error('Error al rechazar solicitud:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  } finally {
    // Liberar conexión
    if (connection) {
      connection.release()
    }
  }
})