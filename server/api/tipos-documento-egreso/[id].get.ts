import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    if (!id) {
      throw createError({ statusCode: 400, statusMessage: 'ID es requerido' })
    }
    // Detectar columnas para ajustar al esquema
    const columnas = await executeQuery<{ Field: string }>('SHOW COLUMNS FROM tipo_documento_egreso')
    const tieneNuevoEsquema = columnas.some(c => c.Field === 'codigo_egreso') && columnas.some(c => c.Field === 'nombre_tipo')

    let rows: any[] = []
    if (tieneNuevoEsquema) {
      rows = await executeQuery('SELECT id, codigo_egreso, nombre_tipo, estado, created_at, updated_at FROM tipo_documento_egreso WHERE id = ?', [id])
    } else {
      rows = await executeQuery('SELECT id, id AS codigo_egreso, descripcion AS nombre_tipo, 1 AS estado, NULL AS created_at, NULL AS updated_at FROM tipo_documento_egreso WHERE id = ?', [id])
    }

    if (rows.length === 0) {
      throw createError({ statusCode: 404, statusMessage: 'Tipo de documento de egreso no encontrado' })
    }

    return rows[0]
  } catch (error: any) {
    console.error('Error al obtener tipo de documento de egreso:', error)
    if (error.statusCode) throw error
    throw createError({ statusCode: 500, statusMessage: 'Error interno del servidor' })
  }
})