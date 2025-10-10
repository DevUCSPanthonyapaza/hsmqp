import { executeQuery } from '../../utils/database'
import type { ConceptoResponse } from '~/shared/types/ingresos'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID del concepto es requerido'
      } as ConceptoResponse
    }

    // Verificar que el concepto existe
    const conceptoExistente = await executeQuery(
      'SELECT id FROM conceptos WHERE id = ? LIMIT 1',
      [id]
    )

    if (conceptoExistente.length === 0) {
      return {
        success: false,
        message: 'Concepto no encontrado'
      } as ConceptoResponse
    }

    // Verificar si el concepto está siendo usado en alguna venta
    //const conceptoEnUso = await executeQuery(
    //  'SELECT id, codigoproducto FROM detalle_venta WHERE codigoproducto = ? LIMIT 1',
    //  [id]
    //)

    //if (conceptoEnUso.length > 0) {
    //  return {
    //    success: false,
    //    message: 'No se puede eliminar el concepto porque está siendo usado en ventas existentes'
    //  } as ConceptoResponse
    //}

    // Eliminar el concepto
    await executeQuery(
      'DELETE FROM conceptos WHERE id = ?',
      [id]
    )

    return {
      success: true,
      message: 'Concepto eliminado exitosamente'
    } as ConceptoResponse

  } catch (error) {
    console.error('Error al eliminar concepto:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ConceptoResponse
  }
})