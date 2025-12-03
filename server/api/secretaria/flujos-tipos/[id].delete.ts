/**
 * DELETE /api/secretaria/flujos-tipos/:id
 * Eliminar un tipo de flujo - El backend decide si es pasiva o activa
 * basándose en referencias a otras tablas
 */

import { executeQuery } from '../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID de flujo es requerido'
      })
    }

    // Verificar que el flujo existe
    const existente = await executeQuery(`
      SELECT id, nombre, codigo FROM secretaria_flujos_tipos WHERE id = ?
    `, [id])

    if (existente.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de flujo no encontrado'
      })
    }

    const flujo = existente[0]

    // Verificar si hay documentos activos con este flujo
    const documentosActivos = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos
      WHERE flujo_tipo_id = ?
      AND estado IN ('borrador', 'pendiente', 'en_proceso')
    `, [id])

    const totalActivos = documentosActivos[0]?.total || 0

    if (totalActivos > 0) {
      throw createError({
        statusCode: 409,
        statusMessage: `No se puede eliminar. Hay ${totalActivos} proceso(s) activo(s) usando este flujo`,
        data: { 
          procesos_activos: totalActivos,
          sugerencia: 'Complete o archive los documentos activos antes de eliminar'
        }
      })
    }

    // Verificar si hay tipos de documento asociados
    const tiposDocumento = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos_tipos
      WHERE flujo_tipo_id = ?
    `, [id])

    const totalTiposDoc = tiposDocumento[0]?.total || 0

    // Verificar si hay pasos asociados
    const pasosAsociados = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_flujos_pasos
      WHERE flujo_tipo_id = ?
    `, [id])

    const totalPasos = pasosAsociados[0]?.total || 0

    // Verificar si hay aprobadores asociados
    const aprobadoresAsociados = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_flujos_aprobadores
      WHERE flujo_tipo_id = ?
    `, [id])

    const totalAprobadores = aprobadoresAsociados[0]?.total || 0

    // Verificar si hay documentos históricos (incluso completados/archivados)
    const documentosHistoricos = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos
      WHERE flujo_tipo_id = ?
    `, [id])

    const totalHistoricos = documentosHistoricos[0]?.total || 0

    // DECISIÓN AUTOMÁTICA: ¿Eliminación activa o pasiva?
    // Solo hacemos eliminación activa si NO hay referencias en otras tablas
    const hacerEliminacionActiva = (totalTiposDoc === 0 && totalHistoricos === 0)
    const tipoEliminacion = hacerEliminacionActiva ? 'activa' : 'pasiva'

    console.log(`Decisión de eliminación para flujo ${id}: ${tipoEliminacion}`, {
      totalTiposDoc,
      totalHistoricos,
      totalPasos,
      totalAprobadores
    })

    // Obtener usuario actual para auditoría
    const usuario = await getUserFromEvent(event)
    const auditLogId = uuidv4()

    // Registrar decisión en audit_logs antes de proceder
    await executeQuery(`
      INSERT INTO audit_logs (
        id, event_type, user_id, user_email, ip_address, user_agent,
        resource_type, resource_id, action, details, severity, success
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `, [
      auditLogId,
      'DELETE_DECISION',
      usuario?.id || 'system',
      usuario?.email || 'system@example.com',
      event.node.req.socket.remoteAddress || '127.0.0.1',
      event.node.req.headers['user-agent'] || 'Desconocido',
      'secretaria_flujos_tipos',
      id,
      'PRE_DELETE',
      JSON.stringify({
        flujo_nombre: flujo.nombre,
        flujo_codigo: flujo.codigo,
        tipo_eliminacion_decision: tipoEliminacion,
        total_tipos_documento: totalTiposDoc,
        total_documentos_historicos: totalHistoricos,
        total_pasos: totalPasos,
        total_aprobadores: totalAprobadores,
        condiciones: hacerEliminacionActiva 
          ? 'sin tipos de documento asociados y sin documentos históricos'
          : 'hay tipos de documento asociados o documentos históricos'
      }),
      'MEDIUM',
      1
    ])

    if (hacerEliminacionActiva) {
      // ELIMINACIÓN ACTIVA (Hard Delete) - No hay referencias críticas
      
      const logId = uuidv4()
      
      // Registrar en actividades_log antes de eliminar
      await executeQuery(`
        INSERT INTO actividades_log (
          id, usuario_id, usuario_nombre, tabla, accion, 
          entidad_tipo, entidad_id, entidad_nombre,
          descripcion, datos_previos, ip_address, user_agent
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        logId,
        usuario?.id || 'system',
        usuario?.name || 'Sistema',
        'secretaria_flujos_tipos',
        'DELETE_PERMANENT',
        'flujo_tipo',
        id,
        flujo.nombre,
        `Eliminación permanente del flujo "${flujo.nombre}" (sin referencias críticas)`,
        JSON.stringify(flujo),
        event.node.req.socket.remoteAddress || '127.0.0.1',
        event.node.req.headers['user-agent'] || 'Desconocido'
      ])

      // Eliminar registros relacionados en el orden correcto
      
      // 1. Eliminar aprobadores asociados (si existen)
      if (totalAprobadores > 0) {
        await executeQuery(`
          DELETE FROM secretaria_flujos_aprobadores 
          WHERE flujo_tipo_id = ?
        `, [id])
        console.log(`Eliminados ${totalAprobadores} aprobadores asociados`)
      }

      // 2. Eliminar pasos asociados (si existen)
      if (totalPasos > 0) {
        await executeQuery(`
          DELETE FROM secretaria_flujos_pasos 
          WHERE flujo_tipo_id = ?
        `, [id])
        console.log(`Eliminados ${totalPasos} pasos asociados`)
      }

      // 3. Eliminar el flujo tipo (eliminación permanente)
      await executeQuery(`
        DELETE FROM secretaria_flujos_tipos 
        WHERE id = ?
      `, [id])

      // Actualizar audit_logs con resultado
      await executeQuery(`
        UPDATE audit_logs 
        SET event_type = 'DELETE_PERMANENT_AUTO', 
            action = 'DELETE',
            details = JSON_SET(details, '$.resultado', 'eliminacion_completa')
        WHERE id = ?
      `, [auditLogId])

      return {
        success: true,
        message: 'Tipo de flujo eliminado permanentemente',
        data: {
          id,
          nombre: flujo.nombre,
          codigo: flujo.codigo,
          eliminacion_tipo: 'activa',
          decision: 'automática',
          razon: 'No hay tipos de documento asociados ni documentos históricos',
          registros_eliminados: {
            flujo_tipo: 1,
            pasos: totalPasos,
            aprobadores: totalAprobadores
          },
          referencias_encontradas: {
            tipos_documento: totalTiposDoc,
            documentos_historicos: totalHistoricos
          },
          nota: 'La eliminación fue permanente porque no había referencias críticas en otras tablas.'
        }
      }

    } else {
      // ELIMINACIÓN PASIVA (Soft Delete) - Hay referencias en otras tablas
      
      const logId = uuidv4()
      
      // Registrar en actividades_log antes de desactivar
      await executeQuery(`
        INSERT INTO actividades_log (
          id, usuario_id, usuario_nombre, tabla, accion, 
          entidad_tipo, entidad_id, entidad_nombre,
          descripcion, datos_previos, datos_nuevos, ip_address, user_agent
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        logId,
        usuario?.id || 'system',
        usuario?.name || 'Sistema',
        'secretaria_flujos_tipos',
        'UPDATE',
        'flujo_tipo',
        id,
        flujo.nombre,
        `Desactivación del flujo "${flujo.nombre}" (con referencias: ${totalTiposDoc} tipos documento, ${totalHistoricos} históricos)`,
        JSON.stringify({ activo: 1 }),
        JSON.stringify({ activo: 0 }),
        event.node.req.socket.remoteAddress || '127.0.0.1',
        event.node.req.headers['user-agent'] || 'Desconocido'
      ])

      // Realizar soft delete (marcar como inactivo)
      await executeQuery(`
        UPDATE secretaria_flujos_tipos 
        SET activo = 0, updated_at = CURRENT_TIMESTAMP
        WHERE id = ?
      `, [id])

      // También desactivar los pasos (soft delete)
      if (totalPasos > 0) {
        await executeQuery(`
          UPDATE secretaria_flujos_pasos
          SET activo = 0, updated_at = CURRENT_TIMESTAMP
          WHERE flujo_tipo_id = ?
        `, [id])
      }

      // También desactivar los aprobadores (soft delete)
      if (totalAprobadores > 0) {
        await executeQuery(`
          UPDATE secretaria_flujos_aprobadores
          SET activo = 0, updated_at = CURRENT_TIMESTAMP
          WHERE flujo_tipo_id = ?
        `, [id])
      }

      // Actualizar audit_logs con resultado
      await executeQuery(`
        UPDATE audit_logs 
        SET event_type = 'DEACTIVATE_AUTO', 
            action = 'UPDATE',
            details = JSON_SET(details, '$.resultado', 'desactivacion_completa')
        WHERE id = ?
      `, [auditLogId])

      return {
        success: true,
        message: 'Tipo de flujo desactivado (eliminación pasiva)',
        data: {
          id,
          nombre: flujo.nombre,
          codigo: flujo.codigo,
          eliminacion_tipo: 'pasiva',
          decision: 'automática',
          razon: 'Hay tipos de documento asociados o documentos históricos',
          registros_afectados: {
            flujo_tipo: 1,
            pasos: totalPasos,
            aprobadores: totalAprobadores
          },
          referencias_encontradas: {
            tipos_documento: totalTiposDoc,
            documentos_historicos: totalHistoricos
          },
          nota: 'El flujo fue desactivado (soft delete) porque hay referencias críticas en otras tablas. Puede reactivarlo desde la configuración.'
        }
      }
    }

  } catch (error: any) {
    console.error('Error al eliminar tipo de flujo:', error)

    // Registrar error en audit_logs
    try {
      const usuario = await getUserFromEvent(event).catch(() => null)
      const errorLogId = uuidv4()
      await executeQuery(`
        INSERT INTO audit_logs (
          id, event_type, user_id, user_email, ip_address, user_agent,
          resource_type, resource_id, action, details, severity, success, error_message
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        errorLogId,
        'DELETE_ERROR',
        usuario?.id || 'system',
        usuario?.email || 'system@example.com',
        event.node.req.socket.remoteAddress || '127.0.0.1',
        event.node.req.headers['user-agent'] || 'Desconocido',
        'secretaria_flujos_tipos',
        getRouterParam(event, 'id') || 'unknown',
        'ERROR',
        JSON.stringify({ 
          error: error.message,
          decision_tipo: 'backend'
        }),
        'HIGH',
        0,
        error.message
      ])
    } catch (logError) {
      console.error('Error al registrar en audit_logs:', logError)
    }

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al eliminar tipo de flujo',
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