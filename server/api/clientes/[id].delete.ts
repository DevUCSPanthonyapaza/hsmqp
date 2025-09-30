import { executeQuery } from '../../utils/database'
import type { ClienteResponse } from '~/shared/types/ingresos'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID del cliente es requerido'
      } as ClienteResponse
    }

    // Verificar que el cliente existe
    const clienteExistente = await executeQuery(
      'SELECT id FROM cliente WHERE id = ? LIMIT 1',
      [id]
    )

    if (clienteExistente.length === 0) {
      return {
        success: false,
        message: 'Cliente no encontrado'
      } as ClienteResponse
    }

    // Verificar si el cliente tiene ventas asociadas
    const ventasAsociadas = await executeQuery(
      'SELECT idventa FROM venta WHERE idcliente = ? LIMIT 1',
      [id]
    )

    if (ventasAsociadas.length > 0) {
      return {
        success: false,
        message: 'No se puede eliminar el cliente porque tiene ventas asociadas'
      } as ClienteResponse
    }

    // Eliminar el cliente
    await executeQuery(
      'DELETE FROM cliente WHERE id = ?',
      [id]
    )

    return {
      success: true,
      message: 'Cliente eliminado exitosamente'
    } as ClienteResponse

  } catch (error) {
    console.error('Error al eliminar cliente:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ClienteResponse
  }
})