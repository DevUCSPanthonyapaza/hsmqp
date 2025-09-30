import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    if (!id) {
      return {
        success: false,
        message: 'ID del evento es requerido'
      }
    }

    // Validaciones
    if (!body.codigo_tipo_evento || !body.asunto || !body.fecha) {
      return {
        success: false,
        message: 'Tipo de evento, asunto y fecha son requeridos'
      }
    }

    // Verificar que el evento existe
    const existingEvento = await executeQuery(
      'SELECT id FROM evento WHERE id = ? LIMIT 1',
      [id]
    )

    if (existingEvento.length === 0) {
      return {
        success: false,
        message: 'Evento no encontrado'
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

    // Actualizar evento con datos del tipo "quemados"
    await executeQuery(`
      UPDATE evento SET
        codigo_tipo_evento = ?,
        tipo_evento = ?,
        asunto = ?,
        descripcion = ?,
        fecha = ?,
        lugar = ?,
        inicio = ?,
        finalizado = ?,
        organizado_por = ?,
        updated_at = NOW()
      WHERE id = ?
    `, [
      tipoEvento[0].codigo_evento, // Guardamos el código del evento, no el UUID
      tipoEvento[0].tipo_evento, // Actualizamos el nombre del tipo
      body.asunto,
      body.descripcion || null,
      body.fecha,
      body.lugar || null,
      body.inicio || null,
      body.finalizado || null,
      body.organizado_por || null,
      id
    ])

    return {
      success: true,
      message: 'Evento actualizado exitosamente'
    }

  } catch (error) {
    console.error('Error al actualizar evento:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})