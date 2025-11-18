// api/dashboard-general/index.get.ts - VERSIÓN CORREGIDA
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Estadísticas generales - VERSIÓN CORREGIDA
    const statsQuery = `
      SELECT 
        -- Total de hermanos (usando estado__id en lugar de estado_actual)
        (SELECT COUNT(*) FROM colegiado_data WHERE estado__id = '70561e18-a9d0-11f0-8610-010f4b4a9301') as total_hermanos,
        
        -- Nuevos hermanos este mes
        (SELECT COUNT(*) FROM colegiado_data 
         WHERE estado__id = '70561e18-a9d0-11f0-8610-010f4b4a9301'
         AND MONTH(created_at) = MONTH(CURRENT_DATE()) 
         AND YEAR(created_at) = YEAR(CURRENT_DATE())) as nuevos_este_mes,
        
        -- Fondos totales (ingresos - egresos) - usando tablas existentes
        (SELECT COALESCE(SUM(total), 0) FROM ingreso WHERE estado = 'ACTIVO' AND MONTH(fecha_emision) = MONTH(CURRENT_DATE())) -
        (SELECT COALESCE(SUM(total), 0) FROM egreso WHERE estado = 'completado' AND MONTH(fecha) = MONTH(CURRENT_DATE())) as fondos_totales,
        
        -- Pendientes (usando tablas alternativas disponibles)
        ((SELECT COUNT(*) FROM secretaria_documentos WHERE estado = 'borrador') +
         (SELECT COUNT(*) FROM eventos_solicitudes WHERE estado = 'pendiente')) as pendientes,
        
        -- Próximo evento
        (SELECT asunto FROM eventos 
         WHERE fecha >= CURRENT_DATE() 
         ORDER BY fecha ASC LIMIT 1) as proximo_evento_nombre,
         
        (SELECT DATEDIFF(fecha, CURRENT_DATE()) FROM eventos 
         WHERE fecha >= CURRENT_DATE() 
         ORDER BY fecha ASC LIMIT 1) as dias_restantes_evento
    `

    const statsResult = await executeQuery(statsQuery)
    
    // Estados de hermanos - VERSIÓN CORREGIDA
    const estadosQuery = `
      SELECT 
        e.nombre as estado_nombre,
        e.codigo as estado_codigo,
        COUNT(*) as cantidad
      FROM colegiado_data cd
      LEFT JOIN estados e ON cd.estado__id = e.id
      WHERE e.id IS NOT NULL
      GROUP BY e.nombre, e.codigo
      ORDER BY cantidad DESC
    `

    const estadosResult = await executeQuery(estadosQuery)
    
    // Actividades recientes - VERSIÓN CORREGIDA (usando fiscalizacion_actividades)
    const actividadesQuery = `
      SELECT 
        descripcion,
        created_at as hora,
        usuario_nombre as usuario,
        accion
      FROM fiscalizacion_actividades 
      ORDER BY created_at DESC
      LIMIT 10
    `

    const actividadesResult = await executeQuery(actividadesQuery)

    // Aprobaciones pendientes - VERSIÓN CORREGIDA (usando tablas disponibles)
    const aprobacionesQuery = `
      (SELECT 
        'documento' as tipo,
        CONCAT('Documento - ', titulo) as detalles,
        id
      FROM secretaria_documentos 
      WHERE estado = 'borrador'
      LIMIT 3)
      
      UNION ALL
      
      (SELECT 
        'evento' as tipo,
        CONCAT('Evento - ', asunto) as detalles,
        id
      FROM eventos_solicitudes 
      WHERE estado = 'pendiente'
      LIMIT 3)
      
      UNION ALL
      
      (SELECT 
        'revocacion' as tipo,
        CONCAT('Revocación - ', motivo) as detalles,
        id
      FROM fiscalizacion_revocaciones 
      WHERE estado = 'pendiente'
      LIMIT 2)
      
      LIMIT 5
    `

    const aprobacionesResult = await executeQuery(aprobacionesQuery)

    return {
      success: true,
      data: {
        dashboardStats: {
          totalHermanos: statsResult[0]?.total_hermanos || 0,
          nuevosEsteMes: statsResult[0]?.nuevos_este_mes || 0,
          fondosTotales: parseFloat(statsResult[0]?.fondos_totales) || 0,
          pendientes: statsResult[0]?.pendientes || 0,
          proximoEvento: {
            nombre: statsResult[0]?.proximo_evento_nombre || 'No hay eventos programados',
            diasRestantes: statsResult[0]?.dias_restantes_evento || 0
          }
        },
        estadosHermanos: estadosResult.map((estado: any) => ({
          label: estado.estado_nombre || 'Sin estado',
          count: estado.cantidad,
          percentage: Math.round((estado.cantidad / statsResult[0]?.total_hermanos) * 100) || 0,
          estadoCodigo: estado.estado_codigo
        })),
        actividadesRecientes: actividadesResult.map((act: any) => ({
          descripcion: act.descripcion || 'Actividad del sistema',
          hora: new Date(act.hora).toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit' }),
          usuario: act.usuario || 'Sistema',
          color: act.accion === 'INSERT' ? 'bg-green-500' : 
                 act.accion === 'UPDATE' ? 'bg-blue-500' : 'bg-amber-500'
        })),
        aprobacionesPendientes: aprobacionesResult.map((ap: any) => ({
          tipo: ap.tipo === 'documento' ? 'Documento' : 
                ap.tipo === 'evento' ? 'Evento' : 'Revocación',
          detalles: ap.detalles || 'Aprobación pendiente'
        }))
      }
    }

  } catch (error: any) {
    console.error('Error en dashboard general:', error)
    
    // Datos por defecto en caso de error
    return {
      success: true,
      data: {
        dashboardStats: {
          totalHermanos: 0,
          nuevosEsteMes: 0,
          fondosTotales: 0,
          pendientes: 0,
          proximoEvento: {
            nombre: 'No hay eventos programados',
            diasRestantes: 0
          }
        },
        estadosHermanos: [],
        actividadesRecientes: [
          {
            descripcion: 'Sistema cargado en modo de demostración',
            hora: new Date().toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit' }),
            usuario: 'Sistema',
            color: 'bg-blue-500'
          }
        ],
        aprobacionesPendientes: [
          {
            tipo: 'Sistema',
            detalles: 'Configuración inicial en progreso'
          }
        ]
      }
    }
  }
})