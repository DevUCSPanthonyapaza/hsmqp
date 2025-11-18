// server/api/eventos/salones/disponibilidad.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const { fecha, salon_id, hora_inicio, hora_fin } = query

    let sql = `
      SELECT 
        s.*,
        COUNT(sr.id) as reservas_activas,
        GROUP_CONCAT(
          DISTINCT CONCAT(
            e.asunto, '|', 
            DATE_FORMAT(sr.fecha_inicio, '%H:%i'), '-', 
            DATE_FORMAT(sr.fecha_fin, '%H:%i')
          )
        ) as eventos_programados
      FROM salones s
      LEFT JOIN salones_reservas sr ON s.id = sr.salon_id 
        AND sr.estado IN ('aprobada', 'pendiente')
        AND DATE(sr.fecha_inicio) = ?
      LEFT JOIN eventos e ON sr.evento_id = e.id
    `

    const params: any[] = [fecha || new Date().toISOString().split('T')[0]]

    if (salon_id) {
      sql += ' WHERE s.id = ?'
      params.push(salon_id)
    }

    sql += ' GROUP BY s.id ORDER BY s.nombre'

    const salones = await executeQuery(sql, params)

    // Procesar resultados para determinar disponibilidad
    const salonesConDisponibilidad = salones.map((salon: any) => {
      const eventosProgramados = salon.eventos_programados 
        ? salon.eventos_programados.split(',').map((eventoStr: string) => {
            const [asunto, horario] = eventoStr.split('|')
            return { asunto, horario }
          })
        : []

      // Verificar disponibilidad para horario específico si se proporciona
      let disponible = true
      let conflicto = null

      if (hora_inicio && hora_fin && eventosProgramados.length > 0) {
        // Lógica para verificar conflictos de horario
        disponible = !tieneConflictoHorario(hora_inicio, hora_fin, eventosProgramados)
        if (!disponible) {
          conflicto = 'Conflicto de horario con eventos existentes'
        }
      }

      return {
        ...salon,
        eventos_programados: eventosProgramados,
        disponible: disponible && salon.estado === 'disponible',
        estado_visual: disponible && salon.estado === 'disponible' ? 'disponible' : 'ocupado',
        conflicto
      }
    })

    return {
      success: true,
      data: salonesConDisponibilidad
    }

  } catch (error: any) {
    console.error('Error al obtener disponibilidad:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})

// Función auxiliar para verificar conflictos de horario
function tieneConflictoHorario(horaInicio: string, horaFin: string, eventos: any[]): boolean {
  // Implementar lógica de verificación de conflictos
  return eventos.some(evento => {
    // Comparar rangos de horario
    return false // Placeholder
  })
}