import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const activo = query.activo !== undefined ? parseInt(query.activo as string) : 1

    const cuadrillas: any = await executeQuery(
      `SELECT 
        cc.id,
        cc.numero_cuadrilla,
        cc.nombre,
        cc.descripcion,
        cc.categoria_id,
        cat.nombre as categoria_nombre,
        (SELECT COUNT(*) 
         FROM colegiado_asignaciones ca 
         WHERE ca.cuadrilla_id = cc.id 
         AND ca.activa = 1
         AND ca.fecha_fin IS NULL) as total_hermanos
       FROM colegiado_cuadrillas cc
       LEFT JOIN colegiado_categorias cat ON cc.categoria_id = cat.id
       WHERE cc.activa = ?
       ORDER BY cc.numero_cuadrilla`,
      [activo]
    )

    return {
      success: true,
      data: cuadrillas || []
    }
  } catch (err) {
    console.error('Error en GET /api/cuadrillas:', err)
    return {
      success: false,
      message: 'Error al cargar cuadrillas',
      data: []
    }
  }
})