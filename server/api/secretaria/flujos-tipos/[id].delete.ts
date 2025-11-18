/**
 * DELETE /api/secretaria/flujos-tipos/:id
 * Eliminar un tipo de flujo (soft delete)
 */

import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID de flujo es requerido'
      })
    }

    // Verificar que el flujo existe
    const existente = await executeQuery(`
      SELECT id, nombre FROM secretaria_flujos_tipos WHERE id = ?
    `, [id])

    if (existente.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de flujo no encontrado'
      })
    }

    // Verificar si hay documentos activos con este flujo
    const documentosActivos = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos
      WHERE flujo_tipo_id = ?
      AND estado IN ('borrador', 'pendiente', 'en_proceso')
    `, [id])

    if (documentosActivos[0]?.total > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: `No se puede eliminar. Hay ${documentosActivos[0].total} proceso(s) activo(s) usando este flujo`,
        data: { 
          procesos_activos: documentosActivos[0].total,
          sugerencia: 'Desactiva el flujo en lugar de eliminarlo'
        }
      })
    }

    // Verificar si hay tipos de documento asociados
    const tiposDocumento = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos_tipos
      WHERE flujo_tipo_id = ?
    `, [id])

    if (tiposDocumento[0]?.total > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: `No se puede eliminar. Hay ${tiposDocumento[0].total} tipo(s) de documento asociado(s)`,
        data: {
          tipos_documento: tiposDocumento[0].total,
          sugerencia: 'Desasocia los tipos de documento primero'
        }
      })
    }

    console.log('Eliminando tipo de flujo ID paso la mayoria de las validaciones:', id)

    // Realizar soft delete (marcar como inactivo)
    await executeQuery(`
      UPDATE secretaria_flujos_tipos 
      SET activo = 0, updated_at = CURRENT_TIMESTAMP
      WHERE id = ?
    `, [id])

    // También desactivar los pasos
    await executeQuery(`
      UPDATE secretaria_flujos_pasos
      SET activo = 0
      WHERE flujo_tipo_id = ?
    `, [id])

    return {
      success: true,
      message: 'Tipo de flujo desactivado exitosamente',
      data: {
        id,
        nombre: existente[0].nombre,
        nota: 'El flujo fue desactivado. Puede reactivarlo desde la configuración.'
      }
    }

  } catch (error: any) {
    console.error('Error al eliminar tipo de flujo:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al eliminar tipo de flujo',
      data: { message: error.message }
    })
  }
})
