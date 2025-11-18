// server/api/secretaria/documentos/[id]/anexos/[anexoId]/estado.put.ts
import { executeQuery } from '../../../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const anexoId = getRouterParam(event, 'anexoId')
    const body = await readBody(event)

    if (!id || !anexoId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento y anexo son requeridos'
      })
    }

    const { estado, observaciones, usuario_id, usuario_nombre } = body
    console.log('Iniciando actualización de estado del anexo:', anexoId, 'a', estado, body)
    
    if (!estado || !['pendiente', 'subido', 'revisado', 'observado', 'aprobado', 'rechazado'].includes(estado)) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Estado válido es requerido'
      })
    }
    console.log('Iniciando actualización de estado del anexo:', anexoId, 'a', estado, body)
    // Verificar que el anexo existe y pertenece al documento
    const anexo = await executeQuery(`
      SELECT a.*, ta.nombre as anexo_nombre
      FROM secretaria_documentos_anexos a
      INNER JOIN secretaria_documentos_tipos_anexos ta ON a.anexo_tipo_id = ta.id
      WHERE a.id = ? AND a.documento_id = ?
    `, [anexoId, id])

    if (anexo.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Anexo no encontrado'
      })
    }

    const anexoData = anexo[0] as any
    console.log('Anexo encontrado:', anexoData)
    // Iniciar transacción manualmente

    console.log('Transacción iniciada para actualización de anexo y registro de historial.')
    try {
      // Actualizar estado del anexo
      console.log('Actualizando estado del anexo:', anexoId, 'a', estado)
      await executeQuery(`
        UPDATE secretaria_documentos_anexos 
        SET estado_actual = ?, observaciones = ?, updated_at = NOW()
        WHERE id = ?
      `, [estado, observaciones || '', anexoId])

      // Registrar cambio de estado
      const estadoId = generateUUID()
      console.log('Registrando nuevo estado del anexo con ID:', estadoId)
      await executeQuery(`
        INSERT INTO secretaria_documentos_anexos_estados (
          id, anexo_id, estado, observaciones,
          usuario_id, usuario_nombre
        ) VALUES (?, ?, ?, ?, ?, ?)
      `, [
        estadoId,
        anexoId,
        estado,
        observaciones || `Cambio de estado a ${estado}`,
        usuario_id,
        usuario_nombre || 'Usuario Sistema'
      ])

      // Registrar en historial del documento
      const historialId = generateUUID()
      console.log('Registrando en historial del documento con ID:', historialId)
      await executeQuery(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, accion, paso_numero,
          anexo_id, usuario_id, usuario_nombre,
          comentarios, estado_anterior, estado_nuevo
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        historialId,
        id,
        'anexo_estado_cambiado',
        anexoData.paso_orden,
        anexoId,
        usuario_id,
        usuario_nombre || 'Usuario Sistema',
        `Estado de anexo "${anexoData.anexo_nombre}" cambiado a ${estado}`,
        anexoData.estado_actual,
        estado
      ])
      console.log('Historial del documento registrado con ID:', historialId)
      // Confirmar transacción
      await executeQuery('COMMIT')
      console.log('Transacción confirmada para actualización de anexo y registro de historial.')
      return {
        success: true,
        message: `Estado del anexo actualizado a ${estado}`,
        data: {
          id: anexoId,
          estado_actual: estado,
          observaciones: observaciones || ''
        }
      }

    } catch (error) {
      // Revertir transacción en caso de error
      await executeQuery('ROLLBACK')
      throw error
    }

  } catch (error: any) {
    console.error('Error al actualizar estado del anexo:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al actualizar estado del anexo'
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