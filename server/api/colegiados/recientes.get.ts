import { defineEventHandler, getQuery } from 'h3'
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const { limit } = getQuery(event)
    const lim = Number(limit || 6)

    const sql = `
      SELECT 
        ca.id,
        ca.email,
        ca.active,
        cd.nombres,
        cd.apellidos,
        cd.pic_user,
        ca.created_at
      FROM colegiado_auth ca
      INNER JOIN colegiado_data cd ON ca.id = cd.colegiado_id
      ORDER BY ca.created_at DESC
      LIMIT ${lim}
    `

    const rows = await executeQuery(sql)

    return {
      success: true,
      data: rows
    }
  } catch (error: any) {
    console.error('Error al obtener colegiados recientes:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})