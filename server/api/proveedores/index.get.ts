import { executeQuery } from '../../utils/database'
import type { ProveedoresResponse, FiltrosProveedor } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event) as FiltrosProveedor

    // Construir la consulta base
    let baseQuery = `
      SELECT *
      FROM proveedor
      WHERE 1=1
    `
    const params: any[] = []

    // Aplicar filtros
    if (query.tipo_documento) {
      baseQuery += ' AND tipo_documento = ?'
      params.push(query.tipo_documento)
    }

    if (query.numero_documento) {
      baseQuery += ' AND numero_documento LIKE ?'
      params.push(`%${query.numero_documento}%`)
    }

    if (query.razon_social) {
      baseQuery += ' AND razon_social LIKE ?'
      params.push(`%${query.razon_social}%`)
    }

    // Búsqueda general (se puede implementar como filtro adicional si se necesita)
    // if (query.search) {
    //   baseQuery += ` AND (
    //     razon_social LIKE ? OR 
    //     numero_documento LIKE ? OR
    //     nombre_comercial LIKE ?
    //   )`
    //   const searchTerm = `%${query.search}%`
    //   params.push(searchTerm, searchTerm, searchTerm)
    // }

    // Ordenar por razón social
    baseQuery += ' ORDER BY razon_social ASC'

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
    const proveedores = await executeQuery(paginatedQuery, [...params, limit, offset])

    // Formatear los resultados
    const proveedoresFormateados = proveedores.map((proveedor: any) => ({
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
    }))

    return {
      success: true,
      message: 'Proveedores obtenidos exitosamente',
      data: proveedoresFormateados,
      total
    } as ProveedoresResponse

  } catch (error) {
    console.error('Error al obtener proveedores:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ProveedoresResponse
  }
})