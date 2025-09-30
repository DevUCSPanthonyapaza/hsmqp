import { defineEventHandler, getQuery } from 'h3'
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const { codigo } = getQuery(event)

    if (!codigo) {
      return {
        success: false,
        message: 'El código es requerido'
      }
    }

    // Buscar colegiados activos por código usando las tablas correctas
    const sql = `
      SELECT DISTINCT
        ca.id,
        cd.codigo,
        CONCAT(cd.nombres, ' ', cd.apellidos) as nombre,
        cd.dni,
        ca.email,
        cd.celular,
        CONCAT_WS(', ', cr.direccion, cr.distrito, cr.provincia, cr.region) as direccion
      FROM colegiado_auth ca
      INNER JOIN colegiado_data cd ON ca.id = cd.colegiado_id
      LEFT JOIN colegiado_residencia cr ON cd.colegiado_id = cr.colegiado_id
      WHERE cd.codigo LIKE ? AND ca.active = 1
      ORDER BY cd.codigo
      LIMIT 10
    `

    const colegiados = await executeQuery(sql, [`%${codigo}%`])

    return {
      success: true,
      data: colegiados
    }
  } catch (error: any) {
    console.error('Error al buscar colegiados:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})