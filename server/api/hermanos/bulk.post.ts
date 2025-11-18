import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const ids = body.ids || []

    if (!Array.isArray(ids) || ids.length === 0) {
      return {
        success: false,
        message: 'Debe proporcionar un array de IDs',
        data: []
      }
    }

    // Obtener hermanos por IDs
    const placeholders = ids.map(() => '?').join(',')
    const hermanos = await executeQuery(
      `SELECT 
        cd.colegiado_id as id,
        cd.codigo,
        cd.nombres,
        cd.apellidos,
        cd.dni,
        cd.email,
        cd.telefono,
        cd.estado,
        cd.fecha_ingreso,
        GROUP_CONCAT(DISTINCT cc.nombre) as categorias
       FROM colegiado_data cd
       LEFT JOIN colegiado_asignaciones ca ON cd.colegiado_id = ca.colegiado_id
       LEFT JOIN colegiado_categorias cc ON ca.categoria_id = cc.id
       WHERE cd.colegiado_id IN (${placeholders})
       GROUP BY cd.colegiado_id
       ORDER BY cd.apellidos, cd.nombres`,
      ids
    )

    return {
      success: true,
      data: hermanos,
      total: hermanos.length
    }
  } catch (err) {
    console.error('Error en POST /api/hermanos/bulk:', err)
    return {
      success: false,
      message: 'Error al obtener hermanos',
      data: []
    }
  }
})
