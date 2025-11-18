/**
 * POST /api/secretaria/documentos/:id/avanzar
 * Avanzar documento al siguiente paso del flujo
 */

import { executeQuery, getConnection } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento es requerido'
      })
    }

    // Obtener documento actual
    const documentos = await executeQuery(`
      SELECT 
        d.*,
        dt.requiere_aprobacion,
        dt.flujo_tipo_id,
        fp.orden as paso_orden,
        fp.requiere_aprobacion as paso_requiere_aprobacion
      FROM secretaria_documentos d
      INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
      LEFT JOIN secretaria_flujos_pasos fp ON d.paso_actual_id = fp.id
      WHERE d.id = ?
    `, [id])

    if (documentos.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }

    const documento = documentos[0] as any

    // Verificar que tiene flujo
    if (!documento.flujo_tipo_id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Este documento no tiene un flujo asociado'
      })
    }

    // Validar estado actual
    if (documento.estado === 'completado' || documento.estado === 'cancelado') {
      throw createError({
        statusCode: 400,
        statusMessage: `No se puede avanzar un documento ${documento.estado}`
      })
    }

    // Si requiere aprobación y no está aprobado
    if (documento.paso_requiere_aprobacion === 1 && documento.estado !== 'aprobado') {
      throw createError({
        statusCode: 400,
        statusMessage: 'El paso actual requiere aprobación antes de continuar',
        data: {
          sugerencia: 'Espera la aprobación del responsable'
        }
      })
    }

    // Obtener siguiente paso
    const siguientesPasos = await executeQuery(`
      SELECT * FROM secretaria_flujos_pasos
      WHERE flujo_tipo_id = ?
      AND orden > ?
      AND activo = 1
      ORDER BY orden ASC
      LIMIT 1
    `, [documento.flujo_tipo_id, documento.paso_orden || 0])

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      let nuevoEstado = documento.estado
      let siguientePasoId = null

      if (siguientesPasos.length > 0) {
        // Hay siguiente paso
        const siguientePaso = siguientesPasos[0] as any
        siguientePasoId = siguientePaso.id
        
        // Determinar nuevo estado
        if (siguientePaso.requiere_aprobacion === 1) {
          nuevoEstado = 'pendiente_aprobacion'
        } else {
          nuevoEstado = 'en_proceso'
        }

        // Actualizar documento
        await connection.execute(`
          UPDATE secretaria_documentos
          SET paso_actual_id = ?, estado = ?, updated_at = NOW()
          WHERE id = ?
        `, [siguientePasoId, nuevoEstado, id])

      } else {
        // No hay más pasos, marcar como completado
        nuevoEstado = 'completado'
        
        await connection.execute(`
          UPDATE secretaria_documentos
          SET estado = 'completado', updated_at = NOW()
          WHERE id = ?
        `, [id])
      }

      // Registrar en historial
      const historialId = generateUUID()
      
      await connection.execute(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, tipo_cambio, estado_anterior, estado_nuevo,
          comentario, usuario_id
        ) VALUES (?, ?, ?, ?, ?, ?, ?)
      `, [
        historialId,
        id,
        'avance_paso',
        documento.estado,
        nuevoEstado,
        body.comentario || 'Documento avanzado al siguiente paso',
        body.usuario_id || null
      ])

      await connection.commit()

      return {
        success: true,
        message: nuevoEstado === 'completado' 
          ? 'Documento completado exitosamente'
          : 'Documento avanzado al siguiente paso',
        data: {
          nuevo_estado: nuevoEstado,
          siguiente_paso_id: siguientePasoId,
          completado: nuevoEstado === 'completado'
        }
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al avanzar documento:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al avanzar documento',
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
