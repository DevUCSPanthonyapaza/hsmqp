import { v4 as uuidv4 } from 'uuid'
import { executeQuery, executeQuerySingle, getConnection } from '../../../utils/database'

interface AsignarCategoriaRequest {
  colegiado_id: string
  categoria_id: string
  cuadrilla_id?: string
  instrumento_id?: string
  rol_especifico?: string
  observaciones?: string
  asignado_por?: string
}

export default defineEventHandler(async (event) => {
  let connection: any = null
  
  try {
    const body = await readBody<AsignarCategoriaRequest>(event)
    
    // Validar datos requeridos
    if (!body.colegiado_id || !body.categoria_id) {
      return {
        success: false,
        message: 'colegiado_id y categoria_id son requeridos'
      }
    }

    // Verificar que el colegiado existe
    const colegiado = await executeQuerySingle(`
      SELECT id FROM colegiado_auth WHERE id = ? AND active = 1
    `, [body.colegiado_id])

    if (!colegiado) {
      return {
        success: false,
        message: 'Colegiado no encontrado o inactivo'
      }
    }

    // Verificar que la categoría existe
    const categoria = await executeQuerySingle(`
      SELECT id, nombre, es_especializacion FROM colegiado_categorias WHERE id = ? AND activa = 1
    `, [body.categoria_id])

    if (!categoria) {
      return {
        success: false,
        message: 'Categoría no encontrada o inactiva'
      }
    }

    // Verificar si ya tiene esta asignación activa
    const asignacionExistente = await executeQuerySingle(`
      SELECT id FROM colegiado_asignaciones 
      WHERE colegiado_id = ? AND categoria_id = ? AND activa = 1
    `, [body.colegiado_id, body.categoria_id])

    if (asignacionExistente) {
      return {
        success: false,
        message: `El hermano ya tiene asignada la categoría '${categoria.nombre}'`
      }
    }

    // Validar cuadrilla si se especifica
    if (body.cuadrilla_id) {
      const cuadrilla = await executeQuerySingle(`
        SELECT id FROM colegiado_cuadrillas WHERE id = ? AND activa = 1
      `, [body.cuadrilla_id])

      if (!cuadrilla) {
        return {
          success: false,
          message: 'Cuadrilla no encontrada o inactiva'
        }
      }
    }

    // Validar instrumento si se especifica
    if (body.instrumento_id) {
      const instrumento = await executeQuerySingle(`
        SELECT id FROM colegiado_instrumentos WHERE id = ? AND activo = 1
      `, [body.instrumento_id])

      if (!instrumento) {
        return {
          success: false,
          message: 'Instrumento no encontrado o inactivo'
        }
      }
    }

    // Iniciar transacción
    connection = await getConnection()
    await connection.beginTransaction()

    try {
      // Crear nueva asignación
      const asignacionId = uuidv4()
      await executeQuery(`
        INSERT INTO colegiado_asignaciones (
          id, colegiado_id, categoria_id, cuadrilla_id, instrumento_id, 
          rol_especifico, fecha_asignacion, activa, observaciones, asignado_por
        ) VALUES (?, ?, ?, ?, ?, ?, CURRENT_DATE, 1, ?, ?)
      `, [
        asignacionId, 
        body.colegiado_id, 
        body.categoria_id,
        body.cuadrilla_id || null,
        body.instrumento_id || null,
        body.rol_especifico || null,
        body.observaciones || `Asignación de categoría '${categoria.nombre}'`,
        body.asignado_por || null
      ])

      await connection.commit()

      return {
        success: true,
        message: `Categoría '${categoria.nombre}' asignada exitosamente`,
        data: {
          asignacion_id: asignacionId
        }
      }

    } catch (error) {
      await connection.rollback()
      throw error
    }

  } catch (error) {
    console.error('Error al asignar categoría:', error)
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