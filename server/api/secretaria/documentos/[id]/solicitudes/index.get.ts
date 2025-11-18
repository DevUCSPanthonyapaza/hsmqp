// api/secretaria/documentos/[id]/solicitudes/index.get.ts
import { executeQuery } from '../../../../../../server/utils/database'

export default defineEventHandler(async (event) => {
  const documentoId = getRouterParam(event, 'id')
  
  if (!documentoId) {
    throw createError({
      statusCode: 400,
      statusMessage: 'ID de documento es requerido'
    })
  }

  try {
    // Obtener solo las notificaciones de solicitud para este documento
    const solicitudes = await executeQuery(`
      SELECT 
        sn.id,
        sn.documento_id,
        sn.destinatario_id,
        sn.tipo,
        sn.asunto as titulo,
        sn.mensaje,
        sn.leido,
        sn.enviado,
        sn.fecha_leido,
        sn.fecha_envio,
        sn.created_at as fecha_solicitud
      FROM secretaria_documentos_notificaciones sn
      WHERE sn.documento_id = ?
        AND sn.tipo IN ('requiere_revision', 'requiere_aprobacion')
        AND sn.leido = 0
      ORDER BY sn.created_at DESC
    `, [documentoId])

    console.log('🔍 Solicitudes encontradas:', solicitudes.length)

    // Procesar las solicitudes para extraer información de pasos del mensaje
    const solicitudesProcesadas = solicitudes.map(solicitud => {
      try {
        const mensaje = solicitud.mensaje || ''
        
        // Extraer información del paso del mensaje
        let pasoNombre = 'Paso en revisión'
        let pasoId = null
        let pasoOrden = null

        // Intentar extraer el nombre del paso del mensaje
        if (mensaje.includes('paso:')) {
          const match = mensaje.match(/paso:\s*([^"]+?)(?:\s+en el|$)/i)
          if (match) {
            pasoNombre = match[1].trim()
          }
        }

        // Intentar extraer más detalles específicos
        if (mensaje.includes('Revisión Inicial')) {
          pasoNombre = 'Revisión Inicial'
          pasoOrden = 1
        } else if (mensaje.includes('Aprobación Final')) {
          pasoNombre = 'Aprobación Final' 
          pasoOrden = 2
        }

        return {
          id: solicitud.id,
          tipo: solicitud.tipo,
          titulo: solicitud.titulo,
          mensaje: solicitud.mensaje,
          fecha_solicitud: solicitud.fecha_solicitud,
          paso_id: pasoId,
          paso_nombre: pasoNombre,
          paso_orden: pasoOrden,
          documento_id: solicitud.documento_id,
          destinatario_id: solicitud.destinatario_id,
          solicitado_por: 'secretaria',
          rol_solicitante: 'secretaria',
          metadata: {
            accion: solicitud.tipo === 'requiere_revision' ? 'revisar_paso' : 'aprobar_paso'
          }
        }
      } catch (error) {
        console.error('Error procesando solicitud:', solicitud.id, error)
        return null
      }
    }).filter(Boolean)

    console.log('✅ Solicitudes procesadas:', solicitudesProcesadas.length)

    return {
      success: true,
      data: solicitudesProcesadas,
      total: solicitudesProcesadas.length
    }

  } catch (error: any) {
    console.error('Error obteniendo solicitudes:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener solicitudes del documento'
    })
  }
})