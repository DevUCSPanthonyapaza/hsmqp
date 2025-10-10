import { executeQuery } from '../../utils/database'
import type { ConceptosEgresoResponse, FiltrosConceptoEgreso } from '~/shared/types/egresos'
//tipo_documento_egreso
export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event) as FiltrosConceptoEgreso

    // Construir la consulta base
    let baseQuery = `
      SELECT *
      FROM concepto_egreso
      WHERE 1=1
    `
    const params: any[] = []

    // Aplicar filtros
    if (query.tipo) {
      baseQuery += ' AND tipo = ?'
      params.push(query.tipo)
    }

    if (query.estado !== undefined && query.estado !== '') {
      baseQuery += ' AND estado = ?'
      const estadoNum = (
        query.estado === true ||
        query.estado === 'true' ||
        query.estado === 1 ||
        query.estado === '1'
      ) ? 1 : 0
      params.push(estadoNum)
    }

    if (query.descripcion) {
      baseQuery += ' AND descripcion LIKE ?'
      params.push(`%${query.descripcion}%`)
    }

    if (query.codigo) {
      baseQuery += ' AND codigo LIKE ?'
      params.push(`%${query.codigo}%`)
    }

    // Ordenar por descripción
    baseQuery += ' ORDER BY descripcion ASC'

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

    // Consulta con paginación (usar valores directos para evitar errores de parámetros)
    const paginatedQuery = baseQuery + ` LIMIT ${limit} OFFSET ${offset}`
    const conceptos = await executeQuery(paginatedQuery, params)

    // Formatear los resultados
    const conceptosFormateados = conceptos.map((concepto: any) => ({
      id: concepto.id,
      codigo: concepto.codigo,
      descripcion: concepto.descripcion,
      tipo: concepto.tipo,
      estado: Boolean(concepto.estado),
      created_at: concepto.created_at,
      updated_at: concepto.updated_at
    }))

    return {
      success: true,
      message: 'Conceptos de egreso obtenidos exitosamente',
      data: conceptosFormateados,
      total
    } as ConceptosEgresoResponse

  } catch (error) {
    console.error('Error al obtener conceptos de egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ConceptosEgresoResponse
  }
})