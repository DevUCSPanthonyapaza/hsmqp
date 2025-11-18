//api/fiscalizacion/revocaciones/pendientes.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const queryParams = getQuery(event)
    const { limit = 3 } = queryParams

    const query = `
      SELECT 
        id, hermano_nombre, fecha_solicitud, tipo_sancion, dias_pendientes
      FROM v_fiscalizacion_revocaciones_pendientes
      ORDER BY fecha_solicitud ASC
      LIMIT ?
    `

    const revocaciones = await executeQuery(query, [parseInt(limit as string)])

    return {
      success: true,
      data: revocaciones
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al obtener revocaciones pendientes: ${error.message}`
    }
  }
})