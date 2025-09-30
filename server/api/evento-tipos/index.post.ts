import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)

    // Validaciones
    if (!body.codigo_evento || !body.tipo_evento || !body.descripcion) {
      return {
        success: false,
        message: 'Código, tipo y descripción son requeridos'
      }
    }

    // Verificar código único
    const existing = await executeQuery(
      'SELECT id FROM evento_tipo WHERE codigo_evento = ? LIMIT 1',
      [body.codigo_evento]
    )

    if (existing.length > 0) {
      return {
        success: false,
        message: 'Ya existe un tipo de evento con este código'
      }
    }

    const id = uuidv4()

    await executeQuery(`
      INSERT INTO evento_tipo (
        id, codigo_evento, tipo_evento, descripcion, estado, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, NOW(), NOW())
    `, [
      id,
      body.codigo_evento,
      body.tipo_evento,
      body.descripcion,
      body.estado || 'ACTIVO'
    ])

    return {
      success: true,
      message: 'Tipo de evento creado exitosamente',
      data: { id }
    }

  } catch (error) {
    console.error('Error al crear tipo de evento:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})