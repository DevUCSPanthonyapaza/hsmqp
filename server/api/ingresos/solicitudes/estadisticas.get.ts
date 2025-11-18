// server/api/ingresos/solicitudes-aprobacion/estadisticas.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const sql = `
      SELECT 
        estado,
        COUNT(*) as cantidad
      FROM ingreso_solicitudes_aprobacion
      WHERE fecha_solicitud >= DATE_SUB(NOW(), INTERVAL 30 DAY)
      GROUP BY estado
    `

    const resultados = await executeQuery(sql)

    // Procesar resultados para formato fácil de usar
    const estadisticas = {
      pendientes: 0,
      aprobadas: 0,
      rechazadas: 0
    }

    resultados.forEach((fila: any) => {
      if (fila.estado === 'pendiente') estadisticas.pendientes = fila.cantidad
      if (fila.estado === 'aprobado') estadisticas.aprobadas = fila.cantidad
      if (fila.estado === 'rechazado') estadisticas.rechazadas = fila.cantidad
    })

    return {
      success: true,
      data: estadisticas
    }

  } catch (error: any) {
    console.error('Error al obtener estadísticas:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      data: { message: error.message }
    })
  }
})