// server/api/eventos/[id].get.ts
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID del evento es requerido'
      }
    }

    // Consulta principal del evento corregida
    const eventos = await executeQuery(`
      SELECT 
        e.id,
        e.asunto as title,
        e.descripcion as description,
        e.descripcion as fullDescription,
        e.fecha as date,
        e.inicio as startTime,
        e.finalizado as endTime,
        e.lugar as locationId,
        COALESCE(s.nombre, e.lugar) as location,
        CASE 
          WHEN s.nombre IS NOT NULL THEN 'Salón'
          ELSE 'Recorrido procesional'
        END as locationType,
        u.id as organizer_id,
        u.name as organizer_name,
        r.name as organizer_role,
        e.estado as status,
        et.tipo_evento as category,
        e.capacidad_maxima as capacity,
        e.asistentes_confirmados as attendees,
        e.codigo_tipo_evento as code,
        e.codigo_acceso as accessCode,
        e.imagen_evento as image,
        e.requiere_registro,
        e.es_publico,
        e.costo_entrada,
        s.equipamiento,
        COUNT(DISTINCT ea.id) as asistentes_confirmados_count
      FROM eventos e
      LEFT JOIN evento_tipo et ON e.codigo_tipo_evento = et.codigo_evento
      LEFT JOIN salones s ON e.lugar = s.id
      LEFT JOIN eventos_asistencias ea ON e.id = ea.evento_id AND ea.asistencia = 1
      LEFT JOIN users u ON e.organizado_por = u.id
      LEFT JOIN roles r ON u.role_id = r.id
      WHERE e.id = ?
      GROUP BY e.id
    `, [id])

    if (eventos.length === 0) {
      return {
        success: false,
        message: 'Evento no encontrado'
      }
    }

    const evento = eventos[0]

    // Obtener asistentes confirmados usando la nueva tabla
    const asistentes = await executeQuery(`      
      SELECT 
        ea.id,
        cd.nombres as name,
        cd.dni as dni,
        cd.codigo as codigo,
        cd.apellidos,
        COALESCE(cc.nombre, 'Participante') as role,
        DATE(ea.fecha_registro) as confirmedAt,
        cd.colegiado_id as colegiado_id
      FROM eventos_asistencias ea
      JOIN colegiado_data cd ON ea.hermano_id = cd.colegiado_id
      LEFT JOIN colegiado_asignaciones ca ON cd.colegiado_id = ca.colegiado_id AND ca.activa = 1
      LEFT JOIN colegiado_categorias cc ON ca.categoria_id = cc.id
      WHERE ea.evento_id = ? AND ea.asistencia = 1 and cd.estado_actual != 'eliminado'
      ORDER BY ea.fecha_registro DESC
    `, [id])

    // Obtener requisitos del evento desde la nueva tabla
    const requisitos = await executeQuery(`
      SELECT DISTINCT er.nombre as requirement
      FROM eventos_requisitos er
      WHERE er.evento_id = ?
      UNION
      SELECT DISTINCT cd.nombre as requirement
      FROM eventos_configuracion_documentos cd
      WHERE cd.tipo = 'requisito' AND cd.activo = 1
      LIMIT 5
    `, [id])

    // Si no hay requisitos específicos, usar los predeterminados
    let requisitosLista = requisitos.map((r: any) => r.requirement)
    if (requisitosLista.length === 0) {
      requisitosLista = [
        'Túnica morada oficial',
        'Credencial de hermano',
        'Mascarilla (opcional)',
        'Agua para hidratación'
      ]
    }

    // Formatear respuesta final
    const eventData = {
      ...evento,
      organizer: {
        name: evento.organizer_name,
        role: evento.organizer_role
      },
      attendeesList: asistentes,
      requirements: requisitosLista,
      attendees: evento.asistentes_confirmados_count || 0
    }

    return {
      success: true,
      message: 'Evento obtenido exitosamente',
      data: eventData
    }

  } catch (error: any) {
    console.error('Error al obtener evento:', error)
    return {
      success: false,
      message: 'Error interno del servidor: ' + error.message
    }
  }
})