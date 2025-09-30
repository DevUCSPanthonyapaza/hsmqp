import { executeQuery } from '../../utils/database'
import type { ActualizarMetodoPagoRequest, MetodoPagoResponse } from '~/shared/types/metodos-pago'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event) as ActualizarMetodoPagoRequest

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del método de pago es requerido'
      })
    }

    // Verificar que el método de pago existe
    const existingMethod = await executeQuery(
      'SELECT * FROM metodo_pago WHERE id = ?',
      [id]
    )

    if (existingMethod.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Método de pago no encontrado'
      })
    }

    // Si se está actualizando el código, verificar que no exista otro con el mismo código
    if (body.codigo && body.codigo !== existingMethod[0].codigo) {
      const duplicateMethod = await executeQuery(
        'SELECT id FROM metodo_pago WHERE codigo = ? AND id != ?',
        [body.codigo, id]
      )

      if (duplicateMethod.length > 0) {
        throw createError({
          statusCode: 409,
          statusMessage: 'Ya existe un método de pago con ese código'
        })
      }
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

    if (body.activo !== undefined) {
      updateFields.push('activo = ?')
      updateValues.push(body.activo ? 1 : 0)
    }

    if (updateFields.length === 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'No se proporcionaron campos para actualizar'
      })
    }

    // Agregar timestamp de actualización
    updateFields.push('updated_at = NOW()')
    updateValues.push(id)

    // Ejecutar la actualización
    await executeQuery(
      `UPDATE metodo_pago SET ${updateFields.join(', ')} WHERE id = ?`,
      updateValues
    )

    // Obtener el método de pago actualizado
    const updatedMethod = await executeQuery(
      'SELECT * FROM metodo_pago WHERE id = ?',
      [id]
    )

    // Formatear la respuesta
    const metodoFormateado = {
      id: updatedMethod[0].id,
      codigo: updatedMethod[0].codigo,
      nombre: updatedMethod[0].nombre,
      activo: Boolean(updatedMethod[0].activo),
      created_at: updatedMethod[0].created_at,
      updated_at: updatedMethod[0].updated_at
    }

    const response: MetodoPagoResponse = {
      success: true,
      message: 'Método de pago actualizado correctamente',
      data: metodoFormateado
    }

    return response
  } catch (error: any) {
    console.error('Error al actualizar método de pago:', error)
    
    // Si es un error HTTP que ya lanzamos, lo re-lanzamos
    if (error.statusCode) {
      throw error
    }
    
    const response: MetodoPagoResponse = {
      success: false,
      message: 'Error interno del servidor al actualizar método de pago'
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: response.message
    })
  }
})