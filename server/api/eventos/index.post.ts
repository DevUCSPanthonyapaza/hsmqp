import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)

    // Validaciones
    if (!body.codigo_tipo_evento || !body.asunto || !body.fecha) {
      return {
        success: false,
        message: 'Tipo de evento, asunto y fecha son requeridos'
      }
    }

    // Verificar que el tipo de evento existe
    const tipoEvento = await executeQuery(
      'SELECT id, codigo_evento, tipo_evento FROM evento_tipo WHERE codigo_evento = ? AND estado = "ACTIVO"',
      [body.codigo_tipo_evento]
    )

    if (tipoEvento.length === 0) {
      return {
        success: false,
        message: 'El tipo de evento seleccionado no existe o está inactivo'
      }
    }

    const id = uuidv4()

    // Insertar evento con datos del tipo "quemados"
    await executeQuery(`
      INSERT INTO evento (
        id, codigo_tipo_evento, tipo_evento, asunto, descripcion, 
        fecha, lugar, inicio, finalizado, organizado_por, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
    `, [
      id,
      tipoEvento[0].codigo_evento, // Guardamos el código del evento, no el UUID
      tipoEvento[0].tipo_evento, // Quemamos el nombre del tipo
      body.asunto,
      body.descripcion || null,
      body.fecha,
      body.lugar || null,
      body.inicio || null,
      body.finalizado || null,
      body.organizado_por || null
    ])

    return {
      success: true,
      message: 'Evento creado exitosamente',
      data: { 
        id,
        enlace_publico: `/evento/${id}`,
        codigo_tipo: tipoEvento[0].codigo_evento
      }
    }

  } catch (error) {
    console.error('Error al crear evento:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})