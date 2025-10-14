import { v4 as uuidv4 } from 'uuid'
import { executeQuery, getConnection } from '../../utils/database'
import type { CrearVentaRequest, VentaResponse } from '~/shared/types/ingresos'
import { ventaSchemas, validateData } from '../../utils/validation'

export default defineEventHandler(async (event) => {
  let connection: any = null
  
  try {
    const body = await readBody(event) as CrearVentaRequest

    // Validación con Zod
    const validation = validateData(ventaSchemas.crear, body)
    if (!validation.success) {
      return {
        success: false,
        message: 'Datos de entrada inválidos',
        errors: validation.errors
      } as VentaResponse
    }

    const validatedData = validation.data

    // Mapear tipos de documento del frontend a códigos SUNAT
    const mapeoTipoDocumento: Record<string, string> = {
      'RECIBO': '00',
      'BOLETA': '03',
      'FACTURA': '01', 
      'NOTA_CREDITO': '07',
      'NOTA_DEBITO': '08'
    }

    // Convertir el tipo de documento al código SUNAT
    const codigoSunat = mapeoTipoDocumento[validatedData.txtID_TIPO_DOCUMENTO] || validatedData.txtID_TIPO_DOCUMENTO

    // Verificar que el cliente existe, si no existe, crearlo con datos recopilados
    let cliente = await executeQuery(
      'SELECT id FROM cliente WHERE id = ? LIMIT 1',
      [validatedData.idcliente]
    )

    if (cliente.length === 0) {
      // El cliente no existe, necesitamos recopilar los datos según el tipo de receptor
      let datosCliente = null

      if (body.receptor) {
        const tipoDocumento = body.receptor.tipo_documento
        const numeroDocumento = body.receptor.numero_documento

        if (tipoDocumento === 'CODIGO') {
          // Buscar en las tablas de colegiados usando el código de colegiatura
          const colegiadoData = await executeQuery(`
            SELECT 
              cd.colegiado_id as id,
              cd.nombres,
              cd.apellidos,
              cd.dni,
              cd.codigo,
              cd.telefono,
              cd.celular,
              ca.email,
              cr.direccion,
              cr.region,
              cr.provincia,
              cr.distrito
            FROM colegiado_data cd
            LEFT JOIN colegiado_auth ca ON cd.colegiado_id = ca.id
            LEFT JOIN colegiado_residencia cr ON cd.colegiado_id = cr.colegiado_id
            WHERE cd.codigo = ? LIMIT 1
          `, [numeroDocumento])

          if (colegiadoData.length > 0) {
            const colegiado = colegiadoData[0]
            datosCliente = {
              id: body.idcliente,
              tipo_cliente: 'NATURAL',
              tipo_documento: 'CODIGO',
              numero_documento: colegiado.codigo,
              nombre_razon_social: `${colegiado.nombres} ${colegiado.apellidos}`,
              direccion: colegiado.direccion,
              telefono: colegiado.telefono || colegiado.celular,
              correo: colegiado.email,
              id_beneficiado: body.tieneBeneficiario && body.id_beneficiado ? colegiado.id : null // Solo si se seleccionó beneficiario
            }
          }
        } else if (tipoDocumento === 'RUC') {
          // Buscar en la tabla de empresas
          const empresaData = await executeQuery(`
            SELECT 
              id,
              ruc,
              nombre,
              ncomercial,
              domicilio_fiscal,
              departamento,
              provincia,
              distrito
            FROM empresa
            WHERE ruc = ? LIMIT 1
          `, [numeroDocumento])

          if (empresaData.length > 0) {
            const empresa = empresaData[0]
            datosCliente = {
              id: body.idcliente,
              tipo_cliente: 'JURIDICO',
              tipo_documento: 'RUC',
              numero_documento: empresa.ruc,
              nombre_razon_social: empresa.nombre,
              nombre_comercial: empresa.ncomercial,
              direccion: empresa.domicilio_fiscal,
              telefono: null,
              correo: null,
              id_beneficiado: body.tieneBeneficiario && body.id_beneficiado ? body.id_beneficiado : null // Solo si se seleccionó beneficiario
            }
          }
        } else if (tipoDocumento === 'DNI') {
          // Para DNI, usar la tabla cliente existente o crear con los datos proporcionados
          datosCliente = {
            id: body.idcliente,
            tipo_cliente: 'NATURAL',
            tipo_documento: 'DNI',
            numero_documento: numeroDocumento,
            nombre_razon_social: body.receptor.nombre_razon_social || body.receptor.nombre || '',
            direccion: body.receptor.direccion,
            telefono: body.receptor.telefono,
            correo: body.receptor.correo || body.receptor.email,
            id_beneficiado: body.tieneBeneficiario && body.id_beneficiado ? body.id_beneficiado : null // Solo si se seleccionó beneficiario
          }
        }

        // Crear el cliente con los datos recopilados
        if (datosCliente) {
          const insertClienteQuery = `
            INSERT INTO cliente (
              id, tipo_cliente, tipo_documento, numero_documento, nombre_razon_social,
              nombre_comercial, direccion, telefono, correo, id_beneficiado, created_at, updated_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
          `

          await executeQuery(insertClienteQuery, [
            datosCliente.id,
            datosCliente.tipo_cliente,
            datosCliente.tipo_documento,
            datosCliente.numero_documento,
            datosCliente.nombre_razon_social,
            datosCliente.nombre_comercial || null,
            datosCliente.direccion || null,
            datosCliente.telefono || null,
            datosCliente.correo || null,
            datosCliente.id_beneficiado || null
          ])

          console.log('Cliente creado automáticamente desde:', tipoDocumento, numeroDocumento)
        } else {
          return {
            success: false,
            message: `No se encontraron datos para el ${tipoDocumento}: ${numeroDocumento}`
          } as VentaResponse
        }
      } else {
        return {
          success: false,
          message: 'El cliente especificado no existe y no se proporcionaron datos del receptor para crearlo'
        } as VentaResponse
      }
    }

    // Validar que los detalles tengan la información necesaria
    for (const detalle of body.detalles) {
      if (!detalle.nombreproducto || !detalle.codigoproducto) {
        return {
          success: false,
          message: 'Todos los detalles deben tener nombreproducto y codigoproducto'
        } as VentaResponse
      }
    }

    // Iniciar transacción
    connection = await getConnection()
    await connection.beginTransaction()

    try {
      // Generar ID único para la venta
      const idventa = uuidv4()

      // Usar la serie y número que envía el usuario
      const serie = body.txtSERIE
      const numero = body.txtNUMERO

      // Calcular totales
      let subtotal = 0
      let totalIgv = 0
      let exonerado = 0
      let inafecta = 0

      const detallesCalculados = body.detalles.map(detalle => {
        const cantidad = detalle.txtCANTIDAD_ARTICULO
        const precio = detalle.precio
        const descuento = detalle.descuento || 0
        
        const subtotalDetalle = (cantidad * precio) - descuento
        
        // Determinar si aplica IGV basado en el tipo
        const tipoDetalle = detalle.tipo || 'GRAVADO'
        let aplicaIgv = tipoDetalle !== 'EXONERADO' && tipoDetalle !== 'INAFECTO'

        let igvDetalle = 0
        let importeDetalle = subtotalDetalle

        if (aplicaIgv) {
          // Calcular IGV sobre el subtotal (precio ya incluye IGV)
          const baseImponible = subtotalDetalle / 1.18
          igvDetalle = subtotalDetalle - baseImponible
          subtotal += baseImponible
          totalIgv += igvDetalle
          importeDetalle = subtotalDetalle
        } else if (tipoDetalle === 'EXONERADO') {
          exonerado += subtotalDetalle
          importeDetalle = subtotalDetalle
        } else if (tipoDetalle === 'INAFECTO') {
          inafecta += subtotalDetalle
          importeDetalle = subtotalDetalle
        }

        return {
          ...detalle,
          tipo: tipoDetalle,
          unidadmedida: detalle.unidadmedida || 'UND',
          subtotal: aplicaIgv ? subtotalDetalle / 1.18 : subtotalDetalle,
          igv: igvDetalle,
          importe: importeDetalle
        }
      })

      const total = subtotal + totalIgv + exonerado + inafecta - (body.descuento || 0) + (body.percepcion || 0) - (body.retencion || 0)

      // Insertar la venta
      const insertVentaQuery = `
        INSERT INTO venta (
          idventa, idcliente, idlocal, estadopago, exportacion, txtSERIE, txtNUMERO,
          txtID_TIPO_DOCUMENTO, txtID_MONEDA, referencia, txtSUB_TOTAL, exonerado,
          txtIGV, txtFECHA_DOCUMENTO, tipo_pago, txtTOTAL, inafecta, guia, tipoguia,
          iddetraccion, detraccion, tipocambio, retencion, percepcion, gratuita,
          descuento, presupuesto, docmodifica_tipo, docmodifica, modifica_motivo,
          modifica_motivod, estado, id_beneficiado, metodo_pago, codigo_metodo_pago, created_at, updated_at
        ) VALUES (
          ?, ?, ?, 'PAGADA', ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'ACTIVO', ?, ?, ?, NOW(), NOW()
        )
      `

      await executeQuery(insertVentaQuery, [
        idventa,
        body.idcliente,
        body.idlocal || '1', // Valor por defecto
        body.exportacion || 'NO',
        serie,
        numero,
        codigoSunat,
        body.txtID_MONEDA || 'PEN',
        serie + '-' + numero,
        subtotal,
        exonerado,
        totalIgv,
        body.txtFECHA_DOCUMENTO,
        body.tipo_pago || 'CONTADO',
        total,
        inafecta,
        body.guia || null,
        body.tipoguia || null,
        body.iddetraccion || null,
        body.detraccion || null,
        body.tipocambio || (body.txtID_MONEDA === 'PEN' ? 1 : body.tipocambio),
        body.retencion || null,
        body.percepcion || null,
        body.tipoOperacion === 'gratuita' ? 0.00 : total, // 0.00 si es gratuita, total si es grabada
        body.descuento || 0, // descuento general desde el request
        body.presupuesto || null,
        body.docmodifica_tipo || null,
        body.docmodifica || null,
        body.modifica_motivo || null,
        body.modifica_motivod || null,
        body.tieneBeneficiario && body.id_beneficiado ? body.id_beneficiado : null, // Solo si se seleccionó beneficiario
        body.metodo_pago || null, // Nombre del método de pago
        body.codigo_metodo_pago || null // Código del método de pago
      ])

      // Insertar detalles de la venta
      for (const detalle of detallesCalculados) {
        const idDetalle = uuidv4()
        
        const insertDetalleQuery = `
          INSERT INTO venta_detalle (
            id, idventa, unidadmedida, txtCANTIDAD_ARTICULO, precio, tipo, igv, subtotal, descuento, importe, placa, nombreproducto, codigoproducto, observaciones, created_at, updated_at
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
        `

        await executeQuery(insertDetalleQuery, [
          uuidv4(),
          idventa,
          detalle.unidadmedida || 'UND',
          detalle.txtCANTIDAD_ARTICULO,
          detalle.precio,
          detalle.tipo || 'GRAVADO',
          detalle.igv,
          detalle.subtotal,
          detalle.descuento || 0,
          detalle.importe,
          detalle.placa || null,
          detalle.nombreproducto,
          detalle.codigoproducto,
          detalle.observaciones || null
        ])
      }

      // Insertar pagos si se proporcionan
      if (body.pagos && body.pagos.length > 0) {
        for (const pago of body.pagos) {
          const idPago = uuidv4()
          
          const insertPagoQuery = `
            INSERT INTO caja_venta_pago (
              idcaja, idventa, fecha_pago, montosoles, montodolares, tipo_pago, referencia, observaciones
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
          `

          await executeQuery(insertPagoQuery, [
            idPago,
            idventa,
            pago.fecha_pago,
            pago.montosoles,
            pago.montodolares,
            pago.tipo_pago,
            pago.referencia || null,
            pago.observaciones || null
          ])
        }

        // Actualizar estado de pago si se pagó completamente
        const totalPagado = body.pagos.reduce((sum, pago) => sum + pago.montosoles + (pago.montodolares * (body.tipocambio || 1)), 0)
        
        let estadoPago = 'PENDIENTE'
        if (totalPagado >= total) {
          estadoPago = 'PAGADO'
        } else if (totalPagado > 0) {
          estadoPago = 'PARCIAL'
        }

        await executeQuery(
          'UPDATE venta SET estadopago = ? WHERE idventa = ?',
          [estadoPago, idventa]
        )
      }

      // Confirmar transacción
      await connection.commit()

      // Obtener la venta completa creada
      const ventaCompleta = await executeQuery(`
        SELECT 
          v.*,
          c.nombre_razon_social as cliente_nombre,
          c.numero_documento as cliente_documento
        FROM venta v
        JOIN cliente c ON v.idcliente = c.id
        WHERE v.idventa = ?
      `, [idventa])

      return {
        success: true,
        message: 'Venta creada exitosamente',
        data: {
          ...ventaCompleta[0],
          detalles: detallesCalculados,
          pagos: body.pagos || []
        }
      } as VentaResponse

    } catch (error) {
      await connection.rollback()
      throw error
    }

  } catch (error) {
    console.error('Error al crear venta:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as VentaResponse
  } finally {
    if (connection) {
      connection.release() // Liberar la conexión del pool
    }
  }
})