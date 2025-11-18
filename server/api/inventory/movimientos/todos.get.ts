import { z } from 'zod'
import { executeQuery, executeQuerySingle } from '../../../utils/database'

// Schema de validación para query parameters
const querySchema = z.object({
  page: z.string().optional().transform(val => val ? parseInt(val) : 1),
  limit: z.string().optional().transform(val => val ? parseInt(val) : 10),
  inventario_id: z.string().optional(),
  tipo_movimiento_id: z.string().optional(),
  fecha_desde: z.string().optional(),
  fecha_hasta: z.string().optional()
})

export default defineEventHandler(async (event) => {
  try {
    // Validar query parameters
    const query = await getQuery(event)
    const { page, limit, inventario_id, tipo_movimiento_id, fecha_desde, fecha_hasta } = querySchema.parse(query)

    // Construir query base con JOINs
    let sqlQuery = `
      SELECT 
        im.id,
        im.inventario_id,
        im.tipo_movimiento_id,
        im.cantidad,
        im.precio_unitario,
        im.total,
        im.stock_anterior,
        im.stock_nuevo,
        im.motivo,
        ic.nombre as categoria_nombre,
        im.documento_referencia,
        im.usuario_id,
        u.name as usuario_nombre,
        im.fecha_movimiento,
        im.created_at,
        -- Datos del inventario
        i.codigo as inventario_codigo,
        i.nombre as inventario_nombre,
        -- Datos del tipo de movimiento
        tm.codigo as tipo_movimiento_codigo,
        tm.nombre as tipo_movimiento_nombre,
        tm.afecta_stock as tipo_movimiento_afecta_stock
      FROM inventario_movimientos im
      LEFT JOIN inventario i ON im.inventario_id = i.id
      LEFT JOIN inventario_categorias ic ON i.categoria_inventario_id = ic.id
      LEFT JOIN inventario_tipos_movimiento tm ON im.tipo_movimiento_id = tm.id
      LEFT JOIN users u ON im.usuario_id = u.id
    `

    const conditions: string[] = []
    const params: any[] = []

    // Aplicar filtros
    if (inventario_id) {
      conditions.push('im.inventario_id = ?')
      params.push(inventario_id)
    }

    if (tipo_movimiento_id) {
      conditions.push('im.tipo_movimiento_id = ?')
      params.push(tipo_movimiento_id)
    }

    if (fecha_desde) {
      conditions.push('DATE(im.fecha_movimiento) >= ?')
      params.push(fecha_desde)
    }

    if (fecha_hasta) {
      conditions.push('DATE(im.fecha_movimiento) <= ?')
      params.push(fecha_hasta)
    }

    // Agregar condiciones WHERE si existen
    if (conditions.length > 0) {
      sqlQuery += ' WHERE ' + conditions.join(' AND ')
    }

    // Contar total de registros
    const countQuery = sqlQuery.replace(
      /SELECT[\s\S]*?FROM/i,
      'SELECT COUNT(*) as total FROM'
    )
    const totalResult = await executeQuerySingle<{ total: number }>(countQuery, params)
    const total = totalResult?.total || 0

    // Agregar ordenamiento y paginación
    sqlQuery += ' ORDER BY im.fecha_movimiento DESC, im.created_at DESC'
    
    const offset = (page - 1) * limit
    sqlQuery += ` LIMIT ${limit} OFFSET ${offset}`

    // Ejecutar query principal
    const movimientos = await executeQuery(sqlQuery, params)

    // Transformar los datos para incluir las relaciones
    const movimientosTransformados = movimientos.map((mov: any) => ({
      id: mov.id,
      inventario_id: mov.inventario_id,
      tipo_movimiento_id: mov.tipo_movimiento_id,
      cantidad: mov.cantidad,
      precio_unitario: mov.precio_unitario,
      total: mov.total,
      stock_anterior: mov.stock_anterior,
      stock_nuevo: mov.stock_nuevo,
      categoria: mov.categoria_nombre,
      motivo: mov.motivo,
      documento_referencia: mov.documento_referencia,
      usuario_id: mov.usuario_id,
      usuario_nombre: mov.usuario_nombre,
      fecha_movimiento: mov.fecha_movimiento,
      created_at: mov.created_at,
      inventario: mov.inventario_codigo ? {
        id: mov.inventario_id,
        codigo: mov.inventario_codigo,
        nombre: mov.inventario_nombre
      } : null,
      tipo_movimiento: mov.tipo_movimiento_codigo ? {
        id: mov.tipo_movimiento_id,
        codigo: mov.tipo_movimiento_codigo,
        nombre: mov.tipo_movimiento_nombre,
        afecta_stock: mov.tipo_movimiento_afecta_stock
      } : null
    }))

    // Calcular información de paginación
    const totalPaginas = Math.ceil(total / limit)

    return {
      success: true,
      data: movimientosTransformados,
      pagination: {
        paginaActual: page,
        totalPaginas,
        totalRegistros: total,
        registrosPorPagina: limit
      }
    }

  } catch (error: any) {
    console.error('Error al obtener movimientos:', error)
    
    if (error.name === 'ZodError') {
      throw createError({
        statusCode: 400,
        statusMessage: 'Parámetros de consulta inválidos',
        data: { errors: error.errors }
      })
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})