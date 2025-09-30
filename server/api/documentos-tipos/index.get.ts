import { executeQuery } from '../../utils/database'

interface FiltrosDocumentoTipo {
  nombre?: string
  codigo?: string
  categoria?: 'Recibido' | 'Emitido'
  estado?: 'Activo' | 'Inactivo'
  page?: string
  limit?: string
}

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event) as FiltrosDocumentoTipo

    // Construir la consulta base
    let baseQuery = 'SELECT * FROM documentos_tipos WHERE 1=1'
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

    if (query.categoria) {
      baseQuery += ' AND categoria = ?'
      params.push(query.categoria)
    }

    if (query.estado) {
      baseQuery += ' AND estado = ?'
      params.push(query.estado)
    }

    // Ordenar por nombre
    baseQuery += ' ORDER BY categoria ASC, nombre ASC'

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
    const documentosTipos = await executeQuery(paginatedQuery, params)

    return {
      data: documentosTipos,
      pagination: {
        page,
        limit,
        total,
        totalPages: Math.ceil(total / limit)
      }
    }
  } catch (error: any) {
    console.error('Error al obtener tipos de documentos:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})