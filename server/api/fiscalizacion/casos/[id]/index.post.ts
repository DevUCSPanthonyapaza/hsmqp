//api/fiscalizacion/casos/[id]/index.post.ts
import { executeQuery } from '../../../../utils/database'
import { v4 as uuidv4 } from 'uuid'

export default defineEventHandler(async (event) => {
  try {
    const { id } = getRouterParams(event)
    const body = await readBody(event)
    const { tipo, datos } = body
    if (!tipo) {
      return {
        success: false,
        message: 'Tipo de acción es requerido'
      }
    }

    switch (tipo) {
      case 'seguimiento':
        return await agregarSeguimiento(id, datos)
      case 'notificacion':
        return await agregarNotificacion(id, datos)
      case 'archivar':
        return await archivarCaso(id, datos)
      default:
        return {
          success: false,
          message: 'Tipo de acción no válido'
        }
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al procesar la solicitud: ${error.message}`
    }
  }
})

async function agregarSeguimiento(casoId: string, datos: any) {
  try {
    const { accion, descripcion, usuario_id, usuario_nombre } = datos

    if (!accion || !descripcion || !usuario_id) {
      return {
        success: false,
        message: 'Faltan campos requeridos para el seguimiento'
      }
    }

    const seguimientoId = uuidv4()
    const fecha = new Date().toISOString().split('T')[0]

    const query = `
      INSERT INTO fiscalizacion_seguimientos (
        id, caso_id, accion, descripcion, fecha, usuario_id, usuario_nombre,
        tipo_seguimiento, created_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, 'seguimiento', NOW())
    `

    await executeQuery(query, [
      seguimientoId, casoId, accion, descripcion, fecha, usuario_id, usuario_nombre
    ])

    // Registrar actividad
    await executeQuery(
      `INSERT INTO fiscalizacion_actividades (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, entidad_nombre, descripcion, created_at)
       VALUES (?, ?, ?, 'fiscalizacion_seguimientos', 'CREATE', 'seguimiento', ?, ?, 'Nuevo seguimiento agregado al caso', NOW())`,
      [uuidv4(), usuario_id, usuario_nombre, seguimientoId, accion]
    )

    return {
      success: true,
      data: { id: seguimientoId },
      message: 'Seguimiento agregado exitosamente'
    }
  } catch (error: any) {
    throw new Error(`Error al agregar seguimiento: ${error.message}`)
  }
}

async function agregarNotificacion(casoId: string, datos: any) {
  try {
    const { destinatario_id, tipo, titulo, mensaje, prioridad = 'normal' } = datos

    if (!destinatario_id || !tipo || !titulo || !mensaje) {
      return {
        success: false,
        message: 'Faltan campos requeridos para la notificación'
      }
    }

    const notificacionId = uuidv4()

    const query = `
      INSERT INTO fiscalizacion_notificaciones (
        id, destinatario_id, tipo, titulo, mensaje, entidad_tipo, entidad_id,
        prioridad, leido, created_at
      ) VALUES (?, ?, ?, ?, ?, 'caso', ?, ?, 0, NOW())
    `

    await executeQuery(query, [
      notificacionId, destinatario_id, tipo, titulo, mensaje, casoId, prioridad
    ])

    return {
      success: true,
      data: { id: notificacionId },
      message: 'Notificación enviada exitosamente'
    }
  } catch (error: any) {
    throw new Error(`Error al agregar notificación: ${error.message}`)
  }
}

async function archivarCaso(casoId: string, datos: any) {
  try {
    const { usuario_id, usuario_nombre, motivo } = datos

    if (!usuario_id) {
      return {
        success: false,
        message: 'Usuario es requerido para archivar el caso'
      }
    }

    // Actualizar estado del caso
    await executeQuery(
      'UPDATE fiscalizacion_casos SET estado = "archivado", updated_at = NOW() WHERE id = ?',
      [casoId]
    )

    // Registrar seguimiento automático
    const seguimientoId = uuidv4()
    const fecha = new Date().toISOString().split('T')[0]
    const descripcion = motivo ? `Caso archivado. Motivo: ${motivo}` : 'Caso archivado'

    await executeQuery(
      `INSERT INTO fiscalizacion_seguimientos (id, caso_id, accion, descripcion, fecha, usuario_id, usuario_nombre, tipo_seguimiento, created_at)
       VALUES (?, ?, 'Archivo de caso', ?, ?, ?, ?, 'sistema', NOW())`,
      [seguimientoId, casoId, descripcion, fecha, usuario_id, usuario_nombre]
    )

    // Registrar actividad
    await executeQuery(
      `INSERT INTO fiscalizacion_actividades (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, entidad_nombre, descripcion, created_at)
       VALUES (?, ?, ?, 'fiscalizacion_casos', 'UPDATE', 'caso', ?, ?, 'Caso archivado', NOW())`,
      [uuidv4(), usuario_id, usuario_nombre, casoId, 'Caso archivado']
    )

    return {
      success: true,
      message: 'Caso archivado exitosamente'
    }
  } catch (error: any) {
    throw new Error(`Error al archivar caso: ${error.message}`)
  }
}