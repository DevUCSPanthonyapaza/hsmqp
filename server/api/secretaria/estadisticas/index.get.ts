/**
 * GET /api/secretaria/estadisticas
 * Obtener estadísticas del módulo de secretaría - Versión Corregida
 */

import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // 1. Total de documentos por estado
    const documentosPorEstado = await executeQuery(`
      SELECT 
        estado,
        COUNT(*) as total
      FROM secretaria_documentos
      GROUP BY estado
    `)

    // 2. Documentos por tipo
    const documentosPorTipo = await executeQuery(`
      SELECT 
        dt.nombre,
        dt.icono,
        dt.color,
        COUNT(d.id) as total,
        SUM(CASE WHEN d.estado NOT IN ('completado', 'archivado', 'cancelado') THEN 1 ELSE 0 END) as activos
      FROM secretaria_documentos_tipos dt
      LEFT JOIN secretaria_documentos d ON dt.id = d.documento_tipo_id
      WHERE dt.activo = 1
      GROUP BY dt.id, dt.nombre, dt.icono, dt.color
      ORDER BY total DESC
    `)

    // 3. Documentos por prioridad
    const documentosPorPrioridad = await executeQuery(`
      SELECT 
        prioridad,
        COUNT(*) as total
      FROM secretaria_documentos
      WHERE estado NOT IN ('completado', 'archivado', 'cancelado')
      GROUP BY prioridad
    `)

    // 4. Documentos pendientes de aprobación por usuario (CORREGIDA)
    const pendientesPorUsuario = await executeQuery(`
      SELECT 
        u.name as nombre_completo,
        r.name as rol,
        COUNT(d.id) as total,
        GROUP_CONCAT(DISTINCT dt.nombre) as tipos_documento
      FROM secretaria_documentos d
      INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
      LEFT JOIN users u ON d.usuario_asignado_id = u.id
      LEFT JOIN roles r ON u.role_id = r.id
      WHERE d.estado IN ('pendiente', 'pendiente_aprobacion', 'en_proceso')
        AND d.usuario_asignado_id IS NOT NULL
      GROUP BY u.id, u.name, r.name
      ORDER BY total DESC
      LIMIT 10
    `)

    // 5. Actividades recientes (CORREGIDA)
    const actividadesRecientes = await executeQuery(`
      SELECT 
        h.id,
        h.documento_id,
        h.accion as tipo_cambio,
        h.estado_anterior,
        h.estado_nuevo,
        h.comentarios as comentario,
        h.created_at,
        d.folio,
        d.flujo_tipo_id,
        dt.nombre as tipo_documento,
        COALESCE(h.usuario_nombre, u.name, 'Sistema') as usuario
      FROM secretaria_documentos_historial h
      INNER JOIN secretaria_documentos d ON h.documento_id = d.id
      INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
      LEFT JOIN users u ON h.usuario_id = u.id
      WHERE h.created_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)
      ORDER BY h.created_at DESC
      LIMIT 20
    `)

    // 6. Documentos próximos a vencer
    const proximosVencer = await executeQuery(`
      SELECT 
        d.id,
        d.folio,
        d.fecha_vencimiento,
        dt.nombre as tipo,
        dt.icono,
        dt.color,
        DATEDIFF(d.fecha_vencimiento, NOW()) as dias_restantes
      FROM secretaria_documentos d
      INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
      WHERE d.fecha_vencimiento IS NOT NULL
        AND d.fecha_vencimiento > NOW()
        AND DATEDIFF(d.fecha_vencimiento, NOW()) <= 7
        AND d.estado NOT IN ('completado', 'archivado', 'cancelado')
      ORDER BY d.fecha_vencimiento ASC
    `)

    // 7. Total de flujos, tipos de documento, campos activos (CORREGIDA)
    const [totales] = await executeQuery(`
      SELECT 
        (SELECT COUNT(*) FROM secretaria_documentos_tipos WHERE activo = 1) as tipos_documento_activos,
        (SELECT COUNT(*) FROM secretaria_campos_personalizados WHERE activo = 1) as campos_activos,
        (SELECT COUNT(*) FROM secretaria_documentos) as total_documentos,
        (SELECT COUNT(*) FROM secretaria_documentos WHERE estado NOT IN ('completado', 'archivado', 'cancelado')) as documentos_activos
    `)

    // 8. Promedio de tiempo de procesamiento
    const [tiempoPromedio] = await executeQuery(`
      SELECT 
        AVG(DATEDIFF(updated_at, created_at)) as dias_promedio
      FROM secretaria_documentos
      WHERE estado = 'completado'
    `)

    return {
      success: true,
      data: {
        totales: {
          tipos_documento_activos: totales.tipos_documento_activos || 0,
          campos_activos: totales.campos_activos || 0,
          total_documentos: totales.total_documentos || 0,
          documentos_activos: totales.documentos_activos || 0,
          dias_promedio_procesamiento: Math.round(tiempoPromedio?.dias_promedio || 0)
        },
        documentos_por_estado: documentosPorEstado.map((d: any) => ({
          estado: d.estado,
          total: d.total,
          label: traducirEstado(d.estado)
        })),
        documentos_por_tipo: documentosPorTipo.map((d: any) => ({
          nombre: d.nombre,
          icon: d.icono,
          color: d.color,
          total: d.total,
          activos: d.activos
        })),
        documentos_por_prioridad: documentosPorPrioridad.map((d: any) => ({
          prioridad: d.prioridad,
          total: d.total,
          label: traducirPrioridad(d.prioridad)
        })),
        pendientes_aprobacion: pendientesPorUsuario.map((p: any) => ({
          usuario: p.nombre_completo,
          rol: p.rol,
          total: p.total,
          tipos_documento: p.tipos_documento ? p.tipos_documento.split(',') : []
        })),
        actividades_recientes: actividadesRecientes.map((a: any) => ({
          id: a.id,
          documento_id: a.documento_id,
          folio: a.folio,
          flujo_id: a.flujo_tipo_id,
          tipo_documento: a.tipo_documento,
          tipo_cambio: a.tipo_cambio,
          estado_anterior: a.estado_anterior,
          estado_nuevo: a.estado_nuevo,
          comentario: a.comentario,
          usuario: a.usuario,
          created_at: a.created_at
        })),
        proximos_vencer: proximosVencer.map((p: any) => ({
          id: p.id,
          folio: p.folio,
          tipo: p.tipo,
          icon: p.icono,
          color: p.color,
          fecha_vencimiento: p.fecha_vencimiento,
          dias_restantes: p.dias_restantes
        }))
      }
    }

  } catch (error: any) {
    console.error('Error al obtener estadísticas:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener estadísticas',
      data: { message: error.message }
    })
  }
})

function traducirEstado(estado: string): string {
  const traducciones: Record<string, string> = {
    'borrador': 'Borrador',
    'pendiente': 'Pendiente',
    'en_proceso': 'En Proceso',
    'pendiente_aprobacion': 'Pendiente Aprobación',
    'aprobado': 'Aprobado',
    'rechazado': 'Rechazado',
    'completado': 'Completado',
    'archivado': 'Archivado',
    'cancelado': 'Cancelado'
  }
  return traducciones[estado] || estado
}

function traducirPrioridad(prioridad: string): string {
  const traducciones: Record<string, string> = {
    'baja': 'Baja',
    'media': 'Media',
    'alta': 'Alta',
    'urgente': 'Urgente'
  }
  return traducciones[prioridad] || prioridad
}