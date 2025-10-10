import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const { page = 1, limit = 20, search = '', estado } = query as any

    // Patrón similar a /api/conceptos
    let baseQuery = 'SELECT * FROM tipo_documento_egreso WHERE 1=1'
    const params: any[] = []

    // Filtros
    if (estado !== undefined && estado !== '') {
      baseQuery += ' AND estado = ?'
      params.push(Number(estado))
    }

    if (search) {
      baseQuery += ' AND (codigo_egreso LIKE ? OR nombre_tipo LIKE ?)'
      const term = `%${search}%`
      params.push(term, term)
    }

    // Orden
    baseQuery += ' ORDER BY nombre_tipo ASC'

    // Paginación
    const pageNum = parseInt(page?.toString() || '1')
    const limitNum = parseInt(limit?.toString() || '20')
    const offset = (pageNum - 1) * limitNum

    // Conteo total
    const countQuery = baseQuery.replace('SELECT *', 'SELECT COUNT(*) as total')
    const totalResult = await executeQuery<{ total: number }>(countQuery, params)
    const total = totalResult[0]?.total || 0

    // Datos con LIMIT/OFFSET como números directos
    const paginatedQuery = baseQuery + ` LIMIT ${limitNum} OFFSET ${offset}`
    const rows = await executeQuery(paginatedQuery, params)

    // Formateo opcional: estado a booleano para consistencia con el front
    const data = rows.map((row: any) => ({
      ...row,
      estado: Boolean(row.estado)
    }))

    return {
      success: true,
      message: 'Tipos de documento de egreso obtenidos correctamente',
      data,
      total
    }
  } catch (error) {
    console.error('Error al obtener tipos de documento de egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})