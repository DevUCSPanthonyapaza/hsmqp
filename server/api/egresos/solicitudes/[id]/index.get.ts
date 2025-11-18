/*import { executeQuery } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      return {
        success: false,
        message: 'ID de solicitud requerido'
      }
    }

    const solicitud = await executeQuery(`
      SELECT 
        s.*,
        p.razon_social as proveedor_nombre,
        p.numero_documento as proveedor_ruc,
        us.name as solicitante_nombre,
        u_aprobado.name as aprobado_por_nombre,
        u_rechazado.name as rechazado_por_nombre,
        uc.name as creado_por_nombre
      FROM egreso_solicitudes s
      LEFT JOIN proveedor p ON s.proveedor_id = p.id
      LEFT JOIN users us ON s.solicitante_id = us.id
      LEFT JOIN users u_aprobado ON s.aprobado_por = u_aprobado.id
      LEFT JOIN users u_rechazado ON s.rechazado_por = u_rechazado.id
      LEFT JOIN users uc ON s.created_by = uc.id
      WHERE s.id = ?
    `, [id])

    if (solicitud.length === 0) {
      return {
        success: false,
        message: 'Solicitud no encontrada'
      }
    }

    return {
      success: true,
      message: 'Solicitud obtenida exitosamente',
      data: solicitud[0]
    }

  } catch (error: any) {
    console.error('Error al obtener solicitud:', error)
    return {
      success: false,
      message: 'Error interno del servidor',
      error: error.message
    }
  }
})*/