import { getQuery } from 'h3'
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const { year, month } = getQuery(event)
    const y = parseInt((year as string) || new Date().getFullYear().toString())
    const m = parseInt((month as string) || (new Date().getMonth() + 1).toString())

    const fechaInicio = `${y}-${String(m).padStart(2, '0')}-01`
    const fechaFin = `${y}-${String(m).padStart(2, '0')}-31`

    // Totales del mes
    const totalsRows = await executeQuery(
      `SELECT 
         COUNT(*) as total,
         SUM(CASE WHEN active = 1 THEN 1 ELSE 0 END) as activos,
         SUM(CASE WHEN active = 0 THEN 1 ELSE 0 END) as inactivos
       FROM colegiado_auth
       WHERE DATE(created_at) BETWEEN ? AND ?`,
      [fechaInicio, fechaFin]
    )

    const totals = totalsRows[0] || { total: 0, activos: 0, inactivos: 0 }

    // Serie diaria: nuevos registros por día
    const serie = await executeQuery(
      `SELECT DATE(created_at) as fecha,
              COUNT(*) as registrados,
              SUM(CASE WHEN active = 1 THEN 1 ELSE 0 END) as activos
       FROM colegiado_auth
       WHERE DATE(created_at) BETWEEN ? AND ?
       GROUP BY DATE(created_at)
       ORDER BY fecha ASC`,
      [fechaInicio, fechaFin]
    )

    return {
      success: true,
      data: {
        total: Number(totals.total || 0),
        activos: Number(totals.activos || 0),
        inactivos: Number(totals.inactivos || 0),
        serie: serie.map((r: any) => ({ fecha: r.fecha, registrados: Number(r.registrados || 0), activos: Number(r.activos || 0) }))
      }
    }
  } catch (error: any) {
    console.error('Error en resumen mensual de colegiados:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})