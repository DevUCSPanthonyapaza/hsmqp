export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const { usuario_id, tipo, prioridad } = query

    let whereClause = 'WHERE leido = 0'
    const queryParams: any[] = []

    if (usuario_id) {
      whereClause += ' AND destinatario_id = ?'
      queryParams.push(usuario_id)
    }

    if (tipo) {
      whereClause += ' AND tipo = ?'
      queryParams.push(tipo)
    }

    if (prioridad) {
      whereClause += ' AND prioridad = ?'
      queryParams.push(prioridad)
    }

    const result = await sql`
      SELECT COUNT(*) as total FROM notificaciones ${whereClause}
    `.execute(queryParams)

    const total = result[0]?.total || 0

    return {
      success: true,
      data: {
        total: total
      }
    }
  } catch (error) {
    console.error('Error al contar notificaciones:', error)
    return createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})