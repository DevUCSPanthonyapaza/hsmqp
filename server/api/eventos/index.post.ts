// server/api/eventos/index.post.ts
import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    // Validaciones mejoradas
    if (!body.codigo_tipo_evento || !body.asunto || !body.fecha) {
      return {
        success: false,
        message: 'Tipo de evento, asunto y fecha son requeridos'
      }
    }

    // Validar longitud de campos
    if (body.asunto.length > 255) {
      return {
        success: false,
        message: 'El asunto no puede tener más de 255 caracteres'
      }
    }

    // Verificar que el tipo de evento existe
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

    // Obtener información del salón para el campo "lugar"
    let nombreSalon = null
    if (body.salon_id) {
      const salon = await executeQuery(
        `SELECT id, nombre, capacidad, estado 
         FROM salones 
         WHERE id = ?`,
        [body.salon_id]
      )

      if (salon.length === 0) {
        return {
          success: false,
          message: 'El salón seleccionado no existe'
        }
      }

      nombreSalon = salon[0].nombre

      // Verificar disponibilidad del salón
      const reservasExistentes = await executeQuery(
        `SELECT id FROM salones_reservas 
        WHERE salon_id = ? 
        AND estado IN ('pendiente', 'aprobada')
        AND DATE(fecha_inicio) = ?
        AND (
          (TIME(fecha_inicio) <= ? AND TIME(fecha_fin) >= ?) OR
          (TIME(fecha_inicio) BETWEEN ? AND ?) OR
          (TIME(fecha_fin) BETWEEN ? AND ?)
        )`,
        [
          body.salon_id,
          body.fecha,
          body.fin || '23:59:59',
          body.inicio || '00:00:00',
          body.inicio || '00:00:00',
          body.fin || '23:59:59',
          body.inicio || '00:00:00',
          body.fin || '23:59:59'
        ]
      )

      if (reservasExistentes.length > 0) {
        return {
          success: false,
          message: 'El salón ya está reservado para la fecha y hora seleccionada'
        }
      }
    }

    const eventoId = uuidv4()

    // Insertar evento con los nombres de columna CORRECTOS
    await executeQuery(`
      INSERT INTO eventos (
        id, codigo_tipo_evento, tipo_evento, asunto, descripcion, 
        fecha, lugar, inicio, finalizado, organizado_por, 
        requiere_registro, es_publico, capacidad_maxima, codigo_acceso,
        estado, created_at, updated_at, asistentes_confirmados
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'programado', NOW(), NOW(), 0)
    `, [
      eventoId,
      body.codigo_tipo_evento, // Usar el nombre correcto de la BD
      tipoEvento[0].tipo_evento,
      body.asunto.trim(),
      body.descripcion?.trim() || null,
      body.fecha,
      body.salon_id || null,
      body.inicio || null,
      body.fin || null, // Campo correcto: finalizado
      body.responsable_id || null, // Campo correcto: organizado_por
      body.requiere_asistencia ? 1 : 0, // Campo correcto: requiere_registro
      body.es_publico ? 1 : 0,
      body.capacidad_maxima || null,
      body.codigo_acceso?.trim() || null
    ])


    // 🔥 CREAR RESERVA AUTOMÁTICA DEL SALÓN
    if (body.salon_id && body.fecha) {
 
      try {
        const reservaId = uuidv4()
        
        // Obtener información del solicitante
        const solicitanteInfo = await executeQuery(
          `SELECT name as nombre_completo 
           FROM users 
           WHERE id = ? LIMIT 1`,
          [body.responsable_id]
        )

        const nombreSolicitante = solicitanteInfo.length > 0 
          ? solicitanteInfo[0].nombre_completo 
          : 'Sistema'

        // Crear reserva automática - VERSIÓN CORREGIDA
        await executeQuery(`
          INSERT INTO salones_reservas (
            id, salon_id, evento_id, solicitante_id, solicitante_nombre,
            fecha_inicio, fecha_fin, motivo, estado
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'aprobada')
        `, [
          reservaId,
          body.salon_id,
          eventoId,
          body.responsable_id || 'system',
          nombreSolicitante,
          // Combinar fecha y hora en datetime
          `${body.fecha} ${body.inicio || '00:00:00'}`, // fecha_inicio como datetime
          `${body.fecha} ${body.fin || '23:59:59'}`,    // fecha_fin como datetime
          `Reserva automática para evento: ${body.asunto}`
        ])

        // Actualizar estado del salón a "ocupado"
        await executeQuery(
          `UPDATE salones SET estado = 'ocupado', updated_at = NOW() WHERE id = ?`,
          [body.salon_id]
        )

        console.log(`✅ Reserva creada automáticamente para salón ${body.salon_id}`)

      } catch (reservaError: any) {
        console.error('❌ Error al crear reserva automática:', reservaError)
        // No fallar la creación del evento por error en reserva
      }
    }

    // Obtener el evento recién creado con datos completos
    const eventoCompleto = await executeQuery(`
      SELECT 
        e.*,
        et.descripcion as descripcion_tipo,
        s.nombre as nombre_salon,
        s.capacidad as capacidad_salon,
        s.estado as estado_salon,
        u.name as responsable_nombre
      FROM eventos e
      LEFT JOIN evento_tipo et ON e.codigo_tipo_evento = et.codigo_evento
      LEFT JOIN salones s ON e.salon_id = s.id
      LEFT JOIN users u ON e.organizado_por = u.id
      WHERE e.id = ?
    `, [eventoId])

    return {
      success: true,
      message: 'Evento creado exitosamente' + (body.salon_id ? ' con reserva automática del salón' : ''),
      data: eventoCompleto[0]
    }

  } catch (error: any) {
    console.error('Error al crear evento:', error)
    
    // Manejar errores de base de datos específicos
    if (error.code === 'ER_DUP_ENTRY') {
      return {
        success: false,
        message: 'Ya existe un evento con esos datos'
      }
    }
    
    return {
      success: false,
      message: 'Error interno del servidor: ' + error.message
    }
  }
})
