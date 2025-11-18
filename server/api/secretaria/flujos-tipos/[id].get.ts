/**
 * GET /api/secretaria/flujos-tipos/:id
 * Obtener detalle completo de un tipo de flujo específico
 */

import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID de flujo es requerido'
      })
    }

    // Obtener el flujo
    const flujos = await executeQuery(`
      SELECT 
        ft.id,
        ft.codigo,
        ft.nombre,
        ft.descripcion,
        ft.icono,
        ft.color,
        ft.orden_display,
        ft.activo,
        ft.pasos_cantidad,
        ft.requiere_aprobacion,
        ft.created_at,
        ft.updated_at
      FROM secretaria_flujos_tipos ft
      WHERE ft.id = ?
    `, [id])

    if (flujos.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de flujo no encontrado'
      })
    }

    const flujo = flujos[0] as any

    // Obtener pasos del flujo
    const pasos = await executeQuery(`
      SELECT 
        id,
        orden,
        nombre,
        descripcion,
        rol_responsable,
        accion_requerida,
        dias_estimados,
        permite_delegacion,
        requiere_firma,
        activo
      FROM secretaria_flujos_pasos
      WHERE flujo_tipo_id = ?
      ORDER BY orden ASC
    `, [id])

    // Obtener aprobadores
    const aprobadores = await executeQuery(`
      SELECT 
        fa.id,
        fa.rol_id,
        fa.rol_nombre,
        fa.orden,
        fa.requerido,
        fa.puede_delegar,
        fa.dias_maximo
      FROM secretaria_flujos_aprobadores fa
      WHERE fa.flujo_tipo_id = ?
      ORDER BY fa.orden ASC
    `, [id])

    // Contar documentos asociados
    const countResult = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos_tipos
      WHERE flujo_tipo_id = ?
    `, [id])

    // Contar procesos activos con este flujo
    const activosResult = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos
      WHERE flujo_tipo_id = ?
      AND estado IN ('borrador', 'pendiente', 'en_proceso')
    `, [id])

    // Mapear para frontend
    const flujoCompleto = {
      id: flujo.id,
      codigo: flujo.codigo,
      icon: flujo.icono || '📋',
      name: flujo.nombre,
      description: flujo.descripcion,
      color: flujo.color,
      active: flujo.activo === 1,
      orden_display: flujo.orden_display,
      requiere_aprobacion: flujo.requiere_aprobacion === 1,
      created_at: flujo.created_at,
      updated_at: flujo.updated_at,
      
      // Pasos
      pasos: pasos,
      sequence: pasos.map((p: any) => ({
        name: p.nombre,
        role: p.rol_responsable,
        duration: p.dias_estimados,
        descripcion: p.descripcion,
        requiere_firma: p.requiere_firma === 1
      })),
      
      // Aprobadores
      aprobadores: aprobadores,
      approval: aprobadores.map((a: any) => a.rol_nombre),
      
      // Estadísticas
      total_documentos: countResult[0]?.total || 0,
      procesos_activos: activosResult[0]?.total || 0
    }

    return {
      success: true,
      data: flujoCompleto
    }

  } catch (error: any) {
    console.error('Error al obtener flujo tipo:', error)
    
    if (error.statusCode) {
      throw error
    }
    
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener tipo de flujo',
      data: { message: error.message }
    })
  }
})
