import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../utils/database'
import type { CrearEgresoRequest, EgresoResponse } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  if (event.node.req.method !== 'POST') {
    throw createError({
      statusCode: 405,
      statusMessage: 'Method Not Allowed'
    })
  }

  try {
    const body = await readBody(event) as CrearEgresoRequest
    
    console.log('=== DATOS RECIBIDOS DEL FRONTEND ===')
    console.log('Body completo:', JSON.stringify(body, null, 2))
    console.log('Campos del egreso principal:')
    console.log('- idproveedor:', body.idproveedor, '(tipo:', typeof body.idproveedor, ')')
    console.log('- tipo_documento:', body.tipo_documento, '(tipo:', typeof body.tipo_documento, ')')
    console.log('- serie:', body.serie, '(tipo:', typeof body.serie, ')')
    console.log('- numero:', body.numero, '(tipo:', typeof body.numero, ')')
    console.log('- fecha:', body.fecha, '(tipo:', typeof body.fecha, ')')
    console.log('- orden_compra:', body.orden_compra, '(tipo:', typeof body.orden_compra, ')')
    console.log('- observaciones:', body.observaciones, '(tipo:', typeof body.observaciones, ')')
    console.log('- moneda:', body.moneda, '(tipo:', typeof body.moneda, ')')
    console.log('- detalles:', body.detalles?.length || 0, 'elementos')
    
    if (body.detalles && body.detalles.length > 0) {
      console.log('Detalles recibidos:')
      body.detalles.forEach((detalle, index) => {
        console.log(`  Detalle ${index + 1}:`)
        console.log(`    - descripcion: ${detalle.descripcion} (tipo: ${typeof detalle.descripcion})`)
        console.log(`    - cantidad: ${detalle.cantidad} (tipo: ${typeof detalle.cantidad})`)
        console.log(`    - precio: ${detalle.precio} (tipo: ${typeof detalle.precio})`)
      })
    }
    console.log('=====================================')
    
    // Debug: Log de los datos recibidos
    console.log('=== DATOS RECIBIDOS EN POST /api/egresos ===')
    console.log('Body completo:', JSON.stringify(body, null, 2))
    console.log('Tipo de body:', typeof body)
    console.log('Detalles recibidos:', body.detalles)
    console.log('Cantidad de detalles:', body.detalles?.length || 0)
    console.log('===============================================')

    // Validaciones básicas
    if (!body.idproveedor || !body.tipo_documento || !body.serie || !body.numero || !body.fecha) {
      console.log('Error: Faltan campos requeridos')
      return {
        success: false,
        message: 'Proveedor, tipo de documento, serie, número y fecha son requeridos'
      } as EgresoResponse
    }

    if (!body.detalles || body.detalles.length === 0) {
      console.log('Error: No hay detalles en el egreso')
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
    
    console.log('=== CALCULANDO TOTALES DEL EGRESO ===')
    body.detalles.forEach((detalle, index) => {
      const subtotalDetalle = detalle.cantidad * detalle.precio
      const igvDetalle = subtotalDetalle * 0.18 // IGV 18%
      console.log(`Detalle ${index + 1}:`, {
        descripcion: detalle.descripcion,
        cantidad: detalle.cantidad,
        precio: detalle.precio,
        subtotalDetalle,
        igvDetalle
      })
      subtotalTotal += subtotalDetalle
      igvTotal += igvDetalle
    })

    const totalGeneral = subtotalTotal + igvTotal
    
    console.log('TOTALES CALCULADOS:', {
      subtotalTotal,
      igvTotal,
      totalGeneral
    })
    console.log('=====================================')
    
    // Validar que los totales sean números válidos
    if (isNaN(subtotalTotal) || isNaN(igvTotal) || isNaN(totalGeneral)) {
      console.log('Error: Los totales calculados no son números válidos')
      return {
        success: false,
        message: 'Error en el cálculo de totales. Verifique que cantidad y precio sean números válidos.'
      } as EgresoResponse
    }

    // Generar ID único para el egreso
    const idegreso = uuidv4()

    // Iniciar transacción
    await executeQuery('START TRANSACTION')

    try {
      // Insertar el egreso principal
      const insertEgresoQuery = `
        INSERT INTO egreso (
          idegreso, idproveedor, tipo_documento, serie, numero, fecha,
          orden_compra, observaciones, subtotal, igv, total, moneda, estado
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `

      console.log('=== INSERTANDO EGRESO PRINCIPAL ===')
      console.log('Datos a insertar:', {
        idegreso,
        idproveedor: body.idproveedor,
        tipo_documento: body.tipo_documento,
        serie: body.serie,
        numero: body.numero,
        fecha: body.fecha,
        orden_compra: body.orden_compra || null,
        observaciones: body.observaciones || null,
        subtotal: subtotalTotal,
        igv: igvTotal,
        total: totalGeneral,
        moneda: body.moneda || 'PEN',
        estado: 'PENDIENTE'
      })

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
        body.moneda || 'PEN',
        'PENDIENTE'
      ])
      
      console.log('Egreso principal insertado correctamente')
      console.log('=====================================')

      // Insertar los detalles
      console.log('=== INSERTANDO DETALLES DEL EGRESO ===')
      for (const detalle of body.detalles) {
        const iddetalle = uuidv4()
        const subtotalDetalle = detalle.cantidad * detalle.precio
        const igvDetalle = subtotalDetalle * 0.18
        const totalDetalle = subtotalDetalle + igvDetalle

        console.log(`Insertando detalle:`, {
          iddetalle,
          idegreso,
          descripcion: detalle.descripcion,
          cantidad: detalle.cantidad,
          precio: detalle.precio,
          igv: igvDetalle,
          subtotal: subtotalDetalle,
          total: totalDetalle,
          tipos: {
            cantidad: typeof detalle.cantidad,
            precio: typeof detalle.precio,
            igv: typeof igvDetalle,
            subtotal: typeof subtotalDetalle,
            total: typeof totalDetalle
          }
        })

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
        
        console.log(`Detalle insertado correctamente: ${detalle.descripcion}`)
      }
      console.log('=========================================')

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
        estado: egreso.estado,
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