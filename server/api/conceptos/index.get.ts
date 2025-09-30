import { executeQuery } from '../../utils/database'
import type { ConceptosResponse, FiltrosConcepto } from '~/shared/types/ingresos'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event) as FiltrosConcepto

    // Construir la consulta base
    let baseQuery = 'SELECT * FROM conceptos WHERE 1=1'
    const params: any[] = []

    // Aplicar filtros
    if (query.tipo) {
      baseQuery += ' AND tipo = ?'
      params.push(query.tipo)
    }

    if (query.estado !== undefined) {
      baseQuery += ' AND estado = ?'
      params.push(query.estado ? 1 : 0)
    }

    if (query.nombre) {
      baseQuery += ' AND nombre LIKE ?'
      params.push(`%${query.nombre}%`)
    }

    if (query.codigo) {
      baseQuery += ' AND codigo LIKE ?'
      params.push(`%${query.codigo}%`)
    }

    // Ordenar por nombre
    baseQuery += ' ORDER BY nombre ASC'

    // Aplicar paginación
    const page = parseInt(query.page?.toString() || '1')
    const limit = parseInt(query.limit?.toString() || '10')
    const offset = (page - 1) * limit

    // Consulta para contar el total
    const countQuery = baseQuery.replace('SELECT *', 'SELECT COUNT(*) as total')
    const totalResult = await executeQuery(countQuery, params)
    const total = totalResult[0]?.total || 0

    // Consulta con paginación usando LIMIT con números directos
    const paginatedQuery = baseQuery + ` LIMIT ${limit} OFFSET ${offset}`
    const conceptos = await executeQuery(paginatedQuery, params)

    // Convertir los resultados a la estructura esperada
    const conceptosFormateados = conceptos.map((concepto: any) => ({
      ...concepto,
      afecta_igv: Boolean(concepto.afecta_igv),
      estado: Boolean(concepto.estado)
    }))

    return {
      success: true,
      message: 'Conceptos obtenidos exitosamente',
      data: conceptosFormateados,
      total
    } as ConceptosResponse

  } catch (error) {
    console.error('Error al obtener conceptos:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ConceptosResponse
  }
})