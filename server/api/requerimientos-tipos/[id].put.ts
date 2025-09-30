import { executeQuery } from '../../utils/database'

interface ActualizarRequerimientoTipoRequest {
  codigo?: string
  nombre?: string
  estado?: 'Activo' | 'Inactivo'
}

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event) as ActualizarRequerimientoTipoRequest

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID es requerido'
      })
    }

    // Verificar que el tipo de requerimiento existe
    const existing = await executeQuery(
      'SELECT * FROM requerimientos_tipos WHERE id = ?',
      [id]
    )

    if (existing.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de requerimiento no encontrado'
      })
    }

    const currentTipo = existing[0]
    const updates: string[] = []
    const params: any[] = []

    // Validar y preparar actualizaciones
    if (body.codigo && body.codigo !== currentTipo.codigo) {
      // Verificar que el nuevo código no exista
      const existingCode = await executeQuery(
        'SELECT id FROM requerimientos_tipos WHERE codigo = ? AND id != ?',
        [body.codigo, id]
      )

      if (existingCode.length > 0) {
        throw createError({
          statusCode: 409,
          statusMessage: 'Ya existe un tipo de requerimiento con este código'
        })
      }

      updates.push('codigo = ?')
      params.push(body.codigo)
    }

    if (body.nombre && body.nombre !== currentTipo.nombre) {
      // Verificar que el nuevo nombre no exista
      const existingName = await executeQuery(
        'SELECT id FROM requerimientos_tipos WHERE nombre = ? AND id != ?',
        [body.nombre, id]
      )

      if (existingName.length > 0) {
        throw createError({
          statusCode: 409,
          statusMessage: 'Ya existe un tipo de requerimiento con este nombre'
        })
      }

      updates.push('nombre = ?')
      params.push(body.nombre)
    }

    if (body.estado && body.estado !== currentTipo.estado) {
      updates.push('estado = ?')
      params.push(body.estado)
    }

    if (updates.length === 0) {
      return currentTipo
    }

    // Agregar updated_at
    updates.push('updated_at = CURRENT_TIMESTAMP')
    params.push(id)

    // Ejecutar la actualización
    await executeQuery(
      `UPDATE requerimientos_tipos SET ${updates.join(', ')} WHERE id = ?`,
      params
    )

    // Obtener el registro actualizado
    const updatedTipo = await executeQuery(
      'SELECT * FROM requerimientos_tipos WHERE id = ?',
      [id]
    )

    return updatedTipo[0]
  } catch (error: any) {
    console.error('Error al actualizar tipo de requerimiento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})