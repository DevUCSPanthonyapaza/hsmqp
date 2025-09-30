import { executeQuery } from '../../utils/database'
import type { ActualizarConceptoRequest, ConceptoResponse } from '~/shared/types/ingresos'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event) as ActualizarConceptoRequest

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

    // Si se está actualizando el código, verificar que no exista otro concepto con el mismo código
    if (body.codigo) {
      const conceptoConMismoCodigo = await executeQuery(
        'SELECT id FROM conceptos WHERE codigo = ? AND id != ? LIMIT 1',
        [body.codigo, id]
      )

      if (conceptoConMismoCodigo.length > 0) {
        return {
          success: false,
          message: 'Ya existe otro concepto con este código'
        } as ConceptoResponse
      }
    }

    // Validar precio si se está actualizando
    if (body.precio !== undefined && body.precio < 0) {
      return {
        success: false,
        message: 'El precio no puede ser negativo'
      } as ConceptoResponse
    }

    // Construir la consulta de actualización dinámicamente
    const updateFields: string[] = []
    const updateValues: any[] = []

    if (body.codigo !== undefined) {
      updateFields.push('codigo = ?')
      updateValues.push(body.codigo)
    }

    if (body.nombre !== undefined) {
      updateFields.push('nombre = ?')
      updateValues.push(body.nombre)
    }

    if (body.precio !== undefined) {
      updateFields.push('precio = ?')
      updateValues.push(body.precio)
    }

    if (body.afecta_igv !== undefined) {
      updateFields.push('afecta_igv = ?')
      updateValues.push(body.afecta_igv ? 1 : 0)
    }

    if (body.tipo !== undefined) {
      updateFields.push('tipo = ?')
      updateValues.push(body.tipo)
    }

    if (body.estado !== undefined) {
      updateFields.push('estado = ?')
      updateValues.push(body.estado ? 1 : 0)
    }

    // Siempre actualizar updated_at
    updateFields.push('updated_at = NOW()')

    if (updateFields.length === 1) { // Solo updated_at
      return {
        success: false,
        message: 'No se proporcionaron campos para actualizar'
      } as ConceptoResponse
    }

    // Ejecutar la actualización
    const updateQuery = `UPDATE conceptos SET ${updateFields.join(', ')} WHERE id = ?`
    updateValues.push(id)

    await executeQuery(updateQuery, updateValues)

    // Obtener el concepto actualizado
    const conceptoActualizado = await executeQuery(
      'SELECT * FROM conceptos WHERE id = ?',
      [id]
    )

    // Convertir el resultado a la estructura esperada
    const concepto = {
      ...conceptoActualizado[0],
      afecta_igv: Boolean(conceptoActualizado[0].afecta_igv),
      estado: Boolean(conceptoActualizado[0].estado)
    }

    return {
      success: true,
      message: 'Concepto actualizado exitosamente',
      data: concepto
    } as ConceptoResponse

  } catch (error) {
    console.error('Error al actualizar concepto:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ConceptoResponse
  }
})