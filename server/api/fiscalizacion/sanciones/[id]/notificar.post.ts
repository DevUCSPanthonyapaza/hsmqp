import { executeQuery } from '../../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const { id } = getRouterParams(event)
    const body = await readBody(event)
    const {
      hermano_id,
      tipo = 'recordatorio_sancion',
      titulo,
      mensaje,
      prioridad = 'media'
    } = body

    // Validaciones
    if (!hermano_id || !titulo || !mensaje) {
      return {
        success: false,
        message: 'Faltan campos requeridos: hermano_id, titulo, mensaje'
      }
    }

    // Verificar que la sanción existe
    const sancionQuery = `
      SELECT id, hermano_id 
      FROM fiscalizacion_sanciones 
      WHERE id = ?
    `
    const sancionResult = await executeQuery(sancionQuery, [id])
    
    if (sancionResult.length === 0) {
      return {
        success: false,
        message: 'Sanción no encontrada'
      }
    }

    // Obtener información del hermano
    const hermanoQuery = `
      SELECT cd.colegiado_id, cd.nombres, cd.apellidos, cd.email, cd.telefono,
             ca.cuadrilla_id, cc.nombre as cuadrilla_nombre
      FROM colegiado_data cd
      LEFT JOIN colegiado_asignaciones ca ON cd.colegiado_id = ca.colegiado_id AND ca.activa = 1
      LEFT JOIN colegiado_cuadrillas cc ON ca.cuadrilla_id = cc.id
      WHERE cd.colegiado_id = ?
    `
    const hermanoResult = await executeQuery(hermanoQuery, [hermano_id])
    
    if (hermanoResult.length === 0) {
      return {
        success: false,
        message: 'Hermano no encontrado'
      }
    }

    const hermano = hermanoResult[0]
    const notificacionId = uuidv4()

    // Crear notificación
    await executeQuery(
      `INSERT INTO fiscalizacion_notificaciones 
       (id, destinatario_id, tipo, titulo, mensaje, entidad_tipo, entidad_id, prioridad, created_at)
       VALUES (?, ?, ?, ?, ?, 'sancion', ?, ?, NOW())`,
      [notificacionId, hermano_id, tipo, titulo, mensaje, id, prioridad]
    )

    // Actualizar campo notificado en la sanción
    await executeQuery(
      'UPDATE fiscalizacion_sanciones SET notificado = 1, fecha_notificacion = NOW() WHERE id = ?',
      [id]
    )

    // Registrar actividad
    await executeQuery(
      `INSERT INTO fiscalizacion_actividades 
       (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, entidad_nombre, descripcion, created_at)
       VALUES (?, ?, ?, 'fiscalizacion_sanciones', 'UPDATE', 'sancion', ?, ?, 'Notificación enviada al hermano', NOW())`,
      [uuidv4(), 'system', 'Sistema', id, `Notificación: ${titulo}`]
    )

    return {
      success: true,
      data: { 
        notificacion_id: notificacionId,
        hermano: {
          nombre: `${hermano.nombres} ${hermano.apellidos}`,
          email: hermano.email,
          telefono: hermano.telefono,
          cuadrilla: hermano.cuadrilla_nombre
        }
      },
      message: 'Notificación enviada exitosamente'
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al enviar notificación: ${error.message}`
    }
  }
})