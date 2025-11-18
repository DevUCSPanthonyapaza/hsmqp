// server/api/eventos/solicitudes/[id].put.ts
import { executeQuery, executeQuerySingle } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  const solicitudId = getRouterParam(event, 'id')
  const body = await readBody(event)

  const {
    asunto,
    descripcion,
    fecha,
    inicio,
    fin,
    salon_id,
    tipo_evento_id,
    requiere_asistencia,
    es_publico,
    capacidad_maxima,
    observaciones
  } = body

  console.log('Datos recibidos para actualizar solicitud ID:', solicitudId, body)
  if (!solicitudId) {
    throw createError({
      statusCode: 400,
      message: 'ID de solicitud es requerido'
    })
  }

  try {
    // Verificar que la solicitud existe y está pendiente
    const solicitudExistente = await executeQuery(
      'SELECT * FROM eventos_solicitudes WHERE id = ? AND estado = "pendiente"',
      [solicitudId]
    )
    if (!solicitudExistente) {
      throw createError({
        statusCode: 404,
        message: 'Solicitud no encontrada o no se puede editar (ya fue procesada)'
      })
    }

    // Actualizar la solicitud
    await executeQuery(
      `UPDATE eventos_solicitudes 
       SET asunto = ?, descripcion = ?, fecha = ?, inicio = ?, fin = ?,
           tipo_evento_id = ?, salon_id = ?, observaciones = ?,
           updated_at = NOW()
       WHERE id = ?`,
      [
        asunto,
        descripcion,
        fecha,
        inicio,
        fin,
        tipo_evento_id,
        salon_id,
        observaciones,
        solicitudId
      ]
    )
    // Obtener solicitud actualizada con datos relacionados
    const solicitudes = await executeQuery(
      `SELECT 
        s.*,
        u.id as usuario_id, u.name as usuario_name, u.email as usuario_email,
        sa.id as salon_id, sa.nombre as salon_nombre, sa.capacidad as salon_capacidad,
        e.id as evento_id, e.asunto as evento_asunto
       FROM eventos_solicitudes s
       LEFT JOIN users u ON s.usuario_id = u.id
       LEFT JOIN salones sa ON s.salon_id = sa.id
       LEFT JOIN eventos e ON s.evento_id = e.id
       WHERE s.id = ?`,
      [solicitudId]
    )
    const solicitudActualizada = solicitudes[0]
    const formattedData = {
      ...solicitudActualizada,
      usuario: solicitudActualizada.usuario_id ? {
        id: solicitudActualizada.usuario_id,
        name: solicitudActualizada.usuario_name,
        email: solicitudActualizada.usuario_email
      } : null,
      salon: solicitudActualizada.salon_id ? {
        id: solicitudActualizada.salon_id,
        nombre: solicitudActualizada.salon_nombre,
        capacidad: solicitudActualizada.salon_capacidad
      } : null,
      evento: solicitudActualizada.evento_id ? {
        id: solicitudActualizada.evento_id,
        asunto: solicitudActualizada.evento_asunto
      } : null
    }

    return {
      success: true,
      message: 'Solicitud actualizada exitosamente',
      data: formattedData
    }
  } catch (error: any) {
    console.error('Error al actualizar solicitud:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      message: error.message || 'Error al actualizar solicitud'
    })
  }
})