import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID de solicitud requerido'
      }
    }

    // Obtener solicitud con información relacionada - QUERY CORREGIDA
    const solicitudes = await executeQuery(`
      SELECT 
        s.*,
        p.razon_social as proveedor_nombre,
        p.numero_documento as proveedor_ruc,
        p.telefono as proveedor_telefono,
        p.correo as proveedor_correo,
        us.name as solicitante_nombre,
        u_aprobado.name as aprobado_por_nombre,
        u_rechazado.name as rechazado_por_nombre
      FROM egreso_solicitudes s
      LEFT JOIN proveedor p ON s.proveedor_id = p.id
      LEFT JOIN users us ON s.solicitante_id = us.id
      LEFT JOIN users u_aprobado ON s.aprobado_por = u_aprobado.id
      LEFT JOIN users u_rechazado ON s.rechazado_por = u_rechazado.id
      WHERE s.id = ?
    `, [id])

    if (solicitudes.length === 0) {
      return {
        success: false,
        message: 'Solicitud no encontrada'
      }
    }

    const solicitud = solicitudes[0]

    // Obtener documentos adjuntos
    const documentos = await executeQuery(
      'SELECT * FROM egreso_solicitudes_documentos WHERE solicitud_id = ?',
      [id]
    )

    solicitud.documentos = documentos

    return {
      success: true,
      message: 'Solicitud obtenida exitosamente',
      data: solicitud
    }

  } catch (error: any) {
    console.error('Error al obtener solicitud:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})