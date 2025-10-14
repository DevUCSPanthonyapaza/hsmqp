import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    if (!id) return { success: false, message: 'ID requerido' }

    const rows = await executeQuery(`
      SELECT tipo_documento, nombre_archivo, ruta_archivo, fecha_subida
      FROM colegiado_documentos
      WHERE colegiado_id = ?
    `, [id])

    const map: Record<string, any> = {}
    for (const r of rows) {
      map[r.tipo_documento] = r
    }

    return { success: true, data: map }
  } catch (err) {
    console.error('Error fetching documentos:', err)
    return { success: false, message: 'Error interno' }
  }
})
