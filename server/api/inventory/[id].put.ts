import { z } from 'zod'
import { executeQuery } from '../../utils/database'

const paramsSchema = z.object({
  id: z.string().uuid('ID de inventario inválido')
})

const updateInventarioSchema = z.object({
  codigo: z.string().min(1, 'El código es requerido').optional(),
  nombre: z.string().min(1, 'El nombre es requerido').optional(),
  descripcion: z.string().optional(),
  tipo_inventario_id: z.string().uuid().optional().nullable(),
  categoria_inventario_id: z.string().uuid().optional().nullable(),
  unidad_medida_id: z.string().uuid().optional().nullable(),
  ubicacion_id: z.string().uuid().optional().nullable(),
  stock_minimo: z.number().min(0, 'El stock mínimo debe ser mayor o igual a 0').optional(),
  stock_maximo: z.number().min(0, 'El stock máximo debe ser mayor o igual a 0').optional(),
  stock_actual: z.number().min(0, 'El stock actual debe ser mayor o igual a 0').optional(),
  precio_unitario: z.number().min(0, 'El precio unitario debe ser mayor o igual a 0').optional(),
  observaciones: z.string().optional(),
  estado: z.enum(['ACTIVO', 'INACTIVO']).optional()
})

export default defineEventHandler(async (event) => {
  try {
    const params = await getValidatedRouterParams(event, paramsSchema.parse)
    const body = await readBody(event)
    
    const validatedData = updateInventarioSchema.parse(body)

    // Verificar que el inventario existe
    const existingInventario = await executeQuery(
      'SELECT * FROM inventario WHERE id = ?',
      [params.id]
    )

    if (existingInventario.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Inventario no encontrado'
      })
    }

    const currentInventario = existingInventario[0] as any

    // Verificar que el código no exista en otro inventario
    if (validatedData.codigo && validatedData.codigo !== currentInventario.codigo) {
      const codeExists = await executeQuery(
        'SELECT id FROM inventario WHERE codigo = ? AND id != ?',
        [validatedData.codigo, params.id]
      )

      if (codeExists.length > 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'El código de inventario ya existe'
        })
      }
    }

    // Validar que stock_maximo >= stock_minimo
    const stockMinimo = validatedData.stock_minimo ?? currentInventario.stock_minimo
    const stockMaximo = validatedData.stock_maximo ?? currentInventario.stock_maximo
    
    if (stockMaximo < stockMinimo) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El stock máximo debe ser mayor o igual al stock mínimo'
      })
    }

    // Validar que las referencias existan si se proporcionan
    if (validatedData.tipo_inventario_id) {
      const tipoExists = await executeQuery(
        'SELECT id FROM inventario_tipos WHERE id = ?',
        [validatedData.tipo_inventario_id]
      )
      if (tipoExists.length === 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'El tipo de inventario especificado no existe'
        })
      }
    }

    if (validatedData.categoria_inventario_id) {
      const categoriaExists = await executeQuery(
        'SELECT id FROM inventario_categorias WHERE id = ?',
        [validatedData.categoria_inventario_id]
      )
      if (categoriaExists.length === 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'La categoría de inventario especificada no existe'
        })
      }
    }

    if (validatedData.unidad_medida_id) {
      const unidadExists = await executeQuery(
        'SELECT id FROM inventario_unidades_medida WHERE id = ?',
        [validatedData.unidad_medida_id]
      )
      if (unidadExists.length === 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'La unidad de medida especificada no existe'
        })
      }
    }

    if (validatedData.ubicacion_id) {
      const ubicacionExists = await executeQuery(
        'SELECT id FROM inventario_ubicaciones WHERE id = ?',
        [validatedData.ubicacion_id]
      )
      if (ubicacionExists.length === 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'La ubicación especificada no existe'
        })
      }
    }

    // Construir la consulta de actualización dinámicamente
    const updateFields: string[] = []
    const updateValues: any[] = []

    Object.entries(validatedData).forEach(([key, value]) => {
      if (value !== undefined && value !== null) {
        // Mapear los nombres de campos si es necesario
        const fieldName = key === 'estado' ? 'estado' : key
        updateFields.push(`${fieldName} = ?`)
        updateValues.push(value)
      }
    })

    if (updateFields.length === 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'No se proporcionaron campos para actualizar'
      })
    }

    // Agregar updated_at con formato correcto para MySQL
    const now = new Date()
    const mysqlDateTime = now.toISOString().slice(0, 19).replace('T', ' ')
    
    updateFields.push('updated_at = ?')
    updateValues.push(mysqlDateTime)
    updateValues.push(params.id)


    await executeQuery(
      `UPDATE inventario SET ${updateFields.join(', ')} WHERE id = ?`,
      updateValues
    )

    // Obtener el inventario actualizado con sus relaciones
    const inventarioActualizado = await executeQuery(`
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

    if (inventarioActualizado.length === 0) {
      throw createError({
        statusCode: 500,
        statusMessage: 'No se pudo recuperar el inventario actualizado'
      })
    }

    const inventario = inventarioActualizado[0] as any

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
      message: 'Inventario actualizado exitosamente'
    }
  } catch (error: any) {
    console.error('Error al actualizar inventario:', error)
    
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