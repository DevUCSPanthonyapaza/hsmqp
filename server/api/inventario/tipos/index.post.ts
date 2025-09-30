import { z } from 'zod'
import { executeQuery } from '../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

// Schema de validación para el body
const createTipoSchema = z.object({
  codigo: z.string().min(1, 'El código es requerido').max(50, 'El código no puede exceder 50 caracteres'),
  nombre: z.string().min(1, 'El nombre es requerido').max(100, 'El nombre no puede exceder 100 caracteres'),
  descripcion: z.string().optional(),
  estado: z.boolean().default(true)
})

export default defineEventHandler(async (event) => {
  try {
    // Validar body
    const body = await readBody(event)
    const data = createTipoSchema.parse(body)
    
    // Verificar que el código no exista
    const existingTipo = await executeQuery(
      'SELECT id FROM inventario_tipos WHERE codigo = ?',
      [data.codigo]
    )
    
    if (existingTipo.length > 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Ya existe un tipo de inventario con este código'
      })
    }
    
    // Generar ID
    const id = uuidv4()
    
    // Convertir estado boolean a ENUM
    const estadoEnum = data.estado ? 'ACTIVO' : 'INACTIVO'
    
    // Insertar nuevo tipo
    await executeQuery(`
      INSERT INTO inventario_tipos (id, codigo, nombre, descripcion, estado, created_at, updated_at)
      VALUES (?, ?, ?, ?, ?, NOW(), NOW())
    `, [
      id,
      data.codigo,
      data.nombre,
      data.descripcion || null,
      estadoEnum
    ])
    
    // Obtener el tipo creado
    const nuevoTipo = await executeQuery(
      'SELECT id, codigo, nombre, descripcion, estado, created_at as fecha_creacion, updated_at as fecha_actualizacion FROM inventario_tipos WHERE id = ?',
      [id]
    )
    
    return {
      success: true,
      data: {
        ...nuevoTipo[0],
        estado: (nuevoTipo[0] as any).estado === 'ACTIVO'
      }
    }
  } catch (error: any) {
    console.error('Error al crear tipo de inventario:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})