// api/secretaria/notificaciones/index.post.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    console.log('Cuerpo de la solicitud de notificación:', body)
    const {
      destinatario_id,
      destinatario_email,
      tipo,
      titulo,
      mensaje,
      url_accion,
      prioridad = 'normal',
      metadata = {},
      // Nuevos campos para control dual
      es_notificacion_importante = false,
      documento_id = null
    } = body
    console.log('Datos extraídos:', {
      destinatario_id,
      destinatario_email,
      tipo,
      titulo,
      mensaje,
      url_accion,
      prioridad,
      metadata,
      es_notificacion_importante,
      documento_id
    })
    // Validaciones
    if (!destinatario_id || !tipo || !titulo || !mensaje) {
      return createError({
        statusCode: 400,
        statusMessage: 'Faltan campos requeridos: destinatario_id, tipo, titulo, mensaje'
      })
    }

    const id = generateUUID()

    // Insertar en notificaciones generales SOLO si es importante
    let notificacionGeneral = null
    if (es_notificacion_importante) {
      const queryGeneral = `
        INSERT INTO notificaciones (
          id, destinatario_id, destinatario_email, tipo, titulo, 
          mensaje, url_accion, prioridad, metadata, created_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())
      `
      const paramsGeneral = [
        id, destinatario_id, destinatario_email || '', tipo, titulo, 
        mensaje, url_accion || '', prioridad || 'baja', JSON.stringify(metadata)
      ]
      
      await executeQuery(queryGeneral, paramsGeneral)

      // Obtener notificación general creada
      const [resultGeneral] = await executeQuery(
        'SELECT * FROM notificaciones WHERE id = ?', 
        [id]
      )
      notificacionGeneral = resultGeneral || null
    }

    // SIEMPRE insertar en notificaciones de secretaría (si hay documento_id)
    let notificacionSecretaria = null
    if (documento_id) {
      const notificacionSecretariaId = generateUUID()
      const querySecretaria = `
        INSERT INTO secretaria_documentos_notificaciones (
          id, documento_id, destinatario_id, destinatario_email, tipo, 
          asunto, mensaje, leido, enviado, fecha_envio, created_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
      `
      const paramsSecretaria = [
        notificacionSecretariaId, 
        documento_id, 
        destinatario_id, 
        destinatario_email || '', 
        tipo, 
        titulo, 
        mensaje, 
        0, 
        1
      ]
      
      await executeQuery(querySecretaria, paramsSecretaria)
      // Obtener notificación de secretaría creada
      const [resultSecretaria] = await executeQuery(
        'SELECT * FROM secretaria_documentos_notificaciones WHERE id = ?', 
        [notificacionSecretariaId]
      )
      notificacionSecretaria = resultSecretaria || null
      console.log('Notificación de secretaría creada:', notificacionSecretaria)
    }

    return {
      success: true,
      data: {
        notificacion_general: notificacionGeneral,
        notificacion_secretaria: notificacionSecretaria
      },
      message: 'Notificación creada exitosamente'
    }
  } catch (error) {
    console.error('Error al crear notificación:', error)
    return createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})


/**
 * Generar UUID simple
 */
function generateUUID(): string {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0
    const v = c === 'x' ? r : (r & 0x3 | 0x8)
    return v.toString(16)
  })
}
