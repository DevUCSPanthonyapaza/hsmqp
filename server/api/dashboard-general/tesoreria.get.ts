// api/dashboard-general/tesoreria.get.ts - VERSIÓN COMPLETAMENTE CORREGIDA
import { executeQuery } from '../../utils/database'

// FUNCIÓN AUXILIAR PARA FILTRAR FLUJO DE CAJA SEGÚN PERÍODO
function getFlujoCajaWhereCondition(periodo: string): string {
  const today = new Date()
  const currentYear = today.getFullYear()
  
  switch (periodo) {
    case 'dia':
      return `AND periodo.mes = DATE_FORMAT(CURRENT_DATE(), '%Y-%m-01')`
    case 'semana':
      const startOfWeek = new Date(today.setDate(today.getDate() - today.getDay()))
      return `AND periodo.mes >= DATE_FORMAT('${startOfWeek.toISOString().split('T')[0]}', '%Y-%m-01')`
    case 'mes':
      return `AND periodo.mes = DATE_FORMAT(CURRENT_DATE(), '%Y-%m-01')`
    case 'semestre':
      const sixMonthsAgo = new Date(today.getFullYear(), today.getMonth() - 6, 1)
      return `AND periodo.mes >= DATE_FORMAT('${sixMonthsAgo.toISOString().split('T')[0]}', '%Y-%m-01')`
    case 'año':
      return `AND YEAR(periodo.mes) = ${currentYear}`
    default:
      return ''
  }
}

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const { periodo = 'mes' } = query

    console.log('🔧 Periodo recibido en backend:', periodo)

    let dateCondition = ''
    let ingresoDateCondition = ''
    let egresoDateCondition = ''
    let balanceDateCondition = ''
    let deudasDateCondition = ''
    let flujoCajaDateCondition = ''

    switch (periodo) {
      case 'dia':
        dateCondition = 'AND DATE(fecha) = CURRENT_DATE()'
        ingresoDateCondition = 'AND DATE(fecha_emision) = CURRENT_DATE()'
        egresoDateCondition = 'AND DATE(fecha) = CURRENT_DATE()'
        balanceDateCondition = 'AND DATE(fecha_emision) = CURRENT_DATE()'
        deudasDateCondition = 'AND DATE(created_at) = CURRENT_DATE()'
        flujoCajaDateCondition = 'AND fecha_emision >= CURRENT_DATE()'
        break
      case 'semana':
        dateCondition = 'AND YEARWEEK(fecha) = YEARWEEK(CURRENT_DATE())'
        ingresoDateCondition = 'AND YEARWEEK(fecha_emision) = YEARWEEK(CURRENT_DATE())'
        egresoDateCondition = 'AND YEARWEEK(fecha) = YEARWEEK(CURRENT_DATE())'
        balanceDateCondition = 'AND YEARWEEK(fecha_emision) = YEARWEEK(CURRENT_DATE())'
        deudasDateCondition = 'AND YEARWEEK(created_at) = YEARWEEK(CURRENT_DATE())'
        flujoCajaDateCondition = 'AND fecha_emision >= DATE_SUB(CURRENT_DATE(), INTERVAL 1 WEEK)'
        break
      case 'mes':
        dateCondition = 'AND MONTH(fecha) = MONTH(CURRENT_DATE()) AND YEAR(fecha) = YEAR(CURRENT_DATE())'
        ingresoDateCondition = 'AND MONTH(fecha_emision) = MONTH(CURRENT_DATE()) AND YEAR(fecha_emision) = YEAR(CURRENT_DATE())'
        egresoDateCondition = 'AND MONTH(fecha) = MONTH(CURRENT_DATE()) AND YEAR(fecha) = YEAR(CURRENT_DATE())'
        balanceDateCondition = 'AND MONTH(fecha_emision) = MONTH(CURRENT_DATE()) AND YEAR(fecha_emision) = YEAR(CURRENT_DATE())'
        deudasDateCondition = 'AND MONTH(created_at) = MONTH(CURRENT_DATE()) AND YEAR(created_at) = YEAR(CURRENT_DATE())'
        flujoCajaDateCondition = 'AND fecha_emision >= DATE_SUB(CURRENT_DATE(), INTERVAL 1 MONTH)'
        break
      case 'semestre':
        dateCondition = 'AND fecha >= DATE_SUB(CURRENT_DATE(), INTERVAL 6 MONTH)'
        ingresoDateCondition = 'AND fecha_emision >= DATE_SUB(CURRENT_DATE(), INTERVAL 6 MONTH)'
        egresoDateCondition = 'AND fecha >= DATE_SUB(CURRENT_DATE(), INTERVAL 6 MONTH)'
        balanceDateCondition = 'AND fecha_emision >= DATE_SUB(CURRENT_DATE(), INTERVAL 6 MONTH)'
        deudasDateCondition = 'AND created_at >= DATE_SUB(CURRENT_DATE(), INTERVAL 6 MONTH)'
        flujoCajaDateCondition = 'AND fecha_emision >= DATE_SUB(CURRENT_DATE(), INTERVAL 6 MONTH)'
        break
      case 'año':
        dateCondition = 'AND YEAR(fecha) = YEAR(CURRENT_DATE())'
        ingresoDateCondition = 'AND YEAR(fecha_emision) = YEAR(CURRENT_DATE())'
        egresoDateCondition = 'AND YEAR(fecha) = YEAR(CURRENT_DATE())'
        balanceDateCondition = 'AND YEAR(fecha_emision) = YEAR(CURRENT_DATE())'
        deudasDateCondition = 'AND YEAR(created_at) = YEAR(CURRENT_DATE())'
        flujoCajaDateCondition = 'AND YEAR(fecha_emision) = YEAR(CURRENT_DATE())'
        break
    }

    // ESTADÍSTICAS FINANCIERAS - COMPLETAMENTE FILTRADAS
    const statsQuery = `
      SELECT 
        -- Ingresos del período
        COALESCE((
          SELECT SUM(total) 
          FROM ingreso 
          WHERE estado = 'ACTIVO' 
          ${ingresoDateCondition}
        ), 0) as ingresos_mes,
        
        -- Egresos del período
        COALESCE((
          SELECT SUM(total) 
          FROM egreso 
          WHERE estado = 'completado' 
          ${egresoDateCondition}
        ), 0) as egresos_mes,
        
        -- Balance del período (NO histórico)
        (
          COALESCE((
            SELECT SUM(total) 
            FROM ingreso 
            WHERE estado = 'ACTIVO' 
            ${ingresoDateCondition}
          ), 0) -
          COALESCE((
            SELECT SUM(total) 
            FROM egreso 
            WHERE estado = 'completado' 
            ${egresoDateCondition}
          ), 0)
        ) as balance,
        
        -- Deudas pendientes del período
        COALESCE((
          SELECT COUNT(*) * 50 -- Estimado de deuda promedio por hermano suspendido
          FROM colegiado_data 
          WHERE estado__id = '7056462c-a9d0-11f0-8610-010f4b4a9301' -- SUSPENDIDO
          ${deudasDateCondition.replace('created_at', 'colegiado_data.created_at')}
        ), 0) as deudas_pendientes,
        
        -- Máximo valor para gráficos
        GREATEST(
          (SELECT COALESCE(MAX(total), 0) FROM ingreso WHERE estado = 'ACTIVO' ${ingresoDateCondition}),
          (SELECT COALESCE(MAX(total), 0) FROM egreso WHERE estado = 'completado' ${egresoDateCondition}),
          1000
        ) as max_valor
    `

    // FLUJO DE CAJA - COMPLETAMENTE FILTRADO POR PERÍODO
    const flujoCajaQuery = `
      SELECT 
        DATE_FORMAT(periodo.mes, '%b') as mes,
        COALESCE(i.ingresos, 0) as ingresos,
        COALESCE(e.egresos, 0) as egresos,
        (COALESCE(i.ingresos, 0) - COALESCE(e.egresos, 0)) as balance
      FROM (
        SELECT DATE_FORMAT(DATE_SUB(CURRENT_DATE, INTERVAL n MONTH), '%Y-%m-01') as mes
        FROM (SELECT 0 as n UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5) meses
        ORDER BY mes
      ) periodo
      LEFT JOIN (
        SELECT 
          DATE_FORMAT(fecha_emision, '%Y-%m-01') as mes,
          SUM(total) as ingresos
        FROM ingreso 
        WHERE estado = 'ACTIVO'
          AND fecha_emision >= DATE_SUB(CURRENT_DATE, INTERVAL 6 MONTH)
          ${periodo !== 'año' ? `AND fecha_emision >= DATE_SUB(CURRENT_DATE, INTERVAL 6 MONTH)` : ''}
        GROUP BY DATE_FORMAT(fecha_emision, '%Y-%m-01')
      ) i ON periodo.mes = i.mes
      LEFT JOIN (
        SELECT 
          DATE_FORMAT(fecha, '%Y-%m-01') as mes,
          SUM(total) as egresos
        FROM egreso 
        WHERE estado = 'completado'
          AND fecha >= DATE_SUB(CURRENT_DATE, INTERVAL 6 MONTH)
          ${periodo !== 'año' ? `AND fecha >= DATE_SUB(CURRENT_DATE, INTERVAL 6 MONTH)` : ''}
        GROUP BY DATE_FORMAT(fecha, '%Y-%m-01')
      ) e ON periodo.mes = e.mes
      WHERE 1=1
      ${getFlujoCajaWhereCondition(periodo)}
      ORDER BY periodo.mes
    `

    // ÚLTIMAS TRANSACCIONES - COMPLETAMENTE FILTRADAS POR PERÍODO
    const transaccionesQuery = `
      (SELECT 
        id as id,
        'ingreso' as tipo,
        CONCAT('Ingreso - ', COALESCE(observaciones, 'Sin descripción')) as descripcion,
        fecha_emision as fecha,
        total as monto,
        COALESCE(moneda, 'PEN') as metodo,
        estado
      FROM ingreso 
      WHERE estado = 'ACTIVO'
      ${ingresoDateCondition}
      ORDER BY fecha_emision DESC
      LIMIT 5)
      
      UNION ALL
      
      (SELECT 
        idegreso as id,
        'egreso' as tipo,
        CONCAT('Egreso - ', COALESCE(observaciones, 'Sin descripción')) as descripcion,
        fecha as fecha,
        total as monto,
        COALESCE(moneda, 'PEN') as metodo,
        estado
      FROM egreso 
      WHERE estado = 'completado'
      ${egresoDateCondition}
      ORDER BY fecha DESC
      LIMIT 5)
      
      ORDER BY fecha DESC
      LIMIT 10
    `

    // MOVIMIENTOS DE TESORERÍA - COMPLETAMENTE FILTRADOS POR PERÍODO
    const movimientosQuery = `
      (SELECT 
        id as id,
        fecha_emision as fecha,
        COALESCE(observaciones, 'Ingreso sin descripción') as descripcion,
        'Ingreso' as tipo,
        COALESCE(moneda, 'PEN') as metodo,
        total as monto,
        estado
      FROM ingreso 
      WHERE estado = 'ACTIVO'
      ${ingresoDateCondition}
      ORDER BY fecha_emision DESC
      LIMIT 10)
      
      UNION ALL
      
      (SELECT 
        idegreso as id,
        fecha as fecha,
        COALESCE(observaciones, 'Egreso sin descripción') as descripcion,
        'Egreso' as tipo,
        COALESCE(moneda, 'PEN') as metodo,
        total as monto,
        estado
      FROM egreso 
      WHERE estado = 'completado'
      ${egresoDateCondition}
      ORDER BY fecha DESC
      LIMIT 10)
      
      ORDER BY fecha DESC
      LIMIT 20
    `

    // EJECUTAR TODAS LAS CONSULTAS EN PARALELO
    const [
      statsResult,
      flujoCajaResult, 
      transaccionesResult, 
      movimientosResult
    ] = await Promise.all([
      executeQuery(statsQuery),
      executeQuery(flujoCajaQuery),
      executeQuery(transaccionesQuery),
      executeQuery(movimientosQuery)
    ])

    // FORMATEAR TRANSACCIONES
    const transaccionesFormateadas = transaccionesResult.map((t: any) => ({
      ...t,
      fecha: new Date(t.fecha).toLocaleDateString('es-PE'),
      montoColor: t.tipo === 'ingreso' ? 'text-green-600' : 'text-red-600',
      bgColor: t.tipo === 'ingreso' ? 'bg-green-100' : 'bg-red-100',
      textColor: t.tipo === 'ingreso' ? 'text-green-600' : 'text-red-600'
    }))

    // FORMATEAR MOVIMIENTOS
    const movimientosFormateados = movimientosResult.map((m: any) => {
      const isIngreso = m.tipo === 'Ingreso'
      return {
        ...m,
        fecha: new Date(m.fecha).toLocaleDateString('es-PE'),
        tipoClase: isIngreso ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800',
        montoColor: isIngreso ? 'text-green-600' : 'text-red-600',
        estadoClase: m.estado === 'ACTIVO' || m.estado === 'completado' ? 
          'bg-green-100 text-green-800' : 
          m.estado === 'pendiente' ? 'bg-amber-100 text-amber-800' : 'bg-gray-100 text-gray-800'
      }
    })

    // FORMATEAR FLUJO DE CAJA
    const flujoCajaFormateado = flujoCajaResult.map((mes: any) => ({
      ...mes,
      ingresos: Number(mes.ingresos) || 0,
      egresos: Number(mes.egresos) || 0,
      balance: (Number(mes.ingresos) || 0) - (Number(mes.egresos) || 0)
    }))

    console.log('📊 Resultados del filtro:', {
      periodo,
      ingresos: statsResult[0]?.ingresos_mes,
      egresos: statsResult[0]?.egresos_mes,
      balance: statsResult[0]?.balance,
      deudas: statsResult[0]?.deudas_pendientes,
      flujoCajaCount: flujoCajaFormateado.length,
      transaccionesCount: transaccionesFormateadas.length,
      movimientosCount: movimientosFormateados.length
    })

    return {
      success: true,
      data: {
        tesoreriaStats: {
          ingresosMes: parseFloat(statsResult[0]?.ingresos_mes) || 0,
          egresosMes: parseFloat(statsResult[0]?.egresos_mes) || 0,
          balance: parseFloat(statsResult[0]?.balance) || 0,
          deudasPendientes: parseFloat(statsResult[0]?.deudas_pendientes) || 0,
          maxValor: parseFloat(statsResult[0]?.max_valor) || 10000
        },
        flujoCaja: flujoCajaFormateado,
        ultimasTransacciones: transaccionesFormateadas,
        movimientosTesoreria: movimientosFormateados
      }
    }

  } catch (error: any) {
    console.error('❌ Error en datos de tesorería:', error)
    
    // Datos por defecto en caso de error
    return {
      success: false,
      message: 'Error al cargar datos de tesorería',
      data: {
        tesoreriaStats: {
          ingresosMes: 0,
          egresosMes: 0,
          balance: 0,
          deudasPendientes: 0,
          maxValor: 10000
        },
        flujoCaja: [],
        ultimasTransacciones: [],
        movimientosTesoreria: []
      }
    }
  }
})