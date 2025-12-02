//api/fiscalizacion/casos/index.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const queryParams = getQuery(event)
    const { estado, gravedad, hermano_id, fecha_inicio, fecha_fin, page = 1, limit = 10 } = queryParams
    let whereConditions = ['1=1']
    let params: any[] = []

    if (estado && estado !== 'todos') {
      whereConditions.push('fc.estado = ?')
      params.push(estado)
    }

    if (gravedad && gravedad !== 'todas') {
      whereConditions.push('fc.gravedad = ?')
      params.push(gravedad)
    }

    if (hermano_id) {
      whereConditions.push('fc.hermano_id = ?')
      params.push(hermano_id)
    }

    if (fecha_inicio) {
      whereConditions.push('fc.fecha_reporte >= ?')
      params.push(fecha_inicio)
    }

    if (fecha_fin) {
      whereConditions.push('fc.fecha_reporte <= ?')
      params.push(fecha_fin)
    }

    const offset = (parseInt(page as string) - 1) * parseInt(limit as string)
  
    const query = `
      SELECT 
        fc.id,
        fc.titulo,
        fc.descripcion,
        fc.hermano_id,
        CONCAT(cd.nombres, ' ', cd.apellidos) as hermano_nombre,
        fc.mayordomo_id,
        CONCAT(md.nombres, ' ', md.apellidos) as mayordomo_nombre,
        fc.fiscalizador_id,
        fc.fecha_reporte,
        fc.fecha_hechos,
        fc.lugar_hechos,
        fc.estado,
        fc.gravedad,
        fc.testigos,
        fc.informacion_adicional,
        fc.total_sanciones,
        fc.created_at,
        fc.updated_at,
        (SELECT COUNT(*) FROM fiscalizacion_sanciones fs WHERE fs.caso_id = fc.id) as total_sanciones_count
      FROM fiscalizacion_casos fc
      INNER JOIN colegiado_data cd ON fc.hermano_id = cd.colegiado_id
      LEFT JOIN colegiado_data md ON fc.mayordomo_id = md.colegiado_id
      WHERE ${whereConditions.join(' AND ')}
      AND fc.estado != 'eliminado'
      ORDER BY fc.fecha_reporte DESC
      LIMIT ${limit} OFFSET ${offset}
    `

    const countQuery = `
      SELECT COUNT(*) as total
      FROM fiscalizacion_casos fc
      WHERE ${whereConditions.join(' AND ')}
      AND fc.estado != 'eliminado'
    `

    const [casos, countResult] = await Promise.all([
      executeQuery(query, params),
      executeQuery(countQuery, params)
    ])

    return {
      success: true,
      data: casos,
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
      message: `Error al obtener casos: ${error.message}`
    }
  }
})