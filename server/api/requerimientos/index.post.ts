import { executeQuery, executeQuerySingle } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    
    // Validaciones básicas
    if (!body.solicitante || body.solicitante.trim() === '') {
      throw createError({
        statusCode: 400,
        statusMessage: 'El solicitante es requerido'
      })
    }
    
    if (!body.tipo_codigo || body.tipo_codigo.trim() === '') {
      throw createError({
        statusCode: 400,
        statusMessage: 'El tipo de requerimiento es requerido'
      })
    }
    
    if (!body.tipo_nombre || body.tipo_nombre.trim() === '') {
      throw createError({
        statusCode: 400,
        statusMessage: 'El nombre del tipo de requerimiento es requerido'
      })
    }
    
    if (!body.descripcion || body.descripcion.trim() === '') {
      throw createError({
        statusCode: 400,
        statusMessage: 'La descripción es requerida'
      })
    }
    
    if (!body.fecha_solicitud) {
      throw createError({
        statusCode: 400,
        statusMessage: 'La fecha de solicitud es requerida'
      })
    }
    
    // Validar que el tipo de requerimiento existe y está activo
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
    
    // Generar ID único
    const id = uuidv4()
    
    // Preparar datos para inserción
    const insertData = {
      id,
      solicitante: body.solicitante.trim(),
      tipo_codigo: body.tipo_codigo.trim(),
      tipo_nombre: body.tipo_nombre.trim(),
      descripcion: body.descripcion.trim(),
      fecha_solicitud: body.fecha_solicitud,
      estado: body.estado || 'Pendiente',
      observaciones: body.observaciones ? body.observaciones.trim() : null
    }
    
    // Insertar requerimiento
    const insertQuery = `
      INSERT INTO requerimientos (
        id, solicitante, tipo_codigo, tipo_nombre, descripcion, 
        fecha_solicitud, estado, observaciones
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
    `
    
    const insertParams = [
      insertData.id,
      insertData.solicitante,
      insertData.tipo_codigo,
      insertData.tipo_nombre,
      insertData.descripcion,
      insertData.fecha_solicitud,
      insertData.estado,
      insertData.observaciones
    ]
    
    await executeQuery(insertQuery, insertParams)
    
    // Obtener el requerimiento creado
    const createdRequerimiento = await executeQuerySingle(
      'SELECT * FROM requerimientos WHERE id = ?',
      [id]
    )
    
    // Formatear fechas
    const formattedRequerimiento = {
      ...createdRequerimiento,
      fecha_solicitud: createdRequerimiento.fecha_solicitud ? 
        new Date(createdRequerimiento.fecha_solicitud).toISOString().split('T')[0] : null,
      created_at: createdRequerimiento.created_at ? 
        new Date(createdRequerimiento.created_at).toISOString() : null,
      updated_at: createdRequerimiento.updated_at ? 
        new Date(createdRequerimiento.updated_at).toISOString() : null
    }
    
    return {
      success: true,
      message: 'Requerimiento creado exitosamente',
      data: formattedRequerimiento
    }
  } catch (error: any) {
    console.error('Error al crear requerimiento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})