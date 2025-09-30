import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../utils/database'
import type { CrearClienteRequest, ClienteResponse } from '~/shared/types/ingresos'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event) as CrearClienteRequest

    // Validaciones básicas
    if (!body.tipo_cliente || !body.tipo_documento || !body.numero_documento || !body.nombre_razon_social) {
      return {
        success: false,
        message: 'Tipo de cliente, tipo de documento, número de documento y nombre/razón social son requeridos'
      } as ClienteResponse
    }

    // Validar formato de documento según tipo
    if (body.tipo_documento === 'DNI' && body.numero_documento.length !== 8) {
      return {
        success: false,
        message: 'El DNI debe tener 8 dígitos'
      } as ClienteResponse
    }

    if (body.tipo_documento === 'RUC' && body.numero_documento.length !== 11) {
      return {
        success: false,
        message: 'El RUC debe tener 11 dígitos'
      } as ClienteResponse
    }

    // Verificar si ya existe un cliente con el mismo número de documento
    const clienteExistente = await executeQuery(
      'SELECT id FROM cliente WHERE numero_documento = ? LIMIT 1',
      [body.numero_documento]
    )

    if (clienteExistente.length > 0) {
      return {
        success: false,
        message: 'Ya existe un cliente con este número de documento'
      } as ClienteResponse
    }

    // Si se especifica un beneficiado, verificar que existe
    if (body.id_beneficiado) {
      const beneficiado = await executeQuery(
        'SELECT id FROM colegiados WHERE id = ? LIMIT 1',
        [body.id_beneficiado]
      )

      if (beneficiado.length === 0) {
        return {
          success: false,
          message: 'El colegiado beneficiado especificado no existe'
        } as ClienteResponse
      }
    }

    // Generar ID único
    const id = uuidv4()

    // Insertar el nuevo cliente
    const insertQuery = `
      INSERT INTO cliente (
        id, tipo_cliente, tipo_documento, numero_documento, nombre_razon_social,
        nombre_comercial, direccion, telefono, correo, id_beneficiado, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
    `

    await executeQuery(insertQuery, [
      id,
      body.tipo_cliente,
      body.tipo_documento,
      body.numero_documento,
      body.nombre_razon_social,
      body.nombre_comercial || null,
      body.direccion || null,
      body.telefono || null,
      body.correo || null,
      body.id_beneficiado || null
    ])

    // Obtener el cliente creado
    const clienteCreado = await executeQuery(
      'SELECT * FROM cliente WHERE id = ?',
      [id]
    )

    if (clienteCreado.length === 0) {
      return {
        success: false,
        message: 'Error al crear el cliente'
      } as ClienteResponse
    }

    return {
      success: true,
      message: 'Cliente creado exitosamente',
      data: clienteCreado[0]
    } as ClienteResponse

  } catch (error) {
    console.error('Error al crear cliente:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ClienteResponse
  }
})