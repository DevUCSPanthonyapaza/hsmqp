import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return { success: false, message: 'ID no proporcionado' }
    }

    await executeQuery(
      'DELETE FROM tipo_documento_ingreso WHERE id = ?',
      [id]
    )

    return {
      success: true,
      message: 'Tipo de documento eliminado correctamente'
    }
  } catch (err: any) {
    console.error('Error en DELETE /api/tipos-documento-ingreso/[id]:', err)
    return {
      success: false,
      message: err.message || 'Error al eliminar tipo de documento'
    }
  }
})
