// server/api/secretaria/documentos/[id]/pasos/[pasoId]/estado.put.ts
import { executeQuery } from '../../../../../../../server/utils/database'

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

    const { estado, comentario, usuario_id, usuario_nombre } = body

    if (!estado) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Estado es requerido'
      })
    }

    // Función helper para sanitizar parámetros
    const sanitize = (value: any) => value === undefined ? null : value

    try {
      // 1. Actualizar estado del paso usando executeQuery
      await executeQuery(`
        UPDATE secretaria_documentos_pasos 
        SET estado = ?, updated_at = NOW()
        WHERE id = ? AND documento_id = ?
      `, [estado, pasoId, documentoId])

      // 2. Registrar en historial
      const historialId = generateUUID()
      
      // Obtener información del paso para el historial usando executeQuery
      const pasoInfo = await executeQuery(`
        SELECT nombre, orden FROM secretaria_documentos_pasos 
        WHERE id = ? AND documento_id = ?
      `, [pasoId, documentoId])
      
      // executeQuery normalmente devuelve directamente las filas
      const paso = pasoInfo[0] as any
      

      // Preparar parámetros para el historial
      const params = [
        historialId,
        documentoId,
        'paso_actualizado',
        paso.orden,
        paso.nombre,
        sanitize(usuario_id),
        sanitize(usuario_nombre),
        comentario || `Estado del paso cambiado a ${estado}`,
        estado
      ]

      // Registrar en historial usando executeQuery
      await executeQuery(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, accion, paso_numero, paso_nombre,
          usuario_id, usuario_nombre, comentarios, estado_nuevo
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, params)

      console.log('Historial del paso registrado con ID:', historialId)

      return {
        success: true,
        message: `Estado del paso actualizado a ${estado}`,
        data: {
          paso_id: pasoId,
          estado: estado
        }
      }

    } catch (error) {
      console.error('Error en la operación de base de datos:', error)
      throw createError({
        statusCode: 500,
        statusMessage: 'Error en la operación de base de datos'
      })
    }

  } catch (error: any) {
    console.error('Error al actualizar estado del paso:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al actualizar estado del paso: ' + error.message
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