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

    // Verificar que el método de pago existe
    const existingMethod = await executeQuery(
      'SELECT * FROM metodo_pago WHERE id = ?',
      [id]
    )

    if (existingMethod.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Método de pago no encontrado'
      })
    }

    // Verificar si el método de pago está siendo usado en alguna venta o pago
    // Esto es importante para mantener la integridad referencial
    const usageCheck = await executeQuery(
      `SELECT COUNT(*) as count FROM (
        SELECT 1 FROM ventas WHERE tipo_pago = ? LIMIT 1
        UNION ALL
        SELECT 1 FROM caja_venta_pago WHERE tipo_pago = ? LIMIT 1
      ) as usage`,
      [existingMethod[0].codigo, existingMethod[0].codigo]
    )

    if (usageCheck[0]?.count > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'No se puede eliminar el método de pago porque está siendo utilizado en ventas o pagos'
      })
    }

    // Eliminar el método de pago
    await executeQuery(
      'DELETE FROM metodo_pago WHERE id = ?',
      [id]
    )

    const response: MetodoPagoResponse = {
      success: true,
      message: 'Método de pago eliminado correctamente'
    }

    return response
  } catch (error: any) {
    console.error('Error al eliminar método de pago:', error)
    
    // Si es un error HTTP que ya lanzamos, lo re-lanzamos
    if (error.statusCode) {
      throw error
    }
    
    const response: MetodoPagoResponse = {
      success: false,
      message: 'Error interno del servidor al eliminar método de pago'
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: response.message
    })
  }
})