import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    if (!id) {
      return { success: false, message: 'ID es requerido' }
    }

    const columnas = await executeQuery<{ Field: string }>('SHOW COLUMNS FROM tipo_documento_egreso')
    const tieneNuevoEsquema = columnas.some(c => c.Field === 'codigo_egreso') && columnas.some(c => c.Field === 'nombre_tipo')

    const existing = await executeQuery('SELECT * FROM tipo_documento_egreso WHERE id = ? LIMIT 1', [id])
    if (existing.length === 0) {
      return { success: false, message: 'Tipo de documento de egreso no encontrado' }
    }

    const updates: string[] = []
    const params: any[] = []

    if (tieneNuevoEsquema) {
      if (body.codigo_egreso && body.codigo_egreso !== existing[0].codigo_egreso) {
        const dupCodigo = await executeQuery('SELECT id FROM tipo_documento_egreso WHERE codigo_egreso = ? AND id != ? LIMIT 1', [body.codigo_egreso, id])
        if (dupCodigo.length > 0) {
          return { success: false, message: 'Ya existe otro tipo con este código' }
        }
        updates.push('codigo_egreso = ?')
        params.push(body.codigo_egreso)
      }

      if (body.nombre_tipo && body.nombre_tipo !== existing[0].nombre_tipo) {
        const dupNombre = await executeQuery('SELECT id FROM tipo_documento_egreso WHERE nombre_tipo = ? AND id != ? LIMIT 1', [body.nombre_tipo, id])
        if (dupNombre.length > 0) {
          return { success: false, message: 'Ya existe otro tipo con este nombre' }
        }
        updates.push('nombre_tipo = ?')
        params.push(body.nombre_tipo)
      }

      if (body.estado !== undefined && body.estado !== existing[0].estado) {
        updates.push('estado = ?')
        params.push(body.estado)
      }
    } else {
      // Esquema legado: solo descripcion editable; id no debe cambiar
      if (body.nombre_tipo && body.nombre_tipo !== existing[0].descripcion) {
        // Verificar duplicado por descripcion
        const dupDesc = await executeQuery('SELECT id FROM tipo_documento_egreso WHERE descripcion = ? AND id != ? LIMIT 1', [body.nombre_tipo, id])
        if (dupDesc.length > 0) {
          return { success: false, message: 'Ya existe otro tipo con este nombre' }
        }
        updates.push('descripcion = ?')
        params.push(body.nombre_tipo)
      }
      // No hay columna estado ni codigo_egreso
    }

    if (updates.length === 0) {
      return { success: true, message: 'Sin cambios' }
    }

    if (tieneNuevoEsquema) {
      updates.push('updated_at = NOW()')
    }
    const sql = `UPDATE tipo_documento_egreso SET ${updates.join(', ')} WHERE id = ?`
    params.push(id)
    await executeQuery(sql, params)

    return { success: true, message: 'Tipo de documento de egreso actualizado' }
  } catch (error) {
    console.error('Error al actualizar tipo de documento de egreso:', error)
    return { success: false, message: 'Error interno del servidor' }
  }
})