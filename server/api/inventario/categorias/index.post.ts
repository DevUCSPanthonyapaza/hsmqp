import { z } from 'zod'
import { executeQuery } from '../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

// Schema de validación para el body
const createCategoriaSchema = z.object({
  codigo: z.string().min(1, 'El código es requerido').max(50, 'El código no puede exceder 50 caracteres'),
  nombre: z.string().min(1, 'El nombre es requerido').max(100, 'El nombre no puede exceder 100 caracteres'),
  descripcion: z.string().optional(),
  estado: z.boolean().default(true)
})

export default defineEventHandler(async (event) => {
  try {
    // Validar body
    const body = await readBody(event)
    const data = createCategoriaSchema.parse(body)
    
    // Verificar que el código no exista
    const existingCategoria = await executeQuery(
      'SELECT id FROM inventario_categorias WHERE codigo = ?',
      [data.codigo]
    )
    
    if (existingCategoria.length > 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Ya existe una categoría con este código'
      })
    }
    
    // Generar UUID
    const id = uuidv4()
    
    // Insertar nueva categoría
    await executeQuery(`
      INSERT INTO inventario_categorias (id, codigo, nombre, descripcion, estado, created_at, updated_at)
      VALUES (?, ?, ?, ?, ?, NOW(), NOW())
    `, [
      id,
      data.codigo,
      data.nombre,
      data.descripcion || null,
      data.estado ? 'ACTIVO' : 'INACTIVO'
    ])
    
    // Obtener la categoría creada
    const nuevaCategoria = await executeQuery(
      'SELECT id, codigo, nombre, descripcion, estado, created_at as fecha_creacion, updated_at as fecha_actualizacion FROM inventario_categorias WHERE id = ?',
      [id]
    )
    
    return {
      success: true,
      data: {
        ...nuevaCategoria[0],
        estado: (nuevaCategoria[0] as any).estado === 'ACTIVO'
      }
    }
  } catch (error: any) {
    console.error('Error al crear categoría de inventario:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})