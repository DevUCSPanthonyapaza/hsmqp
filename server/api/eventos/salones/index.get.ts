// server/api/eventos/salones/index.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    
    let whereClause = 'WHERE 1=1'
    const params: any[] = []

    if (query.disponible === 'true' || query.disponible === '1') {
      whereClause += ' AND s.estado = "disponible"'
    }

    if (query.capacidad_min) {
      whereClause += ' AND s.capacidad >= ?'
      params.push(parseInt(query.capacidad_min as string))
    }

    const salones = await executeQuery(`
      SELECT 
        s.id,
        s.codigo,
        s.nombre,
        s.descripcion,
        s.capacidad,
        s.ubicacion,
        s.caracteristicas,
        s.equipamiento,
        s.costo_alquiler,
        s.disponible,
        s.requiere_aprobacion,
        s.imagen,
        s.estado,
        s.created_at,
        s.updated_at,
        COALESCE(
          (SELECT COUNT(DISTINCT sr.id) 
           FROM salones_reservas sr 
           WHERE sr.salon_id = s.id 
             AND sr.estado = 'confirmada'
             AND sr.fecha_fin >= NOW()
          ), 0
        ) as total_reservas_activas,
        COALESCE(
          (SELECT COUNT(*) 
           FROM eventos e 
           WHERE e.lugar = s.id 
             AND e.fecha >= CURDATE() 
             AND e.estado = 'programado'
          ), 0
        ) as total_eventos_futuros
      FROM salones s
      ${whereClause}
      ORDER BY s.nombre
    `, params)
    
    // Función segura para parsear JSON
    const safeJsonParse = (str: string, defaultValue: any = null) => {
      if (!str) return defaultValue
      try {
        // Si ya es un objeto, retornarlo directamente
        if (typeof str === 'object') return str
        // Si parece ser un string de array pero no es JSON válido, convertirlo
        if (str.startsWith('[') && !str.endsWith(']')) {
          str = str + ']'
        }
        return JSON.parse(str)
      } catch (error) {
        console.warn('Error parseando JSON:', error, 'String:', str)
        // Si es un string simple con comas, convertirlo a array
        if (typeof str === 'string' && str.includes(',')) {
          return str.split(',').map(item => item.trim()).filter(item => item)
        }
        return defaultValue
      }
    }

    // Parsear equipamiento y características de forma segura
    const salonesFormateados = salones.map((salon: any) => ({
      ...salon,
      equipamiento: safeJsonParse(salon.equipamiento, []),
      caracteristicas: safeJsonParse(salon.caracteristicas, {})
    }))

    return {
      success: true,
      message: 'Salones obtenidos exitosamente',
      data: salonesFormateados
    }

  } catch (error: any) {
    console.error('Error al obtener salones:', error)
    return {
      success: false,
      message: 'Error interno del servidor: ' + error.message
    }
  }
})