import { defineEventHandler, getQuery } from 'h3'
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const { codigo } = getQuery(event)

    if (!codigo) {
      return {
        success: false,
        message: 'El código es requerido',
        data: []
      }
    }

    // Búsqueda dinámica por fragmentos de código o DNI
    // Solo usa tablas hermandad: colegiado_data, colegiado_asignaciones, colegiado_categorias
    const sql = `
      SELECT DISTINCT
        cd.colegiado_id as id,
        cd.codigo as codigo,
        CONCAT(cd.nombres, ' ', cd.apellidos) as nombre,
        cd.dni,
        cd.email,
        cd.telefono,
        cd.celular,
        cd.estado,
        GROUP_CONCAT(DISTINCT cc.nombre) as categorias
      FROM colegiado_data cd
      LEFT JOIN colegiado_asignaciones ca ON cd.colegiado_id = ca.colegiado_id
      LEFT JOIN colegiado_categorias cc ON ca.categoria_id = cc.id
      WHERE (
        cd.codigo LIKE ? 
        OR cd.dni LIKE ?
        OR CONCAT(cd.nombres, ' ', cd.apellidos) LIKE ?
      )
      AND cd.estado IN ('activo', 'suspendido')
      GROUP BY cd.colegiado_id
      ORDER BY cd.codigo
      LIMIT 20
    `

    const colegiados = await executeQuery(sql, [`%${codigo}%`, `%${codigo}%`, `%${codigo}%`])

    return {
      success: true,
      data: colegiados,
      total: colegiados.length
    }
  } catch (error: any) {
    console.error('Error al buscar colegiados:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      data: []
    }
  }
})