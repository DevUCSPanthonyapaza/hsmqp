import { executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const active = await executeQuerySingle(`
      SELECT COUNT(DISTINCT ca.id) AS cnt
      FROM colegiado_auth ca
      JOIN colegiado_data cd ON ca.id = cd.colegiado_id
      WHERE ca.active = 1
    `)

    const moroso = await executeQuerySingle(`
      SELECT COUNT(DISTINCT ca.id) AS cnt
      FROM colegiado_auth ca
      JOIN colegiado_data cd ON ca.id = cd.colegiado_id
      LEFT JOIN colegiado_estado ce ON ce.colegiado_id = ca.id
      WHERE ce.incorrecto = 1
    `)

    const porCuadrilla = await executeQuerySingle(`
      SELECT COUNT(DISTINCT ca.id) AS cnt
      FROM colegiado_auth ca
      JOIN colegiado_data cd ON ca.id = cd.colegiado_id
      WHERE EXISTS (SELECT 1 FROM colegiado_asignaciones a WHERE a.colegiado_id = ca.id AND a.cuadrilla_id IS NOT NULL AND a.activa = 1)
    `)

    const withPhoto = await executeQuerySingle(`
      SELECT COUNT(*) AS cnt FROM colegiado_data WHERE pic_user IS NOT NULL AND TRIM(pic_user) <> ''
    `)

    const withLastActivity = await executeQuerySingle(`
      SELECT COUNT(*) AS cnt FROM (
        SELECT cd.colegiado_id as id, GREATEST(IFNULL(cd.fecha_update, '1970-01-01'), '1970-01-01') AS last FROM colegiado_data cd
      ) t WHERE t.last IS NOT NULL
    `)

    return {
      success: true,
      data: {
        activos: Number(active?.cnt || 0),
        morosos: Number(moroso?.cnt || 0),
        por_cuadrilla: Number(porCuadrilla?.cnt || 0),
        con_foto: Number(withPhoto?.cnt || 0),
        con_ultima_actividad: Number(withLastActivity?.cnt || 0)
      }
    }
  } catch (err) {
    console.error('Error en /api/hermanos/debug:', err)
    return { success: false, message: 'Error interno' }
  }
})
