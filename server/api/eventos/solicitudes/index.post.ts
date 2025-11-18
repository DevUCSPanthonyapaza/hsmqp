// server/api/eventos/solicitudes/index.post.ts
import { executeQuery, executeQuerySingle } from '../../../utils/database'
import { v4 as uuidv4 } from 'uuid'
export default defineEventHandler(async (event) => {
  const body = await readBody(event)

  const { 
    asunto, 
    descripcion, 
    fecha, 
    inicio, 
    fin, 
    salon_id, 
    usuario_id,
    tipo_evento_id,
    requiere_asistencia = false,
    es_publico = false,
    capacidad_maxima,
    observaciones 
  } = body
  console.log('Datos recibidos para nueva solicitud:', body)
  // Validaciones requeridas según estructura de BD
  if (!asunto || !fecha || !inicio || !salon_id || !usuario_id) {
    throw createError({
      statusCode: 400,
      message: 'Asunto, fecha, hora de inicio, salón y usuario son requeridos'
    })
  }

  try {
    const finHora = fin || inicio

    // Verificar disponibilidad del salón - CORREGIDO
    // Usar la tabla eventos y columnas correctas
    const conflictos = await executeQuery(
      `SELECT id FROM eventos 
       WHERE salon_id = ? 
       AND fecha = ? 
       AND estado = 'programado'
       AND (
         (inicio <= ? AND finalizado >= ?) OR
         (inicio <= ? AND finalizado >= ?) OR
         (? BETWEEN inicio AND finalizado) OR
         (? BETWEEN inicio AND finalizado)
       )
       LIMIT 1`,
      [
        salon_id, fecha, 
        inicio, inicio, 
        finHora, finHora,
        inicio, finHora
      ]
    )


    if (conflictos && conflictos.length > 0) {
      throw createError({
        statusCode: 400,
        message: 'El salón no está disponible en el horario solicitado. Ya existe un evento programado.'
      })
    }

    // Generar UUID para la nueva solicitud
    const eventoId = uuidv4()

    // Crear solicitud - USANDO TABLA Y COLUMNAS CORRECTAS
    const result = await executeQuery(
      `INSERT INTO eventos_solicitudes 
       (id, asunto, descripcion, fecha, inicio, fin, salon_id, usuario_id, 
        tipo_evento_id, requiere_asistencia, es_publico, capacidad_maxima, 
        observaciones, estado, created_at) 
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'pendiente', NOW())`,
      [
        eventoId,
        asunto.trim(), 
        descripcion?.trim() || null, 
        fecha, 
        inicio, 
        finHora, 
        salon_id, 
        usuario_id,
        tipo_evento_id || null,
        requiere_asistencia ? 1 : 0,
        es_publico ? 1 : 0,
        capacidad_maxima || null,
        observaciones?.trim() || null
      ]
    )
    // Obtener la solicitud con datos relacionados - CORREGIDO
    const solicitud = await executeQuerySingle(
      `SELECT 
        es.*,
        u.id as usuario_id, 
        u.name as usuario_name, 
        u.email as usuario_email,
        sa.id as salon_id, 
        sa.nombre as salon_nombre, 
        sa.capacidad as salon_capacidad,
        et.id as tipo_evento_id,
        et.codigo_evento as tipo_evento_codigo,
        et.tipo_evento as tipo_evento_nombre
       FROM eventos_solicitudes es
       LEFT JOIN users u ON es.usuario_id = u.id
       LEFT JOIN salones sa ON es.salon_id = sa.id
       LEFT JOIN evento_tipo et ON es.tipo_evento_id = et.id
       WHERE es.id = ?`,
      [eventoId]  // Usar UUID en lugar de insertId
    )

    // Formatear respuesta
    const formattedData = {
      id: solicitud.id,
      asunto: solicitud.asunto,
      descripcion: solicitud.descripcion,
      fecha: solicitud.fecha,
      inicio: solicitud.inicio,
      fin: solicitud.fin,
      estado: solicitud.estado,
      observaciones: solicitud.observaciones,
      requiere_asistencia: solicitud.requiere_asistencia,
      es_publico: solicitud.es_publico,
      capacidad_maxima: solicitud.capacidad_maxima,
      created_at: solicitud.created_at,
      updated_at: solicitud.updated_at,
      usuario: solicitud.usuario_id ? {
        id: solicitud.usuario_id,
        name: solicitud.usuario_name,
        email: solicitud.usuario_email
      } : null,
      salon: solicitud.salon_id ? {
        id: solicitud.salon_id,
        nombre: solicitud.salon_nombre,
        capacidad: solicitud.salon_capacidad
      } : null,
      tipo_evento: solicitud.tipo_evento_id ? {
        id: solicitud.tipo_evento_id,
        codigo: solicitud.tipo_evento_codigo,
        nombre: solicitud.tipo_evento_nombre
      } : null
    }

    return {
      success: true,
      message: 'Solicitud creada exitosamente',
      data: formattedData
    }
  } catch (error: any) {
    console.error('Error al crear solicitud:', error)
    
    // Manejar errores específicos de BD
    if (error.code === 'ER_DUP_ENTRY') {
      throw createError({
        statusCode: 400,
        message: 'Ya existe una solicitud con los mismos datos'
      })
    }
    
    if (error.statusCode === 400) {
      throw error // Re-lanzar errores de validación
    }
    
    throw createError({
      statusCode: 500,
      message: error.message || 'Error al crear solicitud'
    })
  }
})