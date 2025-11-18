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

    if (!body.rechazado_por || !body.motivo_rechazo) {
      return {
        success: false,
        message: 'Usuario y motivo de rechazo son requeridos'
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

    if (movimiento[0].estado !== 'pendiente') {
      return {
        success: false,
        message: 'Solo se pueden rechazar movimientos en estado pendiente'
      }
    }

    await executeQuery('START TRANSACTION')

    try {
      // Actualizar estado del movimiento
      await executeQuery(`
        UPDATE inventario_movimientos 
        SET 
          estado = 'rechazado',
          motivo = CONCAT(COALESCE(motivo, ''), ' | RECHAZADO: ', ?)
        WHERE id = ?
      `, [body.motivo_rechazo, id])

      // Registrar en log de actividades
      await executeQuery(`
        INSERT INTO actividades_log (
          id, tabla, registro_id, accion, usuario_id, descripcion
        ) VALUES (UUID(), 'inventario_movimientos', ?, 'rechazo', ?, ?)
      `, [
        id,
        body.rechazado_por,
        `Movimiento de inventario rechazado. Motivo: ${body.motivo_rechazo}`
      ])

      await executeQuery('COMMIT')

      const movimientoActualizado = await executeQuery(
        'SELECT * FROM inventario_movimientos WHERE id = ?',
        [id]
      )

      return {
        success: true,
        message: 'Movimiento rechazado exitosamente',
        data: movimientoActualizado[0]
      }

    } catch (error) {
      await executeQuery('ROLLBACK')
      throw error
    }

  } catch (error: any) {
    console.error('Error al rechazar movimiento:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})
