import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Obtener todas las categorías activas ordenadas por jerarquía y display
    const categorias = await executeQuery(`
      SELECT 
        id,
        nombre,
        descripcion,
        requiere_pago,
        es_categoria_base,
        es_especializacion,
        nivel_jerarquia,
        categoria_padre_id,
        orden_display,
        activa
      FROM colegiado_categorias 
      WHERE activa = 1
      ORDER BY nivel_jerarquia ASC, orden_display ASC
    `)

    return {
      success: true,
      data: categorias
    }

  } catch (error) {
    console.error('Error al obtener categorías:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})