// server/api/secretaria/documentos/[id]/pasos/[pasoId]/aprobar.post.ts
import { executeQuery, getConnection } from '../../../../../../../server/utils/database'

export default defineEventHandler(async (event) => {
  try {
    const documentoId = getRouterParam(event, 'id')
    const pasoId = getRouterParam(event, 'pasoId')
    const body = await readBody(event)

    if (!documentoId || !pasoId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento y paso son requeridos'
      })
    }

    const { usuario_id, usuario_nombre, comentarios, accion = 'aprobado' } = body

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // 1. Actualizar estado del paso
      await connection.execute(`
        UPDATE secretaria_documentos_pasos 
        SET estado = ?, updated_at = NOW()
        WHERE id = ? AND documento_id = ?
      `, [accion, pasoId, documentoId])

      // 2. Registrar en historial
      const historialId = generateUUID()
      await connection.execute(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, accion, paso_numero, paso_nombre,
          usuario_id, usuario_nombre, comentarios, estado_nuevo
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        historialId,
        documentoId,
        'paso_aprobado',
        // Necesitas obtener el número y nombre del paso
        1, // Esto debería venir de la base de datos
        'Paso Aprobado',
        usuario_id,
        usuario_nombre,
        comentarios || `Paso aprobado por ${usuario_nombre}`,
        accion
      ])

      // 3. Actualizar progreso del documento
      const pasosCompletados = await connection.execute(`
        SELECT COUNT(*) as completados 
        FROM secretaria_documentos_pasos 
        WHERE documento_id = ? AND estado IN ('aprobado', 'completado')
      `, [documentoId])

      const totalPasos = await connection.execute(`
        SELECT COUNT(*) as total 
        FROM secretaria_documentos_pasos 
        WHERE documento_id = ?
      `, [documentoId])

      const progreso = Math.round((pasosCompletados[0].completados / totalPasos[0].total) * 100)

      await connection.execute(`
        UPDATE secretaria_documentos 
        SET progreso_porcentaje = ?, updated_at = NOW()
        WHERE id = ?
      `, [progreso, documentoId])

      await connection.commit()

      return {
        success: true,
        message: 'Paso aprobado exitosamente',
        data: {
          progreso_actual: progreso,
          paso_estado: accion
        }
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al aprobar paso:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al aprobar paso del documento'
    })
  }
})

/**
 * Generar código único a partir del nombre
 */
function generarCodigo(nombre: string): string {
  return nombre
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '') // Remover acentos
    .replace(/[^a-z0-9\s]/g, '') // Remover caracteres especiales
    .replace(/\s+/g, '_') // Reemplazar espacios por guion bajo
    .substring(0, 50)
}

/**
 * Generar UUID simple
 */
function generateUUID(): string {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0
    const v = c === 'x' ? r : (r & 0x3 | 0x8)
    return v.toString(16)
  })
}