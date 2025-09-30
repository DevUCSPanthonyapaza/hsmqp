import { executeQuery } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

interface CrearDocumentoTipoRequest {
  codigo: string
  nombre: string
  categoria: 'Recibido' | 'Emitido'
  estado?: 'Activo' | 'Inactivo'
}

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event) as CrearDocumentoTipoRequest

    // Validaciones básicas
    if (!body.codigo || !body.nombre || !body.categoria) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Código, nombre y categoría son requeridos'
      })
    }

    // Validar que el código no exista
    const existingCode = await executeQuery(
      'SELECT id FROM documentos_tipos WHERE codigo = ?',
      [body.codigo]
    )

    if (existingCode.length > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'Ya existe un tipo de documento con este código'
      })
    }

    // Validar que el nombre no exista en la misma categoría
    const existingName = await executeQuery(
      'SELECT id FROM documentos_tipos WHERE nombre = ? AND categoria = ?',
      [body.nombre, body.categoria]
    )

    if (existingName.length > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'Ya existe un tipo de documento con este nombre en la misma categoría'
      })
    }

    // Crear el nuevo tipo de documento
    const id = uuidv4()
    const estado = body.estado || 'Activo'

    await executeQuery(
      `INSERT INTO documentos_tipos (id, codigo, nombre, categoria, estado) 
       VALUES (?, ?, ?, ?, ?)`,
      [id, body.codigo, body.nombre, body.categoria, estado]
    )

    // Obtener el registro creado
    const nuevoTipo = await executeQuery(
      'SELECT * FROM documentos_tipos WHERE id = ?',
      [id]
    )

    return nuevoTipo[0]
  } catch (error: any) {
    console.error('Error al crear tipo de documento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})