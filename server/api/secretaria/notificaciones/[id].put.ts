export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    const notificacionExistente = await sql`
      SELECT * FROM notificaciones WHERE id = ?
    `.execute([id])

    if (!notificacionExistente || notificacionExistente.length === 0) {
      return createError({
        statusCode: 404,
        statusMessage: 'Notificación no encontrada'
      })
    }

    // Actualizar campos permitidos
    const camposPermitidos = ['leido', 'url_accion', 'metadata']
    const updates: any = {}
    
    camposPermitidos.forEach(campo => {
      if (body[campo] !== undefined) {
        updates[campo] = body[campo]
      }
    })

    // Si se marca como leída, establecer fecha_leido
    if (updates.leido && !notificacionExistente[0].fecha_leido) {
      updates.fecha_leido = new Date()
    }

    if (Object.keys(updates).length === 0) {
      return createError({
        statusCode: 400,
        statusMessage: 'No hay campos válidos para actualizar'
      })
    }

    // Construir query de actualización dinámica
    const setClause = Object.keys(updates).map(key => `${key} = ?`).join(', ')
    const values = [...Object.values(updates), id]

    await sql`
      UPDATE notificaciones 
      SET ${setClause}
      WHERE id = ?
    `.execute(values)

    // Obtener notificación actualizada
    const notificacionActualizada = await sql`
      SELECT * FROM notificaciones WHERE id = ?
    `.execute([id])

    return {
      success: true,
      data: notificacionActualizada[0],
      message: 'Notificación actualizada exitosamente'
    }
  } catch (error) {
    console.error('Error al actualizar notificación:', error)
    return createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})