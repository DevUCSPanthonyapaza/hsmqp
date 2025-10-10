import { executeQuery } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const { codigo_egreso, nombre_tipo, estado } = body || {}

    if (!codigo_egreso || !nombre_tipo) {
      return { success: false, message: 'Código y nombre del tipo son requeridos' }
    }
    // Detectar columnas de la tabla
    const columnas = await executeQuery<{ Field: string }>('SHOW COLUMNS FROM tipo_documento_egreso')
    const tieneNuevoEsquema = columnas.some(c => c.Field === 'codigo_egreso') && columnas.some(c => c.Field === 'nombre_tipo')

    if (tieneNuevoEsquema) {
      // Verificar duplicados por código
      const dupCodigo = await executeQuery('SELECT id FROM tipo_documento_egreso WHERE codigo_egreso = ? LIMIT 1', [codigo_egreso])
      if (dupCodigo.length > 0) {
        return { success: false, message: 'Ya existe un tipo de documento de egreso con este código' }
      }

      // Verificar duplicados por nombre
      const dupNombre = await executeQuery('SELECT id FROM tipo_documento_egreso WHERE nombre_tipo = ? LIMIT 1', [nombre_tipo])
      if (dupNombre.length > 0) {
        return { success: false, message: 'Ya existe un tipo de documento de egreso con este nombre' }
      }

      const id = uuidv4()
      await executeQuery(
        'INSERT INTO tipo_documento_egreso (id, codigo_egreso, nombre_tipo, estado, created_at, updated_at) VALUES (?, ?, ?, ?, NOW(), NOW())',
        [id, codigo_egreso, nombre_tipo, estado !== undefined ? estado : 1]
      )
      return { success: true, message: 'Tipo de documento de egreso creado', data: { id } }
    } else {
      // Esquema legado: solo id y descripcion
      // En este caso, usamos codigo_egreso para id (2 chars) y nombre_tipo para descripcion
      if (codigo_egreso.length > 2) {
        return { success: false, message: 'En esquema legado, el código debe ser de 2 caracteres' }
      }

      const dupId = await executeQuery('SELECT id FROM tipo_documento_egreso WHERE id = ? LIMIT 1', [codigo_egreso])
      if (dupId.length > 0) {
        return { success: false, message: 'Ya existe un tipo de documento de egreso con este código' }
      }

      await executeQuery(
        'INSERT INTO tipo_documento_egreso (id, descripcion) VALUES (?, ?)',
        [codigo_egreso, nombre_tipo]
      )
      return { success: true, message: 'Tipo de documento de egreso creado', data: { id: codigo_egreso } }
    }
  } catch (error) {
    console.error('Error al crear tipo de documento de egreso:', error)
    return { success: false, message: 'Error interno del servidor' }
  }
})