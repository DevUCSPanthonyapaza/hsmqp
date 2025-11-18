// /api/tipos-documento-ingreso.get.ts - VERSIÓN SIMPLIFICADA
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Solo necesitamos el estado, no paginación ni búsqueda
    const query = getQuery(event)
    const estado = query.estado !== undefined ? parseInt(query.estado as string) : 1
    // Query MUY simple - solo los campos necesarios
    const dataQuery = `
      SELECT id, codigo, nombre, descripcion, activo 
      FROM tipo_documento_ingreso
      ORDER BY activo DESC, nombre ASC
    `
    
    const datos = await executeQuery(dataQuery)
    return {
      success: true,
      data: datos
    }

  } catch (error: any) {
    console.error('Error en GET /api/tipos-documento-ingreso:', error)
    return {
      success: false,
      message: 'Error al obtener tipos de documento',
      data: []
    }
  }
})