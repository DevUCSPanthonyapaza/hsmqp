// api/tipos-documento-ingreso/[id].put.ts
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    if (!id) {
      return { success: false, message: 'ID no proporcionado' }
    }

    // Verificar si el tipo de documento existe
    const existing = await executeQuery(
      'SELECT id FROM tipo_documento_ingreso WHERE id = ?',
      [id]
    )

    if (existing.length === 0) {
      return { success: false, message: 'Tipo de documento no encontrado' }
    }

    // Si se está actualizando el código, verificar que no exista otro con el mismo código
    if (body.codigo) {
      const duplicate = await executeQuery(
        'SELECT id FROM tipo_documento_ingreso WHERE codigo = ? AND id != ?',
        [body.codigo, id]
      )
      
      if (duplicate.length > 0) {
        return {
          success: false,
          message: `El código '${body.codigo}' ya existe en otro tipo de documento`
        }
      }
    }

    const setParts: string[] = []
    const params: any[] = []

    if (body.codigo !== undefined) {
      setParts.push('codigo = ?')
      params.push(body.codigo.toUpperCase())
    }
    if (body.nombre !== undefined) {
      setParts.push('nombre = ?')
      params.push(body.nombre)
    }
    if (body.descripcion !== undefined) {
      setParts.push('descripcion = ?')
      params.push(body.descripcion)
    }
    if (body.activo !== undefined) {
      setParts.push('activo = ?')
      params.push(body.activo)
    }

    if (setParts.length === 0) {
      return { success: false, message: 'No hay campos para actualizar' }
    }

    setParts.push('updated_at = NOW()')
    params.push(id)

    await executeQuery(
      `UPDATE tipo_documento_ingreso 
       SET ${setParts.join(', ')}
       WHERE id = ?`,
      params
    )
    console.log('Tipo de documento actualizado:', id, body.activo)
    return {
      success: true,
      message: 'Tipo de documento actualizado correctamente'
    }
  } catch (err: any) {
    console.error('Error en PUT /api/tipos-documento-ingreso/[id]:', err)
    return {
      success: false,
      message: err.message || 'Error al actualizar tipo de documento'
    }
  }
})