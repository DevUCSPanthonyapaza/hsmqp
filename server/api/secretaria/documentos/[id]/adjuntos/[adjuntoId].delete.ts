/**
 * DELETE /api/secretaria/documentos/:id/adjuntos/:adjuntoId
 * Eliminar adjunto de un documento - CORREGIDO
 */

import { executeQuery } from '../../../../../../server/utils/database'
import { unlink } from 'fs/promises'
import { existsSync } from 'fs'
import { join } from 'path'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const adjuntoId = getRouterParam(event, 'adjuntoId')

    if (!id || !adjuntoId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento y adjunto son requeridos'
      })
    }

    // Verificar que el adjunto existe y pertenece al documento - CORREGIDO
    const adjuntos = await executeQuery(`
      SELECT * FROM secretaria_documentos_adjuntos
      WHERE id = ? AND documento_id = ?
    `, [adjuntoId, id])

    if (adjuntos.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Adjunto no encontrado o no pertenece a este documento'
      })
    }

    const adjunto = adjuntos[0] as any

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // Eliminar registro de BD
      await connection.execute(`
        DELETE FROM secretaria_documentos_adjuntos WHERE id = ?
      `, [adjuntoId])

      // Registrar en historial
      const historialId = generateUUID()
      
      await connection.execute(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, tipo_cambio, comentario
        ) VALUES (?, ?, ?, ?)
      `, [
        historialId,
        id,
        'adjunto_eliminado',
        `Adjunto eliminado: ${adjunto.nombre_original || adjunto.nombre_archivo}`
      ])

      await connection.commit()

      // Intentar eliminar archivo físico
      try {
        if (adjunto.ruta_archivo) {
          const filePath = join(process.cwd(), 'public', adjunto.ruta_archivo)
          if (existsSync(filePath)) {
            await unlink(filePath)
          }
        }
      } catch (fileError) {
        console.warn('No se pudo eliminar el archivo físico:', fileError)
        // Continuar aunque falle la eliminación física
      }

      return {
        success: true,
        message: 'Adjunto eliminado exitosamente'
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al eliminar adjunto:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al eliminar adjunto',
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