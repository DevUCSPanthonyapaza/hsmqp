/**
 * GET /api/secretaria/documentos/:id
 * Obtener detalle completo de un documento
 * CORREGIDO para coincidir con estructura real de BD
 */

// server/api/secretaria/documentos/[id]/index.get.ts - CORREGIDO
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento es requerido'
      })
    }

    console.log('📥 Obteniendo documento ID:', id)

    // Obtener documento principal - CORREGIDO con estructura real
    const documentos = await executeQuery(`
      SELECT 
        d.*,
        dt.nombre as tipo_documento_nombre,
        dt.icono as tipo_icono,
        dt.color as tipo_color,
        dt.requiere_firma,
        dt.requiere_aprobacion,
        dt.flujo_tipo_id,
        ft.nombre as flujo_nombre,
        ft.codigo as flujo_codigo,
        h.nombres as solicitante_nombres,
        h.apellidos as solicitante_apellidos,
        h.dni as solicitante_dni,
        u.id as usuario_asignado_id,
        u.name as usuario_asignado_nombre
      FROM secretaria_documentos d
      INNER JOIN secretaria_documentos_tipos dt ON d.documento_tipo_id = dt.id
      LEFT JOIN secretaria_flujos_tipos ft ON d.flujo_tipo_id = ft.id
      LEFT JOIN colegiado_data h ON d.solicitante_id = h.colegiado_id
      LEFT JOIN users u ON d.created_by = u.id
      WHERE d.id = ?
    `, [id])

    if (documentos.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }

    const documento = documentos[0] as any

    // Obtener campos personalizados - CORREGIDO
    const campos = await executeQuery(`
      SELECT 
        campo_nombre,
        campo_label,
        campo_tipo,
        campo_valor,
        campo_orden
      FROM secretaria_documentos_campos
      WHERE documento_id = ?
      ORDER BY campo_orden ASC
    `, [id])

    // Obtener historial - CORREGIDO
    const historial = await executeQuery(`
      SELECT 
        accion,
        paso_numero,
        paso_nombre,
        estado_anterior,
        estado_nuevo,
        usuario_nombre,
        comentarios,
        ip_address,
        created_at
      FROM secretaria_documentos_historial
      WHERE documento_id = ?
      ORDER BY created_at DESC
    `, [id])

    // Obtener pasos del flujo si tiene flujo_tipo_id - CORREGIDO
    let pasosFlujo: any[] = []
    if (documento.flujo_tipo_id) {
      console.log('🔄 Obteniendo pasos del flujo para flujo_tipo_id:', documento.flujo_tipo_id)
      pasosFlujo = await executeQuery(`
        SELECT 
          id,
          orden,
          nombre,
          descripcion,
          rol_responsable,
          dias_estimados,
          requiere_firma,
          permite_delegacion,
          accion_requerida
        FROM secretaria_flujos_pasos
        WHERE flujo_tipo_id = ?
        ORDER BY orden ASC
      `, [documento.flujo_tipo_id])
    }

    // Obtener pasos específicos del documento si existen
    const pasosDocumento = await executeQuery(`
      SELECT 
        id,
        codigo,
        orden,
        nombre,
        descripcion,
        rol_responsable,
        dias_estimados,
        requiere_firma,
        permite_delegacion,
        estado,
        created_at,
        updated_at
      FROM secretaria_documentos_pasos
      WHERE documento_id = ?
      ORDER BY orden ASC
    `, [id])

    // Obtener aprobaciones si existen
    const aprobaciones = await executeQuery(`
      SELECT 
        paso_numero,
        aprobador_nombre,
        aprobador_cargo,
        accion,
        motivo,
        fecha_accion
      FROM secretaria_documentos_aprobaciones
      WHERE documento_id = ?
      ORDER BY paso_numero ASC, fecha_accion ASC
    `, [id])

    // Obtener firmas si existen
    const firmas = await executeQuery(`
      SELECT 
        paso_numero,
        firmante_nombre,
        firmante_cargo,
        fecha_firma,
        comentarios
      FROM secretaria_documentos_firmas
      WHERE documento_id = ?
      ORDER BY paso_numero ASC, fecha_firma ASC
    `, [id])

    // Procesar campos personalizados
    const camposProcesados = (campos as any[]).reduce((acc: any, campo: any) => {
      let valorParseado = campo.campo_valor
      
      // Intentar parsear JSON si es necesario
      if (campo.campo_tipo === 'json' || (campo.campo_valor && (campo.campo_valor.startsWith('{') || campo.campo_valor.startsWith('[')))) {
        try {
          valorParseado = JSON.parse(campo.campo_valor)
        } catch (e) {
          // Mantener el valor original si no se puede parsear
          console.warn('No se pudo parsear JSON para campo:', campo.campo_nombre, campo.campo_valor)
        }
      }
      
      acc[campo.campo_nombre] = {
        label: campo.campo_label,
        valor: valorParseado,
        tipo: campo.campo_tipo,
        orden: campo.campo_orden
      }
      return acc
    }, {})

    // Construir respuesta final
    const respuesta = {
      // Información principal
      id: documento.id,
      folio: documento.folio,
      codigo: documento.codigo,
      titulo: documento.titulo,
      asunto: documento.asunto,
      descripcion: documento.descripcion,
      estado: documento.estado,
      prioridad: documento.prioridad,
      progreso_porcentaje: documento.progreso_porcentaje,
      
      // Fechas
      fecha_solicitud: documento.fecha_solicitud,
      fecha_vencimiento: documento.fecha_vencimiento,
      fecha_completado: documento.fecha_completado,
      created_at: documento.created_at,
      created_by: documento.created_by,
      updated_at: documento.updated_at,
      
      // Tipo de documento
      tipo_documento: {
        id: documento.documento_tipo_id,
        nombre: documento.tipo_documento_nombre,
        icono: documento.tipo_icono,
        color: documento.tipo_color,
        requiere_firma: documento.requiere_firma === 1,
        requiere_aprobacion: documento.requiere_aprobacion === 1
      },
      
      // Flujo
      flujo: documento.flujo_tipo_id ? {
        id: documento.flujo_tipo_id,
        nombre: documento.flujo_nombre,
        codigo: documento.flujo_codigo,
        paso_actual: {
          id: documento.paso_actual_id
        },
        pasos: pasosFlujo.map((p: any) => ({
          id: p.id,
          nombre: p.nombre,
          descripcion: p.descripcion,
          orden: p.orden,
          rol_responsable: p.rol_responsable,
          dias_estimados: p.dias_estimados,
          requiere_firma: p.requiere_firma === 1,
          estado: 'pendiente' // Estado por defecto
        }))
      } : null,
      
      // Pasos específicos del documento
      pasos_documento: pasosDocumento.map((p: any) => ({
        id: p.id,
        nombre: p.nombre,
        descripcion: p.descripcion,
        orden: p.orden,
        rol_responsable: p.rol_responsable,
        dias_estimados: p.dias_estimados,
        requiere_firma: p.requiere_firma === 1,
        estado: p.estado || 'pendiente',
        codigo: p.codigo
      })),
      
      // Personas involucradas
      solicitante: documento.solicitante_id ? {
        id: documento.solicitante_id,
        nombre: `${documento.solicitante_nombres || ''} ${documento.solicitante_apellidos || ''}`.trim() || documento.solicitante_nombre,
        dni: documento.solicitante_dni
      } : null,
      
      usuario_asignado: documento.usuario_asignado_id ? {
        id: documento.usuario_asignado_id,
        nombre: documento.usuario_asignado_nombre || documento.responsable_actual_nombre
      } : null,
      
      // Historial
      historial: (historial as any[]).map((h: any) => ({
        id: h.id,
        accion: h.accion,
        paso_numero: h.paso_numero,
        paso_nombre: h.paso_nombre,
        estado_anterior: h.estado_anterior,
        estado_nuevo: h.estado_nuevo,
        usuario: {
          nombre: h.usuario_nombre
        },
        comentarios: h.comentarios,
        ip_address: h.ip_address,
        fecha: h.created_at
      })),
      
      // Aprobaciones
      aprobaciones: (aprobaciones as any[]).map((a: any) => ({
        id: a.id,
        paso_numero: a.paso_numero,
        aprobador: {
          nombre: a.aprobador_nombre,
          cargo: a.aprobador_cargo
        },
        accion: a.accion,
        motivo: a.motivo,
        fecha: a.fecha_accion
      })),
      
      // Firmas
      firmas: (firmas as any[]).map((f: any) => ({
        id: f.id,
        paso_numero: f.paso_numero,
        firmante: {
          nombre: f.firmante_nombre,
          cargo: f.firmante_cargo
        },
        comentarios: f.comentarios,
        fecha: f.fecha_firma
      })),
      
      // Campos personalizados
      campos: camposProcesados
    }

    console.log('✅ Documento obtenido exitosamente:', { id: documento.id, folio: documento.folio })
    return {
      success: true,
      data: respuesta
    }

  } catch (error: any) {
    console.error('❌ Error al obtener detalle del documento:', error)

    if (error.statusCode === 404) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener detalle del documento',
      data: { 
        message: error.message,
        details: 'Verificar la estructura de la base de datos'
      }
    })
  }
})