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

    if (!body.aprobado_por) {
      return {
        success: false,
        message: 'ID del usuario aprobador requerido'
      }
    }

    // Verificar que la solicitud existe y está pendiente
    const solicitud = await executeQuery(
      'SELECT id, estado, monto_total, codigo FROM egreso_solicitudes WHERE id = ?',
      [id]
    )
    if (solicitud.length === 0) {
      return {
        success: false,
        message: 'Solicitud no encontrada'
      }
    }

    if (solicitud[0].estado !== 'pendiente' && solicitud[0].estado !== 'en_revision') {
      return {
        success: false,
        message: 'Solo se pueden aprobar solicitudes en estado pendiente o en revisión'
      }
    }

    // Obtener información del usuario aprobador
    const [usuarioAprobador] = await executeQuery(
      'SELECT name FROM users WHERE id = ?',
      [body.aprobado_por]
    )

    // Obtener conexión directa para transacciones
    connection = await getConnection()
    await connection.beginTransaction()

    try {
      // Actualizar solicitud usando connection.execute
      await connection.execute(
        `UPDATE egreso_solicitudes 
         SET 
           estado = 'aprobado',
           aprobado_por = ?,
           fecha_aprobacion = NOW(),
           updated_at = CURRENT_TIMESTAMP
         WHERE id = ?`,
        [body.aprobado_por, id]
      )
        
      // Registrar en log de actividades - ESTRUCTURA CORREGIDA
      await connection.execute(
        `INSERT INTO actividades_log (
          id, usuario_id, usuario_nombre, tabla, accion, 
          entidad_tipo, entidad_id, entidad_nombre, descripcion,
          ip_address, user_agent
        ) VALUES (UUID(), ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
        [
          body.aprobado_por,                                    // usuario_id
          usuarioAprobador?.name || 'Sistema',                  // usuario_nombre
          'egreso_solicitudes',                                 // tabla
          'aprobacion',                                         // accion
          'solicitud_egreso',                                   // entidad_tipo
          id,                                                   // entidad_id
          `Solicitud ${solicitud[0].codigo}`,                   // entidad_nombre
          `Solicitud de egreso aprobada. Monto: ${solicitud[0].monto_total}`, // descripcion
          event.node.req.socket.remoteAddress || '127.0.0.1',   // ip_address
          event.node.req.headers['user-agent'] || ''            // user_agent
        ]
      )

      console.log('Solicitud aprobada, registrando notificación...')

      // Crear notificación para el solicitante
      const [solicitudData] = await connection.execute(
        'SELECT solicitante_id, codigo FROM egreso_solicitudes WHERE id = ?',
        [id]
      )
      
      console.log('Datos de la solicitud para notificación:', solicitudData)
      if (solicitudData.length > 0) {
        await connection.execute(
          `INSERT INTO notificaciones (
            id, destinatario_id, titulo, mensaje, tipo, url_accion
          ) VALUES (UUID(), ?, ?, ?, 'exito', ?)`,
          [
            solicitudData[0].solicitante_id,
            'Solicitud Aprobada',
            `Tu solicitud ${solicitudData[0].codigo} ha sido aprobada`,
            `/finanzas/egresos/solicitudes/${id}`
          ]
        )
      }

      await connection.commit()

      // Obtener solicitud actualizada usando executeQuery normal
      const solicitudActualizada = await executeQuery(
        'SELECT * FROM egreso_solicitudes WHERE id = ?',
        [id]
      )

      return {
        success: true,
        message: 'Solicitud aprobada exitosamente',
        data: solicitudActualizada[0]
      }

    } catch (error) {
      if (connection) await connection.rollback()
      throw error
    }

  } catch (error: any) {
    console.error('Error al aprobar solicitud:', error)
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