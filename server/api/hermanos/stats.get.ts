import { executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Total y activos (basado en colegiado_data)
    const totalRes: any = await executeQuerySingle(`
      SELECT 
        COUNT(DISTINCT cd.colegiado_id) AS total,
        SUM(CASE WHEN cd.estado = 'activo' THEN 1 ELSE 0 END) AS activos
      FROM colegiado_data cd
    `)

    // Habilitados y suspendidos (basado en colegiado_estado)
    const estadosRes: any = await executeQuerySingle(`
      SELECT 
        SUM(CASE WHEN ce.codigo = 'HABILITADO' THEN 1 ELSE 0 END) AS habilitados,
        SUM(CASE WHEN ce.codigo = 'SUSPENDIDO' THEN 1 ELSE 0 END) AS suspendidos,
        SUM(CASE WHEN ce.codigo = 'EXPULSADO' THEN 1 ELSE 0 END) AS vitalicios,
        SUM(CASE WHEN ce.codigo = 'FALLECIDO' THEN 1 ELSE 0 END) AS fallecidos
      FROM colegiado_data cd
      LEFT JOIN estados ce ON ce.id = cd.estado__id;
    `)

    // Morosos: sin ultima_fecha_pago o hace > 365 dias
    const morosoRes: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT cd.colegiado_id) AS morosos
      FROM colegiado_data cd
      LEFT JOIN colegiado_estado ce ON ce.colegiado_id = cd.colegiado_id
      WHERE ce.ultima_fecha_pago IS NULL OR DATEDIFF(CURDATE(), ce.ultima_fecha_pago) > 365
    `)

    // Nuevos este mes: basados en created_at en colegiado_data
    const nuevosRes: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT cd.colegiado_id) AS nuevos
      FROM colegiado_data cd
      WHERE MONTH(cd.created_at) = MONTH(CURDATE()) AND YEAR(cd.created_at) = YEAR(CURDATE())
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

    // Contar aspirantes: hermanos con categoría que contenga "aspirante"
    const aspirantesRes: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT cd.colegiado_id) AS cnt
      FROM colegiado_data cd
      WHERE EXISTS (
        SELECT 1 FROM colegiado_asignaciones a
        JOIN colegiado_categorias cc ON a.categoria_id = cc.id
        WHERE a.colegiado_id = cd.colegiado_id 
        AND UPPER(cc.nombre) LIKE '%ASPIRANTE%'
        AND a.activa = 1
      )
    `)

    // Contar hermanos activos: hermanos con categoría que contenga "hermano activo"
    const hermanosActivosRes: any = await executeQuerySingle(`
      SELECT COUNT(DISTINCT cd.colegiado_id) AS cnt
      FROM colegiado_data cd
      WHERE EXISTS (
        SELECT 1 FROM colegiado_asignaciones a
        JOIN colegiado_categorias cc ON a.categoria_id = cc.id
        WHERE a.colegiado_id = cd.colegiado_id 
        AND UPPER(cc.nombre) LIKE '%Hermanos Activos%'
        AND a.activa = 1
      )
    `)

    return {
      success: true,
      data: {
        total: Number(totalRes?.total || 0),
        activos: Number(totalRes?.activos || 0),
        habilitados: Number(estadosRes?.habilitados || 0),
        suspendidos: Number(estadosRes?.suspendidos || 0),
        vitalicios: Number(estadosRes?.vitalicios || 0),
        fallecidos: Number(estadosRes?.fallecidos || 0),
        morosos: Number(morosoRes?.morosos || 0),
        nuevos_mes: Number(nuevosRes?.nuevos || 0),
        cuad_15: Number(cuad15Res?.cnt || 0),
        cuad_23: Number(cuad23Res?.cnt || 0),
        cumple_semana: Number(cumpleRes?.cnt || 0),
        aspirantes: Number(aspirantesRes?.cnt || 0),
        hermanos_activos: Number(hermanosActivosRes?.cnt || 0)
      }
    }
  } catch (err) {
    console.error('Error en /api/hermanos/stats:', err)
    return { success: false, message: 'Error interno', data: {} }
  }
})
