import { executeQuery } from '../../utils/database'
import type { BusquedaColegiadosResponse, ColegiadoBusqueda } from '~/shared/types/colegiado'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const searchTerm = query.q as string
    const limit = parseInt(query.limit as string) || 7

    if (!searchTerm || searchTerm.length < 2) {
      return {
        success: false,
        message: 'El término de búsqueda debe tener al menos 2 caracteres',
        data: []
      } as BusquedaColegiadosResponse
    }

    // Búsqueda por código, DNI, nombres o apellidos
    const colegiados = await executeQuery<ColegiadoBusqueda>(`
      SELECT 
        ca.id,
        cd.codigo,
        cd.dni,
        cd.nombres,
        cd.apellidos,
        ca.email,
        ca.active as estado_activo,
        cd.pic_user
      FROM colegiado_auth ca
      INNER JOIN colegiado_data cd ON ca.id = cd.colegiado_id
      WHERE ca.active = 1 AND (
        cd.codigo LIKE ? OR
        cd.dni LIKE ? OR
        CONCAT(cd.nombres, ' ', cd.apellidos) LIKE ? OR
        cd.nombres LIKE ? OR
        cd.apellidos LIKE ?
      )
      ORDER BY cd.nombres, cd.apellidos
      LIMIT ${limit}
    `, [
      `%${searchTerm}%`,
      `%${searchTerm}%`,
      `%${searchTerm}%`,
      `%${searchTerm}%`,
      `%${searchTerm}%`,
    ])

    return {
      success: true,
      message: 'Búsqueda realizada exitosamente',
      data: colegiados,
      total: colegiados.length
    } as BusquedaColegiadosResponse

  } catch (error) {
    console.error('Error en búsqueda de colegiados:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      data: []
    } as BusquedaColegiadosResponse
  }
})