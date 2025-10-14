import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const tipoInstrumento = query.tipo as string
    const categoriaId = query.categoria_id as string

    // Detectar si la columna categoria_id existe en la tabla (ciertos esquemas no la contienen)
    const catCol = await executeQuery("SHOW COLUMNS FROM colegiado_instrumentos LIKE 'categoria_id'")
    const params: any[] = []
    let instrumentos: any[] = []

    if (Array.isArray(catCol) && catCol.length > 0) {
      // Normal case: podemos hacer JOIN con categorias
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

      if (tipoInstrumento) {
        sqlQuery += ` AND i.tipo_instrumento = ?`
        params.push(tipoInstrumento)
      }

      if (categoriaId) {
        sqlQuery += ` AND i.categoria_id = ?`
        params.push(categoriaId)
      }

      sqlQuery += ` ORDER BY i.tipo_instrumento ASC, i.nombre ASC`
      instrumentos = await executeQuery(sqlQuery, params)
    } else {
      // Fallback: tabla sin categoria_id, seleccionar columnas disponibles y omitir JOIN
      let sqlQuery = `
        SELECT 
          id,
          nombre,
          tipo_instrumento,
          descripcion,
          activo
        FROM colegiado_instrumentos
        WHERE activo = 1
      `

      if (tipoInstrumento) {
        sqlQuery += ` AND tipo_instrumento = ?`
        params.push(tipoInstrumento)
      }

      sqlQuery += ` ORDER BY tipo_instrumento ASC, nombre ASC`
      instrumentos = await executeQuery(sqlQuery, params)
    }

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