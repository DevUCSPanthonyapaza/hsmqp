// ~/server/api/egresos/[id].put.ts
import { getConnection } from '../../utils/database';

export default defineEventHandler(async (event) => {
  let connection;
  try {
    const id = getRouterParam(event, 'id');
    const body = await readBody(event);

    if (!id) {
      return {
        success: false,
        message: 'ID de egreso no proporcionado'
      };
    }

    // Validaciones básicas
    if (!body.tipo_documento || !body.serie || !body.numero || !body.fecha) {
      return {
        success: false,
        message: 'Tipo de documento, serie, número y fecha son requeridos'
      };
    }

    // Obtener conexión directa
    connection = await getConnection();
    
    // Deshabilitar prepared statements para esta conexión
    // Verificar que el egreso existe - usando query en lugar de execute
    const [egresoExistente] = await connection.query(
      'SELECT idegreso FROM egreso WHERE idegreso = ? LIMIT 1',
      [id]
    ) as any;

    if (egresoExistente.length === 0) {
      return {
        success: false,
        message: 'El egreso no existe'
      };
    }

    // Verificar duplicado
    const [duplicado] = await connection.query(
      'SELECT idegreso FROM egreso WHERE serie = ? AND numero = ? AND idegreso != ? LIMIT 1',
      [body.serie, body.numero, id]
    ) as any;

    if (duplicado.length > 0) {
      return {
        success: false,
        message: 'Ya existe otro egreso con la misma serie y número'
      };
    }

    // Iniciar transacción usando query simple
    await connection.query('START TRANSACTION');

    try {
      // Actualizar el egreso principal usando query
      const updateEgresoQuery = `
        UPDATE egreso SET
          tipo_documento = ?,
          serie = ?,
          numero = ?,
          fecha = ?,
          orden_compra = ?,
          observaciones = ?,
          subtotal = ?,
          igv = ?,
          total = ?,
          moneda = ?
        WHERE idegreso = ?
      `;

      await connection.query(updateEgresoQuery, [
        body.tipo_documento,
        body.serie,
        body.numero,
        body.fecha,
        body.orden_compra || null,
        body.observaciones || null,
        body.subtotal || 0,
        body.igv,
        body.total || 0,
        body.moneda || 'PEN',
        id
      ]);

      console.log('Egreso actualizado:', id);

      // Si se proporcionan detalles, eliminar los antiguos y crear los nuevos
      if (body.detalles && Array.isArray(body.detalles)) {
        // Eliminar detalles antiguos
        await connection.query('DELETE FROM detalle_egreso WHERE idegreso = ?', [id]);
        console.log('Detalles antiguos eliminados para egreso:', id);
        // Insertar nuevos detalles
        for (const detalle of body.detalles) {
          const { v4: uuidv4 } = await import('uuid');
          const iddetalle = uuidv4();
          
          const insertDetalleQuery = `
            INSERT INTO detalle_egreso (
              iddetalle, idegreso, descripcion, cantidad, precio,
              subtotal, total, igv
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
          `;

          await connection.query(insertDetalleQuery, [
            iddetalle,
            id,
            detalle.descripcion,
            detalle.cantidad,
            detalle.precio,
            detalle.subtotal || 0,
            detalle.total || 0,
            detalle.igv || 0
          ]);
        }
      }

      console.log('Detalles del egreso actualizados para egreso:', id);
      
      // Confirmar transacción
      await connection.query('COMMIT');
      console.log('Transacción confirmada para egreso:', id);

      // Obtener el egreso actualizado
      const [egresoActualizado] = await connection.query(`
        SELECT 
          e.*,
          p.razon_social as proveedor_razon_social,
          p.numero_documento as proveedor_numero_documento,
          p.tipo_documento as proveedor_tipo_documento,
          p.direccion as proveedor_direccion,
          p.telefono as proveedor_telefono,
          p.correo as proveedor_correo
        FROM egreso e
        LEFT JOIN proveedor p ON e.idproveedor = p.id
        WHERE e.idegreso = ?
      `, [id]) as any;

      console.log('Egreso actualizado obtenido:', egresoActualizado[0]);

      return {
        success: true,
        message: 'Egreso actualizado exitosamente',
        data: egresoActualizado[0]
      };

    } catch (error) {
      // Revertir transacción en caso de error
      if (connection) {
        await connection.query('ROLLBACK');
      }
      throw error;
    }

  } catch (error: any) {
    console.error('Error al actualizar egreso:', error);
    
    // Revertir transacción si hay error externo
    if (connection) {
      try {
        await connection.query('ROLLBACK');
      } catch (rollbackError) {
        console.error('Error haciendo rollback:', rollbackError);
      }
    }
    
    return {
      success: false,
      message: 'Error interno del servidor al actualizar el egreso',
      error: error.message
    };
  } finally {
    // Liberar conexión siempre
    if (connection) {
      connection.release();
    }
  }
});