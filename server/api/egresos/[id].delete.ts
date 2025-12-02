// server/api/egresos/[id].delete.ts
import { executeQuery, getConnection } from '../../utils/database';

export default defineEventHandler(async (event) => {
  let connection;
  try {
    const id = getRouterParam(event, 'id');
    const query = getQuery(event);
    console.log('Parámetros de consulta recibidos para eliminación:', query);
    
    // Determinar tipo de eliminación (por defecto será activa/soft delete)
    const tipoEliminacion = query.tipo === 'fisica' ? 'fisica' : 'logica';

    if (!id) {
      return {
        success: false,
        message: 'ID de egreso no proporcionado'
      };
    }

    // Verificar que el egreso existe
    const egresoExistente = await executeQuery(
      'SELECT idegreso, estado FROM egreso WHERE idegreso = ? LIMIT 1',
      [id]
    ) as any;

    if (egresoExistente.length === 0) {
      return {
        success: false,
        message: 'El egreso no existe'
      };
    }

    const egreso = egresoExistente[0];

    // Verificar que no tenga pagos asociados (para ambos tipos de eliminación)
    const pagosAsociados = await executeQuery(
      'SELECT idpago FROM pago_egreso WHERE idegreso = ? LIMIT 1',
      [id]
    ) as any;

    // Obtener conexión para transacción
    connection = await getConnection();

    // Iniciar transacción
    await connection.beginTransaction();

    try {
      if (tipoEliminacion === 'fisica') {
        // ELIMINACIÓN FÍSICA (permanente)
        console.log(`🗑️ Realizando eliminación física del egreso ${id}`);
        
        // Eliminar primero los detalles
        await connection.execute(
          'DELETE FROM detalle_egreso WHERE idegreso = ?', 
          [id]
        );

        // Eliminar el egreso permanentemente
        await connection.execute(
          'DELETE FROM egreso WHERE idegreso = ?', 
          [id]
        );

      } else {
        // ELIMINACIÓN LÓGICA (soft delete)
        console.log(`🏷️ Realizando eliminación lógica del egreso ${id}`);
        
        // Marcar como anulado en lugar de eliminar
        await connection.execute(
          'UPDATE egreso SET estado = "anulado", updated_at = NOW() WHERE idegreso = ?',
          [id]
        );
        
        // Opcional: También marcar los detalles como anulados si tienes ese campo
        // await connection.execute(
        //   'UPDATE detalle_egreso SET estado = "anulado" WHERE idegreso = ?',
        //   [id]
        // );
      }

      // Confirmar transacción
      await connection.commit();

      return {
        success: true,
        message: tipoEliminacion === 'fisica' 
          ? 'Egreso eliminado permanentemente' 
          : 'Egreso anulado exitosamente',
        data: {
          tipoEliminacion,
          id: parseInt(id)
        }
      };

    } catch (error) {
      // Revertir transacción en caso de error
      await connection.rollback();
      throw error;
    }

  } catch (error: any) {
    console.error('Error al eliminar egreso:', error);
    return {
      success: false,
      message: 'Error interno del servidor al eliminar el egreso',
      error: error.message
    };
  } finally {
    // Liberar la conexión siempre
    if (connection) {
      connection.release();
    }
  }
});