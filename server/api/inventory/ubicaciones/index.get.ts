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
    const countQuery = `SELECT COUNT(*) as total FROM inventario_ubicaciones ${whereClause}`
    const countResult = await executeQuery(countQuery, params)
    const total = (countResult[0] as any).total
    
    // Calcular offset
    const offset = (query.page - 1) * query.limit
    
    const dataQuery = `
      SELECT 
        id,
        codigo,
        nombre,
        descripcion,
        estado,
        created_at,
        updated_at
      FROM inventario_ubicaciones 
      ${whereClause}
      ORDER BY created_at DESC
      LIMIT ${query.limit} OFFSET ${offset}
    `
    
    const ubicaciones = await executeQuery(dataQuery, params)
    
    // Calcular paginación
    const totalPaginas = Math.ceil(total / query.limit)
    
    return {
      success: true,
      data: ubicaciones.map((ubicacion: any) => ({
        ...ubicacion,
        estado: ubicacion.estado === 'ACTIVO'
      })),
      pagination: {
        paginaActual: query.page,
        totalPaginas,
        totalRegistros: total,
        registrosPorPagina: query.limit
      }
    }
  } catch (error: any) {
    console.error('Error al obtener ubicaciones:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      data: { message: error.message }
    })
  }
})