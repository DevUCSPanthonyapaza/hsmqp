import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const query = getQuery(event)

    if (!id) {
      return {
        success: false,
        message: 'ID del evento es requerido'
      }
    }

    let baseQuery = `
      SELECT 
        ea.*,
        cd.nombres,
        cd.apellidos,
        cd.dni,
        cd.email,
        cd.telefono
      FROM evento_asistencia ea
      JOIN colegiado_data cd ON ea.id_hermano = cd.colegiado_id
      WHERE ea.id_evento = ?
    `
    const params = [id]

    // Filtro por asistencia
    if (query.asistencia !== undefined) {
      baseQuery += ' AND ea.asistencia = ?'
      params.push(query.asistencia === 'true' ? '1' : '0')
    }

    // Filtro por búsqueda
    if (query.search) {
      baseQuery += ' AND (cd.nombres LIKE ? OR cd.apellidos LIKE ? OR cd.dni LIKE ?)'
      const searchTerm = `%${query.search}%`
      params.push(searchTerm, searchTerm, searchTerm)
    }

    baseQuery += ' ORDER BY ea.created_at DESC'

    const asistencias = await executeQuery(baseQuery, params)

    return {
      success: true,
      message: 'Asistencias obtenidas exitosamente',
      data: asistencias
    }

  } catch (error) {
    console.error('Error al obtener asistencias:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})