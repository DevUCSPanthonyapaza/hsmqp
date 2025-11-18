import { z } from 'zod'
import { executeQuery } from '../../../utils/database'

// Schema de validación para query parameters
const querySchema = z.object({
  page: z.string().optional().default('1'),
  limit: z.string().optional().default('10'),
  nombre: z.string().optional(),
  codigo: z.string().optional(),
  estado: z.string().optional()
})

export default defineEventHandler(async (event) => {
  try {
    // Validar query parameters
    const query = getQuery(event)
    const params = querySchema.parse(query)
    
    const page = parseInt(params.page)
    const limit = parseInt(params.limit)
    const offset = (page - 1) * limit
    
    // Construir WHERE clause dinámicamente
    const whereConditions: string[] = []
    const queryParams: any[] = []
    
    if (params.nombre) {
      whereConditions.push('nombre LIKE ?')
      queryParams.push(`%${params.nombre}%`)
    }
    
    if (params.codigo) {
      whereConditions.push('codigo LIKE ?')
      queryParams.push(`%${params.codigo}%`)
    }
    
    if (params.estado) {
      whereConditions.push('estado = ?')
      queryParams.push(params.estado === 'true' ? 'ACTIVO' : 'INACTIVO')
    }
    
    const whereClause = whereConditions.length > 0 
      ? `WHERE ${whereConditions.join(' AND ')}`
      : ''
    
    // Obtener total de registros
    const totalQuery = `SELECT COUNT(*) as total FROM inventario_categorias ${whereClause}`
    const totalResult = await executeQuery(totalQuery, queryParams)
    const total = (totalResult[0] as any).total
    
    // Obtener categorías paginadas
    const categoriasQuery = `
      SELECT id, codigo, nombre, descripcion, estado, 
             created_at as fecha_creacion, updated_at as fecha_actualizacion
      FROM inventario_categorias 
      ${whereClause}
      ORDER BY created_at DESC
      LIMIT ${limit} OFFSET ${offset}
    `
    const categorias = await executeQuery(categoriasQuery, queryParams)
    
    // Convertir estado a boolean
    const categoriasFormateadas = categorias.map((categoria: any) => ({
      ...categoria,
      estado: categoria.estado === 'ACTIVO'
    }))
    
    return {
      success: true,
      data: categoriasFormateadas,
      pagination: {
        paginaActual: page,
        limite: limit,
        total: total,
        totalPaginas: Math.ceil(total / limit)
      }
    }
  } catch (error: any) {
    console.error('Error al obtener categorías de inventario:', error)
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})