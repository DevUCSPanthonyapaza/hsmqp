import { executeQuery } from '../../../utils/database';

export default defineEventHandler(async (event) => {
  try {
    const idegreso = getRouterParam(event, 'id');
    const body = await readBody(event);

    if (!idegreso) {
      return {
        success: false,
        message: 'ID de egreso no proporcionado'
      };
    }

    // Validaciones
    if (!body.fecha || !body.monto || !body.metodo_pago) {
      return {
        success: false,
        message: 'Fecha, monto y método de pago son requeridos'
      };
    }

    // Verificar que el egreso existe
    const egresoExistente = await executeQuery(
      'SELECT idegreso, total, moneda FROM egreso WHERE idegreso = ? LIMIT 1',
      [idegreso]
    ) as any;

    if (egresoExistente.length === 0) {
      return {
        success: false,
        message: 'El egreso no existe'
      };
    }

    const egreso = egresoExistente[0];

    // Verificar que el monto no exceda el total del egreso
    const pagosAnteriores = await executeQuery(
      'SELECT COALESCE(SUM(monto), 0) as total_pagado FROM pago_egreso WHERE idegreso = ?',
      [idegreso]
    ) as any;

    const totalPagado = parseFloat(pagosAnteriores[0]?.total_pagado || 0);
    const nuevoTotal = totalPagado + parseFloat(body.monto);

    if (nuevoTotal > parseFloat(egreso.total)) {
      return {
        success: false,
        message: `El monto total de pagos (${nuevoTotal.toFixed(2)}) excede el total del egreso (${egreso.total})`
      };
    }

    // Crear el pago
    const { v4: uuidv4 } = await import('uuid');
    const idpago = uuidv4();

    await executeQuery(`
      INSERT INTO pago_egreso (
        idpago, idegreso, fecha, monto, moneda, metodo_pago,
        referencia_bancaria, observaciones
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
    `, [
      idpago,
      idegreso,
      body.fecha,
      body.monto,
      body.moneda || egreso.moneda,
      body.metodo_pago,
      body.referencia || null,
      body.observaciones || null
    ]);

    // Obtener el pago creado
    const pagoCreado = await executeQuery(
      'SELECT * FROM pago_egreso WHERE idpago = ?',
      [idpago]
    ) as any;

    return {
      success: true,
      message: 'Pago registrado exitosamente',
      data: pagoCreado[0]
    };

  } catch (error: any) {
    console.error('Error al registrar pago:', error);
    return {
      success: false,
      message: 'Error interno del servidor al registrar el pago',
      error: error.message
    };
  }
});
