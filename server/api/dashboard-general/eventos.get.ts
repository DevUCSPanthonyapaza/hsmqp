// api/dashboard-general/eventos.get.ts - VERSIÓN CORREGIDA
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Estadísticas de eventos - VERSIÓN CORREGIDA
    const statsQuery = `
      SELECT 
        COUNT(*) as total,
        SUM(CASE WHEN fecha >= CURRENT_DATE() THEN 1 ELSE 0 END) as proximos,
        SUM(CASE WHEN fecha = CURRENT_DATE() THEN 1 ELSE 0 END) as en_curso,
        SUM(CASE WHEN fecha < CURRENT_DATE() THEN 1 ELSE 0 END) as finalizados
      FROM eventos
      WHERE estado != 'cancelado'
    `

    const statsResult = await executeQuery(statsQuery)

    // Próximos eventos - VERSIÓN CORREGIDA
    const proximosQuery = `
      SELECT 
        id,
        asunto as nombre,
        fecha,
        lugar,
        inicio,
        codigo_tipo_evento,
        tipo_evento as tipo,
        -- Estimado de asistentes basado en eventos_asistencias
        COALESCE((
          SELECT COUNT(*) 
          FROM eventos_asistencias ea 
          WHERE ea.evento_id = eventos.id 
          AND ea.asistencia = 1
        ), 0) as asistentes_estimados,
        -- Capacidad estimada
        COALESCE(capacidad_maxima, 50) as capacidad
      FROM eventos
      WHERE fecha >= CURRENT_DATE()
      AND estado != 'cancelado'
      ORDER BY fecha, inicio
      LIMIT 5
    `

    const proximosResult = await executeQuery(proximosQuery)

    const proximosEventos = proximosResult.map((evento: any) => ({
      ...evento,
      hora: evento.inicio ? `${evento.inicio}` : 'Por definir',
      dia: new Date(evento.fecha).getDate().toString(),
      mes: new Date(evento.fecha).toLocaleDateString('es-PE', { month: 'short' }).toUpperCase(),
      asistentes: evento.asistentes_estimados || 0
    }))

    // Lista completa de eventos - VERSIÓN CORREGIDA
    const listaQuery = `
      SELECT 
        id,
        asunto as nombre,
        descripcion,
        fecha,
        inicio,
        lugar,
        codigo_tipo_evento,
        tipo_evento as tipo,
        -- Asistentes confirmados desde la tabla de asistencias
        COALESCE((
          SELECT COUNT(*) 
          FROM eventos_asistencias ea 
          WHERE ea.evento_id = eventos.id 
          AND ea.asistencia = 1
        ), 0) as asistentes_confirmados,
        -- Capacidad máxima (usando valor por defecto si no existe)
        COALESCE(capacidad_maxima, 50) as capacidad,
        estado,
        es_publico,
        costo_entrada,
        imagen_evento
      FROM eventos
      WHERE estado != 'cancelado'
      ORDER BY fecha DESC, inicio DESC
      LIMIT 10
    `

    const listaResult = await executeQuery(listaQuery)

    const listaEventos = listaResult.map((evento: any) => {
      const capacidad = evento.capacidad || 50
      const asistentes = evento.asistentes_confirmados || 0
      const porcentajeAsistencia = capacidad > 0 ? 
        Math.round((asistentes / capacidad) * 100) : 0
      
      // Determinar clase CSS para el tipo de evento
      let tipoClase = 'bg-blue-100 text-blue-800'
      if (evento.tipo?.includes('Procesión') || evento.codigo_tipo_evento?.includes('PROCESION')) {
        tipoClase = 'bg-purple-100 text-purple-800'
      } else if (evento.tipo?.includes('Reunión') || evento.codigo_tipo_evento?.includes('REUNION')) {
        tipoClase = 'bg-green-100 text-green-800'
      } else if (evento.tipo?.includes('Celebración') || evento.codigo_tipo_evento?.includes('CELEBRACION')) {
        tipoClase = 'bg-amber-100 text-amber-800'
      }
      
      // Determinar clase CSS para el estado
      let estadoClase = 'bg-gray-100 text-gray-800'
      switch (evento.estado) {
        case 'programado':
          estadoClase = 'bg-green-100 text-green-800'
          break
        case 'en_curso':
          estadoClase = 'bg-amber-100 text-amber-800'
          break
        case 'completado':
          estadoClase = 'bg-blue-100 text-blue-800'
          break
        case 'cancelado':
          estadoClase = 'bg-red-100 text-red-800'
          break
        case 'pospuesto':
          estadoClase = 'bg-orange-100 text-orange-800'
          break
      }

      return {
        ...evento,
        fecha: new Date(evento.fecha).toLocaleDateString('es-PE'),
        hora: evento.inicio ? `${evento.inicio}` : 'Por definir',
        tipoClase,
        estadoClase,
        porcentajeAsistencia,
        asistentes: asistentes,
        capacidad: capacidad,
        costo_entrada: evento.costo_entrada || 0,
        es_publico: evento.es_publico === 1
      }
    })

    // Datos para el calendario (eventos del mes actual y próximo) - VERSIÓN MEJORADA
    const calendarioQuery = `
      SELECT 
        id,
        asunto as nombre,
        fecha,
        inicio,
        codigo_tipo_evento,
        tipo_evento as tipo,
        lugar,
        estado
      FROM eventos
      WHERE fecha BETWEEN DATE_SUB(CURRENT_DATE(), INTERVAL 1 MONTH) AND DATE_ADD(CURRENT_DATE(), INTERVAL 2 MONTH)
      AND estado != 'cancelado'
      ORDER BY fecha
    `

    const calendarioResult = await executeQuery(calendarioQuery)

    return {
      success: true,
      data: {
        eventosStats: {
          total: statsResult[0]?.total || 0,
          proximos: statsResult[0]?.proximos || 0,
          enCurso: statsResult[0]?.en_curso || 0,
          finalizados: statsResult[0]?.finalizados || 0
        },
        proximosEventos,
        listaEventos,
        eventosCalendario: calendarioResult
      }
    }

  } catch (error: any) {
    console.error('Error en datos de eventos:', error)
    
    // Datos por defecto en caso de error
    return {
      success: true,
      data: {
        eventosStats: {
          total: 0,
          proximos: 0,
          enCurso: 0,
          finalizados: 0
        },
        proximosEventos: [],
        listaEventos: [],
        eventosCalendario: []
      }
    }
  }
})