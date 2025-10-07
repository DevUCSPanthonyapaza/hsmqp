import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const colegiadoId = getRouterParam(event, 'colegiado_id')
    const query = getQuery(event)
    const incluirHistorial = query.historial === 'true'

    if (!colegiadoId) {
      return {
        success: false,
        message: 'ID de colegiado requerido'
      }
    }

    let sqlQuery = `
      SELECT 
        a.id,
        a.colegiado_id,
        a.categoria_id,
        c.nombre as categoria_nombre,
        c.descripcion as categoria_descripcion,
        c.es_categoria_base,
        c.es_especializacion,
        a.cuadrilla_id,
        cu.nombre as cuadrilla_nombre,
        cu.numero_cuadrilla,
        a.instrumento_id,
        i.nombre as instrumento_nombre,
        i.tipo_instrumento,
        a.rol_especifico,
        a.fecha_asignacion,
        a.fecha_fin,
        a.activa,
        a.observaciones,
        a.asignado_por,
        CONCAT(cd_asignador.nombres, ' ', cd_asignador.apellidos) as asignado_por_nombre
      FROM colegiado_asignaciones a
      JOIN colegiado_categorias c ON a.categoria_id = c.id
      LEFT JOIN colegiado_cuadrillas cu ON a.cuadrilla_id = cu.id
      LEFT JOIN colegiado_instrumentos i ON a.instrumento_id = i.id
      LEFT JOIN colegiado_data cd_asignador ON a.asignado_por = cd_asignador.colegiado_id
      WHERE a.colegiado_id = ?
    `

    const params = [colegiadoId]

    // Si no se incluye historial, solo mostrar asignaciones activas
    if (!incluirHistorial) {
      sqlQuery += ` AND a.activa = 1`
    }

    sqlQuery += ` ORDER BY a.fecha_asignacion DESC, c.nivel_jerarquia ASC`

    const asignaciones = await executeQuery(sqlQuery, params)

    // Separar asignaciones activas e históricas
    const activas = asignaciones.filter((a: any) => a.activa === 1)
    const historicas = asignaciones.filter((a: any) => a.activa === 0)

    return {
      success: true,
      data: {
        activas,
        historicas: incluirHistorial ? historicas : [],
        total_activas: activas.length,
        total_historicas: historicas.length
      }
    }

  } catch (error) {
    console.error('Error al obtener asignaciones:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})