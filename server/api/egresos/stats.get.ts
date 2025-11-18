// server/api/egresos/stats.get.ts
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // 1. Total por moneda (egresos)
    const totalesPorMoneda = await executeQuery(`
      SELECT moneda, SUM(total) as total
      FROM egreso
      WHERE estado != 'anulado'
      GROUP BY moneda
    `)

    const totalSoles = totalesPorMoneda.find((t: any) => t.moneda === 'PEN')?.total || 0
    const totalDolares = totalesPorMoneda.find((t: any) => t.moneda === 'USD')?.total || 0
    const totalEuros = totalesPorMoneda.find((t: any) => t.moneda === 'EUR')?.total || 0

    // 2. Pendientes por Pagar
    const pendientes = await executeQuery(`
      SELECT 
        e.moneda,
        SUM(e.total - COALESCE((SELECT SUM(monto) FROM pago_egreso WHERE idegreso = e.idegreso), 0)) as total_pendiente,
        COUNT(*) as cantidad
      FROM egreso e
      WHERE e.total > COALESCE((SELECT SUM(monto) FROM pago_egreso WHERE idegreso = e.idegreso), 0)
        AND e.estado != 'anulado'
      GROUP BY e.moneda
    `)
    
    const totalPendienteSoles = pendientes.find((p: any) => p.moneda === 'PEN')?.total_pendiente || 0
    const totalPendienteDolares = pendientes.find((p: any) => p.moneda === 'USD')?.total_pendiente || 0
    const totalPendienteEuros = pendientes.find((p: any) => p.moneda === 'EUR')?.total_pendiente || 0
    const facturasPendientesCount = pendientes.reduce((acc: number, p: any) => acc + (p.cantidad || 0), 0)

    // 3. Último Mes por moneda
    const ultimoMes = await executeQuery(`
      SELECT 
        moneda,
        SUM(total) as total_ultimo_mes
      FROM egreso
      WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
        AND estado != 'anulado'
      GROUP BY moneda
    `)
    
    const totalUltimoMesSoles = ultimoMes.find((m: any) => m.moneda === 'PEN')?.total_ultimo_mes || 0
    const totalUltimoMesDolares = ultimoMes.find((m: any) => m.moneda === 'USD')?.total_ultimo_mes || 0
    const totalUltimoMesEuros = ultimoMes.find((m: any) => m.moneda === 'EUR')?.total_ultimo_mes || 0

    // 4. Variación respecto al mes anterior
    const mesAnterior = await executeQuery(`
      SELECT 
        SUM(total) as total_mes_anterior
      FROM egreso
      WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 2 MONTH)
        AND fecha < DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
        AND moneda = 'PEN'
        AND estado != 'anulado'
    `)
    
    const totalMesAnterior = mesAnterior[0]?.total_mes_anterior || 0
    const variacionMes = totalMesAnterior > 0 
      ? ((totalUltimoMesSoles - totalMesAnterior) / totalMesAnterior) * 100 
      : totalUltimoMesSoles > 0 ? 100 : 0

    // 5. Estadísticas de Solicitudes
    const solicitudesPendientes = await executeQuery(`
      SELECT COUNT(*) as total
      FROM egreso_solicitudes
      WHERE estado IN ('pendiente', 'en_revision')
    `)

    // 6. Distribución por tipo de gasto (egresos del mes)
    const totalMesQuery = await executeQuery(`
      SELECT SUM(total) as total_mes
      FROM egreso 
      WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH) 
        AND estado != 'anulado'
    `)
    const totalMes = totalMesQuery[0]?.total_mes || 1 // Evitar división por cero

    const tiposGastos = await executeQuery(`
      SELECT 
        tipo_gasto,
        COUNT(*) as cantidad,
        SUM(total) as monto
      FROM egreso
      WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
        AND estado != 'anulado'
      GROUP BY tipo_gasto
      ORDER BY monto DESC
    `)

    // Calcular porcentajes
    const tiposGastosConPorcentaje = tiposGastos.map((tipo: any) => ({
      ...tipo,
      porcentaje: totalMes > 0 ? Math.round((tipo.monto / totalMes) * 100 * 100) / 100 : 0
    }))

    // 7. Presupuesto (ejemplo)
    const presupuestoMensual = 10000 // Valor por defecto
    const porcentajePresupuesto = totalUltimoMesSoles > 0 
      ? Math.min((totalUltimoMesSoles / presupuestoMensual) * 100, 100) 
      : 0

    return {
      success: true,
      data: {
        totales: {
          totalSoles,
          totalDolares,
          totalEuros
        },
        pendientes: {
          monto: totalPendienteSoles,
          montoDolares: totalPendienteDolares,
          montoEuros: totalPendienteEuros,
          facturas: facturasPendientesCount
        },
        ultimoMes: {
          totalSoles: totalUltimoMesSoles,
          totalDolares: totalUltimoMesDolares,
          totalEuros: totalUltimoMesEuros,
          variacionPorcentaje: Math.round(variacionMes * 100) / 100
        },
        solicitudes: {
          pendientes: solicitudesPendientes[0]?.total || 0
        },
        presupuesto: {
          restante: Math.max(presupuestoMensual - totalUltimoMesSoles, 0),
          porcentaje: Math.round(porcentajePresupuesto * 100) / 100
        },
        tiposGastos: tiposGastosConPorcentaje
      }
    }
  } catch (error: any) {
    console.error('Error al obtener estadísticas de egresos:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})