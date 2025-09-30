import { executeQuerySingle, executeQuery } from '../../utils/database'
import type { ColegiadoResponse, ColegiadoCompleto } from '~/shared/types/colegiado'

export default defineEventHandler(async (event) => {
  try {
    const colegiadoId = getRouterParam(event, 'id')

    if (!colegiadoId) {
      return {
        success: false,
        message: 'ID de colegiado requerido'
      } as ColegiadoResponse
    }

    // Obtener datos principales
    const auth = await executeQuerySingle(`
      SELECT * FROM colegiado_auth WHERE id = ?
    `, [colegiadoId])

    if (!auth) {
      return {
        success: false,
        message: 'Colegiado no encontrado'
      } as ColegiadoResponse
    }

    const data = await executeQuerySingle(`
      SELECT * FROM colegiado_data WHERE colegiado_id = ?
    `, [colegiadoId])

    const residencia = await executeQuerySingle(`
      SELECT * FROM colegiado_residencia WHERE colegiado_id = ?
    `, [colegiadoId])

    const trabajo = await executeQuerySingle(`
      SELECT * FROM colegiado_trabajo WHERE colegiado_id = ?
    `, [colegiadoId])

    const estado = await executeQuerySingle(`
      SELECT * FROM colegiado_estado WHERE colegiado_id = ?
    `, [colegiadoId])

    const colegiacion = await executeQuerySingle(`
      SELECT * FROM colegiado_colegiacion WHERE colegiado_id = ?
    `, [colegiadoId])

    // Obtener datos múltiples
    const familia = await executeQuery(`
      SELECT * FROM colegiado_familia WHERE colegiado_id = ?
    `, [colegiadoId])

    const estudios = await executeQuery(`
      SELECT * FROM colegiado_estudios WHERE colegiado_id = ?
    `, [colegiadoId])

    const deportes = await executeQuery(`
      SELECT * FROM colegiado_deportes WHERE colegiado_id = ?
    `, [colegiadoId])

    const colegiadoCompleto: ColegiadoCompleto = {
      auth,
      data,
      residencia,
      trabajo,
      estado,
      colegiacion,
      familia,
      estudios,
      deportes
    }

    return {
      success: true,
      message: 'Colegiado obtenido exitosamente',
      data: colegiadoCompleto
    } as ColegiadoResponse

  } catch (error) {
    console.error('Error al obtener colegiado:', error)
    return {
      success: false,
      message: 'Error interno del servidor'
    } as ColegiadoResponse
  }
})