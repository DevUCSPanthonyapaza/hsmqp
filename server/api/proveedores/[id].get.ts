//api/proveedores/[id].get.ts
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

    // Obtener el proveedor por ID
    const proveedor = await executeQuery(
      'SELECT * FROM proveedor WHERE id = ? LIMIT 1',
      [id]
    )

    if (proveedor.length === 0) {
      return {
        success: false,
        message: 'Proveedor no encontrado'
      } as ProveedorResponse
    }

    // Formatear el resultado
    const proveedorData = proveedor[0]
    const proveedorFormateado = {
      id: proveedorData.id,
      tipo_documento: proveedorData.tipo_documento,
      numero_documento: proveedorData.numero_documento,
      razon_social: proveedorData.razon_social,
      nombre_comercial: proveedorData.nombre_comercial,
      direccion: proveedorData.direccion,
      telefono: proveedorData.telefono,
      correo: proveedorData.correo,
      created_at: proveedorData.created_at,
      updated_at: proveedorData.updated_at
    }

    return {
      success: true,
      message: 'Proveedor obtenido exitosamente',
      data: proveedorFormateado
    } as ProveedorResponse

  } catch (error) {
    console.error('Error al obtener proveedor:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ProveedorResponse
  }
})