import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../utils/database'
import type { CrearPagoEgresoRequest, PagoEgresoResponse } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event) as CrearPagoEgresoRequest & { idegreso: string }

    // Validaciones básicas
    if (!body.idegreso || !body.fecha || !body.monto || !body.moneda || !body.metodo_pago) {
      return {
        success: false,
        message: 'ID del egreso, fecha, monto, moneda y método de pago son requeridos'
      } as PagoEgresoResponse
    }

    // Validar que el monto sea positivo
    if (body.monto <= 0) {
      return {
        success: false,
        message: 'El monto debe ser mayor a cero'
      } as PagoEgresoResponse
    }

    // Verificar que el egreso existe
    const egresoExistente = await executeQuery(
      'SELECT id, total, estado FROM egreso WHERE id = ? LIMIT 1',
      [body.idegreso]
    )

    if (egresoExistente.length === 0) {
      return {
        success: false,
        message: 'El egreso especificado no existe'
      } as PagoEgresoResponse
    }

    const egreso = egresoExistente[0]

    // Verificar que el egreso no esté anulado
    if (egreso.estado === 'ANULADO') {
      return {
        success: false,
        message: 'No se pueden agregar pagos a un egreso anulado'
      } as PagoEgresoResponse
    }

    // Calcular el total ya pagado
    const totalPagadoResult = await executeQuery(
      'SELECT COALESCE(SUM(monto), 0) as total_pagado FROM pago_egreso WHERE idegreso = ?',
      [body.idegreso]
    )
    const totalPagado = parseFloat(totalPagadoResult[0]?.total_pagado || '0')
    const saldoPendiente = parseFloat(egreso.total) - totalPagado

    // Verificar que el pago no exceda el saldo pendiente
    if (body.monto > saldoPendiente) {
      return {
        success: false,
        message: `El monto del pago (${body.monto}) excede el saldo pendiente (${saldoPendiente})`
      } as PagoEgresoResponse
    }

    // Generar ID único
    const id = uuidv4()

    // Iniciar transacción
    await executeQuery('START TRANSACTION')

    try {
      // Insertar el nuevo pago
      const insertQuery = `
        INSERT INTO pago_egreso (
          id, idegreso, fecha, monto, moneda, metodo_pago, 
          referencia, observaciones, created_at, updated_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
      `

      await executeQuery(insertQuery, [
        id,
        body.idegreso,
        body.fecha,
        body.monto,
        body.moneda,
        body.metodo_pago,
        body.referencia || null,
        body.observaciones || null
      ])

      // Calcular el nuevo total pagado
      const nuevoTotalPagado = totalPagado + body.monto
      const nuevoSaldoPendiente = parseFloat(egreso.total) - nuevoTotalPagado

      // Actualizar el estado del egreso
      let nuevoEstado = 'PENDIENTE'
      if (nuevoSaldoPendiente === 0) {
        nuevoEstado = 'PAGADO'
      } else if (nuevoTotalPagado > 0) {
        nuevoEstado = 'PARCIAL'
      }

      await executeQuery(
        'UPDATE egreso SET estado = ?, updated_at = NOW() WHERE id = ?',
        [nuevoEstado, body.idegreso]
      )

      // Confirmar transacción
      await executeQuery('COMMIT')

      // Obtener el pago creado
      const pagoCreado = await executeQuery(
        'SELECT * FROM pago_egreso WHERE id = ? LIMIT 1',
        [id]
      )

      const pago = pagoCreado[0]
      const pagoFormateado = {
        idpago: pago.id,
        idegreso: pago.idegreso,
        fecha: pago.fecha,
        monto: parseFloat(pago.monto),
        moneda: pago.moneda,
        metodo_pago: pago.metodo_pago,
        referencia: pago.referencia,
        observaciones: pago.observaciones,
        created_at: pago.created_at,
        updated_at: pago.updated_at
      }

      return {
        success: true,
        message: 'Pago de egreso creado exitosamente',
        data: pagoFormateado
      } as PagoEgresoResponse

    } catch (transactionError) {
      // Revertir transacción en caso de error
      await executeQuery('ROLLBACK')
      throw transactionError
    }

  } catch (error) {
    console.error('Error al crear pago de egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as PagoEgresoResponse
  }
})