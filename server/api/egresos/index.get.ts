// server/api/egresos.get.ts
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const queryParams = getQuery(event)

    const {
      fechaInicio,
      fechaFin,
      proveedor,
      serie,
      numero,
      moneda,
      estado,
      page = '1',
      limit = '10'
    } = queryParams

    // Construir condiciones WHERE
    const whereConditions = ['e.estado != "anulado"']
    const params: any[] = []

    if (fechaInicio) {
      whereConditions.push('e.fecha >= ?')
      params.push(fechaInicio)
    }
    if (fechaFin) {
      whereConditions.push('e.fecha <= ?')
      params.push(fechaFin)
    }
    if (proveedor) {
      whereConditions.push('p.razon_social LIKE ?')
      params.push(`%${proveedor}%`)
    }
    if (serie) {
      whereConditions.push('e.serie LIKE ?')
      params.push(`%${serie}%`)
    }
    if (numero) {
      whereConditions.push('e.numero LIKE ?')
      params.push(`%${numero}%`)
    }
    if (moneda && moneda !== 'todas') {
      whereConditions.push('e.moneda = ?')
      params.push(moneda)
    }
    if (estado && estado !== 'todos') {
      whereConditions.push('e.estado = ?')
      params.push(estado)
    }

    const whereSql = whereConditions.length > 0 ? `WHERE ${whereConditions.join(' AND ')}` : ''

    console.log('WHERE SQL:', whereSql)
    console.log('Params:', params)

    // Paginación - convertir a números
    const pageNum = parseInt(page as string)
    const limitNum = parseInt(limit as string)
    const offset = (pageNum - 1) * limitNum

    console.log('Paginación - Page:', pageNum, 'Limit:', limitNum, 'Offset:', offset)

    // SOLUCIÓN: Usar interpolación directa para LIMIT/OFFSET
    const limitSql = `LIMIT ${limitNum} OFFSET ${offset}`

    // Consulta principal - solo parámetros WHERE
    const egresos = await executeQuery(`
      SELECT 
        e.idegreso as id,
        CONCAT(e.serie, '-', e.numero) as documento,
        e.serie,
        e.numero,
        e.tipo_documento,
        p.razon_social as proveedor,
        e.fecha,
        e.fecha_vencimiento,
        e.total,
        e.moneda,
        e.estado,
        e.tipo_gasto,
        e.categoria
      FROM egreso e
      LEFT JOIN proveedor p ON e.idproveedor = p.id
      ${whereSql}
      ORDER BY e.fecha DESC
      ${limitSql}
    `, params) // ← Solo parámetros WHERE

    // Total para paginación
    const totalResult = await executeQuery(`
      SELECT COUNT(*) as total
      FROM egreso e
      LEFT JOIN proveedor p ON e.idproveedor = p.id
      ${whereSql}
    `, params)

    const total = totalResult[0]?.total || 0

    console.log('Total egresos encontrados:', total)
    console.log('Egresos obtenidos:', egresos.length)
    return {
      success: true,
      data: {
        egresos,
        pagination: {
          page: pageNum,
          limit: limitNum,
          total,
          pages: Math.ceil(total / limitNum)
        }
      }
    }
  } catch (error: any) {
    console.error('Error al obtener egresos:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})