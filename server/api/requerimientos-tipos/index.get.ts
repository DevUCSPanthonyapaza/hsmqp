import { executeQuery } from '../../utils/database'

interface FiltrosRequerimientoTipo {
  nombre?: string
  codigo?: string
  estado?: 'Activo' | 'Inactivo'
  page?: string
  limit?: string
}

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event) as FiltrosRequerimientoTipo

    // Construir la consulta base
    let baseQuery = 'SELECT * FROM requerimientos_tipos WHERE 1=1'
    const params: any[] = []

    // Aplicar filtros
    if (query.nombre) {
      baseQuery += ' AND nombre LIKE ?'
      params.push(`%${query.nombre}%`)
    }

    if (query.codigo) {
      baseQuery += ' AND codigo LIKE ?'
      params.push(`%${query.codigo}%`)
    }

    if (query.estado) {
      baseQuery += ' AND estado = ?'
      params.push(query.estado)
    }

    // Ordenar por nombre
    baseQuery += ' ORDER BY nombre ASC'

    // Aplicar paginación
    const page = parseInt(query.page?.toString() || '1')
    const limit = parseInt(query.limit?.toString() || '20')
    const offset = (page - 1) * limit

    // Consulta para contar el total
    const countQuery = baseQuery.replace('SELECT *', 'SELECT COUNT(*) as total')
    const totalResult = await executeQuery(countQuery, params)
    const total = totalResult[0]?.total || 0

    // Consulta con paginación
    const paginatedQuery = baseQuery + ` LIMIT ${limit} OFFSET ${offset}`
    const requerimientosTipos = await executeQuery(paginatedQuery, params)

    return {
      data: requerimientosTipos,
      pagination: {
        page,
        limit,
        total,
        totalPages: Math.ceil(total / limit)
      }
    }
  } catch (error: any) {
    console.error('Error al obtener tipos de requerimientos:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})