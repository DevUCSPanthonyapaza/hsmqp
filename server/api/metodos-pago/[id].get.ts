import { executeQuery } from '../../utils/database'
import type { MetodoPagoResponse } from '~/shared/types/metodos-pago'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del método de pago es requerido'
      })
    }

    // Obtener el método de pago por ID
    const metodo = await executeQuery(
      'SELECT * FROM metodo_pago WHERE id = ?',
      [id]
    )

    if (metodo.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Método de pago no encontrado'
      })
    }

    // Formatear la respuesta
    const metodoFormateado = {
      id: metodo[0].id,
      codigo: metodo[0].codigo,
      nombre: metodo[0].nombre,
      activo: Boolean(metodo[0].activo),
      created_at: metodo[0].created_at,
      updated_at: metodo[0].updated_at
    }

    const response: MetodoPagoResponse = {
      success: true,
      message: 'Método de pago obtenido correctamente',
      data: metodoFormateado
    }

    return response
  } catch (error: any) {
    console.error('Error al obtener método de pago:', error)
    
    // Si es un error HTTP que ya lanzamos, lo re-lanzamos
    if (error.statusCode) {
      throw error
    }
    
    const response: MetodoPagoResponse = {
      success: false,
      message: 'Error interno del servidor al obtener método de pago'
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: response.message
    })
  }
})