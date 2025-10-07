import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const tipoInstrumento = query.tipo as string
    const categoriaId = query.categoria_id as string

    let sqlQuery = `
      SELECT 
        i.id,
        i.nombre,
        i.tipo_instrumento,
        i.categoria_id,
        cat.nombre as categoria_nombre,
        i.descripcion,
        i.activo
      FROM colegiado_instrumentos i
      JOIN colegiado_categorias cat ON i.categoria_id = cat.id
      WHERE i.activo = 1
    `
    
    const params: any[] = []
    
    // Filtrar por tipo de instrumento si se especifica
    if (tipoInstrumento) {
      sqlQuery += ` AND i.tipo_instrumento = ?`
      params.push(tipoInstrumento)
    }
    
    // Filtrar por categoría si se especifica
    if (categoriaId) {
      sqlQuery += ` AND i.categoria_id = ?`
      params.push(categoriaId)
    }
    
    sqlQuery += ` ORDER BY i.tipo_instrumento ASC, i.nombre ASC`

    const instrumentos = await executeQuery(sqlQuery, params)

    return {
      success: true,
      data: instrumentos
    }

  } catch (error) {
    console.error('Error al obtener instrumentos:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})