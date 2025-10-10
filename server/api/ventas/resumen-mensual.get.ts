import { getQuery } from 'h3'
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const { year, month } = getQuery(event)
    const y = parseInt((year as string) || new Date().getFullYear().toString())
    const m = parseInt((month as string) || (new Date().getMonth() + 1).toString())

    const fechaInicio = `${y}-${String(m).padStart(2, '0')}-01`
    const fechaFin = `${y}-${String(m).padStart(2, '0')}-31`

    // Total mensual
    const totalRows = await executeQuery(
      `SELECT SUM(v.txtTOTAL) as total
       FROM venta v
       WHERE DATE(v.txtFECHA_DOCUMENTO) BETWEEN ? AND ?`,
      [fechaInicio, fechaFin]
    )

    const totalMensual = Number(totalRows[0]?.total || 0)

    // Serie diaria
    const serie = await executeQuery(
      `SELECT DATE(v.txtFECHA_DOCUMENTO) as fecha, SUM(v.txtTOTAL) as total
       FROM venta v
       WHERE DATE(v.txtFECHA_DOCUMENTO) BETWEEN ? AND ?
       GROUP BY DATE(v.txtFECHA_DOCUMENTO)
       ORDER BY fecha ASC`,
      [fechaInicio, fechaFin]
    )

    return {
      success: true,
      data: {
        total: totalMensual,
        serie: serie.map((r: any) => ({ fecha: r.fecha, total: Number(r.total || 0) }))
      }
    }
  } catch (error: any) {
    console.error('Error en resumen mensual de ventas:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})