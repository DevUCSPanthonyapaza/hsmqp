//api/fiscalizacion/actividades.get.ts
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const queryParams = getQuery(event)
    const { limit = 10 } = queryParams

    const query = `
      SELECT 
        id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo,
        entidad_id, entidad_nombre, descripcion, created_at
      FROM fiscalizacion_actividades
      ORDER BY created_at DESC
      LIMIT ?
    `

    const actividades = await executeQuery(query, [parseInt(limit as string)])

    return {
      success: true,
      data: actividades
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al obtener actividades: ${error.message}`
    }
  }
})