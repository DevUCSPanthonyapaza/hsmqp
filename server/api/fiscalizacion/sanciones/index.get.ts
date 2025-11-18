//api/fiscalizacion/sanciones/index.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const queryParams = getQuery(event)
    const { estado, tipo, hermano_id, page = 1, limit = 10 } = queryParams
    console.log('Obteniendo sanciones con parámetros:', queryParams)
    let whereConditions = ['1=1']
    let params: any[] = []

    if (estado && estado !== 'todos') {
      whereConditions.push('fs.estado = ?')
      params.push(estado)
    }

    if (tipo && tipo !== 'todos') {
      whereConditions.push('fs.tipo_sancion_id = ?')
      params.push(tipo)
    }

    if (hermano_id) {
      whereConditions.push('fs.hermano_id = ?')
      params.push(hermano_id)
    }

    const offset = (parseInt(page as string) - 1) * parseInt(limit as string)

    const query = `
      SELECT 
        fs.id,
        fs.tipo_sancion_id,
        fts.nombre as tipo_sancion,
        fs.descripcion,
        fs.hermano_id,
        CONCAT(cd.nombres, ' ', cd.apellidos) as hermano_nombre,
        cc.nombre as hermano_cuadrilla,
        fs.caso_id,
        fc.titulo as caso_titulo,
        fs.fecha_inicio,
        fs.fecha_fin,
        fs.duracion_dias,
        fs.estado,
        fs.observaciones,
        fs.aplicada_por,
        fs.fecha_aplicacion,
        fs.notificado,
        DATEDIFF(fs.fecha_fin, CURDATE()) as dias_restantes
      FROM fiscalizacion_sanciones fs
      INNER JOIN fiscalizacion_tipos_sancion fts ON fs.tipo_sancion_id = fts.id
      INNER JOIN colegiado_data cd ON fs.hermano_id = cd.colegiado_id
      LEFT JOIN colegiado_asignaciones ca ON cd.colegiado_id = ca.colegiado_id AND ca.activa = 1
      LEFT JOIN colegiado_categorias cc ON ca.categoria_id = cc.id
      INNER JOIN fiscalizacion_casos fc ON fs.caso_id = fc.id
      WHERE ${whereConditions.join(' AND ')}
      ORDER BY fs.fecha_aplicacion DESC
      LIMIT ${limit} OFFSET ${offset}
    `

    const countQuery = `
      SELECT COUNT(*) as total
      FROM fiscalizacion_sanciones fs
      WHERE ${whereConditions.join(' AND ')}
    `

    const [sanciones, countResult] = await Promise.all([
      executeQuery(query, params),
      executeQuery(countQuery, params.slice(0, -2))
    ])

    return {
      success: true,
      data: sanciones,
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
      message: `Error al obtener sanciones: ${error.message}`
    }
  }
})