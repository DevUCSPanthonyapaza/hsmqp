import { v4 as uuidv4 } from 'uuid'
import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')
    const body = await readBody(event)

    if (!id) {
      return {
        success: false,
        message: 'ID de solicitud requerido'
      }
    }

    if (!body.usuario_id) {
      return {
        success: false,
        message: 'ID del usuario que convierte es requerido'
      }
    }

    // Obtener solicitud completa
    const solicitud = await executeQuery(
      'SELECT * FROM egreso_solicitudes WHERE id = ?',
      [id]
    )

    if (solicitud.length === 0) {
      return {
        success: false,
        message: 'Solicitud no encontrada'
      }
    }

    const sol = solicitud[0]

    // Validar que la solicitud esté aprobada
    if (sol.estado !== 'aprobado') {
      return {
        success: false,
        message: 'Solo se pueden convertir solicitudes aprobadas'
      }
    }

    // Validar que tenga los datos necesarios
    if (!sol.proveedor_id && !sol.proveedor_nombre) {
      return {
        success: false,
        message: 'La solicitud debe tener un proveedor asociado'
      }
    }

    if (!sol.tipo_gasto || !sol.categoria) {
      return {
        success: false,
        message: 'La solicitud debe tener tipo de gasto y categoría'
      }
    }

    await executeQuery('START TRANSACTION')

    try {
      const idEgreso = uuidv4()
      
      // Generar serie y número para el egreso
      const year = new Date().getFullYear()
      const month = String(new Date().getMonth() + 1).padStart(2, '0')
      const serie = `SOL-${year}${month}`
      
      const countResult = await executeQuery(
        'SELECT COUNT(*) as total FROM egreso WHERE serie = ?',
        [serie]
      )
      const count = countResult[0]?.total || 0
      const numero = String(count + 1).padStart(6, '0')

      // Crear egreso desde solicitud
      await executeQuery(`
        INSERT INTO egreso (
          idegreso, idproveedor, tipo_documento, serie, numero, fecha, fecha_vencimiento,
          orden_compra, observaciones, subtotal, igv, total, moneda, estado,
          tipo_gasto, categoria, metodo_pago, saldo
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        idEgreso,
        sol.proveedor_id || null,
        body.tipo_documento || 'FACTURA',
        serie,
        numero,
        body.fecha_emision || new Date().toISOString().split('T')[0],
        body.fecha_vencimiento || null,
        sol.codigo, // Orden de compra = código de solicitud
        `Generado desde solicitud ${sol.codigo}\n\n${sol.descripcion || ''}`,
        body.subtotal || (sol.monto_total / 1.18), // Subtotal sin IGV
        body.igv || (sol.monto_total - (sol.monto_total / 1.18)), // IGV
        sol.monto_total,
        sol.moneda,
        'pendiente',
        sol.tipo_gasto,
        sol.categoria,
        sol.metodo_pago || 'transferencia',
        sol.monto_total
      ])

      // Crear detalle del egreso
      const idDetalle = uuidv4()
      await executeQuery(`
        INSERT INTO detalle_egreso (
          iddetalle, idegreso, descripcion, cantidad, precio, igv, subtotal, total
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        idDetalle,
        idEgreso,
        sol.descripcion || `Solicitud ${sol.codigo}`,
        1,
        body.subtotal || (sol.monto_total / 1.18),
        body.igv || (sol.monto_total - (sol.monto_total / 1.18)),
        body.subtotal || (sol.monto_total / 1.18),
        sol.monto_total
      ])

      // Actualizar solicitud
      await executeQuery(`
        UPDATE egreso_solicitudes
        SET 
          estado = 'convertido',
          updated_at = CURRENT_TIMESTAMP
        WHERE id = ?
      `, [id])

      // Registrar en log de actividades
      await executeQuery(`
        INSERT INTO actividades_log (
          id, tabla, registro_id, accion, usuario_id, descripcion
        ) VALUES (UUID(), 'egreso_solicitudes', ?, 'conversion', ?, ?)
      `, [
        id,
        body.usuario_id,
        `Solicitud ${sol.codigo} convertida a egreso ${serie}-${numero}`
      ])

      // Crear notificación para el solicitante
      await executeQuery(`
        INSERT INTO notificaciones (
          id, usuario_id, titulo, mensaje, tipo, referencia_tabla, referencia_id
        ) VALUES (UUID(), ?, ?, ?, 'exito', 'egreso', ?)
      `, [
        sol.solicitante_id,
        'Solicitud Convertida a Egreso',
        `Tu solicitud ${sol.codigo} ha sido convertida al egreso ${serie}-${numero}`,
        idEgreso
      ])

      await executeQuery('COMMIT')

      // Obtener el egreso creado
      const egresoCreado = await executeQuery(
        'SELECT * FROM egreso WHERE idegreso = ?',
        [idEgreso]
      )

      return {
        success: true,
        message: 'Solicitud convertida a egreso exitosamente',
        data: {
          solicitud_id: id,
          egreso_id: idEgreso,
          egreso: egresoCreado[0],
          numero_documento: `${serie}-${numero}`
        }
      }

    } catch (error) {
      await executeQuery('ROLLBACK')
      throw error
    }

  } catch (error: any) {
    console.error('Error al convertir solicitud a egreso:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})
