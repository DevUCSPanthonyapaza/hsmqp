import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    if (!id) {
      throw createError({ statusCode: 400, statusMessage: 'ID es requerido' })
    }

    const existing = await executeQuery('SELECT id FROM tipo_documento_egreso WHERE id = ? LIMIT 1', [id])
    if (existing.length === 0) {
      throw createError({ statusCode: 404, statusMessage: 'Tipo de documento de egreso no encontrado' })
    }

    await executeQuery('DELETE FROM tipo_documento_egreso WHERE id = ?', [id])
    return { success: true, message: 'Tipo de documento de egreso eliminado' }
  } catch (error: any) {
    console.error('Error al eliminar tipo de documento de egreso:', error)
    if (error.statusCode) throw error
    throw createError({ statusCode: 500, statusMessage: 'Error interno del servidor' })
  }
})