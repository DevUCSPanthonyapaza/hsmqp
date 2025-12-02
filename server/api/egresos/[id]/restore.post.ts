// server/api/egresos/[id]/restore.post.ts
import { executeQuery } from '../../../utils/database';

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id');

    if (!id) {
      return {
        success: false,
        message: 'ID de egreso no proporcionado'
      };
    }

    // Verificar que el egreso existe y está anulado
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

    if (egreso.estado !== 'anulado') {
      return {
        success: false,
        message: 'El egreso no está anulado, no se puede restaurar'
      };
    }

    // Restaurar el egreso
    await executeQuery(
      'UPDATE egreso SET estado = "pendiente", fecha_anulacion = NULL WHERE idegreso = ?',
      [id]
    );

    return {
      success: true,
      message: 'Egreso restaurado exitosamente',
      data: {
        id: parseInt(id),
        estado: 'pendiente'
      }
    };

  } catch (error: any) {
    console.error('Error al restaurar egreso:', error);
    return {
      success: false,
      message: 'Error interno del servidor al restaurar el egreso',
      error: error.message
    };
  }
});