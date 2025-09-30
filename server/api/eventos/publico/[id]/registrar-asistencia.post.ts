import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const eventoId = getRouterParam(event, 'id')
    const body = await readBody(event)

    if (!eventoId || !body.dni) {
      return {
        success: false,
        message: 'ID del evento y DNI son requeridos'
      }
    }

    // Verificar que el evento existe y está activo
    const eventos = await executeQuery(
      'SELECT id FROM evento WHERE id = ? AND fecha >= CURDATE()',
      [eventoId]
    )

    if (eventos.length === 0) {
      return {
        success: false,
        message: 'Evento no encontrado o ya finalizado'
      }
    }

    // Buscar colegiado por DNI
    const colegiados = await executeQuery(
      'SELECT colegiado_id, nombres, apellidos FROM colegiado_data WHERE dni = ? LIMIT 1',
      [body.dni]
    )

    if (colegiados.length === 0) {
      return {
        success: false,
        message: 'No se encontró un colegiado con este DNI'
      }
    }

    const colegiado = colegiados[0]

    // Verificar si ya está registrado
    const existingRegistro = await executeQuery(
      'SELECT id FROM evento_asistencia WHERE id_evento = ? AND id_hermano = ?',
      [eventoId, colegiado.colegiado_id]
    )

    if (existingRegistro.length > 0) {
      // Actualizar asistencia
      await executeQuery(
        'UPDATE evento_asistencia SET asistencia = 1, updated_at = NOW() WHERE id_evento = ? AND id_hermano = ?',
        [eventoId, colegiado.colegiado_id]
      )
    } else {
      // Crear nuevo registro
      const id = uuidv4()
      await executeQuery(`
        INSERT INTO evento_asistencia (
          id, id_evento, id_hermano, asistencia, created_at, updated_at
        ) VALUES (?, ?, ?, 1, NOW(), NOW())
      `, [id, eventoId, colegiado.colegiado_id])
    }

    return {
      success: true,
      message: `¡Asistencia registrada exitosamente para ${colegiado.nombres} ${colegiado.apellidos}!`,
      data: {
        colegiado: {
          nombres: colegiado.nombres,
          apellidos: colegiado.apellidos,
          dni: body.dni
        }
      }
    }

  } catch (error) {
    console.error('Error al registrar asistencia:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})