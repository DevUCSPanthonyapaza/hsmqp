// server/api/secretaria/documentos/[id]/pasos/[pasoId]/comentarios.post.ts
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

    const { usuario_id, usuario_nombre, texto, tipo = 'comentario' } = body

    if (!texto) {
      throw createError({
        statusCode: 400,
        statusMessage: 'El texto del comentario es requerido'
      })
    }

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      const comentarioId = generateUUID()

      // Insertar comentario (necesitarías una tabla para comentarios de pasos)
      await connection.execute(`
        INSERT INTO secretaria_documentos_comentarios (
          id, documento_id, paso_id, usuario_id, usuario_nombre,
          texto, tipo, created_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, NOW())
      `, [
        comentarioId,
        documentoId,
        pasoId,
        usuario_id,
        usuario_nombre,
        texto,
        tipo
      ])

      // Registrar en historial
      const historialId = generateUUID()
      await connection.execute(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, accion, paso_numero,
          usuario_id, usuario_nombre, comentarios
        ) VALUES (?, ?, ?, ?, ?, ?, ?)
      `, [
        historialId,
        documentoId,
        'comentario_agregado',
        1, // Debería venir de la base de datos
        usuario_id,
        usuario_nombre,
        `Comentario agregado: ${texto.substring(0, 100)}...`
      ])

      await connection.commit()

      return {
        success: true,
        message: 'Comentario agregado exitosamente',
        data: {
          id: comentarioId,
          texto,
          usuario_nombre,
          fecha: new Date().toISOString()
        }
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al agregar comentario:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al agregar comentario'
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