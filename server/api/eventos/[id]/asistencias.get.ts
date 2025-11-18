// server/api/eventos/[id]/asistencias.get.ts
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
        ea.id,
        cd.colegiado_id,
        cd.nombres || ' ' || cd.apellidos as name,
        COALESCE(ca.nombre, 'Participante') as role,
        DATE(ea.created_at) as confirmedAt,
        ea.asistencia,
        ea.metodo_registro,
        ea.hora_registro,
        ea.observaciones
      FROM evento_asistencia ea
      JOIN colegiado_data cd ON ea.id_hermano = cd.colegiado_id
      LEFT JOIN colegiado_asignaciones coa ON cd.colegiado_id = coa.colegiado_id AND coa.activa = 1
      LEFT JOIN colegiado_categorias ca ON coa.categoria_id = ca.id
      WHERE ea.id_evento = ?
    `
    const params: any[] = [id]

    // Filtro por rol
    if (query.role) {
      baseQuery += ' AND (ca.nombre LIKE ? OR ? = "all")'
      params.push(`%${query.role}%`, query.role)
    }

    // Filtro por asistencia
    if (query.asistencia !== undefined) {
      baseQuery += ' AND ea.asistencia = ?'
      params.push(query.asistencia === 'true' ? 1 : 0)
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

  } catch (error: any) {
    console.error('Error al obtener asistencias:', error)
    return {
      success: false,
      message: 'Error interno del servidor: ' + error.message
    }
  }
})