import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const { id } = getRouterParams(event)

    // Obtener información completa de la sanción para el reporte
    const reporteQuery = `
      SELECT 
        fs.*,
        fts.nombre as tipo_sancion,
        fts.descripcion as tipo_sancion_descripcion,
        CONCAT(hd.nombres, ' ', hd.apellidos) as hermano_nombre,
        hd.dni as hermano_dni,
        hd.telefono as hermano_telefono,
        hd.email as hermano_email,
        hd.estado as hermano_estado,
        hd.fecha_ingreso_cuadrilla,
        cc.nombre as hermano_cuadrilla,
        cat.nombre as hermano_categoria,
        fc.titulo as caso_titulo,
        fc.descripcion as caso_descripcion,
        CONCAT(ad.nombres, ' ', ad.apellidos) as aplicada_por_nombre,
        DATEDIFF(fs.fecha_fin, CURDATE()) as dias_restantes,
        DATEDIFF(CURDATE(), fs.fecha_inicio) as dias_transcurridos,
        ROUND((DATEDIFF(CURDATE(), fs.fecha_inicio) / fs.duracion_dias) * 100) as progreso,
        (SELECT COUNT(*) FROM fiscalizacion_revocaciones WHERE sancion_id = fs.id) as total_revocaciones,
        (SELECT COUNT(*) FROM fiscalizacion_revocaciones WHERE sancion_id = fs.id AND estado = 'pendiente') as revocaciones_pendientes
      FROM fiscalizacion_sanciones fs
      INNER JOIN fiscalizacion_tipos_sancion fts ON fs.tipo_sancion_id = fts.id
      INNER JOIN colegiado_data hd ON fs.hermano_id = hd.colegiado_id
      INNER JOIN fiscalizacion_casos fc ON fs.caso_id = fc.id
      LEFT JOIN colegiado_data ad ON fs.aplicada_por = ad.colegiado_id
      LEFT JOIN colegiado_asignaciones ca ON hd.colegiado_id = ca.colegiado_id AND ca.activa = 1
      LEFT JOIN colegiado_cuadrillas cc ON ca.cuadrilla_id = cc.id
      LEFT JOIN colegiado_categorias cat ON hd.categoria_principal_id = cat.id
      WHERE fs.id = ?
    `

    const sancionResult = await executeQuery(reporteQuery, [id])
    
    if (sancionResult.length === 0) {
      return {
        success: false,
        message: 'Sanción no encontrada'
      }
    }

    const sancion = sancionResult[0]

    // Obtener historial de revocaciones
    const revocacionesQuery = `
      SELECT 
        id, motivo, argumentos, fecha_solicitud, estado, decision_justificacion,
        fecha_evaluacion, condiciones_aprobacion, solicitante_nombre
      FROM fiscalizacion_revocaciones
      WHERE sancion_id = ?
      ORDER BY fecha_solicitud DESC
    `

    const revocaciones = await executeQuery(revocacionesQuery, [id])

    // Obtener historial de sanciones del hermano
    const historialQuery = `
      SELECT 
        tipo_sancion, fecha, estado
      FROM fiscalizacion_historial_sanciones
      WHERE hermano_id = ?
      ORDER BY fecha DESC
      LIMIT 10
    `

    const historial = await executeQuery(historialQuery, [sancion.hermano_id])

    // Estructurar datos del reporte
    const reporte = {
      sancion: {
        ...sancion,
        revocaciones,
        historial_sanciones: historial,
        fecha_reporte: new Date().toISOString().split('T')[0]
      }
    }

    return {
      success: true,
      data: reporte,
      message: 'Reporte generado exitosamente'
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al generar reporte: ${error.message}`
    }
  }
})