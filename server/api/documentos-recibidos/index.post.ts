import { executeQuery, executeQuerySingle } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    
    // Validaciones básicas
    if (!body.fecha_recepcion) {
      throw createError({
        statusCode: 400,
        statusMessage: 'La fecha de recepción es requerida'
      })
    }
    
    if (!body.remitente || body.remitente.trim() === '') {
      throw createError({
        statusCode: 400,
        statusMessage: 'El remitente es requerido'
      })
    }
    
    if (!body.tipo_codigo || body.tipo_codigo.trim() === '') {
      throw createError({
        statusCode: 400,
        statusMessage: 'El tipo de documento es requerido'
      })
    }
    
    if (!body.tipo_nombre || body.tipo_nombre.trim() === '') {
      throw createError({
        statusCode: 400,
        statusMessage: 'El nombre del tipo de documento es requerido'
      })
    }
    
    // Validar que el tipo de documento existe y está activo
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
    
    // Validar número de documento único si se proporciona
    if (body.nro_documento) {
      const existingRows = await executeQuery(
        'SELECT id FROM documentos_recibidos WHERE nro_documento = ?',
        [body.nro_documento]
      )
      
      if (existingRows.length > 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'Ya existe un documento recibido con este número'
        })
      }
    }
    
    // Generar ID único
    const id = uuidv4()
    
    // Preparar datos para inserción
    const documentoData = {
      id,
      nro_documento: body.nro_documento || null,
      fecha_recepcion: body.fecha_recepcion,
      remitente: body.remitente.trim(),
      asunto: body.asunto?.trim() || null,
      tipo_codigo: body.tipo_codigo,
      tipo_nombre: body.tipo_nombre,
      archivo_url: body.archivo_url || null,
      estado: body.estado || 'Pendiente',
      observaciones: body.observaciones?.trim() || null
    }
    
    // Insertar documento
    await executeQuery(`
      INSERT INTO documentos_recibidos (
        id, nro_documento, fecha_recepcion, remitente, asunto,
        tipo_codigo, tipo_nombre, archivo_url, estado, observaciones
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `, [
      documentoData.id,
      documentoData.nro_documento,
      documentoData.fecha_recepcion,
      documentoData.remitente,
      documentoData.asunto,
      documentoData.tipo_codigo,
      documentoData.tipo_nombre,
      documentoData.archivo_url,
      documentoData.estado,
      documentoData.observaciones
    ])
    
    // Obtener el documento creado
    const nuevoDocumento = await executeQuerySingle(
      'SELECT * FROM documentos_recibidos WHERE id = ?',
      [id]
    )
    
    if (!nuevoDocumento) {
      throw createError({
        statusCode: 500,
        statusMessage: 'Error al crear el documento'
      })
    }
    
    // Formatear fechas
    const documentoFormateado = {
      ...nuevoDocumento,
      fecha_recepcion: nuevoDocumento.fecha_recepcion ? 
        new Date(nuevoDocumento.fecha_recepcion).toISOString().split('T')[0] : null,
      created_at: nuevoDocumento.created_at ? 
        new Date(nuevoDocumento.created_at).toISOString() : null,
      updated_at: nuevoDocumento.updated_at ? 
        new Date(nuevoDocumento.updated_at).toISOString() : null
    }
    
    return documentoFormateado
    
  } catch (error: any) {
    console.error('Error al crear documento recibido:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      statusMessage: error.message || 'Error interno del servidor'
    })
  }
})