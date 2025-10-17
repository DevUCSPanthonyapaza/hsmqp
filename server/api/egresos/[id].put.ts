import { executeQuery } from '../../utils/database'
import type { CrearEgresoRequest, EgresoResponse } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  if (event.node.req.method !== 'PUT') {
    throw createError({
      statusCode: 405,
      statusMessage: 'Method Not Allowed'
    })
  }

  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event) as CrearEgresoRequest

    if (!id) {
      return {
        success: false,
        message: 'ID del egreso es requerido'
      } as EgresoResponse
    }

    console.log('=== ACTUALIZANDO EGRESO ===')
    console.log('ID del egreso:', id)
    console.log('Datos recibidos:', JSON.stringify(body, null, 2))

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

    // Verificar que el egreso existe
    const egresoExistente = await executeQuery(
      'SELECT idegreso FROM egreso WHERE idegreso = ? LIMIT 1',
      [id]
    )

    if (egresoExistente.length === 0) {
      return {
        success: false,
        message: 'Egreso no encontrado'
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

    // Verificar que no existe otro egreso con la misma serie y número del mismo proveedor
    const egresoConflicto = await executeQuery(
      'SELECT idegreso FROM egreso WHERE idproveedor = ? AND serie = ? AND numero = ? AND idegreso != ? LIMIT 1',
      [body.idproveedor, body.serie, body.numero, id]
    )

    if (egresoConflicto.length > 0) {
      return {
        success: false,
        message: 'Ya existe otro egreso con la misma serie y número para este proveedor'
      } as EgresoResponse
    }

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
      return {
        success: false,
        message: 'Error en el cálculo de totales. Verifique que cantidad y precio sean números válidos.'
      } as EgresoResponse
    }

    // Iniciar transacción
    await executeQuery('START TRANSACTION')

    try {
      // Actualizar el egreso principal
      const updateEgresoQuery = `
        UPDATE egreso SET
          idproveedor = ?,
          tipo_documento = ?,
          serie = ?,
          numero = ?,
          fecha = ?,
          orden_compra = ?,
          observaciones = ?,
          subtotal = ?,
          igv = ?,
          total = ?,
          moneda = ?,
          estado = ?
        WHERE idegreso = ?
      `

      console.log('=== ACTUALIZANDO EGRESO PRINCIPAL ===')
      await executeQuery(updateEgresoQuery, [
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
        body.estado || 'PENDIENTE',
        id
      ])
      
      console.log('Egreso principal actualizado correctamente')

      // Eliminar detalles existentes
      await executeQuery('DELETE FROM detalle_egreso WHERE idegreso = ?', [id])
      console.log('Detalles anteriores eliminados')

      // Insertar los nuevos detalles
      console.log('=== INSERTANDO NUEVOS DETALLES ===')
      for (const detalle of body.detalles) {
        const { v4: uuidv4 } = await import('uuid')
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
          id,
          detalle.descripcion,
          detalle.cantidad,
          detalle.precio,
          igvDetalle,
          subtotalDetalle,
          totalDetalle
        ])
        
        console.log(`Nuevo detalle insertado: ${detalle.descripcion}`)
      }
      console.log('=========================================')

      // Confirmar transacción
      await executeQuery('COMMIT')

      // Obtener el egreso actualizado completo
      const egresoActualizado = await executeQuery(`
        SELECT 
          e.*,
          p.razon_social as proveedor_razon_social,
          p.numero_documento as proveedor_numero_documento,
          p.tipo_documento as proveedor_tipo_documento,
          p.nombre_comercial as proveedor_nombre_comercial,
          p.direccion as proveedor_direccion,
          p.telefono as proveedor_telefono,
          p.correo as proveedor_correo
        FROM egreso e
        LEFT JOIN proveedor p ON e.idproveedor = p.id
        WHERE e.idegreso = ?
      `, [id])

      // Obtener los detalles actualizados
      const detalles = await executeQuery(`
        SELECT *
        FROM detalle_egreso
        WHERE idegreso = ?
      `, [id])

      // Obtener los pagos existentes
      const pagos = await executeQuery(`
        SELECT *
        FROM pago_egreso
        WHERE idegreso = ?
        ORDER BY fecha DESC
      `, [id])

      // Calcular totales de pagos
      const totalPagado = pagos.reduce((sum: number, pago: any) => sum + parseFloat(pago.monto || 0), 0)
      const saldoPendiente = parseFloat(egresoActualizado[0].total) - totalPagado

      // Formatear el resultado
      const egresoData = egresoActualizado[0]
      const egresoCompleto: any = {
        idegreso: egresoData.idegreso,
        idproveedor: egresoData.idproveedor,
        tipo_documento: egresoData.tipo_documento,
        serie: egresoData.serie,
        numero: egresoData.numero,
        fecha: egresoData.fecha,
        orden_compra: egresoData.orden_compra,
        observaciones: egresoData.observaciones,
        subtotal: parseFloat(egresoData.subtotal || 0),
        igv: parseFloat(egresoData.igv || 0),
        total: parseFloat(egresoData.total || 0),
        moneda: egresoData.moneda,
        estado: egresoData.estado,
        
        // Información del proveedor
        proveedor: {
          id: egresoData.idproveedor,
          tipo_documento: egresoData.proveedor_tipo_documento || '',
          numero_documento: egresoData.proveedor_numero_documento || '',
          razon_social: egresoData.proveedor_razon_social || '',
          nombre_comercial: egresoData.proveedor_nombre_comercial || '',
          direccion: egresoData.proveedor_direccion || '',
          telefono: egresoData.proveedor_telefono || '',
          correo: egresoData.proveedor_correo || ''
        },
        
        // Detalles del egreso
        detalles: detalles.map((detalle: any) => ({
          iddetalle: detalle.iddetalle,
          idegreso: detalle.idegreso,
          descripcion: detalle.descripcion,
          cantidad: parseFloat(detalle.cantidad || 0),
          precio: parseFloat(detalle.precio || 0),
          igv: parseFloat(detalle.igv || 0),
          subtotal: parseFloat(detalle.subtotal || 0),
          total: parseFloat(detalle.total || 0)
        })),
        
        // Pagos del egreso
        pagos: pagos.map((pago: any) => ({
          idpago: pago.idpago,
          idegreso: pago.idegreso,
          fecha: pago.fecha,
          monto: parseFloat(pago.monto || 0),
          moneda: pago.moneda,
          metodo_pago: pago.metodo_pago
        })),
        
        // Totales calculados
        total_pagado: totalPagado,
        saldo_pendiente: saldoPendiente
      }

      return {
        success: true,
        message: 'Egreso actualizado exitosamente',
        data: egresoCompleto
      } as EgresoResponse

    } catch (error) {
      // Revertir transacción en caso de error
      await executeQuery('ROLLBACK')
      throw error
    }

  } catch (error) {
    console.error('Error al actualizar egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as EgresoResponse
  }
})