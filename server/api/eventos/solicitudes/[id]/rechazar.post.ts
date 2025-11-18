// server/api/eventos/solicitudes/[id]/rechazar.post.ts (CORREGIDO)
import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  const solicitudId = getRouterParam(event, 'id')
  const body = await readBody(event)

  const { rechazado_por, motivo_rechazo } = body

  if (!solicitudId || !rechazado_por || !motivo_rechazo) {
    throw createError({
      statusCode: 400,
      message: 'ID de solicitud, usuario que rechaza y motivo son requeridos'
    })
  }

  try {
    // Verificar que la solicitud está pendiente
    const solicitudExistente = await executeQuerySingle(
      'SELECT * FROM eventos_solicitudes WHERE id = ? AND estado = "pendiente"',
      [solicitudId]
    )

    if (!solicitudExistente) {
      throw createError({
        statusCode: 400,
        message: 'La solicitud ya ha sido procesada'
      })
    }

    await executeQuery(
      `UPDATE eventos_solicitudes 
       SET estado = 'rechazado', rechazado_por = ?, motivo_rechazo = ?,
           fecha_rechazo = NOW(), updated_at = NOW()
       WHERE id = ?`,
      [rechazado_por, motivo_rechazo.trim(), solicitudId]
    )

    // Obtener solicitud actualizada con datos relacionados - CORREGIDO joins
    const solicitudes = await executeQuery(
      `SELECT 
        s.*,
        u.id as usuario_id, u.name as usuario_name, u.email as usuario_email,
        sa.id as salon_id, sa.nombre as salon_nombre, sa.capacidad as salon_capacidad
       FROM eventos_solicitudes s
       LEFT JOIN users u ON s.usuario_id = u.id
       LEFT JOIN salones sa ON s.salon_id = sa.id
       WHERE s.id = ?`,
      [solicitudId]
    )

    const solicitud = solicitudes[0]
    const formattedData = {
      ...solicitud,
      usuario: solicitud.usuario_id ? {
        id: solicitud.usuario_id,
        name: solicitud.usuario_name,
        email: solicitud.usuario_email
      } : null,
      salon: solicitud.salon_id ? {
        id: solicitud.salon_id,
        nombre: solicitud.salon_nombre,
        capacidad: solicitud.salon_capacidad
      } : null
    }

    return {
      success: true,
      message: 'Solicitud rechazada exitosamente',
      data: formattedData
    }
  } catch (error: any) {
    console.error('Error al rechazar solicitud:', error)
    throw createError({
      statusCode: 500,
      message: error.message || 'Error al rechazar solicitud'
    })
  }
})