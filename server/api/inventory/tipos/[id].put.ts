import { z } from 'zod'
import { executeQuery } from '../../../utils/database'

// Schema de validación para el body
const updateTipoSchema = z.object({
  codigo: z.string().min(1, 'El código es requerido').max(50, 'El código no puede exceder 50 caracteres'),
  nombre: z.string().min(1, 'El nombre es requerido').max(100, 'El nombre no puede exceder 100 caracteres'),
  descripcion: z.string().optional(),
  estado: z.boolean().default(true)
})

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    
    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID es requerido'
      })
    }
    
    // Validar body
    const body = await readBody(event)
    const data = updateTipoSchema.parse(body)
    
    // Verificar que el tipo existe
    const tipoExistente = await executeQuery(
      'SELECT id FROM inventario_tipos WHERE id = ?',
      [id]
    )
    
    if (tipoExistente.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de inventario no encontrado'
      })
    }
    
    // Verificar que el código no exista en otro registro
    const codigoExistente = await executeQuery(
      'SELECT id FROM inventario_tipos WHERE codigo = ? AND id != ?',
      [data.codigo, id]
    )
    
    if (codigoExistente.length > 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Ya existe otro tipo de inventario con este código'
      })
    }
    
    // Convertir estado boolean a ENUM
    const estadoEnum = data.estado ? 'ACTIVO' : 'INACTIVO'
    
    // Actualizar tipo
    await executeQuery(`
      UPDATE inventario_tipos 
      SET codigo = ?, nombre = ?, descripcion = ?, estado = ?, updated_at = NOW()
      WHERE id = ?
    `, [
      data.codigo,
      data.nombre,
      data.descripcion || null,
      estadoEnum,
      id
    ])
    
    // Obtener el tipo actualizado
    const tipoActualizado = await executeQuery(
      'SELECT id, codigo, nombre, descripcion, estado, created_at as fecha_creacion, updated_at as fecha_actualizacion FROM inventario_tipos WHERE id = ?',
      [id]
    )
    
    return {
      success: true,
      data: {
        ...tipoActualizado[0],
        estado: (tipoActualizado[0] as any).estado === 'ACTIVO'
      }
    }
  } catch (error: any) {
    console.error('Error al actualizar tipo de inventario:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})