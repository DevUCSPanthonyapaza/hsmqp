import { executeQuery } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const { valor, tipo, nombre } = body
    if (!valor || !tipo) {
      return { success: false, message: 'valor y tipo son requeridos' }
    }
    const id = uuidv4()

    // Detectar si la columna 'nombre' existe en la tabla correlativos
    const nombreCol = await executeQuery("SHOW COLUMNS FROM correlativos LIKE 'nombre'")
    if (Array.isArray(nombreCol) && nombreCol.length > 0) {
      // Insert con columna nombre
      const nombreVal = nombre || valor || ''
      await executeQuery('INSERT INTO correlativos (id, valor, tipo, nombre, activo, created_at) VALUES (?, ?, ?, ?, 1, NOW())', [id, valor, tipo, nombreVal])
    } else {
      // Insert sin columna nombre
      await executeQuery('INSERT INTO correlativos (id, valor, tipo, activo, created_at) VALUES (?, ?, ?, 1, NOW())', [id, valor, tipo])
    }

    return { success: true, data: { id, valor, tipo } }
  } catch (err: any) {
    console.error('Error al crear correlativo:', err)
    return { success: false, message: err?.message || 'Error interno' }
  }
})
