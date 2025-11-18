//api/fiscalizacion/revocaciones/index.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const queryParams = getQuery(event)
    const { estado, tipo_sancion, hermano_id, page = 1, limit = 10 } = queryParams

    let whereConditions = ['1=1']
    let params: any[] = []

    if (estado && estado !== 'todos') {
      whereConditions.push('fr.estado = ?')
      params.push(estado)
    }

    if (tipo_sancion && tipo_sancion !== 'todos') {
      whereConditions.push('s.tipo_sancion_id = ?')
      params.push(tipo_sancion)
    }

    if (hermano_id) {
      whereConditions.push('fr.hermano_id = ?')
      params.push(hermano_id)
    }

    const offset = (parseInt(page as string) - 1) * parseInt(limit as string)

    const query = `
      SELECT 
        fr.id,
        fr.sancion_id,
        fr.hermano_id,
        CONCAT(cd.nombres, ' ', cd.apellidos) as hermano_nombre,
        cc.nombre as hermano_cuadrilla,
        fr.motivo,
        fr.argumentos,
        fr.fecha_solicitud,
        fr.estado,
        fr.prioridad,
        fr.evidencia_adjunta,
        fr.evidencia_nombre,
        s.tipo_sancion_id,
        fts.nombre as sancion_tipo,
        s.fecha_fin as sancion_fecha_fin,
        DATEDIFF(CURDATE(), fr.fecha_solicitud) as dias_pendientes
      FROM fiscalizacion_revocaciones fr
      INNER JOIN colegiado_data cd ON fr.hermano_id = cd.colegiado_id
      LEFT JOIN colegiado_asignaciones ca ON cd.colegiado_id = ca.colegiado_id AND ca.activa = 1
      LEFT JOIN colegiado_categorias cc ON ca.categoria_id = cc.id
      INNER JOIN fiscalizacion_sanciones s ON fr.sancion_id = s.id
      INNER JOIN fiscalizacion_tipos_sancion fts ON s.tipo_sancion_id = fts.id
      WHERE ${whereConditions.join(' AND ')}
      ORDER BY fr.fecha_solicitud DESC
      LIMIT ${limit} OFFSET ${offset}
    `

    const countQuery = `
      SELECT COUNT(*) as total
      FROM fiscalizacion_revocaciones fr
      WHERE ${whereConditions.join(' AND ')}
    `

    const [revocaciones, countResult] = await Promise.all([
      executeQuery(query, params),
      executeQuery(countQuery, params.slice(0, -2))
    ])

    return {
      success: true,
      data: revocaciones,
      pagination: {
        page: parseInt(page as string),
        limit: parseInt(limit as string),
        total: countResult[0].total,
        pages: Math.ceil(countResult[0].total / parseInt(limit as string))
      }
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al obtener revocaciones: ${error.message}`
    }
  }
})