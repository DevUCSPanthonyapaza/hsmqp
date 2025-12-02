//api/fiscalizacion/casos/[id]/sancion.post.ts
import { executeQuery } from '../../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const { id } = getRouterParams(event)
    const body = await readBody(event)
    const {
      tipo_sancion_id,
      descripcion,
      fecha_inicio,
      duracion_dias,
      observaciones,
      condiciones_levantamiento,
      aplicada_por
    } = body

    // Validaciones
    if (!tipo_sancion_id || !fecha_inicio || !duracion_dias || !aplicada_por) {
      return {
        success: false,
        message: 'Faltan campos requeridos'
      }
    }

    // Calcular fecha fin
    const fechaInicio = new Date(fecha_inicio)
    const fechaFin = new Date(fechaInicio)
    fechaFin.setDate(fechaFin.getDate() + parseInt(duracion_dias))

    // Obtener información del caso para el hermano_id
    const casoQuery = 'SELECT hermano_id FROM fiscalizacion_casos WHERE id = ?'
    const casoResult = await executeQuery(casoQuery, [id])
    
    if (casoResult.length === 0) {
      return {
        success: false,
        message: 'Caso no encontrado'
      }
    }

    const hermano_id = casoResult[0].hermano_id
    const sancionId = uuidv4()

    // Insertar sanción
    const sancionQuery = `
      INSERT INTO fiscalizacion_sanciones (
        id, caso_id, hermano_id, tipo_sancion_id, descripcion,
        fecha_inicio, fecha_fin, duracion_dias, estado,
        observaciones, condiciones_levantamiento, aplicada_por,
        fecha_aplicacion, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'vigente', ?, ?, ?, NOW(), NOW(), NOW())
    `

    await executeQuery(sancionQuery, [
      sancionId, id, hermano_id, tipo_sancion_id, descripcion,
      fecha_inicio, fechaFin.toISOString().split('T')[0], duracion_dias,
      observaciones, condiciones_levantamiento, aplicada_por
    ])

    // Actualizar contador de sanciones en el caso
    await executeQuery(
      "UPDATE fiscalizacion_casos SET estado = 'sancionado', total_sanciones = total_sanciones + 1, updated_at = NOW() WHERE id = ?",
      [id]
    )

    // Registrar en historial
    const historialQuery = `
      INSERT INTO fiscalizacion_historial_sanciones (
        id, hermano_id, sancion_id, tipo_sancion, fecha, estado, created_at
      ) VALUES (?, ?, ?, (SELECT nombre FROM fiscalizacion_tipos_sancion WHERE id = ?), NOW(), 'vigente', NOW())
    `

    await executeQuery(historialQuery, [
      uuidv4(), hermano_id, sancionId, tipo_sancion_id
    ])

    // Registrar actividad
    const actividadQuery = `
      INSERT INTO fiscalizacion_actividades (
        id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo,
        entidad_id, entidad_nombre, descripcion, created_at
      ) VALUES (?, ?, ?, 'fiscalizacion_sanciones', 'CREATE', 'sancion',
      ?, 'Sanción aplicada', 'Sanción aplicada al caso', NOW())
    `

    await executeQuery(actividadQuery, [
      uuidv4(), aplicada_por, 'Fiscalizador', sancionId
    ])

    return {
      success: true,
      data: { id: sancionId },
      message: 'Sanción aplicada exitosamente'
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al aplicar sanción: ${error.message}`
    }
  }
})