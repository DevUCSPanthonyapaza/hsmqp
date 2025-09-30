import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../utils/database'
import type { CrearProveedorRequest, ProveedorResponse } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event) as CrearProveedorRequest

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

    // Verificar si ya existe un proveedor con el mismo número de documento
    const proveedorExistente = await executeQuery(
      'SELECT id FROM proveedor WHERE numero_documento = ? LIMIT 1',
      [body.numero_documento]
    )

    if (proveedorExistente.length > 0) {
      return {
        success: false,
        message: 'Ya existe un proveedor con este número de documento'
      } as ProveedorResponse
    }

    // Generar ID único
    const id = uuidv4()

    // Insertar el nuevo proveedor
    const insertQuery = `
      INSERT INTO proveedor (
        id, tipo_documento, numero_documento, razon_social,
        nombre_comercial, direccion, telefono, correo, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
    `

    await executeQuery(insertQuery, [
      id,
      body.tipo_documento,
      body.numero_documento,
      body.razon_social,
      body.nombre_comercial || null,
      body.direccion || null,
      body.telefono || null,
      body.correo || null
    ])

    // Obtener el proveedor creado
    const proveedorCreado = await executeQuery(
      'SELECT * FROM proveedor WHERE id = ? LIMIT 1',
      [id]
    )

    const proveedor = proveedorCreado[0]
    const proveedorFormateado = {
      id: proveedor.id,
      tipo_documento: proveedor.tipo_documento,
      numero_documento: proveedor.numero_documento,
      razon_social: proveedor.razon_social,
      nombre_comercial: proveedor.nombre_comercial,
      direccion: proveedor.direccion,
      telefono: proveedor.telefono,
      correo: proveedor.correo,
      created_at: proveedor.created_at,
      updated_at: proveedor.updated_at
    }

    return {
      success: true,
      message: 'Proveedor creado exitosamente',
      data: proveedorFormateado
    } as ProveedorResponse

  } catch (error) {
    console.error('Error al crear proveedor:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ProveedorResponse
  }
})