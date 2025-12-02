/**
 * GET /api/secretaria/documentos
 * Listar documentos/procesos con filtros y paginación OPCIONAL
 */

import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    console.log('🔍 Iniciando consulta de documentos...')
    const query = getQuery(event)
    console.log('📋 Query parameters:', query)

    const {
      estado,
      prioridad,
      documento_tipo_id,
      fecha_desde,
      fecha_hasta,
      folio,
      page = '1',
      limit = '1000', // Límite por defecto más alto para dashboard
      incluir_detalles
    } = query
    console.log('🔢 Parámetros extraídos:', {
      estado,
      prioridad,
      documento_tipo_id,
      fecha_desde,
      fecha_hasta,
      folio,
      page,
      limit,
      incluir_detalles
    })
    
    const pageNum = parseInt(page as string)
    const limitNum = parseInt(limit as string)
    const offset = (pageNum - 1) * limitNum

    // CONSTRUIR CONSULTA BASE
    let whereConditions = []
    let params = []
    whereConditions.push('1 = ?')
    params.push(1)
    if (estado) {
      whereConditions.push('d.estado = ?')
      params.push(estado)
    }

    if (prioridad) {
      whereConditions.push('d.prioridad = ?')
      params.push(prioridad)
    }

    if (documento_tipo_id) {
      whereConditions.push('d.documento_tipo_id = ?')
      params.push(parseInt(documento_tipo_id as string))
    }

    if (fecha_desde) {
      whereConditions.push('d.fecha_solicitud >= ?')
      params.push(fecha_desde)
    }

    if (fecha_hasta) {
      whereConditions.push('d.fecha_solicitud <= ?')
      params.push(fecha_hasta)
    }

    if (folio) {
      whereConditions.push('d.folio LIKE ?')
      params.push(`%${folio}%`)
    }

    const whereClause = whereConditions.length > 0 
      ? `WHERE ${whereConditions.join(' AND ')}` 
      : ''

    // CONSULTA BASE SQL
    const baseSql = `
      FROM secretaria_documentos d
      INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
      LEFT JOIN colegiado_data h ON d.solicitante_id = h.colegiado_id
      LEFT JOIN secretaria_flujos_pasos fp ON d.paso_actual_id = fp.id
      LEFT JOIN users u ON d.usuario_asignado_id = u.id
      ${whereClause}
    `

    // 1. CONSULTA COUNT - SIN PAGINACIÓN
    const countSql = `SELECT COUNT(*) as total ${baseSql}`
    console.log('📊 SQL Count:', countSql)
    console.log('🔢 Params COUNT:', params)

    const countResult = await executeQuery(countSql, params)
    console.log('📈 Resultado COUNT:', countResult)

    const total = countResult && countResult.length > 0 && countResult[0].total ? countResult[0].total : 0
    console.log('🔢 Total documentos:', total)

    // 2. CONSULTA PRINCIPAL - CON PAGINACIÓN OPCIONAL
    const selectSql = `
      SELECT 
        d.id,
        d.folio,
        d.asunto,
        d.descripcion,
        d.estado,
        d.prioridad,
        d.fecha_solicitud,
        d.fecha_vencimiento,
        d.paso_actual_id,
        d.documento_tipo_id,
        d.solicitante_id,
        d.created_at,
        d.updated_at,
        dt.nombre as tipo_documento,
        dt.icono as tipo_icono,
        dt.color as tipo_color,
        h.colegiado_id as solicitante_colegiado,
        h.nombres as solicitante,
        u.id as usuario_asignado_id,
        u.name as usuario_asignado,
        fp.nombre as paso_actual
      ${baseSql}
      AND d.estado != 'eliminado'
      ORDER BY d.created_at DESC 
      ${limitNum < 1000 ? `LIMIT ${limitNum} OFFSET ${offset}` : ''}
    `

    console.log('📊 SQL Principal:', selectSql)
    console.log('🔢 Params SELECT:', params)

    const documentos = await executeQuery(selectSql, params)
    console.log('📄 Documentos encontrados:', Array.isArray(documentos) ? documentos.length : 0)

    // 3. ENRIQUECER CON DETALLES (opcional)
    const documentosConDetalles = []
    
    if (incluir_detalles === 'true' || incluir_detalles === '1') {
      console.log('🔍 Enriqueciendo con detalles...')
      
      for (const doc of documentos) {
        try {
          // Contar adjuntos
          const adjuntosResult = await executeQuery(
            'SELECT COUNT(*) as total FROM secretaria_documentos_adjuntos WHERE documento_id = ?',
            [doc.id]
          )
          
          // Contar firmas
          const firmasResult = await executeQuery(
            'SELECT COUNT(*) as total FROM secretaria_documentos_firmas WHERE documento_id = ?',
            [doc.id]
          )

          documentosConDetalles.push({
            ...doc,
            total_adjuntos: adjuntosResult && adjuntosResult[0] ? adjuntosResult[0].total : 0,
            total_firmas: firmasResult && firmasResult[0] ? firmasResult[0].total : 0
          })
        } catch (detailError) {
          console.error(`❌ Error en detalles para documento ${doc.id}:`, detailError)
          documentosConDetalles.push({
            ...doc,
            total_adjuntos: 0,
            total_firmas: 0
          })
        }
      }
    } else {
      documentosConDetalles.push(...documentos.map(doc => ({
        ...doc,
        total_adjuntos: 0,
        total_firmas: 0
      })))
    }

    // 4. PREPARAR RESPUESTA
    const response = {
      success: true,
      data: documentosConDetalles.map(doc => ({
        id: doc.id,
        folio: doc.folio,
        asunto: doc.asunto,
        descripcion: doc.descripcion,
        estado: doc.estado,
        prioridad: doc.prioridad,
        fecha_solicitud: doc.fecha_solicitud,
        fecha_vencimiento: doc.fecha_vencimiento,
        tipo_documento: doc.tipo_documento,
        tipo_icono: doc.tipo_icono || '📄',
        tipo_color: doc.tipo_color || 'blue',
        solicitante: doc.solicitante,
        usuario_asignado: doc.usuario_asignado,
        paso_actual: doc.paso_actual,
        total_adjuntos: doc.total_adjuntos || 0,
        total_firmas: doc.total_firmas || 0,
        created_at: doc.created_at,
        updated_at: doc.updated_at
      })),
      pagination: {
        page: pageNum,
        limit: limitNum,
        total,
        totalPages: Math.ceil(total / limitNum)
      }
    }

    console.log('✅ Respuesta exitosa')
    return response

  } catch (error: any) {
    console.error('❌ Error completo al obtener documentos:', error)
    console.error('📋 Stack trace:', error.stack)
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener documentos',
      data: { 
        message: error.message,
        stack: process.env.NODE_ENV === 'development' ? error.stack : undefined
      }
    })
  }
})