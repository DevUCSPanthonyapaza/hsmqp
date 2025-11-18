import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const categorias: any = await executeQuery(
      `SELECT 
        id,
        nombre,
        descripcion
       FROM colegiado_categorias 
       WHERE tipo_clasificacion = 'PRINCIPAL'
       ORDER BY nombre`
    )

    return {
      success: true,
      data: categorias || []
    }
  } catch (err) {
    console.error('Error en GET /api/categorias/principales:', err)
    return {
      success: false,
      message: 'Error al cargar categorías principales',
      data: []
    }
  }
})