import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    
    let baseQuery = 'SELECT * FROM evento_tipo WHERE 1=1'
    const params: any[] = []

    // Filtro por estado
    if (query.estado) {
      baseQuery += ' AND estado = ?'
      params.push(query.estado)
    }

    // Filtro por búsqueda
    if (query.search) {
      baseQuery += ' AND (codigo_evento LIKE ? OR tipo_evento LIKE ? OR descripcion LIKE ?)'
      const searchTerm = `%${query.search}%`
      params.push(searchTerm, searchTerm, searchTerm)
    }

    baseQuery += ' ORDER BY tipo_evento ASC'

    const tiposEvento = await executeQuery(baseQuery, params)

    return {
      success: true,
      message: 'Tipos de evento obtenidos exitosamente',
      data: tiposEvento
    }

  } catch (error) {
    console.error('Error al obtener tipos de evento:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})