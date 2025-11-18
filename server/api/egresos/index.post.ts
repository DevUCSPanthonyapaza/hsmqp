// api/egresos/create.post.ts
import { v4 as uuidv4 } from 'uuid'
import { executeQuery, executeTransaction } from '../../utils/database'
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
      'SELECT id, razon_social, numero_documento, tipo_documento FROM proveedor WHERE id = ? LIMIT 1',
      [body.idproveedor]
    )

    if (proveedorExistente.length === 0) {
      return {
        success: false,
        message: 'El proveedor especificado no existe'
      } as EgresoResponse
    }

    // Verificar que no existe un egreso con la misma serie y número
    const egresoExistente = await executeQuery(
      'SELECT idegreso FROM egreso WHERE tipo_documento = ? AND serie = ? AND numero = ? LIMIT 1',
      [body.tipo_documento, body.serie, body.numero]
    )

    if (egresoExistente.length > 0) {
      return {
        success: false,
        message: 'Ya existe un egreso con el mismo tipo de documento, serie y número'
      } as EgresoResponse
    }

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
    const proveedor = proveedorExistente[0]

    try {
      // Preparar queries para la transacción
      const transactionQueries = []

      // Query para insertar el egreso principal
      const insertEgresoQuery = `
        INSERT INTO egreso (
          idegreso, idproveedor, tipo_documento, serie, numero, fecha,
          orden_compra, observaciones, subtotal, igv, total, moneda, categoria, tipo_gasto
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `

      transactionQueries.push({
        query: insertEgresoQuery,
        params: [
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
          body.moneda || 'PEN',
          body.categoria_id || null,
          body.tipo_gasto || null
        ]
      })

      // Queries para insertar los detalles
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

        transactionQueries.push({
          query: insertDetalleQuery,
          params: [
            iddetalle,
            idegreso,
            detalle.descripcion,
            detalle.cantidad,
            detalle.precio,
            igvDetalle,
            subtotalDetalle,
            totalDetalle
          ]
        })
      }

      // Queries para insertar pagos si se proporcionan
      if (body.pagos && body.pagos.length > 0) {
        for (const pago of body.pagos) {
          const idpago = uuidv4()

          const insertPagoQuery = `
            INSERT INTO pago_egreso (
              idpago, idegreso, fecha, monto, moneda, metodo_pago, 
              referencia_bancaria, observaciones, comprobante_numero
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
          `

          transactionQueries.push({
            query: insertPagoQuery,
            params: [
              idpago,
              idegreso,
              pago.fecha,
              pago.monto,
              pago.moneda || body.moneda || 'PEN',
              pago.metodo_pago,
              pago.referencia_bancaria || null, // Cambiado de 'referencia' a 'referencia_bancaria'
              pago.observaciones || null,
              pago.comprobante_numero || null   // Agregado
            ]
          })
        }
      }

      // Ejecutar transacción
      await executeTransaction(transactionQueries)

      // Obtener el egreso completo creado
      const [egresoCreado, detalles, pagos] = await Promise.all([
        executeQuery(`
          SELECT e.* 
          FROM egreso e 
          WHERE e.idegreso = ?
        `, [idegreso]),
        
        executeQuery(`
          SELECT * FROM detalle_egreso 
          WHERE idegreso = ?
        `, [idegreso]),
        
        executeQuery(`
          SELECT * FROM pago_egreso 
          WHERE idegreso = ?
        `, [idegreso])
      ])

      const egreso = egresoCreado[0]
      
      // Calcular total pagado
      const totalPagado = pagos.reduce((sum, pago) => sum + parseFloat(pago.monto), 0)
      const saldoPendiente = parseFloat(egreso.total) - totalPagado

      const egresoCompleto = {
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
          id: proveedor.id,
          razon_social: proveedor.razon_social,
          numero_documento: proveedor.numero_documento,
          tipo_documento: proveedor.tipo_documento
        },
        detalles: detalles.map(d => ({
          ...d,
          subtotal: parseFloat(d.subtotal),
          igv: parseFloat(d.igv),
          total: parseFloat(d.total),
          precio: parseFloat(d.precio)
        })),
        pagos: pagos.map(p => ({
          ...p,
          monto: parseFloat(p.monto)
        })),
        total_pagado: totalPagado,
        saldo_pendiente: saldoPendiente
      }

      return {
        success: true,
        message: 'Egreso creado exitosamente',
        data: egresoCompleto
      } as EgresoResponse

    } catch (error) {
      console.error('Error en transacción:', error)
      return {
        success: false,
        message: 'Error al crear el egreso: ' + (error instanceof Error ? error.message : 'Error desconocido')
      } as EgresoResponse
    }

  } catch (error) {
    console.error('Error al crear egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor: ' + (error instanceof Error ? error.message : 'Error desconocido')
    } as EgresoResponse
  }
})