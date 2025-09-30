import { z } from 'zod'
import { executeQuery } from '../../../utils/database'

// Schema de validación para el body
const updateCategoriaSchema = z.object({
  codigo: z.string().min(1, 'El código es requerido').max(50, 'El código no puede exceder 50 caracteres'),
  nombre: z.string().min(1, 'El nombre es requerido').max(100, 'El nombre no puede exceder 100 caracteres'),
  descripcion: z.string().optional(),
  estado: z.boolean().default(true)
})

export default defineEventHandler(async (event) => {
  try {
    // Obtener ID del parámetro
    const id = getRouterParam(event, 'id')
    
    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID es requerido'
      })
    }
    
    // Validar body
    const body = await readBody(event)
    const data = updateCategoriaSchema.parse(body)
    
    // Verificar que la categoría existe
    const existingCategoria = await executeQuery(
      'SELECT id FROM inventario_categorias WHERE id = ?',
      [id]
    )
    
    if (existingCategoria.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Categoría de inventario no encontrada'
      })
    }
    
    // Verificar que el código no esté en uso por otra categoría
    const duplicateCategoria = await executeQuery(
      'SELECT id FROM inventario_categorias WHERE codigo = ? AND id != ?',
      [data.codigo, id]
    )
    
    if (duplicateCategoria.length > 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Ya existe otra categoría de inventario con este código'
      })
    }
    
    // Actualizar categoría
    await executeQuery(`
      UPDATE inventario_categorias 
      SET codigo = ?, nombre = ?, descripcion = ?, estado = ?, updated_at = NOW()
      WHERE id = ?
    `, [
      data.codigo,
      data.nombre,
      data.descripcion || null,
      data.estado ? 'ACTIVO' : 'INACTIVO',
      id
    ])
    
    // Obtener la categoría actualizada
    const categoriaActualizada = await executeQuery(
      'SELECT id, codigo, nombre, descripcion, estado, created_at as fecha_creacion, updated_at as fecha_actualizacion FROM inventario_categorias WHERE id = ?',
      [id]
    )
    
    return {
      success: true,
      data: {
        ...categoriaActualizada[0],
        estado: (categoriaActualizada[0] as any).estado === 'ACTIVO'
      }
    }
  } catch (error: any) {
    console.error('Error al actualizar categoría de inventario:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})