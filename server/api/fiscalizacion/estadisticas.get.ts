//api/fiscalizacion/estadisticas.get.ts)
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = `
      SELECT 
        total_casos,
        casos_investigacion,
        casos_sancionados,
        casos_resueltos,
        casos_archivados,
        sanciones_vigentes,
        revocaciones_pendientes,
        casos_este_mes
      FROM v_fiscalizacion_estadisticas
    `

    const result = await executeQuery(query)
    
    if (result.length === 0) {
      return {
        success: true,
        data: {
          total_casos: 0,
          casos_investigacion: 0,
          casos_sancionados: 0,
          casos_resueltos: 0,
          casos_archivados: 0,
          sanciones_vigentes: 0,
          revocaciones_pendientes: 0,
          casos_este_mes: 0
        }
      }
    }

    return {
      success: true,
      data: result[0]
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al obtener estadísticas: ${error.message}`
    }
  }
})