import { executeQuery } from '../../utils/database'
import type { ConceptoEgresoResponse } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID del concepto de egreso es requerido'
      } as ConceptoEgresoResponse
    }

    // Verificar que el concepto existe
    const conceptoExistente = await executeQuery(
      'SELECT id FROM concepto_egreso WHERE id = ? LIMIT 1',
      [id]
    )

    if (conceptoExistente.length === 0) {
      return {
        success: false,
        message: 'Concepto de egreso no encontrado'
      } as ConceptoEgresoResponse
    }

    // Eliminar el concepto de egreso
    await executeQuery(
      'DELETE FROM concepto_egreso WHERE id = ?',
      [id]
    )

    return {
      success: true,
      message: 'Concepto de egreso eliminado exitosamente'
    } as ConceptoEgresoResponse

  } catch (error) {
    console.error('Error al eliminar concepto de egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ConceptoEgresoResponse
  }
})