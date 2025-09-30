import { defineEventHandler, getQuery } from 'h3'
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const { dni } = getQuery(event)

    if (!dni) {
      return {
        success: false,
        message: 'El DNI es requerido'
      }
    }

    // Buscar clientes por DNI
    const sql = `
      SELECT 
        id,
        dni,
        CONCAT(nombres, ' ', apellidos) as nombre,
        email,
        telefono,
        direccion,
        tipo_documento,
        created_at
      FROM cliente 
      WHERE dni LIKE ? AND tipo_documento = 'DNI'
      ORDER BY nombres, apellidos
      LIMIT 10
    `

    const clientes = await executeQuery(sql, [`%${dni}%`])

    return {
      success: true,
      data: clientes
    }
  } catch (error: any) {
    console.error('Error al buscar clientes:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  }
})