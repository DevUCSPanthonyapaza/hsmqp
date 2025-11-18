import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)

    if (!body.salon_id || !body.evento_id || !body.fecha_inicio || !body.fecha_fin) {
      return {
        success: false,
        message: 'salon_id, evento_id, fecha_inicio y fecha_fin son requeridos'
      }
    }

    // Verificar que el salón existe y está disponible
    const salon = await executeQuery(
      'SELECT id, capacidad, estado FROM salones WHERE id = ?',
      [body.salon_id]
    )

    if (salon.length === 0) {
      return {
        success: false,
        message: 'Salón no encontrado'
      }
    }

    if (salon[0].estado !== 'disponible') {
      return {
        success: false,
        message: 'El salón no está disponible'
      }
    }

    // Verificar conflictos de horario
    const conflictos = await executeQuery(`
      SELECT id FROM salones_reservas
      WHERE salon_id = ?
        AND estado = 'confirmada'
        AND (
          (fecha_inicio <= ? AND fecha_fin >= ?)
          OR (fecha_inicio <= ? AND fecha_fin >= ?)
          OR (fecha_inicio >= ? AND fecha_fin <= ?)
        )
    `, [
      body.salon_id,
      body.fecha_inicio, body.fecha_inicio,
      body.fecha_fin, body.fecha_fin,
      body.fecha_inicio, body.fecha_fin
    ])

    if (conflictos.length > 0) {
      return {
        success: false,
        message: 'El salón ya está reservado en ese horario'
      }
    }

    const id = uuidv4()

    await executeQuery(`
      INSERT INTO salones_reservas (
        id, salon_id, evento_id, fecha_inicio, fecha_fin,
        responsable_id, responsable_nombre, observaciones, estado
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'confirmada')
    `, [
      id,
      body.salon_id,
      body.evento_id,
      body.fecha_inicio,
      body.fecha_fin,
      body.responsable_id || null,
      body.responsable_nombre || null,
      body.observaciones || null
    ])

    // Actualizar el evento con el salon_id si no lo tiene
    await executeQuery(
      'UPDATE evento SET salon_id = ? WHERE id = ? AND salon_id IS NULL',
      [body.salon_id, body.evento_id]
    )

    const reserva = await executeQuery(
      'SELECT * FROM salones_reservas WHERE id = ?',
      [id]
    )

    return {
      success: true,
      message: 'Reserva creada exitosamente',
      data: reserva[0]
    }

  } catch (error: any) {
    console.error('Error al crear reserva:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})
