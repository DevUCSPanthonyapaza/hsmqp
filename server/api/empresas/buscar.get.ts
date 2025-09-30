import { defineEventHandler, getQuery } from 'h3'
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const { ruc } = getQuery(event)

    if (!ruc) {
      return {
        success: false,
        message: 'El RUC es requerido'
      }
    }

    // Buscar empresas por RUC
    const sql = `
      SELECT 
        id,
        ruc,
        nombre,
        tipo_contribuyente,
        ncomercial,
        condicion,
        estado_contribuyente,
        fechai,
        departamento,
        provincia,
        distrito,
        domicilio_fiscal as direccion,
        joined
      FROM empresa 
      WHERE ruc LIKE ?
      ORDER BY nombre
      LIMIT 5
    `

    const empresas = await executeQuery(sql, [`%${ruc}%`])

    return {
      success: true,
      data: empresas
    }
  } catch (error: any) {
    console.error('Error al buscar empresas:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})