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

    // Obtener el cliente por ID con información del beneficiado
    const cliente = await executeQuery(`
      SELECT 
        c.*,
        col.nombres as beneficiado_nombres,
        col.apellidos as beneficiado_apellidos,
        col.numero_colegiatura as beneficiado_colegiatura
      FROM cliente c
      LEFT JOIN colegiados col ON c.id_beneficiado = col.id
      WHERE c.id = ? 
      LIMIT 1
    `, [id])

    if (cliente.length === 0) {
      return {
        success: false,
        message: 'Cliente no encontrado'
      } as ClienteResponse
    }

    // Formatear el resultado
    const clienteData = cliente[0]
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
      message: 'Cliente obtenido exitosamente',
      data: clienteFormateado
    } as ClienteResponse

  } catch (error) {
    console.error('Error al obtener cliente:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ClienteResponse
  }
})