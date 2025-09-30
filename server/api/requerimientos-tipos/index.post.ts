import { executeQuery } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

interface CrearRequerimientoTipoRequest {
  codigo: string
  nombre: string
  estado?: 'Activo' | 'Inactivo'
}

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event) as CrearRequerimientoTipoRequest

    // Validaciones básicas
    if (!body.codigo || !body.nombre) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Código y nombre son requeridos'
      })
    }

    // Validar que el código no exista
    const existingCode = await executeQuery(
      'SELECT id FROM requerimientos_tipos WHERE codigo = ?',
      [body.codigo]
    )

    if (existingCode.length > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'Ya existe un tipo de requerimiento con este código'
      })
    }

    // Validar que el nombre no exista
    const existingName = await executeQuery(
      'SELECT id FROM requerimientos_tipos WHERE nombre = ?',
      [body.nombre]
    )

    if (existingName.length > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'Ya existe un tipo de requerimiento con este nombre'
      })
    }

    // Crear el nuevo tipo de requerimiento
    const id = uuidv4()
    const estado = body.estado || 'Activo'

    await executeQuery(
      `INSERT INTO requerimientos_tipos (id, codigo, nombre, estado) 
       VALUES (?, ?, ?, ?)`,
      [id, body.codigo, body.nombre, estado]
    )

    // Obtener el registro creado
    const nuevoTipo = await executeQuery(
      'SELECT * FROM requerimientos_tipos WHERE id = ?',
      [id]
    )

    return nuevoTipo[0]
  } catch (error: any) {
    console.error('Error al crear tipo de requerimiento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})