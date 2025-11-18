//api/fiscalizacion/revocaciones/[id].get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const { id } = getRouterParams(event)

    const query = `
      SELECT 
        fr.*,
        CONCAT(hd.nombres, ' ', hd.apellidos) as hermano_nombre,
        hd.cuadrilla as hermano_cuadrilla,
        hd.estado as hermano_estado,
        hd.categoria_principal_id as hermano_categoria,
        hd.fecha_ingreso_cuadrilla as hermano_antiguedad,
        (SELECT COUNT(*) FROM fiscalizacion_historial_sanciones WHERE hermano_id = fr.hermano_id) as hermano_sanciones_previas,
        s.tipo_sancion_id,
        fts.nombre as sancion_tipo,
        fts.descripcion as sancion_descripcion,
        s.fecha_inicio as sancion_fecha_inicio,
        s.fecha_fin as sancion_fecha_fin,
        CONCAT(ed.nombres, ' ', ed.apellidos) as evaluador_nombre,
        DATEDIFF(CURDATE(), fr.fecha_solicitud) as dias_pendientes
      FROM fiscalizacion_revocaciones fr
      INNER JOIN colegiado_data hd ON fr.hermano_id = hd.colegiado_id
      INNER JOIN fiscalizacion_sanciones s ON fr.sancion_id = s.id
      INNER JOIN fiscalizacion_tipos_sancion fts ON s.tipo_sancion_id = fts.id
      LEFT JOIN colegiado_data ed ON fr.evaluador_id = ed.colegiado_id
      WHERE fr.id = ?
    `

    const revocacionResult = await executeQuery(query, [id])
    
    if (revocacionResult.length === 0) {
      return {
        success: false,
        message: 'Revocación no encontrada'
      }
    }

    const revocacion = revocacionResult[0]

    // Obtener comentarios de la revocación
    const comentariosQuery = `
      SELECT 
        id, usuario_id, usuario_nombre, usuario_rol, texto, tipo, fecha, created_at
      FROM fiscalizacion_comentarios_revocaciones
      WHERE revocacion_id = ?
      ORDER BY fecha DESC
    `

    // Obtener historial de sanciones del hermano
    const historialQuery = `
      SELECT 
        id, tipo_sancion, fecha, estado
      FROM fiscalizacion_historial_sanciones
      WHERE hermano_id = ?
      ORDER BY fecha DESC
    `

    const [comentarios, historial] = await Promise.all([
      executeQuery(comentariosQuery, [id]),
      executeQuery(historialQuery, [revocacion.hermano_id])
    ])

    return {
      success: true,
      data: {
        ...revocacion,
        comentarios,
        historial_sanciones: historial
      }
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al obtener detalle de revocación: ${error.message}`
    }
  }
})