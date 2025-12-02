//server/api/ingresos/[id].get.ts
import { executeQuerySingle, executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID del ingreso es requerido'
      }
    }

    // Obtener el ingreso principal - CORREGIDO
    const ingreso: any = await executeQuerySingle(
      `SELECT 
        i.id,
        i.tipo_documento_id,
        tdi.nombre as tipo_documento,
        tdi.codigo as tipo_documento_codigo,
        i.serie,
        i.numero,
        i.fecha_emision,
        i.tipo_receptor,
        i.receptor_id,
        i.receptor_tipo_documento,
        i.receptor_numero_documento,
        i.receptor_nombre,
        i.metodo_pago_id,
        mp.nombre as metodo_pago,
        i.tipo_pago,
        i.tipo_operacion,
        i.moneda,
        i.tipo_cambio_compra,
        i.tipo_cambio_venta,
        i.subtotal,
        i.igv,
        i.total as total_soles,
        i.estado,
        i.observaciones,
        i.created_at
      FROM ingreso i
      LEFT JOIN tipo_documento_ingreso tdi ON i.tipo_documento_id = tdi.id
      LEFT JOIN metodo_pago mp ON i.metodo_pago_id = mp.id
      WHERE i.id = ?`,
      [id]
    )

    if (!ingreso) {
      return {
        success: false,
        message: 'Ingreso no encontrado'
      }
    }

    // Obtener los detalles del ingreso - CORREGIDO (sin tabla concepto)
    const detalles: any[] = await executeQuery(
      `SELECT 
        id.id,
        id.concepto_id,
        id.concepto_nombre as concepto_nombre,
        id.cantidad,
        id.precio_unitario,
        i.moneda,
        i.tipo_cambio_venta as tipo_cambio,
        id.descuento,
        id.total,
        id.observacion as descripcion
      FROM ingreso_detalle id
      LEFT JOIN ingreso i ON id.ingreso_id = i.id
      WHERE id.ingreso_id = ?
      ORDER BY id.id ASC`,
      [id]
    )

    // Obtener hermanos relacionados (si es tipo grupo)
    const hermanos: any[] = await executeQuery(
      `SELECT 
        h.colegiado_id,
        h.codigo,
        h.nombres,
        h.apellidos,
        h.dni
      FROM ingreso_detalle_hermano idh
      INNER JOIN colegiado_data h ON idh.hermano_id = h.colegiado_id
      INNER JOIN ingreso_detalle id ON idh.detalle_id = id.id
      WHERE id.ingreso_id = ?`,
      [id]
    )

    // Obtener información adicional del receptor si es hermano
    let receptorInfo = null
    if (ingreso.tipo_receptor === 'hermano' && ingreso.receptor_id) {
      receptorInfo = await executeQuerySingle(
        `SELECT 
          colegiado_id,
          codigo,
          nombres,
          apellidos,
          dni,
          direccion,
          celular,
          email
        FROM colegiado_data
        WHERE colegiado_id = ?`,
        [ingreso.receptor_id]
      )
    }

    // Preparar datos del receptor
    const receptor = receptorInfo ? {
      codigo: receptorInfo.codigo,
      tipo_documento: ingreso.receptor_tipo_documento,
      numero_documento: ingreso.receptor_numero_documento,
      nombres: receptorInfo.nombres,
      apellidos: receptorInfo.apellidos,
      direccion: receptorInfo.direccion
    } : {
      tipo_documento: ingreso.receptor_tipo_documento,
      numero_documento: ingreso.receptor_numero_documento,
      nombres: ingreso.receptor_nombre?.split(' ')[0] || '',
      apellidos: ingreso.receptor_nombre?.split(' ').slice(1).join(' ') || '',
      direccion: ''
    }

    return {
      success: true,
      data: {
        ...ingreso,
        detalles,
        hermanos,
        receptor,
        aplicaIGV: ingreso.igv > 0,
        tipo_cambio: ingreso.tipo_cambio || 1
      }
    }
  } catch (err: any) {
    console.error('Error en GET /api/ingresos/[id]:', err)
    return {
      success: false,
      message: err.message || 'Error al obtener el detalle del ingreso'
    }
  }
})