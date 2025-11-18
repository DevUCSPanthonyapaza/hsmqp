/**
 * PUT /api/secretaria/campos-personalizados/:id
 * Actualizar campo personalizado
 * CORREGIDO para coincidir con estructura de BD
 */

import { executeQuery } from '../../../utils/database'

const TIPOS_VALIDOS = ['text', 'textarea', 'number', 'date', 'select', 'checkbox', 'radio', 'file', 'email', 'tel', 'url']

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    console.log('🔄 Actualizando campo personalizado - Datos recibidos:', body)

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del campo es requerido'
      })
    }

    // Verificar que existe
    const existe = await executeQuery(`
      SELECT id FROM secretaria_campos_personalizados WHERE id = ?
    `, [id])

    if (existe.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Campo personalizado no encontrado'
      })
    }

    // Validar tipo si se proporciona
    if (body.tipo && !TIPOS_VALIDOS.includes(body.tipo)) {
      throw createError({
        statusCode: 400,
        statusMessage: `Tipo inválido. Debe ser uno de: ${TIPOS_VALIDOS.join(', ')}`
      })
    }

    // Validar código único si cambió
    if (body.codigo) {
      const codigoExiste = await executeQuery(`
        SELECT id FROM secretaria_campos_personalizados 
        WHERE codigo = ? AND id != ?
      `, [body.codigo, id])

      if (codigoExiste.length > 0) {
        throw createError({
          statusCode: 409,
          statusMessage: 'Ya existe otro campo con ese código'
        })
      }
    }

    // CORREGIDO: Construir actualización con campos completos de BD
    const updates: string[] = []
    const params: any[] = []

    if (body.codigo !== undefined) {
      updates.push('codigo = ?')
      params.push(body.codigo)
    }

    if (body.nombre !== undefined) {
      updates.push('nombre = ?')
      params.push(body.nombre)
    }

    if (body.label !== undefined) {
      updates.push('label = ?')
      params.push(body.label)
    }

    if (body.tipo !== undefined) {
      updates.push('tipo = ?')
      params.push(body.tipo)
    }

    if (body.requerido !== undefined) {
      updates.push('requerido = ?')
      params.push(body.requerido ? 1 : 0)
    }

    if (body.opciones !== undefined) {
      updates.push('opciones = ?')
      params.push(body.opciones ? JSON.stringify(body.opciones) : null)
    }

    if (body.validacion !== undefined) {
      updates.push('validacion = ?')
      params.push(body.validacion ? JSON.stringify(body.validacion) : null)
    }

    if (body.valor_default !== undefined) {
      updates.push('valor_default = ?')
      params.push(body.valor_default)
    }

    if (body.placeholder !== undefined) {
      updates.push('placeholder = ?')
      params.push(body.placeholder)
    }

    if (body.descripcion !== undefined) {
      updates.push('descripcion = ?')
      params.push(body.descripcion)
    }

    if (body.orden_display !== undefined) {
      updates.push('orden_display = ?')
      params.push(body.orden_display)
    }

    if (body.activo !== undefined) {
      updates.push('activo = ?')
      params.push(body.activo ? 1 : 0)
    }

    if (updates.length === 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'No se proporcionaron campos para actualizar'
      })
    }

    updates.push('updated_at = NOW()')
    params.push(id)

    await executeQuery(`
      UPDATE secretaria_campos_personalizados 
      SET ${updates.join(', ')}
      WHERE id = ?
    `, params)

    // Obtener campo actualizado
    const campoActualizado = await executeQuery(`
      SELECT * FROM secretaria_campos_personalizados WHERE id = ?
    `, [id])

    return {
      success: true,
      message: 'Campo personalizado actualizado exitosamente',
      data: {
        ...campoActualizado[0],
        // Parsear JSON para frontend
        opciones: campoActualizado[0].opciones ? 
          JSON.parse(campoActualizado[0].opciones) : null,
        validacion: campoActualizado[0].validacion ? 
          JSON.parse(campoActualizado[0].validacion) : null
      }
    }

  } catch (error: any) {
    console.error('❌ Error al actualizar campo personalizado:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al actualizar campo personalizado',
      data: { message: error.message }
    })
  }
})