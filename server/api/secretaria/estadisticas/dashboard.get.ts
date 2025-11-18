/**
 * GET /api/secretaria/estadisticas/dashboard
 * Obtener estadísticas específicas para el dashboard
 */

import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const { periodo = 'mes' } = getQuery(event)

    // 1. Estadísticas generales
    const [totales] = await executeQuery(`
      SELECT 
        (SELECT COUNT(*) FROM secretaria_flujos_tipos WHERE activo = 1) as flujos_activos,
        (SELECT COUNT(*) FROM secretaria_documentos) as documentos_totales,
        (SELECT COUNT(*) FROM secretaria_documentos WHERE estado NOT IN ('completado', 'archivado', 'cancelado')) as documentos_pendientes,
        (SELECT COUNT(*) FROM secretaria_documentos 
         WHERE estado = 'completado' 
         AND MONTH(created_at) = MONTH(CURRENT_DATE())
         AND YEAR(created_at) = YEAR(CURRENT_DATE())) as documentos_completados_mes,
        (SELECT COUNT(*) FROM secretaria_documentos 
         WHERE fecha_vencimiento < CURDATE() 
         AND estado NOT IN ('completado', 'archivado', 'cancelado')) as documentos_atrasados
    `) as any[]

    // 2. Distribución por estado
    const porEstado = await executeQuery(`
      SELECT 
        estado,
        COUNT(*) as cantidad,
        ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM secretaria_documentos)), 2) as porcentaje
      FROM secretaria_documentos
      GROUP BY estado
      ORDER BY cantidad DESC
    `)

    // 3. Distribución por prioridad
    const porPrioridad = await executeQuery(`
      SELECT 
        prioridad,
        COUNT(*) as cantidad
      FROM secretaria_documentos
      WHERE estado NOT IN ('completado', 'archivado', 'cancelado')
      GROUP BY prioridad
      ORDER BY 
        CASE prioridad
          WHEN 'urgente' THEN 1
          WHEN 'alta' THEN 2
          WHEN 'media' THEN 3
          WHEN 'baja' THEN 4
          ELSE 5
        END
    `)

    // 4. Flujos más usados (top 5)
    const flujosMasUsados = await executeQuery(`
      SELECT 
        ft.id as flujo_id,
        ft.nombre as flujo_nombre,
        ft.icono as flujo_icono,
        COUNT(d.id) as cantidad_documentos,
        COALESCE(AVG(DATEDIFF(d.updated_at, d.created_at)), 0) as promedio_dias
      FROM secretaria_flujos_tipos ft
      LEFT JOIN secretaria_documentos_tipos dt ON ft.id = dt.flujo_tipo_id
      LEFT JOIN secretaria_documentos d ON dt.id = d.documento_tipo_id
      WHERE ft.activo = 1
      GROUP BY ft.id, ft.nombre, ft.icono
      ORDER BY cantidad_documentos DESC
      LIMIT 5
    `)

    // 5. Actividad reciente (últimas 10 actividades)
    const actividadReciente = await executeQuery(`
      SELECT 
        h.id,
        h.tipo_cambio as tipo,
        CONCAT(
          CASE h.tipo_cambio
            WHEN 'creacion' THEN 'Documento creado: '
            WHEN 'actualizacion' THEN 'Documento actualizado: '
            WHEN 'cambio_estado' THEN 'Cambio de estado: '
            WHEN 'comentario' THEN 'Comentario agregado: '
            ELSE 'Actividad: '
          END,
          d.folio
        ) as descripcion,
        d.id as documento_id,
        d.asunto as documento_titulo,
        COALESCE(u.nombre_completo, 'Sistema') as usuario,
        h.created_at as fecha
      FROM secretaria_documentos_historial h
      INNER JOIN secretaria_documentos d ON h.documento_id = d.id
      LEFT JOIN usuarios u ON h.usuario_id = u.id
      ORDER BY h.created_at DESC
      LIMIT 10
    `)

    // 6. Documentos pendientes de aprobación
    const pendientesAprobacion = await executeQuery(`
      SELECT 
        d.id as documento_id,
        d.asunto as documento_titulo,
        dt.nombre as flujo_nombre,
        d.prioridad,
        COALESCE(h.nombre_completo, 'No asignado') as solicitante,
        d.fecha_solicitud,
        DATEDIFF(CURDATE(), d.fecha_solicitud) as dias_esperando
      FROM secretaria_documentos d
      INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
      LEFT JOIN hermanos h ON d.hermano_id = h.id
      WHERE d.estado = 'pendiente_aprobacion'
      ORDER BY 
        CASE d.prioridad
          WHEN 'urgente' THEN 1
          WHEN 'alta' THEN 2
          WHEN 'media' THEN 3
          ELSE 4
        END,
        d.fecha_solicitud ASC
      LIMIT 10
    `)

    // 7. Documentos urgentes/vencidos
    const documentosUrgentes = await executeQuery(`
      SELECT 
        d.id as documento_id,
        d.asunto as documento_titulo,
        dt.nombre as tipo,
        d.fecha_vencimiento as fecha_limite,
        DATEDIFF(d.fecha_vencimiento, CURDATE()) as dias_restantes,
        d.estado
      FROM secretaria_documentos d
      INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
      WHERE d.fecha_vencimiento IS NOT NULL
      AND d.estado NOT IN ('completado', 'archivado', 'cancelado')
      AND (
        d.prioridad IN ('urgente', 'alta') 
        OR DATEDIFF(d.fecha_vencimiento, CURDATE()) <= 3
      )
      ORDER BY 
        CASE 
          WHEN d.prioridad = 'urgente' THEN 1
          WHEN d.prioridad = 'alta' THEN 2
          WHEN DATEDIFF(d.fecha_vencimiento, CURDATE()) <= 0 THEN 3
          ELSE 4
        END,
        d.fecha_vencimiento ASC
      LIMIT 10
    `)

    // 8. Rendimiento del mes actual
    const [rendimientoMensual] = await executeQuery(`
      SELECT 
        COUNT(*) as documentos_iniciados,
        SUM(CASE WHEN estado = 'completado' THEN 1 ELSE 0 END) as documentos_completados,
        COALESCE(AVG(CASE WHEN estado = 'completado' THEN DATEDIFF(updated_at, created_at) END), 0) as tiempo_promedio_dias,
        CASE 
          WHEN COUNT(*) > 0 THEN 
            ROUND((SUM(CASE WHEN estado = 'completado' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)), 2)
          ELSE 0 
        END as tasa_cumplimiento
      FROM secretaria_documentos
      WHERE MONTH(created_at) = MONTH(CURRENT_DATE())
      AND YEAR(created_at) = YEAR(CURRENT_DATE())
    `) as any[]

    // 9. Tendencia diaria (últimos 7 días)
    const tendenciaDiaria = await executeQuery(`
      SELECT 
        DATE(created_at) as fecha,
        COUNT(*) as iniciados,
        SUM(CASE WHEN estado = 'completado' THEN 1 ELSE 0 END) as completados,
        SUM(CASE WHEN estado NOT IN ('completado', 'archivado', 'cancelado') THEN 1 ELSE 0 END) as pendientes
      FROM secretaria_documentos
      WHERE created_at >= DATE_SUB(CURDATE(), INTERVAL 7 DAY)
      GROUP BY DATE(created_at)
      ORDER BY fecha ASC
    `)

    return {
      success: true,
      data: {
        totales: {
          flujos_activos: totales.flujos_activos || 0,
          documentos_totales: totales.documentos_totales || 0,
          documentos_pendientes: totales.documentos_pendientes || 0,
          documentos_completados_mes: totales.documentos_completados_mes || 0,
          documentos_atrasados: totales.documentos_atrasados || 0
        },
        por_estado: porEstado.map((e: any) => ({
          estado: e.estado,
          cantidad: e.cantidad,
          porcentaje: e.porcentaje
        })),
        por_prioridad: porPrioridad.map((p: any) => ({
          prioridad: p.prioridad,
          cantidad: p.cantidad,
          color: obtenerColorPrioridad(p.prioridad)
        })),
        flujos_mas_usados: flujosMasUsados.map((f: any) => ({
          flujo_id: f.flujo_id,
          flujo_nombre: f.flujo_nombre,
          flujo_icono: f.flujo_icono,
          cantidad_documentos: f.cantidad_documentos,
          promedio_dias: Math.round(f.promedio_dias)
        })),
        actividad_reciente: actividadReciente.map((a: any) => ({
          id: a.id,
          tipo: a.tipo,
          descripcion: a.descripcion,
          documento_id: a.documento_id,
          documento_titulo: a.documento_titulo,
          usuario: a.usuario,
          fecha: a.fecha
        })),
        pendientes_aprobacion: pendientesAprobacion.map((p: any) => ({
          documento_id: p.documento_id,
          documento_titulo: p.documento_titulo,
          flujo_nombre: p.flujo_nombre,
          prioridad: p.prioridad,
          solicitante: p.solicitante,
          fecha_solicitud: p.fecha_solicitud,
          dias_esperando: p.dias_esperando
        })),
        documentos_urgentes: documentosUrgentes.map((d: any) => ({
          documento_id: d.documento_id,
          documento_titulo: d.documento_titulo,
          tipo: d.tipo,
          fecha_limite: d.fecha_limite,
          dias_restantes: d.dias_restantes,
          estado: d.estado
        })),
        rendimiento_mensual: {
          documentos_iniciados: rendimientoMensual.documentos_iniciados || 0,
          documentos_completados: rendimientoMensual.documentos_completados || 0,
          tiempo_promedio_dias: Math.round(rendimientoMensual.tiempo_promedio_dias || 0),
          tasa_cumplimiento: rendimientoMensual.tasa_cumplimiento || 0
        },
        tendencia_diaria: tendenciaDiaria.map((t: any) => ({
          fecha: t.fecha,
          iniciados: t.iniciados,
          completados: t.completados,
          pendientes: t.pendientes
        }))
      }
    }

  } catch (error: any) {
    console.error('Error al obtener estadísticas del dashboard:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener estadísticas del dashboard',
      data: { message: error.message }
    })
  }
})

function obtenerColorPrioridad(prioridad: string): string {
  const colores: Record<string, string> = {
    'urgente': '#EF4444',
    'alta': '#F59E0B',
    'media': '#10B981',
    'baja': '#6B7280'
  }
  return colores[prioridad.toLowerCase()] || colores['media']
}