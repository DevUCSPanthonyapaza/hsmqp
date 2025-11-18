import { z } from 'zod'
import { executeQuery } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

const createMovimientoSchema = z.object({
  inventario_id: z.string().uuid('ID de inventario inválido'),
  tipo_movimiento: z.enum(['ENTRADA', 'SALIDA', 'TRASLADO']),
  cantidad: z.number().positive('La cantidad debe ser mayor a 0'),
  motivo: z.string().optional(),
  origen: z.string().optional(),
  destino: z.string().optional(),
  ubicacion_origen: z.string().optional(),
  ubicacion_destino: z.string().optional(),
  responsable: z.string().optional(),
  observaciones: z.string().optional()
})

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event)
    console.log('Datos recibidos para crear movimiento:', body)
    
    const validatedData = createMovimientoSchema.parse(body)
    console.log('Datos validados para crear movimiento:', validatedData)

    // 1. Obtener el ID del tipo de movimiento basado en el tipo y afecta_stock
    let afectaStockValue = 'NEUTRO'
    
    if (validatedData.tipo_movimiento === 'ENTRADA') {
      afectaStockValue = 'ENTRADA'
      validatedData.motivo = 'Ingreso de stock'
    } else if (validatedData.tipo_movimiento === 'SALIDA') {
      afectaStockValue = 'SALIDA'
      validatedData.motivo = 'Salida de stock'
    } else if (validatedData.tipo_movimiento === 'TRASLADO') {
      afectaStockValue = 'TRASLADO'
      validatedData.motivo = 'Traslado de stock'
    }

    console.log('Buscando tipo de movimiento con afecta_stock:', afectaStockValue)
    
    const tipoMovimientoQuery = `
      SELECT id, codigo, nombre, afecta_stock 
      FROM inventario_tipos_movimiento 
      WHERE afecta_stock = ? 
      AND estado = 'ACTIVO'
      LIMIT 1
    `
    
    const tipoMovimientoResult = await executeQuery(tipoMovimientoQuery, [afectaStockValue])
    console.log('Resultado de búsqueda de tipo movimiento:', tipoMovimientoResult)

    if (tipoMovimientoResult.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: `Tipo de movimiento no encontrado para: ${validatedData.tipo_movimiento}`
      })
    }

    const tipoMovimiento = tipoMovimientoResult[0] as any
    console.log('Tipo de movimiento encontrado:', tipoMovimiento)

    // 2. Verificar que el inventario existe
    const inventarioResult = await executeQuery(
      'SELECT * FROM inventario WHERE id = ? AND estado = "ACTIVO"',
      [validatedData.inventario_id]
    )
    
    console.log('Resultado de la consulta de inventario:', inventarioResult)
    
    if (inventarioResult.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Inventario no encontrado o inactivo'
      })
    }

    const inventario = inventarioResult[0] as any
    const stockAnterior = parseFloat(inventario.stock_actual)
    let stockNuevo = stockAnterior

    // 3. Calcular nuevo stock según el tipo de movimiento
    if (validatedData.tipo_movimiento === 'ENTRADA') {
      stockNuevo = stockAnterior + validatedData.cantidad
    } else if (validatedData.tipo_movimiento === 'SALIDA') {
      if (stockAnterior < validatedData.cantidad) {
        throw createError({
          statusCode: 400,
          statusMessage: 'Stock insuficiente para esta salida'
        })
      }
      stockNuevo = stockAnterior - validatedData.cantidad
    }
    // Para traslados, el stock no cambia

    // 4. Crear el movimiento con el tipo_movimiento_id correcto
    const movimientoId = uuidv4()
    const now = new Date().toISOString()
    
    console.log('Creando movimiento con datos:', {
      movimientoId,
      inventario_id: validatedData.inventario_id,
      tipo_movimiento_id: tipoMovimiento.id,
      tipo_movimiento_nombre: tipoMovimiento.nombre,
      cantidad: validatedData.cantidad,
      stockAnterior,
      stockNuevo,
      motivo: validatedData.motivo,
      responsable: validatedData.responsable
    })

    await executeQuery(`
      INSERT INTO inventario_movimientos (
        id, inventario_id, tipo_movimiento_id, cantidad, stock_anterior, stock_nuevo,
        motivo, usuario_id, fecha_movimiento, estado, created_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW(), 'completado', NOW())
    `, [
      movimientoId,
      validatedData.inventario_id,
      tipoMovimiento.id, // Usar el ID del tipo de movimiento
      validatedData.cantidad,
      stockAnterior,
      stockNuevo,
      validatedData.motivo || null,
      validatedData.responsable || null
    ])
    
    // 5. Actualizar el stock del inventario si es entrada o salida
    if (['ENTRADA', 'SALIDA'].includes(validatedData.tipo_movimiento)) {
      await executeQuery(
        'UPDATE inventario SET stock_actual = ?, updated_at = NOW() WHERE id = ?',
        [stockNuevo, validatedData.inventario_id]
      )
      console.log('Stock actualizado para inventario:', validatedData.inventario_id, 'nuevo stock:', stockNuevo)
    }

    // 6. Actualizar ubicación si es traslado
    if (validatedData.tipo_movimiento === 'TRASLADO' && validatedData.ubicacion_destino) {
      console.log('Actualizando ubicación para traslado con ID:', validatedData.inventario_id)
      await executeQuery(
        'UPDATE inventario SET ubicacion_id = ?, updated_at = NOW() WHERE id = ?',
        [validatedData.ubicacion_destino, validatedData.inventario_id]
      )
    }

    console.log('Movimiento creado exitosamente con ID:', movimientoId)
    
    return {
      success: true,
      message: 'Movimiento registrado exitosamente',
      data: {
        id: movimientoId,
        inventario_id: validatedData.inventario_id,
        tipo_movimiento_id: tipoMovimiento.id,
        tipo_movimiento: tipoMovimiento.nombre,
        tipo_movimiento_codigo: tipoMovimiento.codigo,
        afecta_stock: tipoMovimiento.afecta_stock,
        cantidad: validatedData.cantidad,
        stock_anterior: stockAnterior,
        stock_nuevo: stockNuevo,
        fecha_movimiento: now
      }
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