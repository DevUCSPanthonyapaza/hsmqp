import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID es requerido'
      })
    }

    const requerimientoTipo = await executeQuery(
      'SELECT * FROM requerimientos_tipos WHERE id = ?',
      [id]
    )

    if (requerimientoTipo.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de requerimiento no encontrado'
      })
    }

    return requerimientoTipo[0]
  } catch (error: any) {
    console.error('Error al obtener tipo de requerimiento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})