import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  const query = getQuery(event)
  const { field, value } = query

  if (!field || !value || typeof field !== 'string' || typeof value !== 'string') {
    return { is_duplicate: false, message: 'Parámetros inválidos.' }
  }

  const trimmedValue = value.trim()
  if (trimmedValue === '') {
    return { is_duplicate: false, message: 'El valor no puede estar vacío.' }
  }

  let tableName = ''
  let columnName = ''

  // Whitelist fields to prevent SQL injection
  if (field === 'dni') {
    tableName = 'colegiado_data'
    columnName = 'dni'
  } else if (field === 'email') {
    tableName = 'colegiado_auth'
    columnName = 'email'
  } else {
    return { is_duplicate: false, message: 'Campo de búsqueda no válido.' }
  }

  try {
    const sql = `SELECT 1 FROM ${tableName} WHERE ${columnName} = ? LIMIT 1`
    const results = await executeQuery(sql, [trimmedValue]) as any[]

    const isDuplicate = results && results.length > 0
    
    return { is_duplicate: isDuplicate }

  } catch (err) {
    console.error(`Error al verificar duplicidad para ${field}:`, err)
    // No devolver el error al cliente para no exponer detalles de la BD
    return { is_duplicate: false, message: 'Error en el servidor al verificar.' }
  }
})

