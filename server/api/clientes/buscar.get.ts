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
        tipo_documento as dni,
        nombre_razon_social as nombre,
        correo as email,
        telefono,
        direccion,
        tipo_documento,
        numero_documento,
        created_at
      FROM cliente 
      WHERE numero_documento LIKE ? AND tipo_documento = 'DNI'
      ORDER BY nombre_razon_social
      LIMIT 5
    `

    const clientes = await executeQuery(sql, [`%${dni}%`])
    //const clientes = await executeQuery(sql, [`=${dni}`])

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