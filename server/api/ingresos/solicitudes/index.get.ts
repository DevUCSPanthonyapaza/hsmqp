// server/api/ingresos/solicitudes-aprobacion/index.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const {
      estado = 'pendiente',
      tipo,
      fecha_inicio,
      fecha_fin,
      page = '1',
      limit = '20'
    } = query

    const pageNum = parseInt(page as string)
    const limitNum = parseInt(limit as string)
    const offset = (pageNum - 1) * limitNum

    // Construir consulta base
    let whereConditions = ['1=1']
    const params: any[] = []

    if (estado && estado !== 'todos') {
      whereConditions.push('sa.estado = ? COLLATE utf8mb4_unicode_ci')
      params.push(estado)
    }

    if (tipo) {
      whereConditions.push('sa.tipo = ? COLLATE utf8mb4_unicode_ci')
      params.push(tipo)
    }

    if (fecha_inicio) {
      whereConditions.push('DATE(sa.fecha_solicitud) >= ?')
      params.push(fecha_inicio)
    }

    if (fecha_fin) {
      whereConditions.push('DATE(sa.fecha_solicitud) <= ?')
      params.push(fecha_fin)
    }

    const whereClause = whereConditions.join(' AND ')

    // Consulta para contar total
    const countSql = `
      SELECT COUNT(*) as total 
      FROM ingreso_solicitudes_aprobacion sa
      WHERE ${whereClause}
    `

    const countResult = await executeQuery(countSql, params)
    const total = countResult && countResult[0] ? countResult[0].total : 0

    // Consulta principal con COLLATE explícito en los JOINs
    const sql = `
      SELECT 
        sa.id,
        sa.tipo,
        sa.estado,
        sa.fecha_solicitud,
        sa.fecha_aprobacion,
        sa.fecha_rechazo,
        sa.justificacion,
        sa.motivo_rechazo,
        sa.hermano_id,
        sa.hermano_nombre,
        sa.hermano_documento,
        sa.hermano_estado,
        sa.cuadrilla_id,
        sa.categoria_id,
        sa.hermanos_data,
        sa.datos_documento,
        sa.solicitante_id,
        sa.aprobador_id,
        cd.nombres as solicitante_nombres,
        cd.apellidos as solicitante_apellidos,
        u.name as aprobador_nombre,
        cc.nombre as categoria_nombre,
        ccu.nombre as cuadrilla_nombre
      FROM ingreso_solicitudes_aprobacion sa
      LEFT JOIN colegiado_data cd ON sa.solicitante_id = cd.colegiado_id COLLATE utf8mb4_unicode_ci
      LEFT JOIN users u ON sa.aprobador_id = u.id COLLATE utf8mb4_unicode_ci
      LEFT JOIN colegiado_categorias cc ON sa.categoria_id = cc.id COLLATE utf8mb4_unicode_ci
      LEFT JOIN colegiado_cuadrillas ccu ON sa.cuadrilla_id = ccu.id COLLATE utf8mb4_unicode_ci
      WHERE ${whereClause}
      ORDER BY sa.fecha_solicitud DESC
      LIMIT ${limitNum} OFFSET ${offset}
    `

    const solicitudes = await executeQuery(sql, params)

    // Procesar datos para el frontend
    const solicitudesProcesadas = solicitudes.map((solicitud: any) => {
      // Manejar parsing seguro de JSON
      let hermanosData = []
      let datosDocumento = {}
      
      try {
        hermanosData = solicitud.hermanos_data ? JSON.parse(solicitud.hermanos_data) : []
      } catch (e) {
        console.warn('Error parseando hermanos_data:', e)
        hermanosData = []
      }
      
      try {
        datosDocumento = solicitud.datos_documento ? JSON.parse(solicitud.datos_documento) : {}
      } catch (e) {
        console.warn('Error parseando datos_documento:', e)
        datosDocumento = {}
      }

      return {
        id: solicitud.id,
        tipo: solicitud.tipo,
        estado: solicitud.estado,
        fecha_solicitud: solicitud.fecha_solicitud,
        fecha_aprobacion: solicitud.fecha_aprobacion,
        fecha_rechazo: solicitud.fecha_rechazo,
        justificacion: solicitud.justificacion,
        motivo_rechazo: solicitud.motivo_rechazo,
        solicitante_id: solicitud.solicitante_id,
        solicitante_nombre: solicitud.hermano_nombre || `${solicitud.solicitante_nombres || ''} ${solicitud.solicitante_apellidos || ''}`.trim() || 'N/A',
        solicitante_documento: solicitud.hermano_documento || 'N/A',
        tipo_operacion: datosDocumento.tipo_operacion || 'Cuota Ordinaria',
        monto_total: datosDocumento.monto_total || 0,
        hermanos_afectados: hermanosData,
        categoria_nombre: solicitud.categoria_nombre,
        cuadrilla_nombre: solicitud.cuadrilla_nombre,
        revisor_nombre: solicitud.aprobador_nombre,
        comentarios_revisor: solicitud.motivo_rechazo,
        fecha_revision: solicitud.fecha_aprobacion || solicitud.fecha_rechazo
      }
    })

    return {
      success: true,
      data: solicitudesProcesadas,
      pagination: {
        page: pageNum,
        limit: limitNum,
        total,
        totalPages: Math.ceil(total / limitNum)
      }
    }

  } catch (error: any) {
    console.error('Error al obtener solicitudes de aprobación:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      data: { message: error.message }
    })
  }
})