//api/proveedores/[id].put.ts
import { executeQuery } from '../../utils/database'
import type { CrearProveedorRequest, ProveedorResponse } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event) as CrearProveedorRequest

    if (!id) {
      return {
        success: false,
        message: 'ID del proveedor es requerido'
      } as ProveedorResponse
    }

    // Validaciones básicas
    if (!body.tipo_documento || !body.numero_documento || !body.razon_social) {
      return {
        success: false,
        message: 'Tipo de documento, número de documento y razón social son requeridos'
      } as ProveedorResponse
    }

    // Validar formato de documento según tipo
    if (body.tipo_documento === 'DNI' && body.numero_documento.length !== 8) {
      return {
        success: false,
        message: 'El DNI debe tener 8 dígitos'
      } as ProveedorResponse
    }

    if (body.tipo_documento === 'RUC' && body.numero_documento.length !== 11) {
      return {
        success: false,
        message: 'El RUC debe tener 11 dígitos'
      } as ProveedorResponse
    }

    // Verificar si el proveedor existe
    const proveedorExistente = await executeQuery(
      'SELECT id FROM proveedor WHERE id = ? LIMIT 1',
      [id]
    )

    if (proveedorExistente.length === 0) {
      return {
        success: false,
        message: 'Proveedor no encontrado'
      } as ProveedorResponse
    }

    // Verificar si ya existe otro proveedor con el mismo número de documento
    const documentoExistente = await executeQuery(
      'SELECT id FROM proveedor WHERE numero_documento = ? AND id != ? LIMIT 1',
      [body.numero_documento, id]
    )

    if (documentoExistente.length > 0) {
      return {
        success: false,
        message: 'Ya existe otro proveedor con este número de documento'
      } as ProveedorResponse
    }

    // Actualizar el proveedor
    const updateQuery = `
      UPDATE proveedor SET
        tipo_documento = ?,
        numero_documento = ?,
        razon_social = ?,
        nombre_comercial = ?,
        direccion = ?,
        telefono = ?,
        correo = ?
      WHERE id = ?
    `

    await executeQuery(updateQuery, [
      body.tipo_documento,
      body.numero_documento,
      body.razon_social,
      body.nombre_comercial || null,
      body.direccion || null,
      body.telefono || null,
      body.correo || null,
      id
    ])

    // Obtener el proveedor actualizado
    const proveedorActualizado = await executeQuery(
      'SELECT * FROM proveedor WHERE id = ? LIMIT 1',
      [id]
    )

    return {
      success: true,
      message: 'Proveedor actualizado exitosamente',
      data: proveedorActualizado[0]
    } as ProveedorResponse

  } catch (error) {
    console.error('Error al actualizar proveedor:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ProveedorResponse
  }
})