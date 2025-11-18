import { z } from 'zod'
import { executeQuery } from '../../../utils/database'

const paramsSchema = z.object({
  id: z.string().uuid('ID de inventario inválido')
})

const querySchema = z.object({
  page: z.string().optional().default('1'),
  limit: z.string().optional().default('10'),
  tipo_movimiento_id: z.string().optional(),
  fecha_desde: z.string().optional(),
  fecha_hasta: z.string().optional()
})

export default defineEventHandler(async (event) => {
  try {
    const params = await getValidatedRouterParams(event, paramsSchema.parse)
    const query = await getValidatedQuery(event, querySchema.parse)
    
    const page = parseInt(query.page)
    const limit = parseInt(query.limit)
    const offset = (page - 1) * limit

    // Verificar que el inventario existe
    const inventarioExists = await executeQuery(
      'SELECT id FROM inventario WHERE id = ?',
      [params.id]
    )

    if (inventarioExists.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Inventario no encontrado'
      })
    }

    // Construir condiciones WHERE
    const conditions: string[] = ['im.inventario_id = ?']
    const queryParams: any[] = [params.id]
    let paramIndex = 2

    if (query.tipo_movimiento_id) {
      conditions.push(`im.tipo_movimiento_id = $${paramIndex}`)
      queryParams.push(query.tipo_movimiento_id)
      paramIndex++
    }

    if (query.fecha_desde) {
      conditions.push(`DATE(im.fecha_movimiento) >= $${paramIndex}`)
      queryParams.push(query.fecha_desde)
      paramIndex++
    }

    if (query.fecha_hasta) {
      conditions.push(`DATE(im.fecha_movimiento) <= $${paramIndex}`)
      queryParams.push(query.fecha_hasta)
      paramIndex++
    }

    const whereClause = `WHERE ${conditions.join(' AND ')}`

    // Consulta principal
    const movimientosQuery = `
      SELECT 
        im.*,
        tm.codigo as tipo_codigo,
        tm.nombre as tipo_nombre,
        tm.afecta_stock
      FROM inventario_movimientos im
      LEFT JOIN inventario_tipos_movimiento tm ON im.tipo_movimiento_id = tm.id
      ${whereClause}
      ORDER BY im.fecha_movimiento DESC, im.created_at DESC
      LIMIT $${paramIndex} OFFSET $${paramIndex + 1}
    `

    // Consulta para contar total
    const countQuery = `
      SELECT COUNT(*) as total
      FROM inventario_movimientos im
      ${whereClause}
    `

    // Ejecutar consultas
    const [movimientosResult, countResult] = await Promise.all([
      executeQuery(movimientosQuery, [...queryParams, limit, offset]),
      executeQuery(countQuery, queryParams)
    ])

    const movimientos = movimientosResult.map((row: any) => ({
      id: row.id,
      inventario_id: row.inventario_id,
      tipo_movimiento_id: row.tipo_movimiento_id,
      cantidad: row.cantidad,
      precio_unitario: parseFloat(row.precio_unitario),
      total: parseFloat(row.total),
      stock_anterior: row.stock_anterior,
      stock_nuevo: row.stock_nuevo,
      motivo: row.motivo,
      documento_referencia: row.documento_referencia,
      usuario_id: row.usuario_id,
      fecha_movimiento: row.fecha_movimiento,
      created_at: row.created_at,
      tipo_movimiento: row.tipo_codigo ? {
        id: row.tipo_movimiento_id,
        codigo: row.tipo_codigo,
        nombre: row.tipo_nombre,
        afecta_stock: row.afecta_stock
      } : null
    }))

    const total = parseInt((countResult[0] as any).total)
    const totalPaginas = Math.ceil(total / limit)

    return {
      success: true,
      data: movimientos,
      pagination: {
        paginaActual: page,
        totalPaginas,
        totalRegistros: total,
        registrosPorPagina: limit
      }
    }
  } catch (error: any) {
    console.error('Error al obtener movimientos:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      data: { message: error.message }
    })
  }
})