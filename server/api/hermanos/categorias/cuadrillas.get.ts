import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const categoriaId = query.categoria_id as string

    let sqlQuery = `
      SELECT 
        c.id,
        c.numero_cuadrilla,
        c.nombre,
        c.descripcion,
        c.categoria_id,
        cat.nombre as categoria_nombre,
        c.activa
      FROM colegiado_cuadrillas c
      JOIN colegiado_categorias cat ON c.categoria_id = cat.id
      WHERE c.activa = 1
    `
    
    const params: any[] = []
    
    // Filtrar por categoría si se especifica
    if (categoriaId) {
      sqlQuery += ` AND c.categoria_id = ?`
      params.push(categoriaId)
    }
    
    sqlQuery += ` ORDER BY c.numero_cuadrilla ASC`

    const cuadrillas = await executeQuery(sqlQuery, params)

    return {
      success: true,
      data: cuadrillas
    }

  } catch (error) {
    console.error('Error al obtener cuadrillas:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})