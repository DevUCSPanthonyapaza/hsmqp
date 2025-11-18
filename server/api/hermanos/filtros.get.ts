import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Obtener todas las categorías principales (es_categoria_base = 1)
    const categorias = await executeQuery(`
      SELECT 
        id,
        nombre,
        descripcion,
        es_categoria_base,
        es_especializacion
      FROM colegiado_categorias
      WHERE tipo_clasificacion = 'PRINCIPAL'
      ORDER BY nombre ASC
    `)

    // Obtener cuadrillas activas
    const cuadrillas = await executeQuery(`
      SELECT 
        id,
        nombre,
        numero_cuadrilla,
        categoria_id
      FROM colegiado_cuadrillas
      WHERE activa = 1
      ORDER BY numero_cuadrilla ASC, nombre ASC
    `)

// Obtener cuadrillas activas
    const estados = await executeQuery(`
      SELECT 
        id,
        codigo,
        nombre
      FROM estados
    `)
    const filtRapidoPrincipal = await executeQuery(`
      SELECT 
        id,
        nombre
      FROM colegiado_categorias WHERE es_categoria_base = 1
    `)

    return {
      success: true,
      data: {
        categorias,
        cuadrillas,
        estados,
        filtRapidoPrincipal
      }
    }
  } catch (err) {
    console.error('Error en /api/hermanos/filtros:', err)
    return { success: false, message: 'Error al obtener filtros', data: {} }
  }
})
