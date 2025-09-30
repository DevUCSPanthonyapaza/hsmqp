import { executeQuery } from '../../utils/database'
import type { CrearMetodoPagoRequest, MetodoPagoResponse } from '~/shared/types/metodos-pago'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event) as CrearMetodoPagoRequest

    // Validaciones básicas
    if (!body.codigo || !body.nombre) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Código y nombre son requeridos'
      })
    }

    // Verificar que el código no exista
    const existingMethod = await executeQuery(
      'SELECT id FROM metodo_pago WHERE codigo = ?',
      [body.codigo]
    )

    if (existingMethod.length > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'Ya existe un método de pago con ese código'
      })
    }

    // Generar UUID para el nuevo método de pago
    const id = uuidv4()
    const activo = body.activo !== undefined ? body.activo : true

    // Insertar el nuevo método de pago
    await executeQuery(
      `INSERT INTO metodo_pago (id, codigo, nombre, activo) 
       VALUES (?, ?, ?, ?)`,
      [id, body.codigo, body.nombre, activo ? 1 : 0]
    )

    // Obtener el método de pago creado
    const nuevoMetodo = await executeQuery(
      'SELECT * FROM metodo_pago WHERE id = ?',
      [id]
    )

    if (nuevoMetodo.length === 0) {
      throw createError({
        statusCode: 500,
        statusMessage: 'Error al crear el método de pago'
      })
    }

    // Formatear la respuesta
    const metodoFormateado = {
      id: nuevoMetodo[0].id,
      codigo: nuevoMetodo[0].codigo,
      nombre: nuevoMetodo[0].nombre,
      activo: Boolean(nuevoMetodo[0].activo),
      created_at: nuevoMetodo[0].created_at,
      updated_at: nuevoMetodo[0].updated_at
    }

    const response: MetodoPagoResponse = {
      success: true,
      message: 'Método de pago creado correctamente',
      data: metodoFormateado
    }

    return response
  } catch (error: any) {
    console.error('Error al crear método de pago:', error)
    
    // Si es un error HTTP que ya lanzamos, lo re-lanzamos
    if (error.statusCode) {
      throw error
    }
    
    const response: MetodoPagoResponse = {
      success: false,
      message: 'Error interno del servidor al crear método de pago'
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: response.message
    })
  }
})