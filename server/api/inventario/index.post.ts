import { z } from 'zod'
import { executeQuery } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

const createInventarioSchema = z.object({
  codigo: z.string().min(1, 'El código es requerido'),
  nombre: z.string().min(1, 'El nombre es requerido'),
  descripcion: z.string().optional(),
  tipo_inventario_id: z.string().uuid().optional(),
  categoria_inventario_id: z.string().uuid().optional(),
  unidad_medida_id: z.string().uuid().optional(),
  ubicacion_id: z.string().uuid().optional(),
  stock_minimo: z.number().min(0, 'El stock mínimo debe ser mayor o igual a 0'),
  stock_maximo: z.number().min(0, 'El stock máximo debe ser mayor o igual a 0'),
  stock_actual: z.number().min(0, 'El stock actual debe ser mayor o igual a 0'),
  precio_unitario: z.number().min(0, 'El precio unitario debe ser mayor o igual a 0'),
  observaciones: z.string().optional(),
  estado: z.enum(['ACTIVO', 'INACTIVO']).default('ACTIVO')
})

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const validatedData = createInventarioSchema.parse(body)

    // Verificar que el código no exista
    const existingInventario = await executeQuery(
      'SELECT id FROM inventario WHERE codigo = ?',
      [validatedData.codigo]
    )

    if (existingInventario.length > 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El código de inventario ya existe'
      })
    }

    // Validar que stock_maximo >= stock_minimo
    if (validatedData.stock_maximo < validatedData.stock_minimo) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El stock máximo debe ser mayor o igual al stock mínimo'
      })
    }

    // Validar que las referencias existan si se proporcionan
    if (validatedData.tipo_inventario_id) {
      const tipoExists = await executeQuery(
        'SELECT id FROM inventario_tipos WHERE id = ? AND estado = ?',
        [validatedData.tipo_inventario_id, 'ACTIVO']
      )
      if (tipoExists.length === 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'El tipo de inventario especificado no existe o está inactivo'
        })
      }
    }

    if (validatedData.categoria_inventario_id) {
      const categoriaExists = await executeQuery(
        'SELECT id FROM inventario_categorias WHERE id = ? AND estado = ?',
        [validatedData.categoria_inventario_id, 'ACTIVO']
      )
      if (categoriaExists.length === 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'La categoría de inventario especificada no existe o está inactiva'
        })
      }
    }

    if (validatedData.unidad_medida_id) {
      const unidadExists = await executeQuery(
        'SELECT id FROM inventario_unidades_medida WHERE id = ? AND estado = ?',
        [validatedData.unidad_medida_id, 'ACTIVO']
      )
      if (unidadExists.length === 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'La unidad de medida especificada no existe o está inactiva'
        })
      }
    }

    if (validatedData.ubicacion_id) {
      const ubicacionExists = await executeQuery(
        'SELECT id FROM inventario_ubicaciones WHERE id = ? AND estado = ?',
        [validatedData.ubicacion_id, 'ACTIVO']
      )
      if (ubicacionExists.length === 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'La ubicación especificada no existe o está inactiva'
        })
      }
    }

    // Crear el inventario
    const id = uuidv4()
    const now = new Date().toISOString().slice(0, 19).replace('T', ' ')

    await executeQuery(`
      INSERT INTO inventario (
        id, codigo, nombre, descripcion, tipo_inventario_id, categoria_inventario_id,
        unidad_medida_id, ubicacion_id, stock_minimo, stock_maximo, stock_actual,
        precio_unitario, observaciones, estado, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `, [
      id,
      validatedData.codigo,
      validatedData.nombre,
      validatedData.descripcion || null,
      validatedData.tipo_inventario_id || null,
      validatedData.categoria_inventario_id || null,
      validatedData.unidad_medida_id || null,
      validatedData.ubicacion_id || null,
      validatedData.stock_minimo,
      validatedData.stock_maximo,
      validatedData.stock_actual,
      validatedData.precio_unitario,
      validatedData.observaciones || null,
      validatedData.estado,
      now,
      now
    ])

    // Obtener el inventario creado con sus relaciones
    const inventarioCreado = await executeQuery(`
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
    `, [id])

    const inventario = inventarioCreado[0] as any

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
      },
      message: 'Inventario creado exitosamente'
    }
  } catch (error: any) {
    console.error('Error al crear inventario:', error)
    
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