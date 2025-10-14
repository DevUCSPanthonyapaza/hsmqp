import { executeQuerySingle, executeQuery } from '../../utils/database'
import type { ColegiadoResponse, ColegiadoCompleto } from '~/shared/types/colegiado'

export default defineEventHandler(async (event) => {
  try {
    const searchParam = getRouterParam(event, 'id')

    if (!searchParam) {
      return {
        success: false,
        message: 'ID de colegiado requerido'
      } as ColegiadoResponse
    }

    // Buscar primero en colegiado_auth por ID (UUID)
    let auth = await executeQuerySingle(`
      SELECT * FROM colegiado_auth WHERE id = ?
    `, [searchParam])

    // Si no se encuentra por UUID, buscar por DNI o código en colegiado_data
    let colegiadoId = searchParam
    if (!auth) {
      const dataByDniOrCodigo = await executeQuerySingle(`
        SELECT colegiado_id FROM colegiado_data 
        WHERE dni = ? OR codigo = ?
      `, [searchParam, searchParam])
      
      if (dataByDniOrCodigo) {
        colegiadoId = dataByDniOrCodigo.colegiado_id
        auth = await executeQuerySingle(`
          SELECT * FROM colegiado_auth WHERE id = ?
        `, [colegiadoId])
      }
    }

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

    // Obtener asignaciones de hermano (categorías, cuadrillas, instrumentos)
    const asignaciones = await executeQuery(`
      SELECT 
        a.id,
        a.categoria_id,
        c.nombre as categoria_nombre,
        c.descripcion as categoria_descripcion,
        c.es_categoria_base,
        c.es_especializacion,
        a.cuadrilla_id,
        cu.nombre as cuadrilla_nombre,
        cu.numero_cuadrilla,
        a.instrumento_id,
        i.nombre as instrumento_nombre,
        i.tipo_instrumento,
        a.rol_especifico,
        a.fecha_asignacion,
        a.fecha_fin,
        a.activa,
        a.observaciones
      FROM colegiado_asignaciones a
      JOIN colegiado_categorias c ON a.categoria_id = c.id
      LEFT JOIN colegiado_cuadrillas cu ON a.cuadrilla_id = cu.id
      LEFT JOIN colegiado_instrumentos i ON a.instrumento_id = i.id
      WHERE a.colegiado_id = ? AND a.activa = 1
      ORDER BY a.fecha_asignacion DESC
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
      deportes,
      asignaciones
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