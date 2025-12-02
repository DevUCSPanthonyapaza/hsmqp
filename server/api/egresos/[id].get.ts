//server/api/egresos/[id].get.ts
import { executeQuery } from '../../utils/database'
import type { EgresoResponse } from '~/shared/types/egresos'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID del egreso es requerido'
      } as EgresoResponse
    }

    // Obtener el egreso principal con información relacionada
    const egreso = await executeQuery(`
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
      LIMIT 1
    `, [id])

    if (egreso.length === 0) {
      return {
        success: false,
        message: 'Egreso no encontrado'
      } as EgresoResponse
    }

    // Obtener los detalles del egreso
    const detalles = await executeQuery(`
      SELECT *
      FROM detalle_egreso
      WHERE idegreso = ?
    `, [id])

    // Obtener los pagos del egreso
    const pagos = await executeQuery(`
      SELECT *
      FROM pago_egreso
      WHERE idegreso = ?
      ORDER BY fecha DESC
    `, [id])

    // Calcular totales de pagos
    const totalPagado = pagos.reduce((sum: number, pago: any) => sum + parseFloat(pago.monto || 0), 0)
    const saldoPendiente = parseFloat(egreso[0].total) - totalPagado

    // Formatear el resultado como EgresoCompleto
    const egresoData = egreso[0]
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
      message: 'Egreso obtenido exitosamente',
      data: egresoCompleto
    } as EgresoResponse

  } catch (error) {
    console.error('Error al obtener egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as EgresoResponse
  }
})