// server/api/eventos/asistencias/[id].delete.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID de la asistencia es requerido'
      }
    }

    // Verificar que la asistencia existe
    const asistenciaExistente = await executeQuery(
      `SELECT 
        ea.id,
        ea.evento_id,
        ea.hermano_id,
        cd.nombres,
        cd.apellidos,
        e.asunto as evento_nombre
      FROM eventos_asistencias ea
      JOIN colegiado_data cd ON ea.hermano_id = cd.colegiado_id
      JOIN eventos e ON ea.evento_id = e.id
      WHERE ea.id = ?`,
      [id]
    )

    if (asistenciaExistente.length === 0) {
      return {
        success: false,
        message: 'Registro de asistencia no encontrado'
      }
    }

    const asistencia = asistenciaExistente[0]
    const nombreHermano = `${asistencia.nombres} ${asistencia.apellidos}`

    // Eliminar la asistencia
    await executeQuery(
      'DELETE FROM eventos_asistencias WHERE id = ?',
      [id]
    )

    // Actualizar contador de asistentes del evento
    await executeQuery(`
      UPDATE eventos 
      SET asistentes_confirmados = (
        SELECT COUNT(*) FROM eventos_asistencias
        WHERE evento_id = ? AND asistencia = 1
      ),
      updated_at = NOW()
      WHERE id = ?
    `, [asistencia.evento_id, asistencia.evento_id])

    // Obtener el nuevo conteo de asistentes
    const nuevoConteo = await executeQuery(
      'SELECT asistentes_confirmados FROM eventos WHERE id = ?',
      [asistencia.evento_id]
    )

    console.log(`Asistencia eliminada: ${nombreHermano} del evento ${asistencia.evento_nombre}`)

    return {
      success: true,
      message: `Asistencia de ${nombreHermano} eliminada exitosamente`,
      data: {
        asistencia_eliminada: id,
        hermano: nombreHermano,
        evento_id: asistencia.evento_id,
        asistentes_confirmados: nuevoConteo[0]?.asistentes_confirmados || 0
      }
    }

  } catch (error: any) {
    console.error('Error al eliminar asistencia:', error)
    return {
      success: false,
      message: 'Error interno del servidor al eliminar la asistencia',
      error: error.message
    }
  }
})