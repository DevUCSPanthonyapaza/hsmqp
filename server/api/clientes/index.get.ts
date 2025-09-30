import { executeQuery } from '../../utils/database'
import type { ClientesResponse, FiltrosCliente } from '~/shared/types/ingresos'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event) as FiltrosCliente

    // Construir la consulta base con JOIN opcional para obtener datos del beneficiado
    let baseQuery = `
      SELECT 
        c.*,
        col.nombres as beneficiado_nombres,
        col.apellidos as beneficiado_apellidos
      FROM cliente c
      LEFT JOIN colegiados col ON c.id_beneficiado = col.id
      WHERE 1=1
    `
    const params: any[] = []

    // Aplicar filtros
    if (query.tipo_cliente) {
      baseQuery += ' AND c.tipo_cliente = ?'
      params.push(query.tipo_cliente)
    }

    if (query.numero_documento) {
      baseQuery += ' AND c.numero_documento LIKE ?'
      params.push(`%${query.numero_documento}%`)
    }

    if (query.nombre_razon_social) {
      baseQuery += ' AND c.nombre_razon_social LIKE ?'
      params.push(`%${query.nombre_razon_social}%`)
    }

    if (query.id_beneficiado) {
      baseQuery += ' AND c.id_beneficiado = ?'
      params.push(query.id_beneficiado)
    }

    // Ordenar por nombre
    baseQuery += ' ORDER BY c.nombre_razon_social ASC'

    // Aplicar paginación
    const page = parseInt(query.page?.toString() || '1')
    const limit = parseInt(query.limit?.toString() || '10')
    const offset = (page - 1) * limit

    // Consulta para contar el total
    const countQuery = baseQuery
      .replace(/SELECT[\s\S]*?FROM/, 'SELECT COUNT(*) as total FROM')
      .replace(/ORDER BY[\s\S]*$/, '')
    
    const totalResult = await executeQuery(countQuery, params)
    const total = totalResult[0]?.total || 0

    // Consulta con paginación
    const paginatedQuery = baseQuery + ' LIMIT ? OFFSET ?'
    const clientes = await executeQuery(paginatedQuery, [...params, limit, offset])

    // Formatear los resultados
    const clientesFormateados = clientes.map((cliente: any) => {
      const clienteFormateado: any = {
        id: cliente.id,
        tipo_cliente: cliente.tipo_cliente,
        tipo_documento: cliente.tipo_documento,
        numero_documento: cliente.numero_documento,
        nombre_razon_social: cliente.nombre_razon_social,
        nombre_comercial: cliente.nombre_comercial,
        direccion: cliente.direccion,
        telefono: cliente.telefono,
        correo: cliente.correo,
        id_beneficiado: cliente.id_beneficiado,
        created_at: cliente.created_at,
        updated_at: cliente.updated_at
      }

      // Agregar información del beneficiado si existe
      if (cliente.beneficiado_nombres) {
        clienteFormateado.beneficiado_info = {
          nombres: cliente.beneficiado_nombres,
          apellidos: cliente.beneficiado_apellidos
        }
      }

      return clienteFormateado
    })

    return {
      success: true,
      message: 'Clientes obtenidos exitosamente',
      data: clientesFormateados,
      total
    } as ClientesResponse

  } catch (error) {
    console.error('Error al obtener clientes:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ClientesResponse
  }
})