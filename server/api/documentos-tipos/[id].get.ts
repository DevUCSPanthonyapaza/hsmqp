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

    const documentoTipo = await executeQuery(
      'SELECT * FROM documentos_tipos WHERE id = ?',
      [id]
    )

    if (documentoTipo.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de documento no encontrado'
      })
    }

    return documentoTipo[0]
  } catch (error: any) {
    console.error('Error al obtener tipo de documento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})