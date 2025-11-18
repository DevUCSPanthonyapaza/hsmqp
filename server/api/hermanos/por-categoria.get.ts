// api/hermanos/por-categoria.get.ts
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const categoria_id = query.categoria_id as string

    if (!categoria_id) {
      return {
        success: false,
        message: 'El ID de la categoría es requerido',
        data: []
      }
    }

    const hermanos: any = await executeQuery(
      `SELECT 
        cd.colegiado_id as id,
        cd.codigo as codigo_hermano,
        cd.nombres,
        cd.apellidos,
        cd.dni as numero_documento,
        cd.telefono,
        cd.celular,
        cd.email,
        cc.nombre as cuadrilla_nombre,
        est.id as estado_id,
        est.codigo as estado_actual,
        cat.nombre as categoria_nombre
       FROM colegiado_data cd
       INNER JOIN colegiado_asignaciones ca ON cd.colegiado_id = ca.colegiado_id
       LEFT JOIN colegiado_cuadrillas cc ON ca.cuadrilla_id = cc.id
       LEFT JOIN colegiado_categorias cat ON ca.categoria_id = cat.id
       LEFT JOIN estados est ON ca.estado_id = est.id
       WHERE ca.categoria_id = ?
       ORDER BY cd.nombres, cd.apellidos`,
      [categoria_id]
    )

    if (!hermanos || hermanos.length === 0) {
      return {
        success: false,
        message: 'No se encontraron hermanos en esta categoría',
        data: []
      }
    }

    return {
      success: true,
      data: hermanos,
      total: hermanos.length
    }
  } catch (err) {
    console.error('Error en GET /api/hermanos/por-categoria:', err)
    return {
      success: false,
      message: 'Error al cargar hermanos de la categoría',
      data: []
    }
  }
})