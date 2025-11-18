import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  const salonId = getRouterParam(event, 'id')
  console.log('Solicitud para eliminar salón con ID:', salonId, event)
  if (!salonId) {
    throw createError({
      statusCode: 400,
      message: 'ID de salón requerido'
    })
  }

  try {
    console.log('Verificando existencia del salón:', salonId)
    // Verificar si hay eventos asociados
    const eventos = await executeQuery(
      'SELECT id FROM eventos WHERE lugar = ? LIMIT 1',
      [salonId]
    )

    if (eventos && eventos.length > 0) {
      throw createError({
        statusCode: 400,
        message: 'No se puede eliminar el salón porque tiene eventos asociados'
      })
    }

    // Eliminar el salón
    await executeQuery('DELETE FROM salones WHERE id = ?', [salonId])

    return {
      success: true,
      message: 'Salón eliminado exitosamente',
      data: { id: salonId }
    }
  } catch (error: any) {
    console.error('Error al eliminar salón:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      message: error.message || 'Error al eliminar salón'
    })
  }
})
