import { executeQuery } from '../../utils/database'
import type { VentasResponse, FiltrosVenta } from '~/shared/types/ingresos'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event) as FiltrosVenta

    // Construir la consulta base
    let baseQuery = `
      SELECT 
        v.*,
        c.nombre_razon_social as cliente_nombre,
        c.numero_documento as cliente_documento,
        c.tipo_cliente as cliente_tipo,
        CASE 
          WHEN v.txtID_TIPO_DOCUMENTO = '01' AND c.id_beneficiado IS NOT NULL THEN col.nombres
          ELSE NULL 
        END as beneficiado_nombres,
        CASE 
          WHEN v.txtID_TIPO_DOCUMENTO = '01' AND c.id_beneficiado IS NOT NULL THEN col.apellidos
          ELSE NULL 
        END as beneficiado_apellidos,
        CASE 
          WHEN v.txtID_TIPO_DOCUMENTO = '01' AND c.id_beneficiado IS NOT NULL THEN col.codigo
          ELSE NULL 
        END as beneficiado_colegiatura
      FROM venta v
      JOIN cliente c ON v.idcliente = c.id
      LEFT JOIN colegiado_data col ON (
        v.txtID_TIPO_DOCUMENTO = '01' 
        AND c.id_beneficiado IS NOT NULL 
        AND c.id_beneficiado = col.colegiado_id
      )`
    const params: any[] = []

    // Aplicar filtros
    let hasWhere = false
    
    if (query.fechaInicio && query.fechaFin) {
      baseQuery += ' WHERE DATE(v.txtFECHA_DOCUMENTO) BETWEEN ? AND ?'
      params.push(query.fechaInicio, query.fechaFin)
      hasWhere = true
    } else if (query.fechaInicio) {
      baseQuery += ' WHERE DATE(v.txtFECHA_DOCUMENTO) >= ?'
      params.push(query.fechaInicio)
      hasWhere = true
    } else if (query.fechaFin) {
      baseQuery += ' WHERE DATE(v.txtFECHA_DOCUMENTO) <= ?'
      params.push(query.fechaFin)
      hasWhere = true
    }

    if (query.idcliente) {
      baseQuery += hasWhere ? ' AND v.idcliente = ?' : ' WHERE v.idcliente = ?'
      params.push(query.idcliente)
      hasWhere = true
    }

    if (query.id_beneficiado) {
      baseQuery += hasWhere ? ' AND c.id_beneficiado = ?' : ' WHERE c.id_beneficiado = ?'
      params.push(query.id_beneficiado)
      hasWhere = true
    }

    if (query.txtID_TIPO_DOCUMENTO) {
      baseQuery += hasWhere ? ' AND v.txtID_TIPO_DOCUMENTO = ?' : ' WHERE v.txtID_TIPO_DOCUMENTO = ?'
      params.push(query.txtID_TIPO_DOCUMENTO)
      hasWhere = true
    }

    if (query.estadopago) {
      baseQuery += hasWhere ? ' AND v.estadopago = ?' : ' WHERE v.estadopago = ?'
      params.push(query.estadopago)
      hasWhere = true
    }

    if (query.txtSERIE) {
      baseQuery += hasWhere ? ' AND v.txtSERIE LIKE ?' : ' WHERE v.txtSERIE LIKE ?'
      params.push(`%${query.txtSERIE}%`)
      hasWhere = true
    }

    if (query.txtNUMERO) {
      baseQuery += hasWhere ? ' AND v.txtNUMERO LIKE ?' : ' WHERE v.txtNUMERO LIKE ?'
      params.push(`%${query.txtNUMERO}%`)
      hasWhere = true
    }

    // Ordenar por fecha descendente
    baseQuery += ' ORDER BY v.txtFECHA_DOCUMENTO DESC, v.created_at DESC'

    // Aplicar paginación
    const page = parseInt(query.page?.toString() || '1')
    const limit = parseInt(query.limit?.toString() || '10')
    const offset = (page - 1) * limit

    // Consulta para contar el total
    const countQuery = baseQuery
      .replace(/SELECT[\s\S]*?FROM/, 'SELECT COUNT(*) as total FROM')
      .replace(/ORDER BY[\s\S]*$/, '')
    
    const totalResult = await executeQuery(countQuery, params)
    const total = totalResult[0]?.total || 0

    // Consulta paginada usando interpolación directa para LIMIT y OFFSET
    const paginatedQuery = baseQuery + ` LIMIT ${limit} OFFSET ${offset}`
    
    const ventas = await executeQuery(paginatedQuery, params)

    // Obtener detalles y pagos para cada venta
    const ventasCompletas = await Promise.all(
      ventas.map(async (venta: any) => {
        // Obtener detalles de la venta
        const detalles = await executeQuery(`
          SELECT *
          FROM venta_detalle
          WHERE idventa = ?
          ORDER BY nombreproducto
        `, [venta.idventa])

        // Obtener pagos de la venta
        const pagos = await executeQuery(`
          SELECT *
          FROM caja_ventapago
          WHERE idventa = ?
          ORDER BY fecha_pago DESC
        `, [venta.idventa])

        // Formatear la venta completa
        const ventaCompleta: any = {
          idventa: venta.idventa,
          idcliente: venta.idcliente,
          idlocal: venta.idlocal,
          estadopago: venta.estadopago,
          exportacion: venta.exportacion,
          txtSERIE: venta.txtSERIE,
          txtNUMERO: venta.txtNUMERO,
          txtID_TIPO_DOCUMENTO: venta.txtID_TIPO_DOCUMENTO,
          txtID_MONEDA: venta.txtID_MONEDA,
          referencia: venta.referencia,
          txtSUB_TOTAL: parseFloat(venta.txtSUB_TOTAL || 0),
          exonerado: parseFloat(venta.exonerado || 0),
          txtIGV: parseFloat(venta.txtIGV || 0),
          txtFECHA_DOCUMENTO: venta.txtFECHA_DOCUMENTO,
          tipo_pago: venta.tipo_pago,
          txtTOTAL: parseFloat(venta.txtTOTAL || 0),
          inafecta: parseFloat(venta.inafecta || 0),
          guia: venta.guia,
          tipoguia: venta.tipoguia,
          docmodifica_tipo: venta.docmodifica_tipo,
          docmodifica: venta.docmodifica,
          modifica_motivo: venta.modifica_motivo,
          modifica_motivod: venta.modifica_motivod,
          estado: venta.estado,
          created_at: venta.created_at,
          updated_at: venta.updated_at,
          // Información del cliente
          cliente: {
            id: venta.idcliente,
            nombre_razon_social: venta.cliente_nombre,
            numero_documento: venta.cliente_documento,
            tipo_cliente: venta.cliente_tipo
          },
          // Detalles de la venta
          detalles: detalles.map((detalle: any) => ({
            ...detalle,
            txtCANTIDAD_ARTICULO: parseFloat(detalle.txtCANTIDAD_ARTICULO || 0),
            precio: parseFloat(detalle.precio || 0),
            igv: parseFloat(detalle.igv || 0),
            subtotal: parseFloat(detalle.subtotal || 0),
            descuento: parseFloat(detalle.descuento || 0),
            importe: parseFloat(detalle.importe || 0)
          })),
          // Pagos de la venta
          pagos: pagos.map((pago: any) => ({
            ...pago,
            montosoles: parseFloat(pago.montosoles || 0),
            montodolares: parseFloat(pago.montodolares || 0)
          }))
        }

        // Agregar información del beneficiado si existe
        if (venta.beneficiado_nombres && venta.beneficiado_apellidos) {
          ventaCompleta.beneficiado_info = {
            nombres: venta.beneficiado_nombres,
            apellidos: venta.beneficiado_apellidos,
            numero_colegiatura: venta.beneficiado_colegiatura
          }
        }

        return ventaCompleta
      })
    )

    return {
      success: true,
      message: 'Ventas obtenidas exitosamente',
      data: ventasCompletas,
      total
    } as VentasResponse

  } catch (error) {
    console.error('Error al obtener ventas:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as VentasResponse
  }
})