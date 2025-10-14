import { executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Total y activos
    const totalRes: any = await executeQuerySingle(`
      SELECT 
        COUNT(DISTINCT ca.id) AS total,
        SUM(CASE WHEN ca.active = 1 THEN 1 ELSE 0 END) AS activos
      FROM colegiado_auth ca
      JOIN colegiado_data cd ON ca.id = cd.colegiado_id
    `)

    // Morosos: sin ultima_fecha_pago o hace > 365 dias
    const morosoRes: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT ca.id) AS morosos
      FROM colegiado_auth ca
      JOIN colegiado_data cd ON ca.id = cd.colegiado_id
      LEFT JOIN colegiado_estado ce ON ce.colegiado_id = ca.id
      WHERE ce.ultima_fecha_pago IS NULL OR DATEDIFF(CURDATE(), ce.ultima_fecha_pago) > 365
    `)

    // Nuevos este mes: basados en created_at en colegiado_data o colegiado_auth
    const nuevosRes: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT ca.id) AS nuevos
      FROM colegiado_auth ca
      JOIN colegiado_data cd ON ca.id = cd.colegiado_id
      WHERE (MONTH(cd.created_at) = MONTH(CURDATE()) AND YEAR(cd.created_at) = YEAR(CURDATE()))
         OR (MONTH(ca.created_at) = MONTH(CURDATE()) AND YEAR(ca.created_at) = YEAR(CURDATE()))
    `)

    // Contar miembros asignados a cuadrillas por número (15 y 23)
    const cuad15Res: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT a.colegiado_id) AS cnt
      FROM colegiado_asignaciones a
      JOIN colegiado_cuadrillas cu ON a.cuadrilla_id = cu.id
      WHERE a.activa = 1 AND cu.numero_cuadrilla = 15
    `)

    const cuad23Res: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT a.colegiado_id) AS cnt
      FROM colegiado_asignaciones a
      JOIN colegiado_cuadrillas cu ON a.cuadrilla_id = cu.id
      WHERE a.activa = 1 AND cu.numero_cuadrilla = 23
    `)

    // Cumpleaños esta semana: comparar fecha_nacimiento con la semana actual (ignorando año)
    const cumpleRes: any = await executeQuerySingle(`
      SELECT COUNT(*) AS cnt FROM colegiado_data cd
      WHERE cd.fecha_nacimiento IS NOT NULL
        AND WEEKOFYEAR(STR_TO_DATE(CONCAT(YEAR(CURDATE()), '-', DATE_FORMAT(cd.fecha_nacimiento, '%m-%d')), '%Y-%m-%d')) = WEEKOFYEAR(CURDATE())
    `)

    return {
      success: true,
      data: {
        total: Number(totalRes?.total || 0),
        activos: Number(totalRes?.activos || 0),
        morosos: Number(morosoRes?.morosos || 0),
        nuevos_mes: Number(nuevosRes?.nuevos || 0),
        cuad_15: Number(cuad15Res?.cnt || 0),
        cuad_23: Number(cuad23Res?.cnt || 0),
        cumple_semana: Number(cumpleRes?.cnt || 0)
      }
    }
  } catch (err) {
    console.error('Error en /api/hermanos/stats:', err)
    return { success: false, message: 'Error interno', data: {} }
  }
})
