// server/api/ingresos/solicitudes-aprobacion/[id]/rechazar.post.ts
import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const { comentarios } = body
    const solicitudId = getRouterParam(event, 'id')

    if (!solicitudId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID de solicitud requerido'
      })
    }

    if (!comentarios) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Los comentarios son obligatorios para rechazar una solicitud'
      })
    }

    // Obtener información del usuario actual
    const user = event.context.user // Ajusta según tu implementación de auth

    // Actualizar la solicitud
    const updateSql = `
      UPDATE ingreso_solicitudes_aprobacion 
      SET 
        estado = 'rechazado',
        aprobador_id = ?,
        fecha_rechazo = NOW(),
        motivo_rechazo = ?,
        updated_at = NOW()
      WHERE id = ?
    `

    await executeQuery(updateSql, [user?.id, comentarios, solicitudId])

    // Registrar en el log de actividades
    const logSql = `
      INSERT INTO actividades_log 
      (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, entidad_nombre, descripcion)
      VALUES (UUID(), ?, ?, 'ingreso_solicitudes_aprobacion', 'UPDATE', 'solicitud_aprobacion', ?, ?, ?)
    `

    await executeQuery(logSql, [
      user?.id,
      user?.name,
      solicitudId,
      `Solicitud ${solicitudId}`,
      `Solicitud rechazada: ${comentarios}`
    ])

    return {
      success: true,
      message: 'Solicitud rechazada correctamente'
    }

  } catch (error: any) {
    console.error('Error al rechazar solicitud:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      data: { message: error.message }
    })
  }
})