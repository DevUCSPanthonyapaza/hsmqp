import { executeQuery, executeQuerySingle, getPool } from '../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  let connection: any = null
  
  try {
    const body = await readBody(event)
    
    // Validar datos requeridos
    if (!body.tipo_documento_id || !body.serie || !body.numero) {
      return {
        success: false,
        message: 'Faltan datos del documento'
      }
    }

    if (!body.detalles || body.detalles.length === 0) {
      return {
        success: false,
        message: 'Debe agregar al menos un concepto'
      }
    }

    // Obtener conexión de la pool para transacción
    const pool = getPool()
    connection = await pool.getConnection()
    await connection.beginTransaction()

    const ingresoId = uuidv4()
    const ahora = new Date().toISOString().slice(0, 19).replace('T', ' ')

    // Si es venta a público general, crear el cliente en colegiado_data
    let clienteId = body.receptor_id
    
    if (body.tipo_receptor === 'publico' && !body.receptor_id) {
      clienteId = uuidv4()
      
      // 1. Crear registro en colegiado_data como CLIENTE
      await connection.query(
        `INSERT INTO colegiado_data (
          colegiado_id,
          dni,
          nombres,
          apellidos
        ) VALUES (?, ?, ?, ?)`,
        [
          clienteId,
          body.receptor_nombre || 'Cliente',
          body.receptor_numero_documento || '00000000',
          body.receptor_apellidos || 'Sin Apellido'
        ]
      )

      // 2. Obtener ID de categoría CLIENTE
      const categoriaCliente: any = await connection.query(
        `SELECT id FROM colegiado_categorias 
         WHERE tipo_clasificacion = 'CLIENTE' 
         LIMIT 1`
      )
    }

    // 1. Insertar el ingreso principal
    await connection.query(
      `INSERT INTO ingreso (
        id, 
        tipo_documento_id,
        serie,
        numero,
        fecha_emision,
        tipo_receptor,
        receptor_id,
        receptor_tipo_documento,
        receptor_numero_documento,
        receptor_nombre,
        metodo_pago_id,
        tipo_pago,
        tipo_operacion,
        moneda,
        tipo_cambio_compra,
        tipo_cambio_venta,
        subtotal,
        igv,
        total,
        observaciones,
        estado,
        created_at,
        updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'ACTIVO', ?, ?)`,
      [
        ingresoId,
        body.tipo_documento_id,
        body.serie,
        body.numero,
        body.fecha_emision,
        body.tipo_receptor,
        clienteId, // Usar el ID del cliente creado o el receptor_id original
        body.receptor_tipo_documento || null,
        body.receptor_numero_documento || null,
        body.receptor_nombre || null,
        body.metodo_pago_id,
        body.tipo_pago,
        body.tipo_operacion,
        body.moneda || 'PEN',
        body.tipo_cambio_compra || 0,
        body.tipo_cambio_venta || 0,
        body.subtotal || 0,
        body.igv || 0,
        body.total || 0,
        body.observaciones || null,
        ahora,
        ahora
      ]
    )

    // 2. Insertar detalles del ingreso
    for (const detalle of body.detalles) {
      const detalleId = uuidv4()
      
      await connection.query(
        `INSERT INTO ingreso_detalle (
          id,
          ingreso_id,
          concepto_id,
          concepto_nombre,
          cantidad,
          precio_unitario,
          descuento,
          total,
          observacion,
          created_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
        [
          detalleId,
          ingresoId,
          detalle.concepto_id,
          detalle.concepto_nombre || "",
          detalle.cantidad,
          detalle.precio_unitario,
          detalle.descuento || 0,
          detalle.total,
          detalle.observacion || null,
          ahora
        ]
      )

      // Si el detalle tiene hermanos asociados (pago grupal de cuotas)
      if (detalle.hermanos && detalle.hermanos.length > 0) {
        for (const hermanoId of detalle.hermanos) {
          await connection.query(
            `INSERT INTO ingreso_detalle_hermano (
              id,
              detalle_id,
              hermano_id,
              created_at
            ) VALUES (?, ?, ?, ?)`,
            [uuidv4(), detalleId, hermanoId || "", ahora]
          )
        }
      }
    }

    // 3. Actualizar estado de hermanos si es pago de cuota
    let hermanosActualizados = 0
    const esCuota = body.tipo_operacion === 'CUOTA'
    
    if (esCuota && body.hermanos_ids && body.hermanos_ids.length > 0) {
      // Actualizar estado a ACTIVO si estaban SUSPENDIDOS
      const result = await connection.query(
        `UPDATE colegiado_data 
         SET estado = 'ACTIVO', 
             updated_at = ?
         WHERE colegiado_id IN (?) 
         AND estado = 'SUSPENDIDO'`,
        [ahora, body.hermanos_ids]
      )
      
      hermanosActualizados = result[0].affectedRows || 0

      // Registrar el pago en histórico de hermano_cuota
      for (const hermanoId of body.hermanos_ids) {
        await connection.query(
          `INSERT INTO hermano_cuota (
            id,
            hermano_id,
            ingreso_id,
            tipo_cuota,
            monto,
            fecha_pago,
            created_at
          ) VALUES (?, ?, ?, ?, ?, ?, ?)`,
          [
            uuidv4(),
            hermanoId,
            ingresoId,
            'ORDINARIA', // Esto podría venir del concepto
            body.total / body.hermanos_ids.length,
            body.fecha_emision,
            ahora
          ]
        )
      }
    }

    // 4. Commit de la transacción
    await connection.commit()

    // 5. Obtener el ingreso completo para retornar
    const ingresoCreado = await executeQuerySingle(
      `SELECT 
        i.*,
        td.codigo as tipo_documento_codigo,
        td.nombre as tipo_documento_nombre,
        mp.nombre as metodo_pago_nombre
       FROM ingreso i
       LEFT JOIN tipo_documento_ingreso td ON i.tipo_documento_id = td.id
       LEFT JOIN metodo_pago mp ON i.metodo_pago_id = mp.id
       WHERE i.id = ?`,
      [ingresoId]
    )

    return {
      success: true,
      message: 'Ingreso creado exitosamente',
      data: {
        ...ingresoCreado,
        hermanos_actualizados: hermanosActualizados
      }
    }
  } catch (err: any) {
    // Rollback en caso de error
    if (connection) {
      await connection.rollback()
    }
    
    console.error('Error en POST /api/ingresos:', err)
    return {
      success: false,
      message: err.message || 'Error al crear el ingreso'
    }
  } finally {
    if (connection) {
      connection.release()
    }
  }
})
