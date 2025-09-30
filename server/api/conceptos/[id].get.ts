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

    // Obtener el concepto por ID
    const concepto = await executeQuery(
      'SELECT * FROM conceptos WHERE id = ? LIMIT 1',
      [id]
    )

    if (concepto.length === 0) {
      return {
        success: false,
        message: 'Concepto no encontrado'
      } as ConceptoResponse
    }

    // Convertir el resultado a la estructura esperada
    const conceptoFormateado = {
      ...concepto[0],
      afecta_igv: Boolean(concepto[0].afecta_igv),
      estado: Boolean(concepto[0].estado)
    }

    return {
      success: true,
      message: 'Concepto obtenido exitosamente',
      data: conceptoFormateado
    } as ConceptoResponse

  } catch (error) {
    console.error('Error al obtener concepto:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ConceptoResponse
  }
})