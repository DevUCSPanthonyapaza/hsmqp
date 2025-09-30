import { executeQuery } from '../../utils/database'
import type { ActualizarClienteRequest, ClienteResponse } from '~/shared/types/ingresos'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event) as ActualizarClienteRequest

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

    // Si se está actualizando el número de documento, verificar que no exista otro cliente con el mismo
    if (body.numero_documento) {
      const clienteConMismoDocumento = await executeQuery(
        'SELECT id FROM cliente WHERE numero_documento = ? AND id != ? LIMIT 1',
        [body.numero_documento, id]
      )

      if (clienteConMismoDocumento.length > 0) {
        return {
          success: false,
          message: 'Ya existe otro cliente con este número de documento'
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

    // Construir la consulta de actualización dinámicamente
    const updateFields: string[] = []
    const updateValues: any[] = []

    if (body.tipo_cliente !== undefined) {
      updateFields.push('tipo_cliente = ?')
      updateValues.push(body.tipo_cliente)
    }

    if (body.tipo_documento !== undefined) {
      updateFields.push('tipo_documento = ?')
      updateValues.push(body.tipo_documento)
    }

    if (body.numero_documento !== undefined) {
      updateFields.push('numero_documento = ?')
      updateValues.push(body.numero_documento)
    }

    if (body.nombre_razon_social !== undefined) {
      updateFields.push('nombre_razon_social = ?')
      updateValues.push(body.nombre_razon_social)
    }

    if (body.nombre_comercial !== undefined) {
      updateFields.push('nombre_comercial = ?')
      updateValues.push(body.nombre_comercial || null)
    }

    if (body.direccion !== undefined) {
      updateFields.push('direccion = ?')
      updateValues.push(body.direccion || null)
    }

    if (body.telefono !== undefined) {
      updateFields.push('telefono = ?')
      updateValues.push(body.telefono || null)
    }

    if (body.correo !== undefined) {
      updateFields.push('correo = ?')
      updateValues.push(body.correo || null)
    }

    if (body.id_beneficiado !== undefined) {
      updateFields.push('id_beneficiado = ?')
      updateValues.push(body.id_beneficiado || null)
    }

    // Siempre actualizar updated_at
    updateFields.push('updated_at = NOW()')

    if (updateFields.length === 1) { // Solo updated_at
      return {
        success: false,
        message: 'No se proporcionaron campos para actualizar'
      } as ClienteResponse
    }

    // Ejecutar la actualización
    const updateQuery = `UPDATE cliente SET ${updateFields.join(', ')} WHERE id = ?`
    updateValues.push(id)

    await executeQuery(updateQuery, updateValues)

    // Obtener el cliente actualizado con información del beneficiado
    const clienteActualizado = await executeQuery(`
      SELECT 
        c.*,
        col.nombres as beneficiado_nombres,
        col.apellidos as beneficiado_apellidos,
        col.numero_colegiatura as beneficiado_colegiatura
      FROM cliente c
      LEFT JOIN colegiados col ON c.id_beneficiado = col.id
      WHERE c.id = ?
    `, [id])

    // Formatear el resultado
    const clienteData = clienteActualizado[0]
    const clienteFormateado: any = {
      id: clienteData.id,
      tipo_cliente: clienteData.tipo_cliente,
      tipo_documento: clienteData.tipo_documento,
      numero_documento: clienteData.numero_documento,
      nombre_razon_social: clienteData.nombre_razon_social,
      nombre_comercial: clienteData.nombre_comercial,
      direccion: clienteData.direccion,
      telefono: clienteData.telefono,
      correo: clienteData.correo,
      id_beneficiado: clienteData.id_beneficiado,
      created_at: clienteData.created_at,
      updated_at: clienteData.updated_at
    }

    // Agregar información del beneficiado si existe
    if (clienteData.beneficiado_nombres) {
      clienteFormateado.beneficiado_info = {
        nombres: clienteData.beneficiado_nombres,
        apellidos: clienteData.beneficiado_apellidos,
        numero_colegiatura: clienteData.beneficiado_colegiatura
      }
    }

    return {
      success: true,
      message: 'Cliente actualizado exitosamente',
      data: clienteFormateado
    } as ClienteResponse

  } catch (error) {
    console.error('Error al actualizar cliente:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ClienteResponse
  }
})