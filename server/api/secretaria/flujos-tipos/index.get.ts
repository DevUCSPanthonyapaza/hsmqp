/**
 * GET /api/secretaria/flujos-tipos
 * Obtener listado de tipos de flujo CON SUS PASOS REALES de la base de datos
 */

import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const { activo } = query

    // Query principal con JOINs para obtener TODOS los datos relacionados
    let sql = `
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
        ft.updated_at,
        
        -- Pasos del flujo
        fp.id as paso_id,
        fp.orden as paso_orden,
        fp.nombre as paso_nombre,
        fp.descripcion as paso_descripcion,
        fp.rol_responsable as paso_rol_responsable,
        fp.accion_requerida as paso_accion_requerida,
        fp.dias_estimados as paso_dias_estimados,
        fp.permite_delegacion as paso_permite_delegacion,
        fp.requiere_firma as paso_requiere_firma,
        fp.activo as paso_activo,
        
        -- Aprobadores del flujo
        fa.id as aprobador_id,
        fa.rol_nombre as aprobador_rol_nombre,
        fa.orden as aprobador_orden,
        fa.requerido as aprobador_requerido,
        fa.puede_delegar as aprobador_puede_delegar,
        fa.dias_maximo as aprobador_dias_maximo
        
      FROM secretaria_flujos_tipos ft
      
      -- LEFT JOIN para pasos (puede que no tenga pasos)
      LEFT JOIN secretaria_flujos_pasos fp ON ft.id = fp.flujo_tipo_id 
        AND fp.activo = 1
      
      -- LEFT JOIN para aprobadores (puede que no tenga aprobadores)
      LEFT JOIN secretaria_flujos_aprobadores fa ON ft.id = fa.flujo_tipo_id
      
      WHERE 1=1
    `

    const params = []

    if (activo !== undefined) {
      sql += ' AND ft.activo = ?'
      params.push(activo === 'true' || activo === '1' ? 1 : 0)
    }

    sql += ' ORDER BY ft.orden_display ASC, ft.nombre ASC, fp.orden ASC, fa.orden ASC'

    const resultados = await executeQuery(sql, params)

    // Procesar los resultados para agrupar por flujo
    const flujosMap = new Map()

    resultados.forEach(row => {
      const flujoId = row.id
      
      if (!flujosMap.has(flujoId)) {
        // Crear estructura base del flujo
        flujosMap.set(flujoId, {
          id: row.id,
          codigo: row.codigo,
          icon: row.icono || '📋',
          name: row.nombre,
          description: row.descripcion,
          color: row.color,
          active: row.activo === 1,
          orden_display: row.orden_display,
          requiere_aprobacion: row.requiere_aprobacion === 1,
          pasos_cantidad: row.pasos_cantidad,
          created_at: row.created_at,
          updated_at: row.updated_at,
          sequence: [], // Inicializar array vacío para pasos
          approval: [], // Inicializar array vacío para aprobadores
          pasos: [], // Para compatibilidad
          aprobadores: [] // Para compatibilidad
        })
      }

      const flujo = flujosMap.get(flujoId)

      // Agregar paso si existe y no está duplicado
      if (row.paso_id && !flujo.sequence.find(p => p.id === row.paso_id)) {
        const paso = {
          id: row.paso_id,
          orden: row.paso_orden,
          name: row.paso_nombre,
          description: row.paso_descripcion,
          role: row.paso_rol_responsable,
          accion_requerida: row.paso_accion_requerida,
          dias_estimados: row.paso_dias_estimados,
          permite_delegacion: row.paso_permite_delegacion === 1,
          requiere_firma: row.paso_requiere_firma === 1,
          activo: row.paso_activo === 1
        }
        
        flujo.sequence.push(paso)
        flujo.pasos.push(paso)
      }

      // Agregar aprobador si existe y no está duplicado
      if (row.aprobador_id && !flujo.approval.includes(row.aprobador_rol_nombre)) {
        const aprobador = {
          id: row.aprobador_id,
          rol_nombre: row.aprobador_rol_nombre,
          orden: row.aprobador_orden,
          requerido: row.aprobador_requerido === 1,
          puede_delegar: row.aprobador_puede_delegar === 1,
          dias_maximo: row.aprobador_dias_maximo
        }
        
        flujo.aprobadores.push(aprobador)
        flujo.approval.push(row.aprobador_rol_nombre)
      }
    })

    // Contar documentos asociados para cada flujo
    const flujosArray = Array.from(flujosMap.values())
    
    for (const flujo of flujosArray) {
      const countResult = await executeQuery(`
        SELECT COUNT(*) as total
        FROM secretaria_documentos_tipos
        WHERE flujo_tipo_id = ?
      `, [flujo.id])
      
      flujo.total_documentos = countResult[0]?.total || 0
      flujo.documents = [] // Array vacío, se puede enriquecer si es necesario
    }

    return {
      success: true,
      data: flujosArray,
      total: flujosArray.length,
      metadata: {
        con_pasos: flujosArray.filter(f => f.sequence.length > 0).length,
        con_aprobadores: flujosArray.filter(f => f.approval.length > 0).length,
        sin_pasos: flujosArray.filter(f => f.sequence.length === 0).length
      }
    }

  } catch (error: any) {
    console.error('Error al obtener flujos tipos:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener tipos de flujo',
      data: { message: error.message }
    })
  }
})