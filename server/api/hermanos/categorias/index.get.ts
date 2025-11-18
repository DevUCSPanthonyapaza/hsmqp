import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    
    // Si se busca una clasificación específica, usar la nueva consulta
    if (query.tipo_clasificacion === 'PRINCIPAL') {
      const categoriasPrincipales = await executeQuery(`
        SELECT 
            id,
            nombre,
            denominacion,
            tipo_clasificacion,
            es_categoria_base,
            es_especializacion
        FROM colegiado_categorias 
        WHERE tipo_clasificacion = 'PRINCIPAL'
        ORDER BY nivel_jerarquia, orden_display;
      `)
      return {
        success: true,
        data: categoriasPrincipales
      }
    }

    // Consulta original para obtener todas las categorías
    const todasLasCategorias = await executeQuery(`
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
        tipo_clasificacion,
        activa
      FROM colegiado_categorias 
      WHERE activa = 1
      ORDER BY nivel_jerarquia ASC, orden_display ASC
    `)
  
    return {
      success: true,
      data: todasLasCategorias
    }

  } catch (error) {
    console.error('Error al obtener categorías:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})
