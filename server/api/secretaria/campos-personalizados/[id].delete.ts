/**
 * DELETE /api/secretaria/campos-personalizados/:id
 * Eliminar campo personalizado (solo si no está en uso)
 */

import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del campo es requerido'
      })
    }

    // Verificar que existe
    const existe = await executeQuery(`
      SELECT * FROM secretaria_campos_personalizados WHERE id = ?
    `, [id])

    if (existe.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Campo personalizado no encontrado'
      })
    }

    // Verificar si está en uso en documentos-tipos
    const enUso = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_campos_documentos
      WHERE campo_id = ?
    `, [id])

    if ((enUso[0] as any).total > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'No se puede eliminar el campo porque está asociado a tipos de documento',
        data: {
          total: (enUso[0] as any).total,
          sugerencia: 'Desactiva el campo en lugar de eliminarlo, o primero elimínalo de los tipos de documento asociados'
        }
      })
    }

    // Verificar si tiene valores en documentos
    const tieneValores = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos_campos
      WHERE campo_id = ?
    `, [id])

    if ((tieneValores[0] as any).total > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'No se puede eliminar el campo porque ya tiene valores guardados en documentos',
        data: {
          total: (tieneValores[0] as any).total,
          sugerencia: 'Desactiva el campo en lugar de eliminarlo para preservar los datos históricos'
        }
      })
    }

    // Si no está en uso, eliminar permanentemente
    await executeQuery(`
      DELETE FROM secretaria_campos_personalizados WHERE id = ?
    `, [id])

    return {
      success: true,
      message: 'Campo personalizado eliminado exitosamente'
    }

  } catch (error: any) {
    console.error('Error al eliminar campo personalizado:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al eliminar campo personalizado',
      data: { message: error.message }
    })
  }
})
