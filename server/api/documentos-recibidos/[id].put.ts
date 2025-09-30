import { executeQuery, executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)
    
    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento es requerido'
      })
    }
    
    // Verificar que el documento existe
    const documentoExistente = await executeQuerySingle(
      'SELECT * FROM documentos_recibidos WHERE id = ?',
      [id]
    )
    
    if (!documentoExistente) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }
    
    // Validaciones básicas si se proporcionan
    if (body.fecha_recepcion !== undefined && !body.fecha_recepcion) {
      throw createError({
        statusCode: 400,
        statusMessage: 'La fecha de recepción es requerida'
      })
    }
    
    if (body.remitente !== undefined && (!body.remitente || body.remitente.trim() === '')) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El remitente es requerido'
      })
    }
    
    if (body.tipo_codigo !== undefined && (!body.tipo_codigo || body.tipo_codigo.trim() === '')) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El tipo de documento es requerido'
      })
    }
    
    // Validar que el tipo de documento existe y está activo si se proporciona
    if (body.tipo_codigo) {
      const tipoRows = await executeQuery(
        'SELECT id FROM documentos_tipos WHERE codigo = ? AND estado = "Activo" AND categoria = "Recibido"',
        [body.tipo_codigo]
      )
      
      if (tipoRows.length === 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'El tipo de documento no existe o no está activo para documentos recibidos'
        })
      }
    }
    
    // Validar número de documento único si se proporciona y es diferente al actual
    if (body.nro_documento && body.nro_documento !== documentoExistente.nro_documento) {
      const existingRows = await executeQuery(
        'SELECT id FROM documentos_recibidos WHERE nro_documento = ? AND id != ?',
        [body.nro_documento, id]
      )
      
      if (existingRows.length > 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'Ya existe otro documento recibido con este número'
        })
      }
    }
    
    // Preparar campos para actualización
    const camposActualizar = []
    const valores = []
    
    if (body.nro_documento !== undefined) {
      camposActualizar.push('nro_documento = ?')
      valores.push(body.nro_documento)
    }
    
    if (body.fecha_recepcion !== undefined) {
      camposActualizar.push('fecha_recepcion = ?')
      valores.push(body.fecha_recepcion)
    }
    
    if (body.remitente !== undefined) {
      camposActualizar.push('remitente = ?')
      valores.push(body.remitente.trim())
    }
    
    if (body.asunto !== undefined) {
      camposActualizar.push('asunto = ?')
      valores.push(body.asunto?.trim() || null)
    }
    
    if (body.tipo_codigo !== undefined) {
      camposActualizar.push('tipo_codigo = ?')
      valores.push(body.tipo_codigo)
    }
    
    if (body.tipo_nombre !== undefined) {
      camposActualizar.push('tipo_nombre = ?')
      valores.push(body.tipo_nombre)
    }
    
    if (body.archivo_url !== undefined) {
      camposActualizar.push('archivo_url = ?')
      valores.push(body.archivo_url)
    }
    
    if (body.estado !== undefined) {
      camposActualizar.push('estado = ?')
      valores.push(body.estado)
    }
    
    if (body.observaciones !== undefined) {
      camposActualizar.push('observaciones = ?')
      valores.push(body.observaciones?.trim() || null)
    }
    
    if (camposActualizar.length === 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'No se proporcionaron campos para actualizar'
      })
    }
    
    // Agregar updated_at
    camposActualizar.push('updated_at = CURRENT_TIMESTAMP')
    valores.push(id)
    
    // Actualizar documento
    await executeQuery(
      `UPDATE documentos_recibidos SET ${camposActualizar.join(', ')} WHERE id = ?`,
      valores
    )
    
    // Obtener el documento actualizado
    const documentoActualizado = await executeQuerySingle(
      'SELECT * FROM documentos_recibidos WHERE id = ?',
      [id]
    )
    
    if (!documentoActualizado) {
      throw createError({
        statusCode: 500,
        statusMessage: 'Error al actualizar el documento'
      })
    }
    
    // Formatear fechas
    const documentoFormateado = {
      ...documentoActualizado,
      fecha_recepcion: documentoActualizado.fecha_recepcion ? 
        new Date(documentoActualizado.fecha_recepcion).toISOString().split('T')[0] : null,
      created_at: documentoActualizado.created_at ? 
        new Date(documentoActualizado.created_at).toISOString() : null,
      updated_at: documentoActualizado.updated_at ? 
        new Date(documentoActualizado.updated_at).toISOString() : null
    }
    
    return documentoFormateado
    
  } catch (error: any) {
    console.error('Error al actualizar documento recibido:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      statusMessage: error.message || 'Error interno del servidor'
    })
  }
})