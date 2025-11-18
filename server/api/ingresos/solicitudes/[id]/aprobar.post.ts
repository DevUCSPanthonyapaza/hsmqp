// server/api/ingresos/solicitudes-aprobacion/[id]/aprobar.post.ts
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

    // Obtener información del usuario actual (deberías tener esto en tu contexto de autenticación)
    const user = event.context.user // Ajusta según tu implementación de auth

    // Actualizar la solicitud
    const updateSql = `
      UPDATE ingreso_solicitudes_aprobacion 
      SET 
        estado = 'aprobado',
        aprobador_id = ?,
        fecha_aprobacion = NOW(),
        motivo_rechazo = NULL,
        updated_at = NOW()
      WHERE id = ?
    `

    await executeQuery(updateSql, [user?.id, solicitudId])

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
      `Solicitud aprobada${comentarios ? ': ' + comentarios : ''}`
    ])

    return {
      success: true,
      message: 'Solicitud aprobada correctamente'
    }

  } catch (error: any) {
    console.error('Error al aprobar solicitud:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      data: { message: error.message }
    })
  }
})