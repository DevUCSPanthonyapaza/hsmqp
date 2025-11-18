import { v4 as uuidv4 } from 'uuid'
import { executeQuery, executeQuerySingle, getConnection } from '../../../utils/database'

interface AsignarCategoriaRequest {
  colegiado_id: string
  categoria_id: string
  estado_id?: string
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
    
    console.log('Asignación de categoría - datos recibidos:', body)
    // Validar datos requeridos
    if (!body.colegiado_id || !body.categoria_id) {
      console.error('Faltan datos requeridos:', body)
      return {
        success: false,
        message: 'colegiado_id y categoria_id son requeridos'
      }
    }

    // Verificar que el colegiado existe
    const colegiado = await executeQuerySingle(`
      SELECT colegiado_id FROM colegiado_data WHERE colegiado_id = ?
    `, [body.colegiado_id])

    if (!colegiado) {
      console.error('Colegiado no encontrado:', body.colegiado_id)
      return {
        success: false,
        message: 'Colegiado no encontrado o inactivo'
      }
    }

    // Verificar que la categoría existe
    const categoria = await executeQuerySingle(`
      SELECT id, nombre, es_categoria_base FROM colegiado_categorias WHERE id = ? AND activa = 1
    `, [body.categoria_id])

    if (!categoria) {
      console.error('Categoría no encontrada:', body.categoria_id)
      return {
        success: false,
        message: 'Categoría no encontrada o inactiva'
      }
    }

    // ✅ CORRECCIÓN: Verificar solo asignaciones ACTIVAS de esta categoría
    const asignacionActivaExistente = await executeQuerySingle(`
      SELECT id FROM colegiado_asignaciones 
      WHERE colegiado_id = ? AND categoria_id = ? AND activa = 1
    `, [body.colegiado_id, body.categoria_id])

    if (asignacionActivaExistente) {
      console.error('Asignación activa existente:', asignacionActivaExistente)
      return {
        success: false,
        message: `El hermano ya tiene asignada activamente la categoría '${categoria.nombre}'. Debe desactivar la asignación anterior primero.`
      }
    }

    // Validar cuadrilla si se especifica
    if (body.cuadrilla_id) {
      const cuadrilla = await executeQuerySingle(`
        SELECT id FROM colegiado_cuadrillas WHERE id = ? AND activa = 1
      `, [body.cuadrilla_id])

      if (!cuadrilla) {
        console.error('Cuadrilla no encontrada:', body.cuadrilla_id)
        return {
          success: false,
          message: 'Cuadrilla no encontrada o inactiva'
        }
      }
    }

    // Validar instrumento si se especifica
    if (body.instrumento_id) {
      const instrumento = await executeQuerySingle(`
        SELECT id FROM colegiado_instrumentos WHERE id = ? AND activa = 1
      `, [body.instrumento_id])

      if (!instrumento) {
        console.error('Instrumento no encontrado:', body.instrumento_id)
        return {
          success: false,
          message: 'Instrumento no encontrado o inactivo'
        }
      }
    }
    // Validar estado si se especifica
    if (body.estado_id) {
      const estado = await executeQuerySingle(`
        SELECT id FROM estados WHERE id = ? AND activo = 1
      `, [body.estado_id])

      if (!estado) {
        return {
          success: false,
          message: 'Estado no encontrado o inactivo'
        }
      }
    }

    // Iniciar transacción
    connection = await getConnection()
    await connection.beginTransaction()

    try {
      // ✅ CORRECCIÓN: Si viene como objeto, procesar múltiples asignaciones
      let resultados = []
      
      // Si es un array de asignaciones, procesar cada una
      if (Array.isArray(body.categoria_id)) {
        for (const catId of body.categoria_id) {
          const resultado = await procesarAsignacionIndividual({
            ...body,
            categoria_id: catId
          }, connection)
          resultados.push(resultado)
        }
      } else {
        // Si es una sola asignación
        const resultado = await procesarAsignacionIndividual(body, connection)
        resultados.push(resultado)
      }

      await connection.commit()

      return {
        success: true,
        message: `Categoría(s) asignada(s) exitosamente`,
        data: {
          asignaciones: resultados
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

// Función auxiliar para procesar una asignación individual
async function procesarAsignacionIndividual(body: AsignarCategoriaRequest, connection: any) {
  const { colegiado_id, categoria_id, cuadrilla_id, instrumento_id, rol_especifico, estado_id, observaciones, asignado_por } = body
  
  // Verificar nuevamente si hay asignación activa (por si acaso)
  const asignacionActivaExistente = await executeQuerySingle(`
    SELECT id FROM colegiado_asignaciones 
    WHERE colegiado_id = ? AND categoria_id = ? AND activa = 1
  `, [colegiado_id, categoria_id])

  if (asignacionActivaExistente) {
    throw new Error(`Ya existe una asignación activa para esta categoría`)
  }

  // Obtener nombre de la categoría para el registro
  const categoria = await executeQuerySingle(`
    SELECT nombre FROM colegiado_categorias WHERE id = ?
  `, [categoria_id])

  // Crear nueva asignación
  const asignacionId = uuidv4()
  await executeQuery(`
    INSERT INTO colegiado_asignaciones (
      id, colegiado_id, categoria_id, cuadrilla_id, instrumento_id, 
      rol_especifico, estado_id, fecha_asignacion, activa, observaciones, asignado_por
    ) VALUES (?, ?, ?, ?, ?, ?, ?, CURRENT_DATE, 1, ?, ?)
  `, [
    asignacionId, 
    colegiado_id, 
    categoria_id,
    cuadrilla_id || null,
    instrumento_id || null,
    rol_especifico || null,
    estado_id || null,
    observaciones || `Asignación de categoría '${categoria?.nombre || categoria_id}'`,
    asignado_por || null
  ])

  return {
    asignacion_id: asignacionId,
    categoria_id: categoria_id,
    categoria_nombre: categoria?.nombre
  }
}