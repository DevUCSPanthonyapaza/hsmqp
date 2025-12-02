import { executeQuery } from '../../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const { id } = getRouterParams(event)
    const body = await readBody(event)
 
    const {
      decision,
      justificacion,
      condiciones_aprobacion = '',
      evaluador_id
    } = body
 
    // Validaciones
    if (!decision || !justificacion || !evaluador_id) {
      return {
        success: false,
        message: 'Faltan campos requeridos: decision, justificacion, evaluador_id'
      }
    }

    if (!['aprobada', 'rechazada'].includes(decision)) {
      return {
        success: false,
        message: 'La decisión debe ser "aprobada" o "rechazada"'
      }
    }

    // Obtener información de la revocación
    const revocacionQuery = `
      SELECT fr.*, fs.hermano_id, fs.estado as sancion_estado, fs.caso_id
      FROM fiscalizacion_revocaciones fr
      INNER JOIN fiscalizacion_sanciones fs ON fr.sancion_id = fs.id
      WHERE fr.id = ? AND fr.estado = 'pendiente'
    `
    const revocacionResult = await executeQuery(revocacionQuery, [id])
   
    if (revocacionResult.length === 0) {
      return {
        success: false,
        message: 'Revocación no encontrada o ya fue evaluada'
      }
    }

    const revocacion = revocacionResult[0]
    const fechaEvaluacion = new Date().toISOString().split('T')[0]



    // Actualizar revocación
    const updateRevocacionQuery = `
      UPDATE fiscalizacion_revocaciones 
      SET estado = ?, decision_justificacion = ?, condiciones_aprobacion = ?,
          evaluador_id = ?, fecha_evaluacion = ?, updated_at = NOW()
      WHERE id = ?
    `

    await executeQuery(updateRevocacionQuery, [
      decision, justificacion, condiciones_aprobacion, evaluador_id, fechaEvaluacion, id
    ])
   
    // Si la revocación es aprobada, actualizar la sanción
    if (decision === 'aprobada') {
      // Actualizar estado de la sanción a "revocada"
      await executeQuery(
        'UPDATE fiscalizacion_sanciones SET estado = "revocada", updated_at = NOW() WHERE id = ?',
        [revocacion.sancion_id]
      )

      await executeQuery(
        'UPDATE fiscalizacion_casos SET estado = "resuelto", updated_at = NOW() WHERE id = ?',
        [revocacion.caso_id]
      )

      // Registrar en historial
      await executeQuery(
        `INSERT INTO fiscalizacion_historial_sanciones 
         (id, hermano_id, sancion_id, tipo_sancion, fecha, estado, created_at)
         VALUES (?, ?, ?, (SELECT fts.nombre FROM fiscalizacion_sanciones fs 
                          INNER JOIN fiscalizacion_tipos_sancion fts ON fs.tipo_sancion_id = fts.id 
                          WHERE fs.id = ?), NOW(), 'revocada', NOW())`,
        [uuidv4(), revocacion.hermano_id, revocacion.sancion_id, revocacion.sancion_id]
      )
    }

    // Registrar actividad
    await executeQuery(
      `INSERT INTO fiscalizacion_actividades 
       (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, entidad_nombre, descripcion, created_at)
       VALUES (?, ?, ?, 'fiscalizacion_revocaciones', 'UPDATE', 'revocacion', ?, ?, 'Revocación ${decision === 'aprobada' ? 'aprobada' : 'rechazada'}', NOW())`,
      [uuidv4(), evaluador_id, 'Evaluador', id, `Revocación ${decision}`]
    )
   
    return {
      success: true,
      message: `Revocación ${decision === 'aprobada' ? 'aprobada' : 'rechazada'} exitosamente`
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al evaluar revocación: ${error.message}`
    }
  }
})