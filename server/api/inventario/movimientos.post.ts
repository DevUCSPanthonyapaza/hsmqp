import { z } from 'zod'
import { executeQuery } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

const createMovimientoSchema = z.object({
  inventario_id: z.string().uuid('ID de inventario inválido'),
  tipo_movimiento_id: z.string().uuid().optional(),
  cantidad: z.number().positive('La cantidad debe ser mayor a 0'),
  precio_unitario: z.number().min(0, 'El precio unitario debe ser mayor o igual a 0').optional(),
  motivo: z.string().optional(),
  documento_referencia: z.string().optional()
})

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    const validatedData = createMovimientoSchema.parse(body)

    // Verificar que el inventario existe y obtener datos actuales
    const inventarioResult = await executeQuery(
      'SELECT * FROM inventario WHERE id = ? AND estado = true',
      [validatedData.inventario_id]
    )

    if (inventarioResult.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Inventario no encontrado o inactivo'
      })
    }

    const inventario = inventarioResult[0] as any

    // Verificar que el tipo de movimiento existe si se proporciona
    let tipoMovimiento: any = null
    if (validatedData.tipo_movimiento_id) {
      const tipoResult = await executeQuery(
        'SELECT * FROM inventario_tipos_movimiento WHERE id = ? AND estado = true',
        [validatedData.tipo_movimiento_id]
      )

      if (tipoResult.length === 0) {
        throw createError({
          statusCode: 400,
          statusMessage: 'Tipo de movimiento no encontrado o inactivo'
        })
      }

      tipoMovimiento = tipoResult[0]
    }

    // Calcular nuevo stock basado en el tipo de movimiento
    let nuevoStock = inventario.stock_actual
    let afectaStock = 'NEUTRO'

    if (tipoMovimiento) {
      afectaStock = tipoMovimiento.afecta_stock
      
      switch (afectaStock) {
        case 'ENTRADA':
          nuevoStock += validatedData.cantidad
          break
        case 'SALIDA':
          nuevoStock -= validatedData.cantidad
          if (nuevoStock < 0) {
            throw createError({
              statusCode: 400,
              statusMessage: 'No hay suficiente stock disponible para esta salida'
            })
          }
          break
        case 'NEUTRO':
          // No afecta el stock
          break
      }
    }

    // Calcular precio unitario y total
    const precioUnitario = validatedData.precio_unitario ?? inventario.precio_unitario
    const total = validatedData.cantidad * precioUnitario

    // Crear el movimiento
    const movimientoId = uuidv4()
    const now = new Date().toISOString()

    await executeQuery(`
      INSERT INTO inventario_movimientos (
        id, inventario_id, tipo_movimiento_id, cantidad, precio_unitario, total,
        stock_anterior, stock_nuevo, motivo, documento_referencia, usuario_id,
        fecha_movimiento, created_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `, [
      movimientoId,
      validatedData.inventario_id,
      validatedData.tipo_movimiento_id || null,
      validatedData.cantidad,
      precioUnitario,
      total,
      inventario.stock_actual,
      nuevoStock,
      validatedData.motivo || null,
      validatedData.documento_referencia || null,
      null, // TODO: Obtener usuario_id del token de autenticación
      now,
      now
    ])

    // Actualizar el stock del inventario si es necesario
    if (afectaStock !== 'NEUTRO') {
      await executeQuery(
        'UPDATE inventario SET stock_actual = ?, updated_at = ? WHERE id = ?',
        [nuevoStock, now, validatedData.inventario_id]
      )
    }

    // Obtener el movimiento creado con sus relaciones
    const movimientoCreado = await executeQuery(`
      SELECT 
        im.*,
        tm.codigo as tipo_codigo,
        tm.nombre as tipo_nombre,
        tm.afecta_stock
      FROM inventario_movimientos im
      LEFT JOIN inventario_tipos_movimiento tm ON im.tipo_movimiento_id = tm.id
      WHERE im.id = ?
    `, [movimientoId])

    const movimiento = movimientoCreado[0] as any

    return {
      success: true,
      data: {
        id: movimiento.id,
        inventario_id: movimiento.inventario_id,
        tipo_movimiento_id: movimiento.tipo_movimiento_id,
        cantidad: movimiento.cantidad,
        precio_unitario: parseFloat(movimiento.precio_unitario),
        total: parseFloat(movimiento.total),
        stock_anterior: movimiento.stock_anterior,
        stock_nuevo: movimiento.stock_nuevo,
        motivo: movimiento.motivo,
        documento_referencia: movimiento.documento_referencia,
        usuario_id: movimiento.usuario_id,
        fecha_movimiento: movimiento.fecha_movimiento,
        created_at: movimiento.created_at,
        tipo_movimiento: movimiento.tipo_codigo ? {
          id: movimiento.tipo_movimiento_id,
          codigo: movimiento.tipo_codigo,
          nombre: movimiento.tipo_nombre,
          afecta_stock: movimiento.afecta_stock
        } : null
      },
      message: 'Movimiento de inventario creado exitosamente'
    }
  } catch (error: any) {
    console.error('Error al crear movimiento:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      data: { message: error.message }
    })
  }
})