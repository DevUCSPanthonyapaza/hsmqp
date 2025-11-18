/**
 * DELETE /api/secretaria/documentos/:id
 * Eliminar (soft delete) documento
 */

import { executeQuery, getConnection } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento es requerido'
      })
    }

    // Verificar que existe
    const existe = await executeQuery(`
      SELECT * FROM secretaria_documentos WHERE id = ?
    `, [id])

    if (existe.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }

    const documento = existe[0] as any

    // Verificar que no esté en estado crítico
    if (['pendiente_aprobacion', 'en_proceso'].includes(documento.estado)) {
      throw createError({
        statusCode: 409,
        statusMessage: `No se puede eliminar un documento en estado ${documento.estado}`,
        data: {
          sugerencia: 'Cancela o archiva el documento primero'
        }
      })
    }

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // Cambiar estado a cancelado
      await connection.execute(`
        UPDATE secretaria_documentos 
        SET estado = 'cancelado', updated_at = NOW()
        WHERE id = ?
      `, [id])

      // Registrar en historial
      const historialId = generateUUID()
      
      await connection.execute(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, tipo_cambio, estado_anterior, estado_nuevo,
          comentario
        ) VALUES (?, ?, ?, ?, ?, ?)
      `, [
        historialId,
        id,
        'eliminacion',
        documento.estado,
        'cancelado',
        'Documento cancelado/eliminado'
      ])

      await connection.commit()

      return {
        success: true,
        message: 'Documento cancelado exitosamente'
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al eliminar documento:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al eliminar documento',
      data: { message: error.message }
    })
  }
})

function generateUUID(): string {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0
    const v = c === 'x' ? r : (r & 0x3 | 0x8)
    return v.toString(16)
  })
}
