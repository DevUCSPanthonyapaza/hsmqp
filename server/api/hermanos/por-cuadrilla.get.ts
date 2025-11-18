import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const cuadrilla_id = query.cuadrilla_id as string

    if (!cuadrilla_id) {
      return {
        success: false,
        message: 'El ID de la cuadrilla es requerido',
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
        est.id as estado_id,
        est.codigo as estado_actual,
        cd.telefono,
        cd.celular,
        cd.email
       FROM colegiado_data cd
       INNER JOIN colegiado_asignaciones ca ON cd.colegiado_id = ca.colegiado_id
       LEFT JOIN estados est ON ca.estado_id = est.id
       WHERE ca.cuadrilla_id = ?
       AND ca.activa = 1
       AND ca.fecha_fin IS NULL
       ORDER BY cd.nombres, cd.apellidos`,
      [cuadrilla_id]
    )

    if (!hermanos || hermanos.length === 0) {
      return {
        success: false,
        message: 'No se encontraron hermanos en esta cuadrilla',
        data: []
      }
    }

    return {
      success: true,
      data: hermanos,
      total: hermanos.length
    }
  } catch (err) {
    console.error('Error en GET /api/hermanos/por-cuadrilla:', err)
    return {
      success: false,
      message: 'Error al cargar hermanos de la cuadrilla',
      data: []
    }
  }
})