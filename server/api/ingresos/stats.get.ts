//server/api/ingresos/stats.get.ts
import { getPool } from '../../utils/database'

// Función helper para parsear safe
const safeParseFloat = (value) => {
  const num = parseFloat(String(value ?? 0))
  return isNaN(num) ? 0 : num
}

// Función para construir WHERE clause dinámico
const construirWhereClause = (filtros: any) => {
  let whereClause = 'WHERE i.estado = "ACTIVO"'
  const params: any[] = []

  // Filtro por fechas
  if (filtros.fechaInicio && filtros.fechaFin) {
    whereClause += ' AND i.fecha_emision BETWEEN ? AND ?'
    params.push(filtros.fechaInicio, filtros.fechaFin)
  } else {
    // Si no hay fechas, usar mes actual por defecto
    const hoy = new Date()
    const primerDiaMes = new Date(hoy.getFullYear(), hoy.getMonth(), 1)
    const ultimoDiaMes = new Date(hoy.getFullYear(), hoy.getMonth() + 1, 0)
    
    whereClause += ' AND i.fecha_emision BETWEEN ? AND ?'
    params.push(
      primerDiaMes.toISOString().split('T')[0],
      ultimoDiaMes.toISOString().split('T')[0]
    )
  }

  // Filtro por tipo de documento
  if (filtros.tipoDocumento) {
    whereClause += ' AND i.tipo_documento_id = ?'
    params.push(filtros.tipoDocumento)
  }

  // Filtro por estado de pago
  if (filtros.estadoPago) {
    if (filtros.estadoPago === 'PAGADO') {
      whereClause += ' AND i.tipo_pago = "CONTADO"'
    } else if (filtros.estadoPago === 'PENDIENTE') {
      whereClause += ' AND i.tipo_pago = "CREDITO"'
    }
  }

  // Filtro por cliente (búsqueda)
  if (filtros.cliente) {
    whereClause += ' AND (i.receptor_nombre LIKE ? OR i.receptor_numero_documento LIKE ?)'
    const searchTerm = `%${filtros.cliente}%`
    params.push(searchTerm, searchTerm)
  }

  return { whereClause, params }
}

