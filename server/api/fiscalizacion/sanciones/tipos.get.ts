//api/fiscalizacion/sanciones/tipos.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = `
      SELECT 
        id, nombre, descripcion, duracion_dias, gravedad_minima,
        condiciones_base, activo, created_at, updated_at
      FROM fiscalizacion_tipos_sancion
      WHERE activo = 1
      ORDER BY duracion_dias ASC
    `

    const tipos = await executeQuery(query)

    return {
      success: true,
      data: tipos
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al obtener tipos de sanción: ${error.message}`
    }
  }
})