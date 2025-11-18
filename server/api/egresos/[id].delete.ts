import { executeQuery } from '../../utils/database';

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id');

    if (!id) {
      return {
        success: false,
        message: 'ID de egreso no proporcionado'
      };
    }

    // Verificar que el egreso existe
    const egresoExistente = await executeQuery(
      'SELECT idegreso FROM egreso WHERE idegreso = ? LIMIT 1',
      [id]
    ) as any;

    if (egresoExistente.length === 0) {
      return {
        success: false,
        message: 'El egreso no existe'
      };
    }

    // Verificar que no tenga pagos asociados
    const pagosAsociados = await executeQuery(
      'SELECT idpago FROM pago_egreso WHERE idegreso = ? LIMIT 1',
      [id]
    ) as any;

    if (pagosAsociados.length > 0) {
      return {
        success: false,
        message: 'No se puede eliminar el egreso porque tiene pagos asociados'
      };
    }

    // Iniciar transacción
    await executeQuery('START TRANSACTION');

    try {
      // Eliminar primero los detalles
      await executeQuery('DELETE FROM detalle_egreso WHERE idegreso = ?', [id]);

      // Eliminar el egreso
      await executeQuery('DELETE FROM egreso WHERE idegreso = ?', [id]);

      // Confirmar transacción
      await executeQuery('COMMIT');

      return {
        success: true,
        message: 'Egreso eliminado exitosamente'
      };

    } catch (error) {
      // Revertir transacción en caso de error
      await executeQuery('ROLLBACK');
      throw error;
    }

  } catch (error: any) {
    console.error('Error al eliminar egreso:', error);
    return {
      success: false,
      message: 'Error interno del servidor al eliminar el egreso',
      error: error.message
    };
  }
});
