//api/proveedores/index.get.ts
import { executeQuery } from '../../utils/database'
import type { ProveedoresResponse, FiltrosProveedor } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event) as FiltrosProveedor

    // Construir WHERE clause
    const whereConditions: string[] = []
    const params: any[] = []

    // Aplicar filtros
    if (query.tipo_documento) {
      whereConditions.push('tipo_documento = ?')
      params.push(query.tipo_documento)
    }

    if (query.numero_documento) {
      whereConditions.push('numero_documento LIKE ?')
      params.push(`%${query.numero_documento}%`)
    }

    if (query.razon_social) {
      whereConditions.push('razon_social LIKE ?')
      params.push(`%${query.razon_social}%`)
    }

    // Construir el WHERE clause completo
    const whereClause = whereConditions.length > 0 
      ? `WHERE ${whereConditions.join(' AND ')}` 
      : ''

    // Aplicar paginación
    const page = parseInt(query.page?.toString() || '1')
    const limit = parseInt(query.limit?.toString() || '10')
    const offset = (page - 1) * limit

    // **SOLUCIÓN: Usar consultas directas sin parámetros para paginación**
    const countQuery = `SELECT COUNT(*) as total FROM proveedor ${whereClause}`
    
    console.log('Count Query:', countQuery)
    console.log('Count Params:', params)
    
    const totalResult = await executeQuery(countQuery, params)
    const total = totalResult[0]?.total || 0

    // **SOLUCIÓN: Usar template literals para LIMIT y OFFSET**
    const mainQuery = `
      SELECT * 
      FROM proveedor 
      ${whereClause}
      ORDER BY razon_social ASC 
      LIMIT ${limit} OFFSET ${offset}
    `
    
    console.log('Main Query:', mainQuery)
    
    const proveedores = await executeQuery(mainQuery, params)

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