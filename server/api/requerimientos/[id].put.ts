import { executeQuery, executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)
    
    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del requerimiento es requerido'
      })
    }
    
    // Verificar que el requerimiento existe
    const existingRequerimiento = await executeQuerySingle(
      'SELECT id FROM requerimientos WHERE id = ?',
      [id]
    )
    
    if (!existingRequerimiento) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Requerimiento no encontrado'
      })
    }
    
    // Validaciones básicas
    if (body.solicitante !== undefined && (!body.solicitante || body.solicitante.trim() === '')) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El solicitante es requerido'
      })
    }
    
    if (body.tipo_codigo !== undefined && (!body.tipo_codigo || body.tipo_codigo.trim() === '')) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El tipo de requerimiento es requerido'
      })
    }
    
    if (body.tipo_nombre !== undefined && (!body.tipo_nombre || body.tipo_nombre.trim() === '')) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El nombre del tipo de requerimiento es requerido'
      })
    }
    
    if (body.descripcion !== undefined && (!body.descripcion || body.descripcion.trim() === '')) {
      throw createError({
        statusCode: 400,
        statusMessage: 'La descripción es requerida'
      })
    }
    
    // Validar que el tipo de requerimiento existe y está activo (si se está actualizando)
    if (body.tipo_codigo) {
      const tipoRows = await executeQuery(
        'SELECT id FROM requerimientos_tipos WHERE codigo = ? AND estado = "Activo"',
        [body.tipo_codigo]
      )
      
      if (tipoRows.length === 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'El tipo de requerimiento no existe o no está activo'
        })
      }
    }
    
    // Construir campos a actualizar
    const updateFields: string[] = []
    const updateParams: any[] = []
    
    if (body.solicitante !== undefined) {
      updateFields.push('solicitante = ?')
      updateParams.push(body.solicitante.trim())
    }
    
    if (body.tipo_codigo !== undefined) {
      updateFields.push('tipo_codigo = ?')
      updateParams.push(body.tipo_codigo.trim())
    }
    
    if (body.tipo_nombre !== undefined) {
      updateFields.push('tipo_nombre = ?')
      updateParams.push(body.tipo_nombre.trim())
    }
    
    if (body.descripcion !== undefined) {
      updateFields.push('descripcion = ?')
      updateParams.push(body.descripcion.trim())
    }
    
    if (body.fecha_solicitud !== undefined) {
      updateFields.push('fecha_solicitud = ?')
      updateParams.push(body.fecha_solicitud)
    }
    
    if (body.estado !== undefined) {
      updateFields.push('estado = ?')
      updateParams.push(body.estado)
    }
    
    if (body.observaciones !== undefined) {
      updateFields.push('observaciones = ?')
      updateParams.push(body.observaciones ? body.observaciones.trim() : null)
    }
    
    if (updateFields.length === 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'No se proporcionaron campos para actualizar'
      })
    }
    
    // Agregar updated_at
    updateFields.push('updated_at = CURRENT_TIMESTAMP')
    
    // Ejecutar actualización
    const updateQuery = `UPDATE requerimientos SET ${updateFields.join(', ')} WHERE id = ?`
    updateParams.push(id)
    
    await executeQuery(updateQuery, updateParams)
    
    // Obtener el requerimiento actualizado
    const updatedRequerimiento = await executeQuerySingle(
      'SELECT * FROM requerimientos WHERE id = ?',
      [id]
    )
    
    // Formatear fechas
    const formattedRequerimiento = {
      ...updatedRequerimiento,
      fecha_solicitud: updatedRequerimiento.fecha_solicitud ? 
        new Date(updatedRequerimiento.fecha_solicitud).toISOString().split('T')[0] : null,
      created_at: updatedRequerimiento.created_at ? 
        new Date(updatedRequerimiento.created_at).toISOString() : null,
      updated_at: updatedRequerimiento.updated_at ? 
        new Date(updatedRequerimiento.updated_at).toISOString() : null
    }
    
    return {
      success: true,
      message: 'Requerimiento actualizado exitosamente',
      data: formattedRequerimiento
    }
  } catch (error: any) {
    console.error('Error al actualizar requerimiento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})