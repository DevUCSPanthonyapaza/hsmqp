/**
 * DELETE /api/secretaria/documentos-tipos/:id
 * Eliminar tipo de documento - El backend decide si es pasiva o activa
 * basándose en referencias a otras tablas
 */

import { executeQuery, getConnection } from '../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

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
      SELECT * FROM secretaria_documentos_tipos 
      WHERE id = ?
    `, [id])

    if (existe.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de documento no encontrado'
      })
    }

    const tipoDocumento = existe[0]

    // Verificar si hay documentos activos usando este tipo
    const documentosActivos = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos
      WHERE documento_tipo_id = ?
      AND estado NOT IN ('completado', 'archivado', 'cancelado')
    `, [id])

    const totalActivos = (documentosActivos[0] as any).total

    if (totalActivos > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: 'No se puede eliminar el tipo de documento porque tiene documentos activos',
        data: {
          total: totalActivos,
          sugerencia: 'Complete o archive los documentos activos antes de eliminar el tipo'
        }
      })
    }

    // Verificar si hay documentos históricos (incluso completados/archivados)
    const documentosHistoricos = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos
      WHERE documento_tipo_id = ?
    `, [id])

    const totalHistoricos = (documentosHistoricos[0] as any).total

    // Verificar si hay campos personalizados asociados
    const camposAsociados = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_campos_documentos
      WHERE documento_tipo_id = ?
    `, [id])

    const totalCampos = (camposAsociados[0] as any).total

    // Verificar si hay anexos asociados
    const anexosAsociados = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos_tipos_anexos
      WHERE documento_tipo_id = ?
    `, [id])

    const totalAnexos = (anexosAsociados[0] as any).total

    // DECISIÓN AUTOMÁTICA: ¿Eliminación activa o pasiva?
    // Solo hacemos eliminación activa si NO hay referencias en otras tablas
    const hacerEliminacionActiva = (totalHistoricos === 0 && totalCampos === 0)
    const tipoEliminacion = hacerEliminacionActiva ? 'activa' : 'pasiva'

    console.log(`Decisión de eliminación: ${tipoEliminacion}`, {
      totalHistoricos,
      totalCampos,
      totalAnexos
    })

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      if (hacerEliminacionActiva) {
        // ELIMINACIÓN ACTIVA (Hard Delete) - No hay referencias
        
        // Obtener usuario actual para auditoría
        const usuario = await getUserFromEvent(event)
        const logId = uuidv4()
        const auditLogId = uuidv4()
        
        // Registrar en actividades_log antes de eliminar
        await connection.execute(`
          INSERT INTO actividades_log (
            id, usuario_id, usuario_nombre, tabla, accion, 
            entidad_tipo, entidad_id, entidad_nombre,
            descripcion, datos_previos, ip_address, user_agent
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        `, [
          logId,
          usuario?.id || 'system',
          usuario?.name || 'Sistema',
          'secretaria_documentos_tipos',
          'DELETE_PERMANENT',
          'documento_tipo',
          id,
          tipoDocumento.nombre,
          `Eliminación permanente del tipo de documento "${tipoDocumento.nombre}" (sin referencias)`,
          JSON.stringify(tipoDocumento),
          event.node.req.socket.remoteAddress || '127.0.0.1',
          event.node.req.headers['user-agent'] || 'Desconocido'
        ])

        // Registrar en audit_logs
        await connection.execute(`
          INSERT INTO audit_logs (
            id, event_type, user_id, user_email, ip_address, user_agent,
            resource_type, resource_id, action, details, severity, success
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        `, [
          auditLogId,
          'DELETE_PERMANENT_AUTO',
          usuario?.id || 'system',
          usuario?.email || 'system@example.com',
          event.node.req.socket.remoteAddress || '127.0.0.1',
          event.node.req.headers['user-agent'] || 'Desconocido',
          'secretaria_documentos_tipos',
          id,
          'DELETE',
          JSON.stringify({
            tipo_documento_nombre: tipoDocumento.nombre,
            tipo_documento_codigo: tipoDocumento.codigo,
            tipo_eliminacion: 'activa',
            decision: 'automática',
            documentos_historicos: totalHistoricos,
            campos_asociados: totalCampos,
            anexos_asociados: totalAnexos,
            condiciones: 'sin referencias a otras tablas'
          }),
          'HIGH',
          1
        ])

        // Eliminar registros relacionados en el orden correcto
        
        // 1. Eliminar anexos asociados (si existen)
        if (totalAnexos > 0) {
          await connection.execute(`
            DELETE FROM secretaria_documentos_tipos_anexos 
            WHERE documento_tipo_id = ?
          `, [id])
          console.log(`Eliminados ${totalAnexos} anexos asociados`)
        }

        // 2. Eliminar el tipo de documento (eliminación permanente)
        await connection.execute(`
          DELETE FROM secretaria_documentos_tipos 
          WHERE id = ?
        `, [id])

      } else {
        // ELIMINACIÓN PASIVA (Soft Delete) - Hay referencias en otras tablas
        
        // Obtener usuario actual para auditoría
        const usuario = await getUserFromEvent(event)
        const logId = uuidv4()
        const auditLogId = uuidv4()
        
        // Registrar en actividades_log antes de desactivar
        await connection.execute(`
          INSERT INTO actividades_log (
            id, usuario_id, usuario_nombre, tabla, accion, 
            entidad_tipo, entidad_id, entidad_nombre,
            descripcion, datos_previos, datos_nuevos, ip_address, user_agent
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        `, [
          logId,
          usuario?.id || 'system',
          usuario?.name || 'Sistema',
          'secretaria_documentos_tipos',
          'UPDATE',
          'documento_tipo',
          id,
          tipoDocumento.nombre,
          `Desactivación del tipo de documento "${tipoDocumento.nombre}" (con referencias: ${totalHistoricos} históricos, ${totalCampos} campos)`,
          JSON.stringify({ activo: 1 }),
          JSON.stringify({ activo: 0 }),
          event.node.req.socket.remoteAddress || '127.0.0.1',
          event.node.req.headers['user-agent'] || 'Desconocido'
        ])

        // Registrar en audit_logs
        await connection.execute(`
          INSERT INTO audit_logs (
            id, event_type, user_id, user_email, ip_address, user_agent,
            resource_type, resource_id, action, details, severity, success
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        `, [
          auditLogId,
          'DEACTIVATE_AUTO',
          usuario?.id || 'system',
          usuario?.email || 'system@example.com',
          event.node.req.socket.remoteAddress || '127.0.0.1',
          event.node.req.headers['user-agent'] || 'Desconocido',
          'secretaria_documentos_tipos',
          id,
          'UPDATE',
          JSON.stringify({
            tipo_documento_nombre: tipoDocumento.nombre,
            tipo_documento_codigo: tipoDocumento.codigo,
            tipo_eliminacion: 'pasiva',
            decision: 'automática',
            documentos_historicos: totalHistoricos,
            campos_asociados: totalCampos,
            anexos_asociados: totalAnexos,
            condiciones: 'hay referencias a otras tablas',
            cambio: 'activo: 1 → 0'
          }),
          'MEDIUM',
          1
        ])

        // Soft delete del tipo de documento
        await connection.execute(`
          UPDATE secretaria_documentos_tipos 
          SET activo = 0, updated_at = NOW()
          WHERE id = ?
        `, [id])

        // Desactivar también los anexos relacionados
        if (totalAnexos > 0) {
          await connection.execute(`
            UPDATE secretaria_documentos_tipos_anexos 
            SET activo = 0
            WHERE documento_tipo_id = ?
          `, [id])
        }
      }

      await connection.commit()

      if (hacerEliminacionActiva) {
        return {
          success: true,
          message: 'Tipo de documento eliminado permanentemente',
          data: {
            id,
            nombre: tipoDocumento.nombre,
            codigo: tipoDocumento.codigo,
            eliminacion_tipo: 'activa',
            decision: 'automática',
            razon: 'No hay referencias en otras tablas',
            registros_eliminados: {
              tipo_documento: 1,
              anexos: totalAnexos || 0
            },
            referencias_encontradas: {
              documentos_historicos: totalHistoricos,
              campos_personalizados: totalCampos
            },
            nota: 'La eliminación fue permanente porque no había referencias en otras tablas. Se registró en el log de auditoría.'
          }
        }
      } else {
        return {
          success: true,
          message: 'Tipo de documento desactivado (eliminación pasiva)',
          data: {
            id,
            nombre: tipoDocumento.nombre,
            codigo: tipoDocumento.codigo,
            eliminacion_tipo: 'pasiva',
            decision: 'automática',
            razon: 'Hay referencias en otras tablas',
            registros_afectados: {
              tipo_documento: 1,
              anexos: totalAnexos || 0
            },
            referencias_encontradas: {
              documentos_historicos: totalHistoricos,
              campos_personalizados: totalCampos
            },
            nota: 'El tipo de documento fue desactivado (soft delete) porque hay referencias en otras tablas. Puede reactivarlo desde la configuración.'
          }
        }
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al eliminar tipo de documento:', error)

    // Registrar error en audit_logs
    try {
      const connection = await getConnection()
      const usuario = await getUserFromEvent(event).catch(() => null)
      const auditLogId = uuidv4()
      
      await connection.execute(`
        INSERT INTO audit_logs (
          id, event_type, user_id, user_email, ip_address, user_agent,
          resource_type, resource_id, action, details, severity, success, error_message
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        auditLogId,
        'DELETE_ERROR',
        usuario?.id || 'system',
        usuario?.email || 'system@example.com',
        event.node.req.socket.remoteAddress || '127.0.0.1',
        event.node.req.headers['user-agent'] || 'Desconocido',
        'secretaria_documentos_tipos',
        getRouterParam(event, 'id') || 'unknown',
        'DELETE',
        JSON.stringify({ 
          error: error.message,
          decision_tipo: 'backend'
        }),
        'HIGH',
        0,
        error.message
      ])
      connection.release()
    } catch (logError) {
      console.error('Error al registrar en audit_logs:', logError)
    }

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al eliminar tipo de documento',
      data: { 
        message: error.message,
        decision: 'El backend decide automáticamente basado en referencias'
      }
    })
  }
})

// Función auxiliar para obtener información del usuario
async function getUserFromEvent(event) {
  try {
    // Esta función depende de tu sistema de autenticación
    // Ajusta según tu implementación real
    const authHeader = getHeader(event, 'authorization')
    if (authHeader) {
      // Lógica para extraer usuario del token
      // Por ahora retorna un objeto dummy
      return {
        id: 'user-id-from-token',
        name: 'Usuario Actual',
        email: 'usuario@ejemplo.com'
      }
    }
    return null
  } catch {
    return null
  }
}