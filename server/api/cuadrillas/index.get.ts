import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const activo = query.activo !== undefined ? parseInt(query.activo as string) : 1
    const categoriaId = query.categoria_id as string

    let sql = `
      SELECT 
        c.id,
        c.numero_cuadrilla,
        c.nombre,
        c.descripcion,
        c.categoria_id,
        cat.nombre as categoria_nombre,
        c.activa,
        COUNT(DISTINCT ca.colegiado_id) as total_hermanos
       FROM colegiado_cuadrillas c
       LEFT JOIN colegiado_categorias cat ON c.categoria_id = cat.id
       LEFT JOIN colegiado_asignaciones ca ON c.id = ca.cuadrilla_id
       WHERE c.activa = ?`
    
    const params: any[] = [activo]

    // Filtrar por categoría si se especifica
    if (categoriaId) {
      sql += ` AND c.categoria_id = ?`
      params.push(categoriaId)
    }

    sql += `
       GROUP BY c.id, c.numero_cuadrilla, c.nombre, c.descripcion, c.categoria_id, cat.nombre, c.activa
       ORDER BY c.numero_cuadrilla ASC`

    const cuadrillas = await executeQuery(sql, params)

    return {
      success: true,
      data: cuadrillas,
      total: cuadrillas.length
    }
  } catch (err) {
    console.error('Error en GET /api/cuadrillas:', err)
    return {
      success: false,
      message: 'Error al obtener cuadrillas',
      data: []
    }
  }
})
