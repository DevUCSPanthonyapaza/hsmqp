//api/fiscalizacion/casos/[id]/index.get.ts
import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const { id } = getRouterParams(event)

    // Obtener información del caso
    const casoQuery = `
      SELECT 
          fc.*,
          CONCAT(hd.nombres, ' ', hd.apellidos) as hermano_nombre,
          hd.telefono as hermano_telefono,
          hd.email as hermano_email,
          hd.estado__id as hermano_estado_id,
          he.codigo as hermano_estado,
          ca.cuadrilla_id as hermano_cuadrilla_id,
          cc.nombre as hermano_cuadrilla,

          mu.name as mayordomo_nombre,
          mu.email as mayordomo_email,

          fu.name as fiscalizador_nombre,
          fu.email as fiscalizador_email

      FROM fiscalizacion_casos fc
      INNER JOIN colegiado_data hd ON fc.hermano_id = hd.colegiado_id
      LEFT JOIN colegiado_asignaciones ca ON hd.colegiado_id = ca.colegiado_id AND ca.activa = 1
      LEFT JOIN colegiado_cuadrillas cc ON ca.cuadrilla_id = cc.id
      LEFT JOIN users mu ON fc.mayordomo_id = mu.id
      LEFT JOIN users fu ON fc.fiscalizador_id = fu.id
      LEFT JOIN estados he ON hd.estado__id = he.id

      WHERE fc.id = ?
    `

    const casoResult = await executeQuery(casoQuery, [id])
    
    if (casoResult.length === 0) {
      return {
        success: false,
        message: 'Caso no encontrado'
      }
    }

    const caso = casoResult[0]

    // Obtener evidencias del caso
    const evidenciasQuery = `
      SELECT 
        id, tipo, nombre_archivo, nombre_original, descripcion,
        fecha_subida, subido_por, estado, observaciones
      FROM fiscalizacion_evidencias
      WHERE caso_id = ?
      ORDER BY fecha_subida DESC
    `

    // Obtener sanciones del caso
    const sancionesQuery = `
      SELECT 
        fs.id, fs.tipo_sancion_id, fts.nombre as tipo_sancion,
        fs.descripcion, fs.fecha_inicio, fs.fecha_fin, fs.duracion_dias,
        fs.estado, fs.observaciones, fs.condiciones_levantamiento,
        fs.aplicada_por, fs.fecha_aplicacion, fs.notificado
      FROM fiscalizacion_sanciones fs
      INNER JOIN fiscalizacion_tipos_sancion fts ON fs.tipo_sancion_id = fts.id
      WHERE fs.caso_id = ?
      ORDER BY fs.fecha_aplicacion DESC
    `

    // Obtener seguimientos del caso
    const seguimientosQuery = `
      SELECT 
        id, accion, descripcion, fecha, usuario_id, usuario_nombre, tipo_seguimiento, created_at
      FROM fiscalizacion_seguimientos
      WHERE caso_id = ?
      ORDER BY fecha DESC, created_at DESC
    `

    // Obtener notificaciones del caso
    const notificacionesQuery = `
      SELECT 
        id, tipo, titulo, mensaje, url_accion, leido, fecha_leido,
        prioridad, created_at
      FROM fiscalizacion_notificaciones
      WHERE entidad_id = ? AND entidad_tipo = 'caso'
      ORDER BY created_at DESC
    `

    // Obtener historial de sanciones del hermano
    const historialSancionesQuery = `
      SELECT 
        hs.id, hs.sancion_id, hs.tipo_sancion, hs.fecha, hs.estado, hs.created_at,
        fs.descripcion as sancion_descripcion
      FROM fiscalizacion_historial_sanciones hs
      LEFT JOIN fiscalizacion_sanciones fs ON hs.sancion_id = fs.id
      WHERE hs.hermano_id = ?
      ORDER BY hs.fecha DESC, hs.created_at DESC
    `

    const [evidencias, sanciones, seguimientos, notificaciones, historialSanciones] = await Promise.all([
      executeQuery(evidenciasQuery, [id]),
      executeQuery(sancionesQuery, [id]),
      executeQuery(seguimientosQuery, [id]),
      executeQuery(notificacionesQuery, [id]),
      executeQuery(historialSancionesQuery, [caso.hermano_id])
    ])

    return {
      success: true,
      data: {
        ...caso,
        evidencias,
        sanciones,
        seguimientos,
        notificaciones,
        historial_sanciones: historialSanciones
      }
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al obtener detalle del caso: ${error.message}`
    }
  }
})