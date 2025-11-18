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
    
    if (query.estado) {
      conditions.push('estado = ?')
      params.push(query.estado)
    }
    
    const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : ''
    
    // Obtener total de registros
    const countQuery = `SELECT COUNT(*) as total FROM inventario_unidades_medida ${whereClause}`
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
        abreviatura,
        descripcion,
        estado,
        created_at,
        updated_at
      FROM inventario_unidades_medida 
      ${whereClause}
      ORDER BY created_at DESC
      LIMIT ${query.limit} OFFSET ${offset}
    `
    
    const unidades = await executeQuery(dataQuery, params)
    
    // Convertir estado de ENUM a boolean para la respuesta
    const unidadesFormateadas = unidades.map((unidad: any) => ({
      ...unidad,
      estado: unidad.estado === 'ACTIVO'
    }))
    
    // Calcular paginación
    const totalPaginas = Math.ceil(total / query.limit)
    
    return {
      success: true,
      data: unidadesFormateadas,
      pagination: {
        paginaActual: query.page,
        totalPaginas,
        totalRegistros: total,
        registrosPorPagina: query.limit
      }
    }
  } catch (error: any) {
    console.error('Error al obtener unidades de medida:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      data: { message: error.message }
    })
  }
})