import { executeQuery, executeQuerySingle } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  const salonId = getRouterParam(event, 'id')

  if (!salonId) {
    throw createError({
      statusCode: 400,
      message: 'ID de salón requerido'
    })
  }

  try {
    // Obtener salón
    const salon = await executeQuerySingle(
      'SELECT * FROM salones WHERE id = ?',
      [salonId]
    )

    if (!salon) {
      throw createError({
        statusCode: 404,
        message: 'Salón no encontrado'
      })
    }

    // Obtener eventos relacionados
    const eventos = await executeQuery(
      `SELECT id, asunto, fecha, inicio, fin, estado 
       FROM eventos 
       WHERE salon_id = ?
       ORDER BY fecha DESC`,
      [salonId]
    )

    return {
      success: true,
      data: {
        ...salon,
        eventos
      }
    }
  } catch (error: any) {
    console.error('Error al obtener salón:', error)
    throw createError({
      statusCode: 500,
      message: error.message || 'Error al obtener salón'
    })
  }
})
