import { z } from 'zod'
import { executeQuery } from '../../utils/database'

const querySchema = z.object({
  page: z.string().optional().default('1'),
  limit: z.string().optional().default('10'),
  codigo: z.string().optional(),
  nombre: z.string().optional(),
  tipo_inventario_id: z.string().optional(),
  categoria_inventario_id: z.string().optional(),
  ubicacion_id: z.string().optional(),
  estado: z.string().optional(),
  stock_bajo: z.string().optional()
})

export default defineEventHandler(async (event) => {
  try {
    const query = await getValidatedQuery(event, querySchema.parse)
    const page = parseInt(query.page)
    const limit = parseInt(query.limit)
    const offset = (page - 1) * limit

    // Construir condiciones WHERE
    const conditions: string[] = []
    const params: any[] = []

    if (query.codigo) {
      conditions.push(`i.codigo LIKE ?`)
      params.push(`%${query.codigo}%`)
    }

    if (query.nombre) {
      conditions.push(`i.nombre LIKE ?`)
      params.push(`%${query.nombre}%`)
    }

    if (query.tipo_inventario_id) {
      conditions.push(`i.tipo_inventario_id = ?`)
      params.push(query.tipo_inventario_id)
    }

    if (query.categoria_inventario_id) {
      conditions.push(`i.categoria_inventario_id = ?`)
      params.push(query.categoria_inventario_id)
    }

    if (query.ubicacion_id) {
      conditions.push(`i.ubicacion_id = ?`)
      params.push(query.ubicacion_id)
    }

    if (query.estado !== undefined) {
      conditions.push(`i.estado = ?`)
      params.push(query.estado)
    }

    if (query.stock_bajo === 'true') {
      conditions.push(`i.stock_actual <= i.stock_minimo`)
    }

    const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : ''

    // Consulta principal con joins
    const inventariosQuery = `
      SELECT 
        i.*,
        ti.codigo as tipo_codigo,
        ti.nombre as tipo_nombre,
        ci.codigo as categoria_codigo,
        ci.nombre as categoria_nombre,
        um.codigo as unidad_codigo,
        um.nombre as unidad_nombre,
        um.abreviatura as unidad_abreviatura,
        u.codigo as ubicacion_codigo,
        u.nombre as ubicacion_nombre
      FROM inventario i
      LEFT JOIN inventario_tipos ti ON i.tipo_inventario_id = ti.id
      LEFT JOIN inventario_categorias ci ON i.categoria_inventario_id = ci.id
      LEFT JOIN inventario_unidades_medida um ON i.unidad_medida_id = um.id
      LEFT JOIN inventario_ubicaciones u ON i.ubicacion_id = u.id
      ${whereClause}
      ORDER BY i.created_at DESC
      LIMIT ? OFFSET ?
    `

    // Consulta para contar total
    const countQuery = `
      SELECT COUNT(*) as total
      FROM inventario i
      ${whereClause}
    `

    // Ejecutar consultas
    const [inventariosResult, countResult] = await Promise.all([
      executeQuery(inventariosQuery, [...params, limit.toString(), offset.toString()]),
      executeQuery(countQuery, params)
    ])

    const inventarios = inventariosResult.map((row: any) => ({
      id: row.id,
      codigo: row.codigo,
      nombre: row.nombre,
      descripcion: row.descripcion,
      tipo_inventario_id: row.tipo_inventario_id,
      categoria_inventario_id: row.categoria_inventario_id,
      unidad_medida_id: row.unidad_medida_id,
      ubicacion_id: row.ubicacion_id,
      stock_minimo: row.stock_minimo,
      stock_maximo: row.stock_maximo,
      stock_actual: row.stock_actual,
      precio_unitario: parseFloat(row.precio_unitario),
      observaciones: row.observaciones,
      estado: row.estado,
      created_at: row.created_at,
      updated_at: row.updated_at,
      tipo_inventario: row.tipo_codigo ? {
        id: row.tipo_inventario_id,
        codigo: row.tipo_codigo,
        nombre: row.tipo_nombre
      } : null,
      categoria_inventario: row.categoria_codigo ? {
        id: row.categoria_inventario_id,
        codigo: row.categoria_codigo,
        nombre: row.categoria_nombre
      } : null,
      unidad_medida: row.unidad_codigo ? {
        id: row.unidad_medida_id,
        codigo: row.unidad_codigo,
        nombre: row.unidad_nombre,
        abreviatura: row.unidad_abreviatura
      } : null,
      ubicacion: row.ubicacion_codigo ? {
        id: row.ubicacion_id,
        codigo: row.ubicacion_codigo,
        nombre: row.ubicacion_nombre
      } : null
    }))

    const total = parseInt((countResult[0] as any).total)
    const totalPaginas = Math.ceil(total / limit)

    return {
      success: true,
      data: inventarios,
      pagination: {
        paginaActual: page,
        totalPaginas,
        totalRegistros: total,
        registrosPorPagina: limit
      }
    }
  } catch (error: any) {
    console.error('Error al obtener inventarios:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      data: { message: error.message }
    })
  }
})