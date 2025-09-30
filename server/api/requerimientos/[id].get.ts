import { executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    
    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del requerimiento es requerido'
      })
    }
    
    // Obtener el requerimiento
    const requerimiento = await executeQuerySingle(
      'SELECT * FROM requerimientos WHERE id = ?',
      [id]
    )
    
    if (!requerimiento) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Requerimiento no encontrado'
      })
    }
    
    // Formatear fechas
    const formattedRequerimiento = {
      ...requerimiento,
      fecha_solicitud: requerimiento.fecha_solicitud ? 
        new Date(requerimiento.fecha_solicitud).toISOString().split('T')[0] : null,
      created_at: requerimiento.created_at ? 
        new Date(requerimiento.created_at).toISOString() : null,
      updated_at: requerimiento.updated_at ? 
        new Date(requerimiento.updated_at).toISOString() : null
    }
    
    return {
      success: true,
      data: formattedRequerimiento
    }
  } catch (error: any) {
    console.error('Error al obtener requerimiento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})