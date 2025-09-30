import { executeQuery } from '../../utils/database'
import type { MetodosPagoResponse, FiltrosMetodoPago } from '~/shared/types/metodos-pago'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event) as FiltrosMetodoPago

    // Construir la consulta base
    let baseQuery = 'SELECT * FROM metodo_pago WHERE 1=1'
    const params: any[] = []

    // Aplicar filtros
    if (query.codigo) {
      baseQuery += ' AND codigo LIKE ?'
      params.push(`%${query.codigo}%`)
    }

    if (query.nombre) {
      baseQuery += ' AND nombre LIKE ?'
      params.push(`%${query.nombre}%`)
    }

    if (query.activo !== undefined) {
      baseQuery += ' AND activo = ?'
      params.push(query.activo ? 1 : 0)
    }

    // Ordenar por código
    baseQuery += ' ORDER BY codigo ASC'

    // Aplicar paginación
    const page = parseInt(query.page?.toString() || '1')
    const limit = parseInt(query.limit?.toString() || '10')
    const offset = (page - 1) * limit

    // Consulta para contar el total
    const countQuery = baseQuery.replace('SELECT *', 'SELECT COUNT(*) as total')
    const totalResult = await executeQuery(countQuery, params)
    const total = totalResult[0]?.total || 0

    // Consulta con paginación
    const paginatedQuery = baseQuery + ` LIMIT ${limit} OFFSET ${offset}`
    const metodosPago = await executeQuery(paginatedQuery, params)

    // Convertir los resultados a la estructura esperada
    const metodosFormateados = metodosPago.map((metodo: any) => ({
      id: metodo.id,
      codigo: metodo.codigo,
      nombre: metodo.nombre,
      activo: Boolean(metodo.activo),
      created_at: metodo.created_at,
      updated_at: metodo.updated_at
    }))

    const response: MetodosPagoResponse = {
      success: true,
      message: 'Métodos de pago obtenidos correctamente',
      data: metodosFormateados,
      total
    }

    return response
  } catch (error) {
    console.error('Error al obtener métodos de pago:', error)
    
    const response: MetodosPagoResponse = {
      success: false,
      message: 'Error interno del servidor al obtener métodos de pago'
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: response.message
    })
  }
})