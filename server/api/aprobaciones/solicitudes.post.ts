import { executeQuery, getPool } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  let connection: any = null
  
  try {
    const body = await readBody(event)
    
    // Validar datos requeridos
    if (!body.tipo || !body.justificacion) {
      return {
        success: false,
        message: 'Faltan datos requeridos para la solicitud'
      }
    }

    const pool = getPool()
    connection = await pool.getConnection()
    await connection.beginTransaction()

    const solicitudId = uuidv4()
    const ahora = new Date().toISOString().slice(0, 19).replace('T', ' ')

    // Insertar solicitud de aprobación
    await connection.query(
      `INSERT INTO ingreso_solicitudes_aprobacion (
        id,
        tipo,
        hermano_id,
        hermano_nombre,
        hermano_documento,
        hermano_estado,
        cuadrilla_id,
        categoria_id,
        hermanos_data,
        justificacion,
        datos_documento,
        estado,
        solicitante_id,
        fecha_solicitud,
        created_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'pendiente', ?, ?, ?)`,
      [
        solicitudId,
        body.tipo,
        body.hermano_id || null,
        body.hermano_nombre || null,
        body.hermano_documento || null,
        body.hermano_estado || null,
        body.cuadrilla_id || null,
        body.categoria_id || null,
        body.hermanos ? JSON.stringify(body.hermanos) : null,
        body.justificacion,
        JSON.stringify(body.datos_documento || {}),
        'usuario_actual', // En producción, obtener del usuario autenticado
        body.fecha_solicitud || ahora,
        ahora
      ]
    )

    await connection.commit()

    return {
      success: true,
      message: 'Solicitud de aprobación creada exitosamente',
      data: { id: solicitudId }
    }
  } catch (err: any) {
    if (connection) {
      await connection.rollback()
    }
    
    console.error('Error en POST /api/aprobaciones/solicitudes:', err)
    return {
      success: false,
      message: err.message || 'Error al crear solicitud de aprobación'
    }
  } finally {
    if (connection) {
      connection.release()
    }
  }
})