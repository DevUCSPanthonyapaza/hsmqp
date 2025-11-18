import { executeQuery } from '../../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const { id } = getRouterParams(event)
    const body = await readBody(event)
    const {
      motivo,
      levantado_por
    } = body

    // Validaciones
    if (!motivo || !levantado_por) {
      return {
        success: false,
        message: 'Faltan campos requeridos: motivo, levantado_por'
      }
    }

    // Verificar que la sanción existe y está vigente
    const sancionQuery = `
      SELECT id, hermano_id, estado 
      FROM fiscalizacion_sanciones 
      WHERE id = ? AND estado = 'vigente'
    `
    const sancionResult = await executeQuery(sancionQuery, [id])
    
    if (sancionResult.length === 0) {
      return {
        success: false,
        message: 'Sanción no encontrada o no está vigente'
      }
    }

    const sancion = sancionResult[0]

    // Actualizar estado de la sanción a "completada"
    await executeQuery(
      'UPDATE fiscalizacion_sanciones SET estado = "completada", updated_at = NOW() WHERE id = ?',
      [id]
    )

    // Registrar en historial
    await executeQuery(
      `INSERT INTO fiscalizacion_historial_sanciones 
       (id, hermano_id, sancion_id, tipo_sancion, fecha, estado, created_at)
       VALUES (?, ?, ?, (SELECT fts.nombre FROM fiscalizacion_sanciones fs 
                        INNER JOIN fiscalizacion_tipos_sancion fts ON fs.tipo_sancion_id = fts.id 
                        WHERE fs.id = ?), NOW(), 'completada', NOW())`,
      [uuidv4(), sancion.hermano_id, id, id]
    )

    // Registrar actividad
    await executeQuery(
      `INSERT INTO fiscalizacion_actividades 
       (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, entidad_nombre, descripcion, created_at)
       VALUES (?, ?, ?, 'fiscalizacion_sanciones', 'UPDATE', 'sancion', ?, ?, 'Sanción levantada anticipadamente: ${motivo}', NOW())`,
      [uuidv4(), levantado_por, 'Fiscalizador', id, 'Sanción levantada']
    )

    return {
      success: true,
      message: 'Sanción levantada exitosamente'
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al levantar sanción: ${error.message}`
    }
  }
})