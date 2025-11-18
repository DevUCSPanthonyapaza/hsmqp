/**
 * DELETE /api/secretaria/documentos-tipos/:id
 * Eliminar (soft delete) tipo de documento
 */

import { executeQuery, getConnection } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del tipo de documento es requerido'
      })
    }

    // Verificar que existe
    const existe = await executeQuery(`
      SELECT * FROM secretaria_documentos_tipos WHERE id = ?
    `, [id])

    if (existe.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de documento no encontrado'
      })
    }

    // Verificar si hay documentos activos usando este tipo
    const documentosActivos = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos
      WHERE documento_tipo_id = ?
      AND estado NOT IN ('completado', 'archivado', 'cancelado')
    `, [id])

    if ((documentosActivos[0] as any).total > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'No se puede eliminar el tipo de documento porque tiene documentos activos',
        data: {
          total: (documentosActivos[0] as any).total,
          sugerencia: 'Complete o archive los documentos activos antes de eliminar el tipo'
        }
      })
    }

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // Soft delete del tipo de documento
      await connection.execute(`
        UPDATE secretaria_documentos_tipos 
        SET activo = 0, updated_at = NOW()
        WHERE id = ?
      `, [id])

      // Desactivar también los anexos relacionados
      await connection.execute(`
        UPDATE secretaria_documentos_tipos_anexos 
        SET activo = 0
        WHERE documento_tipo_id = ?
      `, [id])

      await connection.commit()

      return {
        success: true,
        message: 'Tipo de documento desactivado exitosamente'
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al eliminar tipo de documento:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al eliminar tipo de documento',
      data: { message: error.message }
    })
  }
})
