import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../utils/database'
import type { CrearEgresoRequest, EgresoResponse } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const body = await readBody(event) as CrearEgresoRequest

    // Validaciones básicas
    if (!body.idproveedor || !body.tipo_documento || !body.serie || !body.numero || !body.fecha) {
      return {
        success: false,
        message: 'Proveedor, tipo de documento, serie, número y fecha son requeridos'
      } as EgresoResponse
    }

    if (!body.detalles || body.detalles.length === 0) {
      return {
        success: false,
        message: 'Debe incluir al menos un detalle en el egreso'
      } as EgresoResponse
    }

    // Verificar que el proveedor existe
    const proveedorExistente = await executeQuery(
      'SELECT id FROM proveedor WHERE id = ? LIMIT 1',
      [body.idproveedor]
    )

    if (proveedorExistente.length === 0) {
      return {
        success: false,
        message: 'El proveedor especificado no existe'
      } as EgresoResponse
    }

    // Verificar que no existe un egreso con la misma serie y número del mismo proveedor
    const egresoExistente = await executeQuery(
      'SELECT idegreso FROM egreso WHERE idproveedor = ? AND serie = ? AND numero = ? LIMIT 1',
      [body.idproveedor, body.serie, body.numero]
    )

    if (egresoExistente.length > 0) {
      return {
        success: false,
        message: 'Ya existe un egreso con la misma serie y número para este proveedor'
      } as EgresoResponse
    }

    // Verificar concepto de egreso si se especifica
    // Nota: concepto_egreso_id no existe en la BD real, se omite esta validación

    // Calcular totales
    let subtotalTotal = 0
    let igvTotal = 0
    
    body.detalles.forEach(detalle => {
      const subtotalDetalle = detalle.cantidad * detalle.precio
      const igvDetalle = subtotalDetalle * 0.18 // IGV 18%
      subtotalTotal += subtotalDetalle
      igvTotal += igvDetalle
    })

    const totalGeneral = subtotalTotal + igvTotal

    // Generar ID único para el egreso
    const idegreso = uuidv4()

    // Iniciar transacción
    await executeQuery('START TRANSACTION')

    try {
      // Insertar el egreso principal
      const insertEgresoQuery = `
        INSERT INTO egreso (
          idegreso, idproveedor, tipo_documento, serie, numero, fecha,
          orden_compra, observaciones, subtotal, igv, total, moneda
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `

      await executeQuery(insertEgresoQuery, [
        idegreso,
        body.idproveedor,
        body.tipo_documento,
        body.serie,
        body.numero,
        body.fecha,
        body.orden_compra || null,
        body.observaciones || null,
        subtotalTotal,
        igvTotal,
        totalGeneral,
        body.moneda || 'PEN'
      ])

      // Insertar los detalles
      for (const detalle of body.detalles) {
        const iddetalle = uuidv4()
        const subtotalDetalle = detalle.cantidad * detalle.precio
        const igvDetalle = subtotalDetalle * 0.18
        const totalDetalle = subtotalDetalle + igvDetalle

        const insertDetalleQuery = `
          INSERT INTO detalle_egreso (
            iddetalle, idegreso, descripcion, cantidad, precio,
            igv, subtotal, total
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
        `

        await executeQuery(insertDetalleQuery, [
          iddetalle,
          idegreso,
          detalle.descripcion,
          detalle.cantidad,
          detalle.precio,
          igvDetalle,
          subtotalDetalle,
          totalDetalle
        ])
      }

      // Insertar pagos si se proporcionan
      if (body.pagos && body.pagos.length > 0) {
        for (const pago of body.pagos) {
          const idpago = uuidv4()

          const insertPagoQuery = `
            INSERT INTO pago_egreso (
              idpago, idegreso, fecha, monto, moneda, metodo_pago
            ) VALUES (?, ?, ?, ?, ?, ?)
          `

          await executeQuery(insertPagoQuery, [
            idpago,
            idegreso,
            pago.fecha,
            pago.monto,
            pago.moneda || body.moneda || 'PEN',
            pago.metodo_pago
          ])
        }

        // Actualizar estado del egreso si hay pagos
        // Nota: El campo estado no existe en la BD real, se omite esta actualización
      }

      // Confirmar transacción
      await executeQuery('COMMIT')

      // Obtener el egreso completo creado
      const egresoCreado = await executeQuery(`
        SELECT 
          e.*,
          p.razon_social as proveedor_nombre,
          p.numero_documento as proveedor_documento
        FROM egreso e
        LEFT JOIN proveedor p ON e.idproveedor = p.id
        WHERE e.idegreso = ?
      `, [idegreso])

      const egreso = egresoCreado[0]
      const egresoCompleto: any = {
        idegreso: egreso.idegreso,
        idproveedor: egreso.idproveedor,
        tipo_documento: egreso.tipo_documento,
        serie: egreso.serie,
        numero: egreso.numero,
        fecha: egreso.fecha,
        orden_compra: egreso.orden_compra,
        observaciones: egreso.observaciones,
        subtotal: parseFloat(egreso.subtotal),
        igv: parseFloat(egreso.igv),
        total: parseFloat(egreso.total),
        moneda: egreso.moneda,
        proveedor: {
          id: egreso.idproveedor,
          razon_social: egreso.proveedor_nombre,
          numero_documento: egreso.proveedor_documento,
          tipo_documento: '',
          nombre_comercial: '',
          direccion: '',
          telefono: '',
          correo: ''
        },
        detalles: [],
        pagos: [],
        total_pagado: 0,
        saldo_pendiente: parseFloat(egreso.total)
      }

      return {
        success: true,
        message: 'Egreso creado exitosamente',
        data: egresoCompleto
      } as EgresoResponse

    } catch (error) {
      // Revertir transacción en caso de error
      await executeQuery('ROLLBACK')
      throw error
    }

  } catch (error) {
    console.error('Error al crear egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as EgresoResponse
  }
})