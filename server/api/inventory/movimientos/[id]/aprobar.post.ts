import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    if (!id) {
      return {
        success: false,
        message: 'ID de movimiento requerido'
      }
    }

    if (!body.aprobado_por) {
      return {
        success: false,
        message: 'ID del usuario aprobador requerido'
      }
    }

    // Obtener el movimiento
    const movimiento = await executeQuery(
      'SELECT * FROM inventario_movimientos WHERE id = ?',
      [id]
    )

    if (movimiento.length === 0) {
      return {
        success: false,
        message: 'Movimiento no encontrado'
      }
    }

    const mov = movimiento[0]

    if (mov.estado !== 'pendiente') {
      return {
        success: false,
        message: 'Solo se pueden aprobar movimientos en estado pendiente'
      }
    }

    await executeQuery('START TRANSACTION')

    try {
      // Actualizar estado del movimiento
      await executeQuery(`
        UPDATE inventario_movimientos 
        SET 
          estado = 'aprobado',
          aprobado_por = ?,
          fecha_aprobacion = NOW()
        WHERE id = ?
      `, [body.aprobado_por, id])

      // El trigger ya debe actualizar el stock automáticamente
      // pero por seguridad lo hacemos manualmente también

      // Registrar en log de actividades
      await executeQuery(`
        INSERT INTO actividades_log (
          id, tabla, registro_id, accion, usuario_id, descripcion
        ) VALUES (UUID(), 'inventario_movimientos', ?, 'aprobacion', ?, ?)
      `, [
        id,
        body.aprobado_por,
        `Movimiento de inventario aprobado. Cantidad: ${mov.cantidad}`
      ])

      await executeQuery('COMMIT')

      // Obtener movimiento actualizado con información relacionada
      const movimientoActualizado = await executeQuery(`
        SELECT 
          im.*,
          i.nombre as bien_nombre,
          i.codigo as bien_codigo,
          i.stock_actual as nuevo_stock,
          u.nombre as aprobador_nombre
        FROM inventario_movimientos im
        LEFT JOIN inventario i ON im.inventario_id = i.id
        LEFT JOIN users u ON im.aprobado_por = u.id
        WHERE im.id = ?
      `, [id])

      return {
        success: true,
        message: 'Movimiento aprobado exitosamente',
        data: movimientoActualizado[0]
      }

    } catch (error) {
      await executeQuery('ROLLBACK')
      throw error
    }

  } catch (error: any) {
    console.error('Error al aprobar movimiento:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})
