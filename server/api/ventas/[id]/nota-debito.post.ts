import { executeQuery } from '../../../utils/database'
import type { CrearVentaRequest } from '~/shared/types/ingresos'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const ventaId = getRouterParam(event, 'id')
    const body = await readBody(event)

    // Validar ID de venta
    if (!ventaId || isNaN(Number(ventaId))) {
      return {
        success: false,
        message: 'ID de venta inválido'
      }
    }

    // Validar datos requeridos para la nota de débito
    const { motivo, detalles, observaciones } = body
    if (!motivo || !detalles || !Array.isArray(detalles) || detalles.length === 0) {
      return {
        success: false,
        message: 'Motivo y detalles son requeridos para generar la nota de débito'
      }
    }

    // Verificar que la venta original existe
    const ventaOriginal = await executeQuery(
      'SELECT * FROM venta WHERE idventa = ?',
      [ventaId]
    )

    if (!ventaOriginal || ventaOriginal.length === 0) {
      return {
        success: false,
        message: 'Venta no encontrada'
      }
    }

    const venta = ventaOriginal[0]

    // Verificar que la venta no sea ya una nota de crédito o débito
    if (venta.txtID_TIPO_DOCUMENTO === 'NOTA_CREDITO' || venta.txtID_TIPO_DOCUMENTO === 'NOTA_DEBITO') {
      return {
        success: false,
        message: 'No se puede generar una nota de débito sobre otra nota'
      }
    }

    // Obtener el siguiente número de serie para notas de débito
    const ultimaNotaDebito = await executeQuery(
      `SELECT MAX(CAST(txtNUMERO AS UNSIGNED)) as ultimo_numero 
       FROM venta 
       WHERE txtID_TIPO_DOCUMENTO = 'NOTA_DEBITO' 
       AND txtSERIE = ?`,
      [venta.txtSERIE]
    )

    const siguienteNumero = (ultimaNotaDebito[0]?.ultimo_numero || 0) + 1
    const numeroFormateado = siguienteNumero.toString().padStart(8, '0')

    // Calcular totales de la nota de débito
    let subtotal = 0
    for (const detalle of detalles) {
      if (!detalle.cantidad || !detalle.precio || detalle.cantidad <= 0 || detalle.precio <= 0) {
        return {
          success: false,
          message: 'Todos los detalles deben tener cantidad y precio válidos'
        }
      }
      subtotal += detalle.cantidad * detalle.precio
    }

    const igv = subtotal * 0.18
    const total = subtotal + igv

    // Crear la nota de débito
    const resultadoVenta = await executeQuery(
      `INSERT INTO venta (
        idcliente, idlocal, txtID_TIPO_DOCUMENTO, txtSERIE, txtNUMERO,
        txtFECHA_DOCUMENTO, txtSUBTOTAL, txtIGV, txtTOTAL, estadopago,
        observaciones, venta_referencia_id, motivo_nota
      ) VALUES (?, ?, 'NOTA_DEBITO', ?, ?, NOW(), ?, ?, ?, 'PENDIENTE', ?, ?, ?)`,
      [
        venta.idcliente,
        venta.idlocal,
        venta.txtSERIE,
        numeroFormateado,
        subtotal,
        igv,
        total,
        observaciones || null,
        ventaId, // Referencia a la venta original
        motivo
      ]
    ) as any

    const idNotaDebito = resultadoVenta.insertId

    // Insertar detalles de la nota de débito
    for (const detalle of detalles) {
      await executeQuery(
        `INSERT INTO venta_detalle (
          id, idventa, unidadmedida, txtCANTIDAD_ARTICULO, precio, tipo, igv, subtotal, descuento, importe, nombreproducto, codigoproducto, observaciones, created_at, updated_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())`,
        [
          uuidv4(),
          idNotaDebito,
          'UND',
          detalle.cantidad,
          detalle.precio,
          'PRODUCTO',
          detalle.precio * 0.18,
          detalle.precio * detalle.cantidad,
          0,
          detalle.precio * detalle.cantidad * 1.18,
          detalle.nombreproducto,
          detalle.codigoproducto,
          null // observaciones
        ]
      )
    }

    // Las notas de débito aumentan la deuda, por lo que no se crea un pago automático
    // El estado queda como 'PENDIENTE' hasta que se realice el pago correspondiente
    
    // Obtener la nota de débito creada con todos sus datos
    const notaDebitoCompleta = await executeQuery(
      `SELECT v.*, 
              c.nombre_razon_social, c.numero_documento, c.tipo_documento as cliente_tipo_documento,
              c.direccion as cliente_direccion, c.telefono as cliente_telefono
       FROM venta v
       LEFT JOIN cliente c ON v.idcliente = c.idcliente
       WHERE v.idventa = ?`,
      [idNotaDebito]
    )

    return {
      success: true,
      message: 'Nota de débito generada exitosamente',
      data: {
        ...notaDebitoCompleta[0],
        cliente: {
          nombre_razon_social: notaDebitoCompleta[0].nombre_razon_social,
          numero_documento: notaDebitoCompleta[0].numero_documento,
          tipo_documento: notaDebitoCompleta[0].cliente_tipo_documento,
          direccion: notaDebitoCompleta[0].cliente_direccion,
          telefono: notaDebitoCompleta[0].cliente_telefono
        }
      }
    }

  } catch (error) {
    console.error('Error al generar nota de débito:', error)
    return {
      success: false,
      message: 'Error interno del servidor al generar la nota de débito'
    }
  }
})