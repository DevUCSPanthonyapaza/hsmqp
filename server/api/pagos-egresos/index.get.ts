import { executeQuery } from '../../utils/database'
import type { PagosEgresoResponse, FiltrosPagoEgreso } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event) as FiltrosPagoEgreso

    // Construir la consulta base
    let baseQuery = `
      SELECT 
        pe.*,
        e.numero_documento as egreso_numero,
        p.razon_social as proveedor_nombre
      FROM pago_egreso pe
      INNER JOIN egreso e ON pe.idegreso = e.id
      INNER JOIN proveedor p ON e.idproveedor = p.id
      WHERE 1=1
    `
    const params: any[] = []

    // Aplicar filtros
    if (query.idegreso) {
      baseQuery += ' AND pe.idegreso = ?'
      params.push(query.idegreso)
    }

    if (query.metodo_pago) {
      baseQuery += ' AND pe.metodo_pago = ?'
      params.push(query.metodo_pago)
    }

    if (query.fechaInicio) {
      baseQuery += ' AND DATE(pe.fecha) >= ?'
      params.push(query.fechaInicio)
    }

    if (query.fechaFin) {
      baseQuery += ' AND DATE(pe.fecha) <= ?'
      params.push(query.fechaFin)
    }

    if (query.moneda) {
      baseQuery += ' AND pe.moneda = ?'
      params.push(query.moneda)
    }

    // Ordenar por fecha de pago descendente
    baseQuery += ' ORDER BY pe.fecha DESC'

    // Aplicar paginación
    const page = parseInt(query.page?.toString() || '1')
    const limit = parseInt(query.limit?.toString() || '10')
    const offset = (page - 1) * limit

    // Consulta para contar el total
    const countQuery = baseQuery
      .replace(/SELECT[\s\S]*?FROM/, 'SELECT COUNT(*) as total FROM')
      .replace(/ORDER BY[\s\S]*$/, '')
    
    const totalResult = await executeQuery(countQuery, params)
    const total = totalResult[0]?.total || 0

    // Consulta con paginación
    const paginatedQuery = baseQuery + ' LIMIT ? OFFSET ?'
    const pagos = await executeQuery(paginatedQuery, [...params, limit, offset])

    // Formatear los resultados
    const pagosFormateados = pagos.map((pago: any) => ({
      idpago: pago.id,
      idegreso: pago.idegreso,
      fecha: pago.fecha,
      monto: parseFloat(pago.monto),
      moneda: pago.moneda,
      metodo_pago: pago.metodo_pago,
      referencia: pago.referencia,
      observaciones: pago.observaciones,
      created_at: pago.created_at,
      updated_at: pago.updated_at
    }))

    return {
      success: true,
      message: 'Pagos de egreso obtenidos exitosamente',
      data: pagosFormateados,
      total
    } as PagosEgresoResponse

  } catch (error) {
    console.error('Error al obtener pagos de egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as PagosEgresoResponse
  }
})