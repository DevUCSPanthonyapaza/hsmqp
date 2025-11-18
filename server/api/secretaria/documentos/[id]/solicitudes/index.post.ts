// api/secretaria/documentos/[id]/solicitudes/index.post.ts
import { executeQuery } from '../../../../../../server/utils/database'

export default defineEventHandler(async (event) => {
  const documentoId = getRouterParam(event, 'id')
  const body = await readBody(event)

  if (!documentoId) {
    throw createError({
      statusCode: 400,
      statusMessage: 'ID de documento es requerido'
    })
  }

  const { 
    paso_id, 
    paso_nombre, 
    tipo_solicitud, 
    solicitado_por, 
    solicitado_por_id, 
    rol_solicitante,
    destinatario_id 
  } = body

  // Validaciones
  if (!paso_id || !tipo_solicitud || !destinatario_id) {
    throw createError({
      statusCode: 400,
      statusMessage: 'Datos incompletos: paso_id, tipo_solicitud y destinatario_id son requeridos'
    })
  }

  if (!['requiere_revision', 'requiere_aprobacion'].includes(tipo_solicitud)) {
    throw createError({
      statusCode: 400,
      statusMessage: 'Tipo de solicitud inválido'
    })
  }

  try {
    // Crear la notificación de solicitud
    const solicitudId = generateUUID()
    const ahora = new Date().toISOString()
    
    const titulo = tipo_solicitud === 'requiere_revision' 
      ? 'Revisión Solicitada' 
      : 'Aprobación Solicitada'
    
    const mensaje = tipo_solicitud === 'requiere_revision'
      ? `La secretaría ha solicitado revisión del paso: ${paso_nombre}`
      : `La secretaría ha solicitado aprobación del paso: ${paso_nombre}`

    const metadata = {
      paso_id,
      paso_nombre,
      documento_id: documentoId,
      accion: tipo_solicitud === 'requiere_revision' ? 'revisar_paso' : 'aprobar_paso',
      solicitado_por,
      solicitado_por_id,
      rol_solicitante,
      fecha_solicitud: ahora
    }

    // Insertar en la base de datos
    await executeQuery(`
      INSERT INTO secretaria_documentos_notificaciones (
        id, documento_id, destinatario_id, destinatario_email, tipo, asunto, mensaje, 
        leido, enviado, fecha_envio, created_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `, [
      solicitudId,
      documentoId,
      destinatario_id,
        '', // destinatario_email
      tipo_solicitud,
      titulo,
      mensaje,
      0, // leido
      1, // enviado
      ahora,
      ahora
    ])

    return {
      success: true,
      data: {
        id: solicitudId,
        tipo: tipo_solicitud,
        paso_id,
        paso_nombre,
        solicitado_por,
        solicitado_por_id,
        rol_solicitante,
        fecha_solicitud: ahora,
        metadata
      },
      message: 'Solicitud creada exitosamente'
    }

  } catch (error: any) {
    console.error('Error creando solicitud:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al crear solicitud'
    })
  }
})

function generateUUID(): string {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0
    const v = c === 'x' ? r : (r & 0x3 | 0x8)
    return v.toString(16)
  })
}