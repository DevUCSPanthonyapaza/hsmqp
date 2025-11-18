export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const { usuario_id, tipos } = body

    let whereClause = 'WHERE leido = 0'
    const queryParams: any[] = []

    if (usuario_id) {
      whereClause += ' AND destinatario_id = ?'
      queryParams.push(usuario_id)
    }

    if (tipos && Array.isArray(tipos) && tipos.length > 0) {
      const placeholders = tipos.map(() => '?').join(',')
      whereClause += ` AND tipo IN (${placeholders})`
      queryParams.push(...tipos)
    }

    const resultado = await sql`
      UPDATE notificaciones 
      SET leido = 1, fecha_leido = NOW() 
      ${whereClause}
    `.execute(queryParams)

    return {
      success: true,
      data: {
        actualizadas: resultado.affectedRows
      },
      message: `${resultado.affectedRows} notificaciones marcadas como leídas`
    }
  } catch (error) {
    console.error('Error al marcar notificaciones como leídas:', error)
    return createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})