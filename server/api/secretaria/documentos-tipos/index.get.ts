/**
 * GET /api/secretaria/documentos-tipos
 * Obtener listado de tipos de documento CON SUS DATOS REALES de la base de datos
 */

import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const query = getQuery(event)
    const { activo, flujo_tipo_id } = query

    // Query principal con JOINs para obtener TODOS los datos relacionados
    let sql = `
      SELECT 
        dt.id,
        dt.codigo,
        dt.nombre,
        dt.icono,
        dt.descripcion,
        dt.color,
        dt.flujo_tipo_id,
        dt.requiere_firma,
        dt.requiere_aprobacion,
        dt.dias_vigencia,
        dt.activo,
        dt.created_at,
        dt.updated_at,
        
        -- Datos del flujo asociado
        ft.nombre as flujo_nombre,
        ft.icono as flujo_icono,
        ft.descripcion as flujo_descripcion,
        
        -- Anexos del documento
        da.id as anexo_id,
        da.codigo as anexo_codigo,
        da.nombre as anexo_nombre,
        da.descripcion as anexo_descripcion,
        da.obligatorio as anexo_obligatorio,
        da.tipo_archivo as anexo_tipo_archivo,
        da.tamano_maximo as anexo_tamano_maximo,
        da.orden as anexo_orden,
        da.activo as anexo_activo,
        
        -- Campos personalizados del documento
        cd.id as campo_documento_id,
        cp.id as campo_id,
        cp.codigo as campo_codigo,
        cp.nombre as campo_nombre,
        cp.label as campo_label,
        cp.tipo as campo_tipo,
        cp.requerido as campo_requerido,
        cp.opciones as campo_opciones,
        cp.validacion as campo_validacion,
        cp.placeholder as campo_placeholder,
        cd.requerido_override as campo_requerido_override,
        cd.orden as campo_orden,
        cd.seccion as campo_seccion
        
      FROM secretaria_documentos_tipos dt
      
      -- LEFT JOIN para flujo tipo
      LEFT JOIN secretaria_flujos_tipos ft ON dt.flujo_tipo_id = ft.id
      
      -- LEFT JOIN para anexos (puede que no tenga anexos)
      LEFT JOIN secretaria_documentos_tipos_anexos da ON dt.id = da.documento_tipo_id 
        AND da.activo = 1
      
      -- LEFT JOIN para campos personalizados (puede que no tenga campos)
      LEFT JOIN secretaria_campos_documentos cd ON dt.id = cd.documento_tipo_id
      LEFT JOIN secretaria_campos_personalizados cp ON cd.campo_id = cp.id 
        AND cp.activo = 1
      
      WHERE 1=1
    `

    const params = []

    if (activo !== undefined) {
      sql += ' AND dt.activo = ?'
      params.push(activo === 'true' || activo === '1' ? 1 : 0)
    }

    if (flujo_tipo_id) {
      sql += ' AND dt.flujo_tipo_id = ?'
      params.push(flujo_tipo_id)
    }

    sql += ' ORDER BY dt.nombre ASC, da.orden ASC, cd.orden ASC'

    const resultados = await executeQuery(sql, params)

    // Procesar los resultados para agrupar por documento
    const documentosMap = new Map()

    resultados.forEach(row => {
      const docId = row.id
      
      if (!documentosMap.has(docId)) {
        // Crear estructura base del documento
        documentosMap.set(docId, {
          id: row.id,
          codigo: row.codigo,
          icon: row.icono || '📄',
          name: row.nombre,
          description: row.descripcion,
          color: row.color || 'blue',
          flowType: row.flujo_nombre || 'Sin flujo',
          flujo_tipo_id: row.flujo_tipo_id,
          requiere_firma: row.requiere_firma === 1,
          requiere_aprobacion: row.requiere_aprobacion === 1,
          dias_vigencia: row.dias_vigencia,
          activo: row.activo === 1,
          created_at: row.created_at,
          updated_at: row.updated_at,
          anexos_configuracion: [], // Array vacío para anexos
          fields: [], // Array vacío para campos
          anexos: [], // Para compatibilidad
          campos: [] // Para compatibilidad
        })
      }

      const documento = documentosMap.get(docId)

      // Agregar anexo si existe y no está duplicado
      if (row.anexo_id && !documento.anexos_configuracion.find(a => a.id === row.anexo_id)) {
        const anexo = {
          id: row.anexo_id,
          codigo: row.anexo_codigo,
          name: row.anexo_nombre,
          descripcion: row.anexo_descripcion,
          required: row.anexo_obligatorio === 1,
          tipo_archivo: row.anexo_tipo_archivo,
          tamano_maximo: row.anexo_tamano_maximo,
          orden: row.anexo_orden,
          activo: row.anexo_activo === 1
        }

        documento.anexos_configuracion.push(anexo)
        documento.anexos.push(anexo)
      }

      // Agregar campo si existe y no está duplicado
      if (row.campo_id && !documento.fields.includes(row.campo_codigo)) {
        const campo = {
          id: row.campo_id,
          codigo: row.campo_codigo,
          name: row.campo_nombre,
          label: row.campo_label,
          tipo: row.campo_tipo,
          requerido: row.campo_requerido_override !== null ? 
            row.campo_requerido_override === 1 : 
            row.campo_requerido === 1,
          opciones: row.campo_opciones ? JSON.parse(row.campo_opciones) : null,
          validacion: row.campo_validacion ? JSON.parse(row.campo_validacion) : null,
          placeholder: row.campo_placeholder,
          orden: row.campo_orden,
          seccion: row.campo_seccion
        }
        
        documento.campos.push(campo)
        documento.fields.push(row.campo_codigo)
      }
    })

    const documentosArray = Array.from(documentosMap.values())

    return {
      success: true,
      data: documentosArray,
      total: documentosArray.length,
      metadata: {
        con_anexos: documentosArray.filter(d => d.anexos_configuracion.length > 0).length,
        con_campos: documentosArray.filter(d => d.fields.length > 0).length,
        sin_anexos: documentosArray.filter(d => d.anexos_configuracion.length === 0).length
      }
    }

  } catch (error: any) {
    console.error('Error al obtener documentos tipos:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener tipos de documento',
      data: { message: error.message }
    })
  }
})