import { executeQuery } from '../../utils/database'

interface ActualizarDocumentoTipoRequest {
  codigo?: string
  nombre?: string
  categoria?: 'Recibido' | 'Emitido'
  estado?: 'Activo' | 'Inactivo'
}

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event) as ActualizarDocumentoTipoRequest

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID es requerido'
      })
    }

    // Verificar que el tipo de documento existe
    const existing = await executeQuery(
      'SELECT * FROM documentos_tipos WHERE id = ?',
      [id]
    )

    if (existing.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de documento no encontrado'
      })
    }

    const currentTipo = existing[0]
    const updates: string[] = []
    const params: any[] = []

    // Validar y preparar actualizaciones
    if (body.codigo && body.codigo !== currentTipo.codigo) {
      // Verificar que el nuevo código no exista
      const existingCode = await executeQuery(
        'SELECT id FROM documentos_tipos WHERE codigo = ? AND id != ?',
        [body.codigo, id]
      )

      if (existingCode.length > 0) {
        throw createError({
          statusCode: 409,
          statusMessage: 'Ya existe un tipo de documento con este código'
        })
      }

      updates.push('codigo = ?')
      params.push(body.codigo)
    }

    if (body.nombre && body.nombre !== currentTipo.nombre) {
      const categoria = body.categoria || currentTipo.categoria
      
      // Verificar que el nuevo nombre no exista en la misma categoría
      const existingName = await executeQuery(
        'SELECT id FROM documentos_tipos WHERE nombre = ? AND categoria = ? AND id != ?',
        [body.nombre, categoria, id]
      )

      if (existingName.length > 0) {
        throw createError({
          statusCode: 409,
          statusMessage: 'Ya existe un tipo de documento con este nombre en la misma categoría'
        })
      }

      updates.push('nombre = ?')
      params.push(body.nombre)
    }

    if (body.categoria && body.categoria !== currentTipo.categoria) {
      // Si cambia la categoría, verificar que el nombre no exista en la nueva categoría
      const nombre = body.nombre || currentTipo.nombre
      const existingName = await executeQuery(
        'SELECT id FROM documentos_tipos WHERE nombre = ? AND categoria = ? AND id != ?',
        [nombre, body.categoria, id]
      )

      if (existingName.length > 0) {
        throw createError({
          statusCode: 409,
          statusMessage: 'Ya existe un tipo de documento con este nombre en la categoría seleccionada'
        })
      }

      updates.push('categoria = ?')
      params.push(body.categoria)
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
      `UPDATE documentos_tipos SET ${updates.join(', ')} WHERE id = ?`,
      params
    )

    // Obtener el registro actualizado
    const updatedTipo = await executeQuery(
      'SELECT * FROM documentos_tipos WHERE id = ?',
      [id]
    )

    return updatedTipo[0]
  } catch (error: any) {
    console.error('Error al actualizar tipo de documento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})