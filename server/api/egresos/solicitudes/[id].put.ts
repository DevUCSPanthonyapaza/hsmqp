import { executeQuery } from '../../../utils/database'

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

    // Verificar que la solicitud existe
    const solicitudExistente = await executeQuery(
      'SELECT id, estado FROM egreso_solicitudes WHERE id = ?',
      [id]
    )

    if (solicitudExistente.length === 0) {
      return {
        success: false,
        message: 'Solicitud no encontrada'
      }
    }

    const estadoActual = solicitudExistente[0].estado

    // Validar transiciones de estado permitidas
    const transicionesPermitidas: Record<string, string[]> = {
      'borrador': ['pendiente', 'borrador'],
      'pendiente': ['en_revision', 'borrador', 'pendiente'],
      'en_revision': ['aprobado', 'rechazado', 'pendiente', 'en_revision'],
      'aprobado': ['convertido', 'aprobado'],
      'rechazado': ['borrador', 'rechazado'],
      'convertido': ['convertido']
    }

    if (body.estado && estadoActual !== body.estado) {
      if (!transicionesPermitidas[estadoActual]?.includes(body.estado)) {
        return {
          success: false,
          message: `No se puede cambiar el estado de '${estadoActual}' a '${body.estado}'`
        }
      }
    }

    // Obtener conexión para transacción
    connection = await getConnection()
    await connection.beginTransaction()

    try {
      // Construir UPDATE dinámico
      const updates: string[] = []
      const params: any[] = []

      if (body.proveedor_id !== undefined) {
        updates.push('proveedor_id = ?')
        params.push(body.proveedor_id || null)
      }
      if (body.proveedor_nombre !== undefined) {
        updates.push('proveedor_nombre = ?')
        params.push(body.proveedor_nombre || null)
      }
      if (body.tipo_gasto !== undefined) {
        updates.push('tipo_gasto = ?')
        params.push(body.tipo_gasto)
      }
      if (body.categoria !== undefined) {
        updates.push('categoria = ?')
        params.push(body.categoria)
      }
      if (body.descripcion !== undefined) {
        updates.push('descripcion = ?')
        params.push(body.descripcion)
      }
      if (body.monto_total !== undefined) {
        updates.push('monto_total = ?')
        params.push(body.monto_total)
      }
      if (body.moneda !== undefined) {
        updates.push('moneda = ?')
        params.push(body.moneda)
      }
      if (body.tipo_cambio !== undefined) {
        updates.push('tipo_cambio = ?')
        params.push(body.tipo_cambio)
      }
      if (body.justificacion !== undefined) {
        updates.push('justificacion = ?')
        params.push(body.justificacion)
      }
      if (body.urgencia !== undefined) {
        updates.push('urgencia = ?')
        params.push(body.urgencia)
      }
      if (body.fecha_requerida !== undefined) {
        updates.push('fecha_requerida = ?')
        params.push(body.fecha_requerida || null)
      }
      if (body.metodo_pago !== undefined) {
        updates.push('metodo_pago = ?')
        params.push(body.metodo_pago)
      }
      if (body.estado !== undefined) {
        updates.push('estado = ?')
        params.push(body.estado)
      }
      if (body.paso_actual !== undefined) {
        updates.push('paso_actual = ?')
        params.push(body.paso_actual)
      }

      updates.push('updated_at = CURRENT_TIMESTAMP')

      if (updates.length === 1) { // Solo updated_at
        return {
          success: false,
          message: 'No hay campos para actualizar'
        }
      }

      params.push(id)

      // Actualizar solicitud usando la conexión de transacción
      await connection.execute(`
        UPDATE egreso_solicitudes 
        SET ${updates.join(', ')}
        WHERE id = ?
      `, params)

      // Gestionar documentos si se proporcionan
      if (body.documentos !== undefined) {
        // Eliminar documentos existentes si se envía un array (incluso vacío)
        await connection.execute(
          'DELETE FROM egreso_solicitudes_documentos WHERE solicitud_id = ?',
          [id]
        )

        // Insertar nuevos documentos
        if (Array.isArray(body.documentos) && body.documentos.length > 0) {
          for (const doc of body.documentos) {
            await connection.execute(`
              INSERT INTO egreso_solicitudes_documentos (
                id, solicitud_id, nombre_archivo, ruta_archivo, tipo_mime, tamano_bytes
              ) VALUES (UUID(), ?, ?, ?, ?, ?)
            `, [
              id,
              doc.nombre_archivo,
              doc.ruta_archivo,
              doc.tipo_mime || null,
              doc.tamano_bytes || 0
            ])
          }
        }
      }

      await connection.commit()

      // Obtener solicitud actualizada usando executeQuery normal
      const solicitudActualizada = await executeQuery(
        'SELECT * FROM egreso_solicitudes WHERE id = ?',
        [id]
      )

      // Obtener documentos
      const documentos = await executeQuery(
        'SELECT * FROM egreso_solicitudes_documentos WHERE solicitud_id = ?',
        [id]
      )

      solicitudActualizada[0].documentos = documentos

      return {
        success: true,
        message: 'Solicitud actualizada exitosamente',
        data: solicitudActualizada[0]
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      if (connection) {
        connection.release()
      }
    }

  } catch (error: any) {
    console.error('Error al actualizar solicitud:', error)
    
    // Asegurarse de liberar la conexión en caso de error
    if (connection) {
      await connection.rollback().catch(() => {})
      connection.release()
    }
    
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})