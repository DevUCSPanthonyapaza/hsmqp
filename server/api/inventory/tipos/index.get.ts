import { z } from 'zod'
import { executeQuery } from '../../../utils/database'

// Schema de validación para query parameters
const querySchema = z.object({
  page: z.string().optional().default('1').transform(Number),
  limit: z.string().optional().default('10').transform(Number),
  nombre: z.string().optional(),
  codigo: z.string().optional(),
  estado: z.string().optional().transform(val => {
    if (val === 'true') return 'ACTIVO'
    if (val === 'false') return 'INACTIVO'
    return undefined
  })
})

export default defineEventHandler(async (event) => {
  try {
    // Validar query parameters
    const query = await getValidatedQuery(event, querySchema.parse)
    
    // Construir condiciones WHERE
    const conditions: string[] = []
    const params: any[] = []
    
    if (query.nombre) {
      conditions.push('nombre LIKE ?')
      params.push(`%${query.nombre}%`)
    }
    
    if (query.codigo) {
      conditions.push('codigo LIKE ?')
      params.push(`%${query.codigo}%`)
    }
    
    if (query.estado !== undefined) {
      conditions.push('estado = ?')
      params.push(query.estado)
    }
    
    const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : ''
    
    // Obtener total de registros
    const countQuery = `SELECT COUNT(*) as total FROM inventario_tipos ${whereClause}`
    const countResult = await executeQuery(countQuery, params)
    const total = (countResult[0] as any).total
    
    // Calcular offset
    const offset = (query.page - 1) * query.limit
    
    // Obtener registros paginados
    const dataQuery = `
      SELECT 
        id,
        codigo,
        nombre,
        descripcion,
        estado,
        created_at as fecha_creacion,
        updated_at as fecha_actualizacion
      FROM inventario_tipos 
      ${whereClause}
      ORDER BY nombre ASC
      LIMIT ${query.limit} OFFSET ${offset}
    `
    
    const tipos = await executeQuery(dataQuery, params)
    
    // Formatear respuesta
    return {
      success: true,
      data: tipos.map((tipo: any) => ({
        ...tipo,
        estado: tipo.estado === 'ACTIVO'
      })),
      pagination: {
        paginaActual: query.page,
        totalPaginas: Math.ceil(total / query.limit),
        totalRegistros: total,
        registrosPorPagina: query.limit
      }
    }
  } catch (error: any) {
    console.error('Error al obtener tipos de inventario:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})