import { executeQuery, executeQuerySingle, getConnection } from '../../../utils/database'

interface FinalizarAsignacionRequest {
  observaciones?: string
  finalizado_por?: string
}

export default defineEventHandler(async (event) => {
  let connection: any = null
  
  try {
    const asignacionId = getRouterParam(event, 'id')
    const body = await readBody<FinalizarAsignacionRequest>(event)

    if (!asignacionId) {
      return {
        success: false,
        message: 'ID de asignación requerido'
      }
    }

    // Verificar que la asignación existe y está activa
    const asignacion = await executeQuerySingle(`
      SELECT 
        a.id, 
        a.colegiado_id,
        a.categoria_id,
        c.nombre as categoria_nombre,
        c.es_categoria_base
      FROM colegiado_asignaciones a
      JOIN colegiado_categorias c ON a.categoria_id = c.id
      WHERE a.id = ? AND a.activa = 1
    `, [asignacionId])

    if (!asignacion) {
      return {
        success: false,
        message: 'Asignación no encontrada o ya finalizada'
      }
    }

    // No permitir finalizar categorías base (aspirantes)
    if (asignacion.es_categoria_base === 1) {
      return {
        success: false,
        message: 'No se puede finalizar una categoría base. Los hermanos siempre deben mantener su categoría de aspirante.'
      }
    }

    // Iniciar transacción
    connection = await getConnection()
    await connection.beginTransaction()

    try {
      // Finalizar la asignación
      await executeQuery(`
        UPDATE colegiado_asignaciones 
        SET 
          fecha_fin = CURRENT_DATE,
          activa = 0,
          observaciones = CONCAT(
            COALESCE(observaciones, ''), 
            CASE WHEN observaciones IS NOT NULL THEN ' | ' ELSE '' END,
            'Finalizada el ', CURRENT_DATE, 
            CASE WHEN ? IS NOT NULL THEN CONCAT(' - ', ?) ELSE '' END
          ),
          updated_at = CURRENT_TIMESTAMP
        WHERE id = ?
      `, [
        body.observaciones || null,
        body.observaciones || null,
        asignacionId
      ])

      await connection.commit()

      return {
        success: true,
        message: `Asignación de categoría '${asignacion.categoria_nombre}' finalizada exitosamente`
      }

    } catch (error) {
      await connection.rollback()
      throw error
    }

  } catch (error) {
    console.error('Error al finalizar asignación:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    }
  } finally {
    if (connection) {
      connection.release()
    }
  }
})