//api/fiscalizacion/actividades.get.ts
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const queryParams = getQuery(event)
    const { limit = 5 } = queryParams

    const query = `
      SELECT 
        id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo,
        entidad_id, entidad_nombre, descripcion, created_at
      FROM fiscalizacion_actividades
      ORDER BY created_at DESC
      LIMIT ${parseInt(limit as string)}
    `

    const actividades = await executeQuery(query)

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