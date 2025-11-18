import { executeQuery, executeQuerySingle } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  const salonId = getRouterParam(event, 'id')
  const body = await readBody(event)

  if (!salonId) {
    throw createError({
      statusCode: 400,
      message: 'ID de salón requerido'
    })
  }

  const { nombre, descripcion, capacidad, equipamiento, estado } = body

  const updateFields: string[] = []
  const updateValues: any[] = []

  if (nombre) {
    updateFields.push('nombre = ?')
    updateValues.push(nombre.trim())
  }
  if (descripcion !== undefined) {
    updateFields.push('descripcion = ?')
    updateValues.push(descripcion?.trim() || null)
  }
  if (capacidad) {
    updateFields.push('capacidad = ?')
    updateValues.push(parseInt(capacidad))
  }
  if (equipamiento) {
    updateFields.push('equipamiento = ?')
    updateValues.push(JSON.stringify(equipamiento))
  }
  if (estado) {
    updateFields.push('estado = ?')
    updateValues.push(estado)
  }

  updateFields.push('updated_at = NOW()')

  try {
    updateValues.push(salonId)
    
    await executeQuery(
      `UPDATE salones SET ${updateFields.join(', ')} WHERE id = ?`,
      updateValues
    )

    const salon = await executeQuerySingle(
      'SELECT * FROM salones WHERE id = ?',
      [salonId]
    )

    return {
      success: true,
      message: 'Salón actualizado exitosamente',
      data: salon
    }
  } catch (error: any) {
    console.error('Error al actualizar salón:', error)
    throw createError({
      statusCode: 500,
      message: error.message || 'Error al actualizar salón'
    })
  }
})
