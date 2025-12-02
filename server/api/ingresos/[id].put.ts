//server/api/ingresos/[id].put.ts
import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)
    console.log('Cuerpo recibido para actualización:', body)
    if (!id) {
      return { success: false, message: 'ID no proporcionado' }
    }

    const setParts: string[] = []
    const params: any[] = []

    // Campos actualizables
    if (body.tipo_documento_id !== undefined) {
      setParts.push('tipo_documento_id = ?')
      params.push(body.tipo_documento_id)
    }
    if (body.serie !== undefined) {
      setParts.push('serie = ?')
      params.push(body.serie)
    }
    if (body.numero !== undefined) {
      setParts.push('numero = ?')
      params.push(body.numero)
    }
    if (body.fecha_emision !== undefined) {
      setParts.push('fecha_emision = ?')
      params.push(body.fecha_emision)
    }
    if (body.metodo_pago_id !== undefined) {
      setParts.push('metodo_pago_id = ?')
      params.push(body.metodo_pago_id)
    }
    if (body.moneda !== undefined) {
      setParts.push('moneda = ?')
      params.push(body.moneda)
    }
    if (body.tipo_cambio !== undefined) {
      setParts.push('tipo_cambio_venta = ?')
      params.push(body.tipo_cambio)
    }
    if (body.observaciones !== undefined) {
      setParts.push('observaciones = ?')
      params.push(body.observaciones)
    }

    if (setParts.length === 0) {
      return { success: false, message: 'No hay campos para actualizar' }
    }

    setParts.push('updated_at = NOW()')
    params.push(id)

    await executeQuery(
      `UPDATE ingreso SET ${setParts.join(', ')} WHERE id = ?`,
      params
    )

    return {
      success: true,
      message: 'Ingreso actualizado correctamente'
    }
  } catch (err: any) {
    console.error('Error en PUT /api/ingresos/[id]:', err)
    return {
      success: false,
      message: err.message || 'Error al actualizar ingreso'
    }
  }
})