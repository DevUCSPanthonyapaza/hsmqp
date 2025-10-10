import { executeQuerySingle } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Contar usuarios activos e inactivos desde colegiado_auth
    const stats = await executeQuerySingle(`
      SELECT 
        COUNT(*) AS total,
        SUM(CASE WHEN active = 1 THEN 1 ELSE 0 END) AS activos,
        SUM(CASE WHEN active = 0 THEN 1 ELSE 0 END) AS inactivos
      FROM colegiado_auth
    `)

    return {
      success: true,
      data: {
        total: Number(stats?.total || 0),
        activos: Number(stats?.activos || 0),
        inactivos: Number(stats?.inactivos || 0)
      }
    }
  } catch (error) {
    console.error('Error al obtener estadísticas de colegiados:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})