//api/proveedores/[id].delete.ts
import { executeQuery } from '../../utils/database'
import type { ProveedorResponse } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID del proveedor es requerido'
      } as ProveedorResponse
    }

    // Verificar si el proveedor existe
    const proveedorExistente = await executeQuery(
      'SELECT id, razon_social FROM proveedor WHERE id = ? LIMIT 1',
      [id]
    )

    if (proveedorExistente.length === 0) {
      return {
        success: false,
        message: 'Proveedor no encontrado'
      } as ProveedorResponse
    }

    // Verificar si el proveedor tiene egresos asociados
    const egresosAsociados = await executeQuery(
      'SELECT COUNT(*) as total FROM egreso WHERE idproveedor = ?',
      [id]
    )

    if (egresosAsociados[0]?.total > 0) {
      return {
        success: false,
        message: 'No se puede eliminar el proveedor porque tiene egresos asociados'
      } as ProveedorResponse
    }

    // Eliminar el proveedor
    await executeQuery(
      'DELETE FROM proveedor WHERE id = ?',
      [id]
    )

    return {
      success: true,
      message: `Proveedor "${proveedorExistente[0].razon_social}" eliminado exitosamente`
    } as ProveedorResponse

  } catch (error) {
    console.error('Error al eliminar proveedor:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ProveedorResponse
  }
})