export default defineEventHandler(async (event) => {
  try {
    const pool = getPool()
    const query = getQuery(event)
    
    console.log('Filtros recibidos en stats:', query)

    // Construir WHERE clause dinámico basado en los filtros
    const { whereClause, params } = construirWhereClause(query)
    
    console.log('Where clause stats:', whereClause)
    console.log('Params stats:', params)

    // Query 1: Total Pagado (Soles) - Con filtros aplicados
    const queryTotalPagado = `
      SELECT COALESCE(SUM(
        CASE 
          WHEN moneda = 'PEN' THEN total
          WHEN moneda = 'USD' THEN total * COALESCE(tipo_cambio_venta, 1)
          ELSE total
        END
      ), 0) as total
      FROM ingreso i
      ${whereClause} AND i.tipo_pago = 'CONTADO'
    `
    
    const [rowsPagado] = await pool.execute(queryTotalPagado, params)
    const totalPagado = safeParseFloat(rowsPagado?.[0]?.total)
    console.log('Total pagado con filtros:', totalPagado)
    
    // Query 2: Total Pagado (Dólares) - Con filtros aplicados
    const queryTotalDolares = `
      SELECT COALESCE(SUM(
        CASE 
          WHEN moneda = 'USD' THEN total
          WHEN moneda = 'PEN' THEN total / COALESCE(tipo_cambio_venta, 1)
          ELSE 0
        END
      ), 0) as total
      FROM ingreso i
      ${whereClause} AND i.tipo_pago = 'CONTADO'
    `
    
    const [rowsDolares] = await pool.execute(queryTotalDolares, params)
    const totalPagadoDolares = safeParseFloat(rowsDolares?.[0]?.total)
    console.log('Total pagado dólares con filtros:', totalPagadoDolares)
    
    // Query 3: Total Pendiente - Con filtros aplicados
    const queryPendiente = `
      SELECT COALESCE(SUM(total), 0) as total
      FROM ingreso i
      ${whereClause} AND i.tipo_pago = 'CREDITO'
    `
    
    const [rowsPendiente] = await pool.execute(queryPendiente, params)
    const totalPendiente = safeParseFloat(rowsPendiente?.[0]?.total)
    console.log('Total pendiente con filtros:', totalPendiente)
    
    // Query 4: Cuotas Ordinarias - Con filtros aplicados
    const queryCuotas = `
      SELECT COALESCE(SUM(total), 0) as total
      FROM ingreso i
      ${whereClause} AND i.tipo_operacion = 'CUOTA' AND i.tipo_pago = 'CONTADO'
    `
    
    const [rowsCuotas] = await pool.execute(queryCuotas, params)
    const cuotasOrdinarias = safeParseFloat(rowsCuotas?.[0]?.total)
    console.log('Cuotas ordinarias con filtros:', cuotasOrdinarias)
    
    // Query 5: Ofrendas - Con filtros aplicados
    const queryOfrendas = `
      SELECT COALESCE(SUM(total), 0) as total
      FROM ingreso i
      ${whereClause} AND i.tipo_operacion IN ('DONACION', 'APORTE') AND i.tipo_pago = 'CONTADO'
    `
    
    const [rowsOfrendas] = await pool.execute(queryOfrendas, params)
    const ofrendas = safeParseFloat(rowsOfrendas?.[0]?.total)
    console.log('Ofrendas con filtros:', ofrendas)
    
    // Query 6: Ventas - Con filtros aplicados
    const queryVentas = `
      SELECT COALESCE(SUM(total), 0) as total
      FROM ingreso i
      ${whereClause} AND i.tipo_operacion = 'VENTA' AND i.tipo_pago = 'CONTADO'
    `
    
    const [rowsVentas] = await pool.execute(queryVentas, params)
    const ventas = safeParseFloat(rowsVentas?.[0]?.total)
    console.log('Ventas con filtros:', ventas)

    // Calcular porcentaje de cambio (solo si hay filtro de fechas específico)
    let porcentajeCambio = 0
    if (query.fechaInicio && query.fechaFin) {
      try {
        // Calcular periodo anterior para comparación
        const fechaInicio = new Date(query.fechaInicio as string)
        const fechaFin = new Date(query.fechaFin as string)
        
        const diffTime = Math.abs(fechaFin.getTime() - fechaInicio.getTime())
        const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24))
        
        const fechaInicioAnterior = new Date(fechaInicio)
        fechaInicioAnterior.setDate(fechaInicio.getDate() - diffDays - 1)
        
        const fechaFinAnterior = new Date(fechaInicio)
        fechaFinAnterior.setDate(fechaInicio.getDate() - 1)
        
        const queryMesAnterior = `
          SELECT COALESCE(SUM(
            CASE 
              WHEN moneda = 'PEN' THEN total
              WHEN moneda = 'USD' THEN total * COALESCE(tipo_cambio_venta, 1)
              ELSE total
            END
          ), 0) as total
          FROM ingreso 
          WHERE estado = 'ACTIVO' 
            AND tipo_pago = 'CONTADO'
            AND fecha_emision BETWEEN ? AND ?
        `
        
        const [rowsMesAnterior] = await pool.execute(queryMesAnterior, [
          fechaInicioAnterior.toISOString().split('T')[0],
          fechaFinAnterior.toISOString().split('T')[0]
        ])
        
        const totalMesAnterior = safeParseFloat(rowsMesAnterior?.[0]?.total)
        
        porcentajeCambio = totalMesAnterior > 0
          ? parseFloat((((totalPagado - totalMesAnterior) / totalMesAnterior) * 100).toFixed(1))
          : totalPagado > 0 ? 100 : 0
          
        console.log('Porcentaje cambio calculado:', porcentajeCambio)
      } catch (error) {
        console.error('Error calculando porcentaje cambio:', error)
        porcentajeCambio = 0
      }
    }
    
    // Preparar respuesta
    const responseData = {
      totalPagado: parseFloat(totalPagado.toFixed(2)),
      totalPagadoDolares: parseFloat(totalPagadoDolares.toFixed(2)),
      totalPendiente: parseFloat(totalPendiente.toFixed(2)),
      cuotasOrdinarias: parseFloat(cuotasOrdinarias.toFixed(2)),
      ofrendas: parseFloat(ofrendas.toFixed(2)),
      ventas: parseFloat(ventas.toFixed(2)),
      otrosIngresos: parseFloat((ofrendas + ventas).toFixed(2)),
      porcentajeCambio,
      periodo: {
        inicio: query.fechaInicio || '',
        fin: query.fechaFin || ''
      }
    }
    
    console.log('Respuesta stats final:', responseData)
    
    return {
      success: true,
      data: responseData
    }
    
  } catch (error: any) {
    console.error('Error en GET /api/ingresos/stats:', error)
    
    // Devolver estructura con ceros en caso de error
    return {
      success: false,
      message: error.message,
      data: {
        totalPagado: 0,
        totalPagadoDolares: 0,
        totalPendiente: 0,
        cuotasOrdinarias: 0,
        ofrendas: 0,
        ventas: 0,
        otrosIngresos: 0,
        porcentajeCambio: 0,
        periodo: {
          inicio: '',
          fin: ''
        }
      }
    }
  }
})