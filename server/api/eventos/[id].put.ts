// server/api/eventos/[id].put.ts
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

    // Validaciones básicas
    if (!body.asunto || !body.fecha) {
      return {
        success: false,
        message: 'Asunto y fecha son requeridos'
      }
    }

    // Verificar que el evento existe
    const existingEvento = await executeQuery(
      'SELECT id FROM eventos WHERE id = ? LIMIT 1',
      [id]
    )

    if (existingEvento.length === 0) {
      return {
        success: false,
        message: 'Evento no encontrado'
      }
    }

    // Verificar que el tipo de evento existe si se proporciona
    if (body.codigo_tipo_evento) {
      const tipoEvento = await executeQuery(
        'SELECT codigo_evento, tipo_evento FROM evento_tipo WHERE codigo_evento = ? AND estado = "ACTIVO"',
        [body.codigo_tipo_evento]
      )

      if (tipoEvento.length === 0) {
        return {
          success: false,
          message: 'El tipo de evento seleccionado no existe o está inactivo'
        }
      }
    }

    // Construir la consulta de actualización dinámicamente
    const updateFields = []
    const updateParams = []

    // Campos que se pueden actualizar
    const allowedFields = [
      'codigo_tipo_evento',
      'tipo_evento',
      'asunto',
      'descripcion',
      'fecha',
      'lugar',
      'inicio',
      'finalizado',
      'organizado_por',
      'requiere_registro',
      'es_publico',
      'capacidad_maxima',
      'costo_entrada',
      'salon_id'
    ]

    for (const field of allowedFields) {
      if (field in body) {
        updateFields.push(`${field} = ?`)
        
        // Manejar valores booleanos
        if (field === 'requiere_registro' || field === 'es_publico') {
          updateParams.push(body[field] ? 1 : 0)
        } else {
          updateParams.push(body[field])
        }
      }
    }

    // Agregar campo de actualización
    updateFields.push('updated_at = NOW()')

    if (updateFields.length === 1) { // Solo updated_at
      return {
        success: false,
        message: 'No se proporcionaron datos para actualizar'
      }
    }

    // Ejecutar la actualización
    const query = `
      UPDATE eventos 
      SET ${updateFields.join(', ')}
      WHERE id = ?
    `

    updateParams.push(id)

    await executeQuery(query, updateParams)

    // Registrar en log de actividades
    try {
      await executeQuery(`
        INSERT INTO actividades_log (
          usuario_id, usuario_nombre, tabla, accion, 
          entidad_tipo, entidad_id, entidad_nombre,
          descripcion, datos_previos, datos_nuevos
        ) VALUES (?, ?, 'eventos', 'UPDATE', 'evento', ?, ?, 
                 'Evento actualizado', ?, ?)
      `, [
        body.usuario_id || 'system',
        body.usuario_nombre || 'Sistema',
        id,
        body.asunto,
        JSON.stringify(existingEvento[0]),
        JSON.stringify(body)
      ])
    } catch (logError) {
      console.warn('Error al registrar en log:', logError)
    }

    return {
      success: true,
      message: 'Evento actualizado exitosamente'
    }

  } catch (error: any) {
    console.error('Error al actualizar evento:', error)
    return {
      success: false,
      message: 'Error interno del servidor: ' + error.message
    }
  }
})