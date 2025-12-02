// server/api/egresos/stats.get.ts
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    
    // Construir condiciones de filtro para las estadísticas
    const whereConditions: string[] = ["e.estado != 'anulado'"]
    const queryParams: any[] = []

    // Aplicar mismos filtros que en el endpoint principal
    if (query.fechaInicio) {
      whereConditions.push('e.fecha >= ?')
      queryParams.push(query.fechaInicio)
    }
    
    if (query.fechaFin) {
      whereConditions.push('e.fecha <= ?')
      queryParams.push(query.fechaFin)
    }

    if (query.proveedor) {
      whereConditions.push('p.razon_social LIKE ?')
      queryParams.push(`%${query.proveedor}%`)
    }

    if (query.serie) {
      whereConditions.push('e.serie LIKE ?')
      queryParams.push(`%${query.serie}%`)
    }

    if (query.numero) {
      whereConditions.push('e.numero LIKE ?')
      queryParams.push(`%${query.numero}%`)
    }

    if (query.moneda && query.moneda !== 'todas') {
      whereConditions.push('e.moneda = ?')
      queryParams.push(query.moneda)
    }

    if (query.estado && query.estado !== 'todos') {
      whereConditions.push('e.estado = ?')
      queryParams.push(query.estado)
    }

    if (query.categorias) {
      const categorias = Array.isArray(query.categorias) 
        ? query.categorias 
        : [query.categorias]
      
      if (categorias.length > 0) {
        const placeholders = categorias.map(() => '?').join(',')
        whereConditions.push(`e.tipo_gasto IN (${placeholders})`)
        queryParams.push(...categorias)
      }
    }

    const whereClause = whereConditions.length > 0 
      ? `WHERE ${whereConditions.join(' AND ')}` 
      : ''

    const joinClause = whereConditions.includes('p.razon_social') 
      ? 'LEFT JOIN proveedor p ON e.idproveedor = p.id' 
      : ''

    // 1. Total por moneda (egresos) con filtros
    const totalesPorMonedaQuery = `
      SELECT moneda, SUM(total) as total
      FROM egreso e
      ${joinClause}
      ${whereClause}
      GROUP BY moneda
    `
    const totalesPorMoneda = await executeQuery(totalesPorMonedaQuery, queryParams)
    const totalSoles = totalesPorMoneda.find((t: any) => t.moneda === 'PEN')?.total || 0
    const totalDolares = totalesPorMoneda.find((t: any) => t.moneda === 'USD')?.total || 0
    const totalEuros = totalesPorMoneda.find((t: any) => t.moneda === 'EUR')?.total || 0
    // 2. Pendientes por Pagar con filtros
    const pendientesQuery = `
      SELECT 
        e.moneda,
        SUM(total) as total_pendiente,
        COUNT(*) as cantidad
      FROM egreso e
      ${joinClause}
      WHERE e.estado != 'anulado' AND e.estado = 'pendiente'
        ${whereConditions.length > 0 ? 'AND ' + whereConditions.join(' AND ').replace('e.estado != \'anulado\' AND ', '') : ''}
      GROUP BY e.moneda
    `

    const pendientes = await executeQuery(pendientesQuery, queryParams.filter(p => !p.includes('anulado')))
    
    const totalPendienteSoles = pendientes.find((p: any) => p.moneda === 'PEN')?.total_pendiente || 0
    const totalPendienteDolares = pendientes.find((p: any) => p.moneda === 'USD')?.total_pendiente || 0
    const totalPendienteEuros = pendientes.find((p: any) => p.moneda === 'EUR')?.total_pendiente || 0
    const facturasPendientesCount = pendientes.reduce((acc: number, p: any) => acc + (p.cantidad || 0), 0)

    // 3. Último Mes por moneda con filtros
    const ultimoMesQuery = `
      SELECT 
        moneda,
        SUM(total) as total_ultimo_mes
      FROM egreso e
      ${joinClause}
      WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
        AND e.estado != 'anulado'
        ${whereConditions.length > 0 ? 'AND ' + whereConditions.join(' AND ').replace('e.estado != \'anulado\' AND ', '') : ''}
      GROUP BY moneda
    `
    const ultimoMes = await executeQuery(ultimoMesQuery, queryParams.filter(p => !p.includes('anulado')))
     const totalUltimoMesSoles = ultimoMes.find((m: any) => m.moneda === 'PEN')?.total_ultimo_mes || 0
    const totalUltimoMesDolares = ultimoMes.find((m: any) => m.moneda === 'USD')?.total_ultimo_mes || 0
    const totalUltimoMesEuros = ultimoMes.find((m: any) => m.moneda === 'EUR')?.total_ultimo_mes || 0
     // 4. Variación respecto al mes anterior con filtros
    const mesAnteriorQuery = `
      SELECT 
        SUM(total) as total_mes_anterior
      FROM egreso e
      ${joinClause}
      WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 2 MONTH)
        AND fecha < DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
        AND moneda = 'PEN'
        AND e.estado != 'anulado'
        ${whereConditions.length > 0 ? 'AND ' + whereConditions.join(' AND ').replace('e.estado != \'anulado\' AND ', '') : ''}
    `

    const mesAnterior = await executeQuery(mesAnteriorQuery, queryParams.filter(p => !p.includes('anulado')))
    
    const totalMesAnterior = mesAnterior[0]?.total_mes_anterior || 0
    const variacionMes = totalMesAnterior > 0 
      ? ((totalUltimoMesSoles - totalMesAnterior) / totalMesAnterior) * 100 
      : totalUltimoMesSoles > 0 ? 100 : 0

    // 5. Estadísticas de Solicitudes (no aplican filtros de egresos)
    const solicitudesPendientes = await executeQuery(`
      SELECT COUNT(*) as total
      FROM egreso_solicitudes
      WHERE estado IN ('pendiente', 'en_revision')
    `)
    // 6. Distribución por tipo de gasto con filtros
    const totalMesQuery = `
      SELECT SUM(total) as total_mes
      FROM egreso e
      ${joinClause}
      WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH) 
        AND e.estado != 'anulado'
        ${whereConditions.length > 0 ? 'AND ' + whereConditions.join(' AND ').replace('e.estado != \'anulado\' AND ', '') : ''}
    `

    const totalMesResult = await executeQuery(totalMesQuery, queryParams.filter(p => !p.includes('anulado')))
    const totalMes = totalMesResult[0]?.total_mes || 1

    const tiposGastosQuery = `
      SELECT 
        tipo_gasto,
        COUNT(*) as cantidad,
        SUM(total) as monto
      FROM egreso e
      ${joinClause}
      WHERE fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
        AND e.estado != 'anulado'
        ${whereConditions.length > 0 ? 'AND ' + whereConditions.join(' AND ').replace('e.estado != \'anulado\' AND ', '') : ''}
      GROUP BY tipo_gasto
      ORDER BY monto DESC
    `

    const tiposGastos = await executeQuery(tiposGastosQuery, queryParams.filter(p => !p.includes('anulado')))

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