/**
 * GET /api/secretaria/documentos-tipos/:id
 * Obtener detalle completo de un tipo de documento
 */

import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del tipo de documento es requerido'
      })
    }

    // Obtener tipo de documento
    const documentos = await executeQuery(`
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
        ft.nombre as flujo_nombre,
        ft.icono as flujo_icono,
        ft.descripcion as flujo_descripcion
      FROM secretaria_documentos_tipos dt
      LEFT JOIN secretaria_flujos_tipos ft ON dt.flujo_tipo_id = ft.id
      WHERE dt.id = ?
    `, [id])

    if (documentos.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de documento no encontrado'
      })
    }

    const documento = documentos[0] as any

    // Obtener anexos requeridos
    const anexos = await executeQuery(`
      SELECT 
        id,
        codigo,
        nombre,
        descripcion,
        obligatorio,
        tipo_archivo,
        tamano_maximo,
        orden,
        activo
      FROM secretaria_documentos_tipos_anexos
      WHERE documento_tipo_id = ?
      ORDER BY orden ASC
    `, [id])

    // Obtener campos personalizados asociados
    const campos = await executeQuery(`
      SELECT 
        cp.id,
        cp.codigo,
        cp.nombre,
        cp.label,
        cp.tipo,
        cp.requerido,
        cp.opciones,
        cp.validacion,
        cp.placeholder,
        cp.descripcion,
        cd.requerido_override,
        cd.orden as orden_documento,
        cd.seccion
      FROM secretaria_campos_documentos cd
      INNER JOIN secretaria_campos_personalizados cp ON cd.campo_id = cp.id
      WHERE cd.documento_tipo_id = ?
      ORDER BY cd.orden ASC
    `, [id])

    // Contar documentos creados con este tipo
    const [countResult] = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos
      WHERE documento_tipo_id = ?
    `, [id]) as any[]

    // Contar documentos activos
    const [activeResult] = await executeQuery(`
      SELECT COUNT(*) as total
      FROM secretaria_documentos
      WHERE documento_tipo_id = ?
      AND estado NOT IN ('completado', 'archivado', 'cancelado')
    `, [id]) as any[]

    return {
      success: true,
      data: {
        id: documento.id,
        codigo: documento.codigo,
        icon: documento.icono || '📄',
        name: documento.nombre,
        description: documento.descripcion,
        color: documento.color || 'blue',
        flujo_tipo_id: documento.flujo_tipo_id,
        flowType: documento.flujo_nombre || 'Sin flujo',
        flujo: documento.flujo_tipo_id ? {
          id: documento.flujo_tipo_id,
          nombre: documento.flujo_nombre,
          icono: documento.flujo_icono,
          descripcion: documento.flujo_descripcion
        } : null,
        requiere_firma: documento.requiere_firma === 1,
        requiere_aprobacion: documento.requiere_aprobacion === 1,
        dias_vigencia: documento.dias_vigencia,
        activo: documento.activo === 1,
        created_at: documento.created_at,
        updated_at: documento.updated_at,
        
        // Anexos
        anexos_configuracion: anexos.map((a: any) => ({
          id: a.id,
          codigo: a.codigo,
          name: a.nombre,
          descripcion: a.descripcion,
          required: a.obligatorio === 1,
          tipo_archivo: a.tipo_archivo,
          tamano_maximo: a.tamano_maximo,
          orden: a.orden,
          activo: a.activo === 1
        })),
        anexos,
        
        // Campos personalizados
        fields: campos.map((c: any) => ({
          id: c.id,
          codigo: c.codigo,
          name: c.nombre,
          label: c.label,
          tipo: c.tipo,
          required: c.requerido_override !== null ? c.requerido_override === 1 : c.requerido === 1,
          opciones: c.opciones ? JSON.parse(c.opciones) : null,
          validacion: c.validacion ? JSON.parse(c.validacion) : null,
          placeholder: c.placeholder,
          descripcion: c.descripcion,
          orden: c.orden_documento,
          seccion: c.seccion
        })),
        campos,
        
        // Estadísticas
        stats: {
          total_documentos: countResult.total,
          documentos_activos: activeResult.total
        }
      }
    }

  } catch (error: any) {
    console.error('Error al obtener detalle del tipo de documento:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener detalle del tipo de documento',
      data: { message: error.message }
    })
  }
})
