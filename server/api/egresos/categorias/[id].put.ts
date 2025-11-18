import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    if (!id) {
      return {
        success: false,
        message: 'ID de categoría requerido'
      }
    }

    // Verificar que la categoría existe
    const categoriaExistente = await executeQuery(
      'SELECT id FROM egreso_categorias WHERE id = ?',
      [id]
    )

    if (categoriaExistente.length === 0) {
      return {
        success: false,
        message: 'Categoría de egreso no encontrada'
      }
    }

    // Si se intenta cambiar el código, verificar que no exista
    if (body.codigo) {
      const codigoExistente = await executeQuery(
        'SELECT id FROM egreso_categorias WHERE codigo = ? AND id != ? LIMIT 1',
        [body.codigo, id]
      )

      if (codigoExistente.length > 0) {
        return {
          success: false,
          message: 'Ya existe otra categoría con este código'
        }
      }
    }

    // Construir UPDATE dinámico
    const updates: string[] = []
    const params: any[] = []

    if (body.codigo !== undefined) {
      updates.push('codigo = ?')
      params.push(body.codigo)
    }
    if (body.nombre !== undefined) {
      updates.push('nombre = ?')
      params.push(body.nombre)
    }
    if (body.tipo_gasto !== undefined) {
      updates.push('tipo_gasto = ?')
      params.push(body.tipo_gasto)
    }
    if (body.descripcion !== undefined) {
      updates.push('descripcion = ?')
      params.push(body.descripcion)
    }
    if (body.color !== undefined) {
      updates.push('color = ?')
      params.push(body.color)
    }
    if (body.requiere_aprobacion !== undefined) {
      updates.push('requiere_aprobacion = ?')
      params.push(body.requiere_aprobacion ? 1 : 0)
    }
    if (body.monto_maximo_sin_aprobacion !== undefined) {
      updates.push('monto_maximo_sin_aprobacion = ?')
      params.push(body.monto_maximo_sin_aprobacion)
    }
    if (body.activo !== undefined) {
      updates.push('activo = ?')
      params.push(body.activo ? 1 : 0)
    }

    updates.push('updated_at = CURRENT_TIMESTAMP')

    if (updates.length === 1) { // Solo updated_at
      return {
        success: false,
        message: 'No hay campos para actualizar'
      }
    }

    params.push(id)

    await executeQuery(`
      UPDATE egreso_categorias 
      SET ${updates.join(', ')}
      WHERE id = ?
    `, params)

    // Obtener la categoría actualizada
    const categoriaActualizada = await executeQuery(
      'SELECT * FROM egreso_categorias WHERE id = ?',
      [id]
    )

    return {
      success: true,
      message: 'Categoría de egreso actualizada exitosamente',
      data: categoriaActualizada[0]
    }

  } catch (error: any) {
    console.error('Error al actualizar categoría de egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})
