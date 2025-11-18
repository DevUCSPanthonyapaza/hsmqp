import { z } from 'zod'
import { executeQuery } from '../../utils/database'

const paramsSchema = z.object({
  id: z.string().uuid('ID de inventario inválido')
})

export default defineEventHandler(async (event) => {
  try {
    const params = await getValidatedRouterParams(event, paramsSchema.parse)

    const inventarioResult = await executeQuery(`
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
      WHERE i.id = ?
    `, [params.id])

    if (inventarioResult.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Inventario no encontrado'
      })
    }

    const inventario = inventarioResult[0] as any

    return {
      success: true,
      data: {
        id: inventario.id,
        codigo: inventario.codigo,
        nombre: inventario.nombre,
        descripcion: inventario.descripcion,
        tipo_inventario_id: inventario.tipo_inventario_id,
        categoria_inventario_id: inventario.categoria_inventario_id,
        unidad_medida_id: inventario.unidad_medida_id,
        ubicacion_id: inventario.ubicacion_id,
        stock_minimo: inventario.stock_minimo,
        stock_maximo: inventario.stock_maximo,
        stock_actual: inventario.stock_actual,
        precio_unitario: parseFloat(inventario.precio_unitario),
        observaciones: inventario.observaciones,
        estado: inventario.estado,
        created_at: inventario.created_at,
        updated_at: inventario.updated_at,
        tipo_inventario: inventario.tipo_codigo ? {
          id: inventario.tipo_inventario_id,
          codigo: inventario.tipo_codigo,
          nombre: inventario.tipo_nombre
        } : null,
        categoria_inventario: inventario.categoria_codigo ? {
          id: inventario.categoria_inventario_id,
          codigo: inventario.categoria_codigo,
          nombre: inventario.categoria_nombre
        } : null,
        unidad_medida: inventario.unidad_codigo ? {
          id: inventario.unidad_medida_id,
          codigo: inventario.unidad_codigo,
          nombre: inventario.unidad_nombre,
          abreviatura: inventario.unidad_abreviatura
        } : null,
        ubicacion: inventario.ubicacion_codigo ? {
          id: inventario.ubicacion_id,
          codigo: inventario.ubicacion_codigo,
          nombre: inventario.ubicacion_nombre
        } : null
      }
    }
  } catch (error: any) {
    console.error('Error al obtener inventario:', error)
    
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