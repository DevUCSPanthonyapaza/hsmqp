import { executeQuery } from '../../utils/database'
import type { VentaResponse } from '~/shared/types/ingresos'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID de la venta es requerido'
      } as VentaResponse
    }

    // Obtener la venta con información del cliente y beneficiado
    const venta = await executeQuery(`
      SELECT 
        v.*,
        c.nombre_razon_social as cliente_nombre,
        c.numero_documento as cliente_documento,
        c.tipo_cliente as cliente_tipo,
        c.tipo_documento as cliente_tipo_documento,
        c.direccion as cliente_direccion,
        c.telefono as cliente_telefono,
        c.correo as cliente_correo,
        col.nombres as beneficiado_nombres,
        col.apellidos as beneficiado_apellidos,
        col.codigo as beneficiado_colegiatura
      FROM venta v
      JOIN cliente c ON v.idcliente = c.id
      LEFT JOIN colegiado_data col ON c.id_beneficiado = col.colegiado_id
      WHERE v.idventa = ?
      LIMIT 1
    `, [id])

    if (venta.length === 0) {
      return {
        success: false,
        message: 'Venta no encontrada'
      } as VentaResponse
    }

    const ventaData = venta[0]

    // Obtener detalles de la venta
    const detalles = await executeQuery(`
      SELECT 
        dv.*
      FROM venta_detalle dv
      WHERE dv.idventa = ?
    `, [id])

    // Obtener pagos de la venta
    const pagos = await executeQuery(`
      SELECT *
      FROM caja_ventapago
      WHERE idventa = ?
      ORDER BY fecha_pago DESC
    `, [id])

    // Formatear la venta completa
    const ventaCompleta: any = {
      idventa: ventaData.idventa,
      idcliente: ventaData.idcliente,
      idlocal: ventaData.idlocal,
      estadopago: ventaData.estadopago,
      exportacion: ventaData.exportacion,
      txtSERIE: ventaData.txtSERIE,
      txtNUMERO: ventaData.txtNUMERO,
      txtID_TIPO_DOCUMENTO: ventaData.txtID_TIPO_DOCUMENTO,
      txtID_MONEDA: ventaData.txtID_MONEDA,
      referencia: ventaData.referencia,
      txtSUB_TOTAL: parseFloat(ventaData.txtSUB_TOTAL || 0),
      exonerado: parseFloat(ventaData.exonerado || 0),
      txtIGV: parseFloat(ventaData.txtIGV || 0),
      txtFECHA_DOCUMENTO: ventaData.txtFECHA_DOCUMENTO,
      tipo_pago: ventaData.tipo_pago,
      txtTOTAL: parseFloat(ventaData.txtTOTAL || 0),
      inafecta: parseFloat(ventaData.inafecta || 0),
      guia: ventaData.guia,
      tipoguia: ventaData.tipoguia,
      iddetraccion: ventaData.iddetraccion,
      detraccion: ventaData.detraccion,
      tipocambio: parseFloat(ventaData.tipocambio || 0),
      retencion: parseFloat(ventaData.retencion || 0),
      percepcion: parseFloat(ventaData.percepcion || 0),
      gratuita: ventaData.gratuita,
      descuento: parseFloat(ventaData.descuento || 0),
      presupuesto: ventaData.presupuesto,
      docmodifica_tipo: ventaData.docmodifica_tipo,
      docmodifica: ventaData.docmodifica,
      modifica_motivo: ventaData.modifica_motivo,
      modifica_motivod: ventaData.modifica_motivod,
      estado: ventaData.estado,
      hash_cpe: ventaData.hash_cpe,
      hash_cdr: ventaData.hash_cdr,
      mensaje: ventaData.mensaje,
      created_at: ventaData.created_at,
      updated_at: ventaData.updated_at,
      // Información completa del cliente
      cliente: {
        id: ventaData.idcliente,
        nombre_razon_social: ventaData.cliente_nombre,
        numero_documento: ventaData.cliente_documento,
        tipo_cliente: ventaData.cliente_tipo,
        tipo_documento: ventaData.cliente_tipo_documento,
        direccion: ventaData.cliente_direccion,
        telefono: ventaData.cliente_telefono,
        correo: ventaData.cliente_correo
      },
      // Detalles de la venta
      detalles: detalles.map((detalle: any) => ({
        id_detalle_venta: detalle.id_detalle_venta,
        idventa: detalle.idventa,
        unidadmedida: detalle.unidadmedida,
        txtCANTIDAD_ARTICULO: parseFloat(detalle.txtCANTIDAD_ARTICULO || 0),
        precio: parseFloat(detalle.precio || 0),
        tipo: detalle.tipo,
        igv: parseFloat(detalle.igv || 0),
        subtotal: parseFloat(detalle.subtotal || 0),
        descuento: parseFloat(detalle.descuento || 0),
        importe: parseFloat(detalle.importe || 0),
        placa: detalle.placa,
        nombreproducto: detalle.nombreproducto,
        codigoproducto: detalle.codigoproducto,
        // Información del concepto si existe
        concepto_info: detalle.concepto_nombre ? {
          nombre: detalle.concepto_nombre,
          codigo: detalle.concepto_codigo,
          tipo: detalle.concepto_tipo,
          afecta_igv: Boolean(detalle.concepto_afecta_igv)
        } : null
      })),
      // Pagos de la venta
      pagos: pagos.map((pago: any) => ({
        idcaja: pago.idcaja,
        idventa: pago.idventa,
        fecha_pago: pago.fecha_pago,
        montosoles: parseFloat(pago.montosoles || 0),
        montodolares: parseFloat(pago.montodolares || 0),
        tipo_pago: pago.tipo_pago,
        referencia: pago.referencia,
        observaciones: pago.observaciones
      }))
    }

    // Agregar información del beneficiado si existe
    if (ventaData.beneficiado_nombres) {
      ventaCompleta.beneficiado_info = {
        nombres: ventaData.beneficiado_nombres,
        apellidos: ventaData.beneficiado_apellidos,
        codigo: ventaData.beneficiado_colegiatura
      }
    }

    return {
      success: true,
      message: 'Venta obtenida exitosamente',
      data: ventaCompleta
    } as VentaResponse

  } catch (error) {
    console.error('Error al obtener venta:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as VentaResponse
  }
})