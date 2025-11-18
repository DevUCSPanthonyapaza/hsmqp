// server/api/eventos/solicitudes/[id]/aprobar.post.ts (CORREGIDO)
import { executeQuery, executeQuerySingle } from '../../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  const solicitudId = getRouterParam(event, 'id')
  const body = await readBody(event)

  const { aprobado_por } = body
  if (!solicitudId || !aprobado_por) {
    throw createError({
      statusCode: 400,
      message: 'ID de solicitud y usuario que aprueba son requeridos'
    })
  }

  try {
    // Obtener la solicitud
    const solicitud = await executeQuerySingle(
      'SELECT * FROM eventos_solicitudes WHERE id = ?',
      [solicitudId]
    )

    if (!solicitud) {
      throw createError({
        statusCode: 404,
        message: 'Solicitud no encontrada'
      })
    }

    if (solicitud.estado !== 'pendiente') {
      throw createError({
        statusCode: 400,
        message: 'La solicitud ya ha sido procesada'
      })
    }
  
    // Verificar que el tipo de evento existe
    const tipoEvento = await executeQuery(
      'SELECT codigo_evento, tipo_evento FROM evento_tipo WHERE codigo_evento = ? AND estado = "ACTIVO"',
      [solicitud.tipo_evento_id]
    )

    if (tipoEvento.length === 0) {
      return {
        success: false,
        message: 'El tipo de evento seleccionado no existe o está inactivo'
      }
    }
    
    try {
      const eventoId = uuidv4()
      // Crear el evento - CORREGIDO para usar estructura real de BD
      const eventoResult = await executeQuery(
        `INSERT INTO eventos 
         (id, asunto, descripcion, fecha, inicio, finalizado, salon_id, organizado_por, codigo_tipo_evento, 
          tipo_evento, requiere_registro, es_publico, capacidad_maxima, estado, created_at) 
         VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'programado', NOW())`,
        [
          eventoId,
          solicitud.asunto,
          solicitud.descripcion,
          solicitud.fecha,
          solicitud.inicio,
          solicitud.fin,
          solicitud.salon_id,
          solicitud.usuario_id,
          solicitud.tipo_evento_id,
          tipoEvento[0].tipo_evento,
          solicitud.requiere_asistencia || false,
          solicitud.es_publico || false,
          solicitud.capacidad_maxima
        ]
      )
      console.log('✅ Evento creado con ID:', eventoId, 'para solicitud ID:', solicitudId)
      // Actualizar la solicitud - CORREGIDO nombre de tabla
      await executeQuery(
        `UPDATE eventos_solicitudes 
         SET estado = 'aprobado', aprobado_por = ?, evento_id = ?, 
             fecha_aprobacion = NOW(), updated_at = NOW()
         WHERE id = ?`,
        [aprobado_por, eventoId, solicitudId]
      )
      
      // Obtener solicitud actualizada con datos relacionados - CORREGIDO joins
      const solicitudes = await executeQuery(
        `SELECT 
          s.*,
          u.id as usuario_id, u.name as usuario_name, u.email as usuario_email,
          sa.id as salon_id, sa.nombre as salon_nombre, sa.capacidad as salon_capacidad,
          e.id as evento_id, e.asunto as evento_asunto
         FROM eventos_solicitudes s
         LEFT JOIN users u ON s.usuario_id = u.id
         LEFT JOIN salones sa ON s.salon_id = sa.id
         LEFT JOIN eventos e ON s.evento_id = e.id
         WHERE s.id = ?`,
        [solicitudId]
      )
      
      const solicitudActualizada = solicitudes[0]
      const formattedData = {
        ...solicitudActualizada,
        usuario: solicitudActualizada.usuario_id ? {
          id: solicitudActualizada.usuario_id,
          name: solicitudActualizada.usuario_name,
          email: solicitudActualizada.usuario_email
        } : null,
        salon: solicitudActualizada.salon_id ? {
          id: solicitudActualizada.salon_id,
          nombre: solicitudActualizada.salon_nombre,
          capacidad: solicitudActualizada.salon_capacidad
        } : null,
        evento: solicitudActualizada.evento_id ? {
          id: solicitudActualizada.evento_id,
          asunto: solicitudActualizada.evento_asunto
        } : null
      }

      return {
        success: true,
        message: 'Solicitud aprobada y evento creado exitosamente',
        data: formattedData
      }
    } catch (error) {
      await executeQuery('ROLLBACK')
      throw error
    }
  } catch (error: any) {
    console.error('Error al aprobar solicitud:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      message: error.message || 'Error al aprobar solicitud'
    })
  }
})