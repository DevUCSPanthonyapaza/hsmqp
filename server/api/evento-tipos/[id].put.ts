import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    if (!id) {
      return {
        success: false,
        message: 'ID del tipo de evento es requerido'
      }
    }

    // Validaciones
    if (!body.codigo_evento || !body.tipo_evento || !body.descripcion) {
      return {
        success: false,
        message: 'Código, tipo y descripción son requeridos'
      }
    }

    // Verificar que existe
    const existing = await executeQuery(
      'SELECT id FROM evento_tipo WHERE id = ? LIMIT 1',
      [id]
    )

    if (existing.length === 0) {
      return {
        success: false,
        message: 'Tipo de evento no encontrado'
      }
    }

    // Verificar código único (excluyendo el actual)
    const duplicateCode = await executeQuery(
      'SELECT id FROM evento_tipo WHERE codigo_evento = ? AND id != ? LIMIT 1',
      [body.codigo_evento, id]
    )

    if (duplicateCode.length > 0) {
      return {
        success: false,
        message: 'Ya existe otro tipo de evento con este código'
      }
    }

    await executeQuery(`
      UPDATE evento_tipo SET
        codigo_evento = ?,
        tipo_evento = ?,
        descripcion = ?,
        estado = ?,
        updated_at = NOW()
      WHERE id = ?
    `, [
      body.codigo_evento,
      body.tipo_evento,
      body.descripcion,
      body.estado || 'ACTIVO',
      id
    ])

    return {
      success: true,
      message: 'Tipo de evento actualizado exitosamente'
    }

  } catch (error) {
    console.error('Error al actualizar tipo de evento:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})