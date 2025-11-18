//api/fiscalizacion/sanciones/vigentes.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const queryParams = getQuery(event)
    const { limit = 5 } = queryParams

    const query = `
      SELECT 
        id, tipo_sancion, hermano_nombre, fecha_fin, dias_restantes
      FROM v_fiscalizacion_sanciones_vigentes
      ORDER BY fecha_fin ASC
      LIMIT ?
    `

    const sanciones = await executeQuery(query, [parseInt(limit as string)])

    return {
      success: true,
      data: sanciones
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al obtener sanciones vigentes: ${error.message}`
    }
  }
})