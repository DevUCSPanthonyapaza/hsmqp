import { z } from 'zod'
import { executeQuery } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

const createInventarioSchema = z.object({
  codigo: z.string().min(1, 'El código es requerido'),
  nombre: z.string().min(1, 'El nombre es requerido'),
  descripcion: z.string().optional(),
  tipo_inventario_id: z.string().uuid().optional().nullable(),
  categoria_inventario_id: z.string().uuid().optional().nullable(),
  unidad_medida_id: z.string().uuid().optional().nullable(),
  ubicacion_id: z.string().uuid().optional().nullable(),
  stock_minimo: z.number().min(0, 'El stock mínimo debe ser mayor o igual a 0'),
  stock_maximo: z.number().min(0, 'El stock máximo debe ser mayor o igual a 0'),
  stock_actual: z.number().min(0, 'El stock actual debe ser mayor o igual a 0'),
  precio_unitario: z.number().min(0, 'El precio unitario debe ser mayor o igual a 0'),
  observaciones: z.string().optional()
})

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)

    // Validar datos de entrada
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

    // Validar que stock_actual esté entre stock_minimo y stock_maximo
    if (validatedData.stock_actual < validatedData.stock_minimo || 
        validatedData.stock_actual > validatedData.stock_maximo) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El stock actual debe estar entre el stock mínimo y máximo'
      })
    }

    // Crear el inventario
    const id = uuidv4()
    const now = new Date().toISOString()
    
    await executeQuery(`
      INSERT INTO inventario (
        id, codigo, nombre, descripcion, tipo_inventario_id, categoria_inventario_id,
        unidad_medida_id, ubicacion_id, stock_minimo, stock_maximo, stock_actual,
        precio_unitario, observaciones, estado, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'ACTIVO', NOW(), NOW())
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
      validatedData.observaciones || null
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
    

    if (inventarioCreado.length === 0) {
      throw createError({
        statusCode: 500,
        statusMessage: 'No se pudo recuperar el inventario creado'
      })
    }
    
    const inventario = inventarioCreado[0] as any

    return {
      success: true,
      data: {
        id: inventario.id,
        codigo: inventario.codigo,
        nombre: inventario.nombre,
        descripcion: inventario.descripcion,
        tipo_id: inventario.tipo_inventario_id,
        categoria_id: inventario.categoria_inventario_id,
        unidad_medida_id: inventario.unidad_medida_id,
        ubicacion_id: inventario.ubicacion_id,
        stock_minimo: parseFloat(inventario.stock_minimo),
        stock_maximo: parseFloat(inventario.stock_maximo),
        stock_actual: parseFloat(inventario.stock_actual),
        precio_unitario: parseFloat(inventario.precio_unitario),
        observaciones: inventario.observaciones,
        estado: inventario.estado,
        created_at: inventario.created_at,
        updated_at: inventario.updated_at,
        tipo: inventario.tipo_codigo ? {
          id: inventario.tipo_inventario_id,
          codigo: inventario.tipo_codigo,
          nombre: inventario.tipo_nombre
        } : null,
        categoria: inventario.categoria_codigo ? {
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
    
    // Manejar errores de validación de Zod
    if (error.errors) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Datos de entrada inválidos',
        data: { errors: error.errors }
      })
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      data: { message: error.message }
    })
  }
})