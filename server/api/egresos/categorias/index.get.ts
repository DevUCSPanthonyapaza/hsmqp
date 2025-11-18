import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Obtener parámetros de consulta opcionales
    const query = getQuery(event)
    const { tipo_gasto, activo } = query

    // Construir la consulta base
    let sql = `
      SELECT 
        id,
        codigo,
        nombre,
        tipo_gasto,
        descripcion,
        color,
        requiere_aprobacion,
        monto_maximo_sin_aprobacion,
        activo,
        created_at,
        updated_at
      FROM egreso_categorias 
      WHERE 1=1
    `

    const params = []

    // Filtrar por tipo de gasto si se proporciona
    if (tipo_gasto) {
      sql += ' AND tipo_gasto = ?'
      params.push(tipo_gasto)
    }

    // Filtrar por estado activo si se proporciona
    if (activo !== undefined) {
      sql += ' AND activo = ?'
      params.push(activo === 'true' ? 1 : 0)
    }

    // Ordenar por código y nombre
    sql += ' ORDER BY codigo, nombre'

    // Ejecutar la consulta usando executeQuery
    const categorias = await executeQuery(sql, params)

    return {
      success: true,
      data: categorias,
      message: 'Categorías obtenidas correctamente'
    }

  } catch (error) {
    console.error('Error al obtener categorías:', error)
    return {
      success: false,
      message: 'Error al obtener las categorías',
      error: error.message
    }
  }
})