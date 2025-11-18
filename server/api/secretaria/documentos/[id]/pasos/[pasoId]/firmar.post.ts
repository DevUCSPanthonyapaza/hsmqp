// server/api/secretaria/documentos/[id]/pasos/[pasoId]/firmar.post.ts
import { executeQuery, getConnection } from '../../../../../../../server/utils/database'

export default defineEventHandler(async (event) => {
  try {
    const documentoId = getRouterParam(event, 'id')
    const pasoId = getRouterParam(event, 'pasoId')
    const body = await readBody(event)

    console.log('✍️ Firmando paso:', { documentoId, pasoId, body })

    if (!documentoId || !pasoId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento y paso son requeridos'
      })
    }

    const { usuario_id, usuario_nombre, firma_data, tipo_firma = 'digital', comentarios } = body

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // 1. Verificar que el paso existe
      const pasoInfo = await connection.execute(`
        SELECT orden, nombre, estado 
        FROM secretaria_documentos_pasos 
        WHERE id = ? AND documento_id = ?
      `, [pasoId, documentoId])

      if (pasoInfo.length === 0) {
        throw createError({
          statusCode: 404,
          statusMessage: 'Paso no encontrado'
        })
      }

      const paso = pasoInfo[0] as any

      // 2. Registrar firma en la tabla de firmas
      const firmaId = generateUUID()
      await connection.execute(`
        INSERT INTO secretaria_documentos_firmas (
          id, documento_id, paso_numero, firmante_id, firmante_nombre,
          tipo_firma, comentarios, fecha_firma
        ) VALUES (?, ?, ?, ?, ?, ?, ?, NOW())
      `, [
        firmaId,
        documentoId,
        paso.orden,
        usuario_id,
        usuario_nombre,
        tipo_firma,
        comentarios || `Paso "${paso.nombre}" firmado por ${usuario_nombre}`
      ])

      // 3. Actualizar estado del paso a "completado"
      await connection.execute(`
        UPDATE secretaria_documentos_pasos 
        SET estado = 'completado', updated_at = NOW()
        WHERE id = ? AND documento_id = ?
      `, [pasoId, documentoId])

      // 4. Registrar en historial
      const historialId = generateUUID()
      await connection.execute(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, accion, paso_numero, paso_nombre,
          usuario_id, usuario_nombre, comentarios, estado_anterior, estado_nuevo
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        historialId,
        documentoId,
        'paso_firmado',
        paso.orden,
        paso.nombre,
        usuario_id,
        usuario_nombre,
        comentarios || `Paso "${paso.nombre}" firmado`,
        paso.estado,
        'completado'
      ])

      // 5. Actualizar progreso
      const [pasosCompletadosResult] = await connection.execute(`
        SELECT COUNT(*) as completados 
        FROM secretaria_documentos_pasos 
        WHERE documento_id = ? AND estado IN ('aprobado', 'completado')
      `, [documentoId]) as any[]

      const [totalPasosResult] = await connection.execute(`
        SELECT COUNT(*) as total 
        FROM secretaria_documentos_pasos 
        WHERE documento_id = ?
      `, [documentoId]) as any[]

      const progreso = Math.round((pasosCompletadosResult.completados / totalPasosResult.total) * 100)

      await connection.execute(`
        UPDATE secretaria_documentos 
        SET progreso_porcentaje = ?, updated_at = NOW()
        WHERE id = ?
      `, [progreso, documentoId])

      await connection.commit()

      console.log('✅ Paso firmado exitosamente')

      return {
        success: true,
        message: 'Paso firmado exitosamente',
        data: {
          progreso_actual: progreso,
          paso_estado: 'completado',
          firma_id: firmaId
        }
      }

    } catch (error: any) {
      await connection.rollback()
      console.error('❌ Error en transacción:', error)
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('❌ Error al firmar paso:', error)
    
    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al firmar paso del documento',
      data: { 
        message: error.message,
        details: error.sqlMessage || error.toString()
      }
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