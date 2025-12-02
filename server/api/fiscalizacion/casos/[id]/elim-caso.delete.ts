/**
 * DELETE /api/fiscalizacion/casos/:id
 * Eliminar (soft delete) caso de fiscalización
 */

import { executeQuery, getConnection } from '../../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del caso es requerido'
      })
    }

    // Verificar que existe
    const existe = await executeQuery(`
      SELECT * FROM fiscalizacion_casos WHERE id = ?
    `, [id])

    if (existe.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Caso no encontrado'
      })
    }

    const caso = existe[0] as any
    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // 1. Cambiar estado del caso a "archivado" (soft delete)
      await connection.execute(`
        UPDATE fiscalizacion_casos 
        SET estado = 'eliminado', updated_at = NOW()
        WHERE id = ?
      `, [id])

      // 2. Desactivar sanciones relacionadas si existen
      await connection.execute(`
        UPDATE fiscalizacion_sanciones 
        SET estado = 'revocada', 
            observaciones = CONCAT(COALESCE(observaciones, ''), ' - Sanción revocada por eliminación del caso (', DATE_FORMAT(NOW(), '%Y-%m-%d'), ')')
        WHERE caso_id = ? AND estado = 'vigente'
      `, [id])

      // 3. Registrar en actividades_log
      const actividadId = generateUUID()
      const usuarioId = event.context.user?.id || 'sistema'
      const usuarioNombre = event.context.user?.name || 'Sistema'
      
      await connection.execute(`
        INSERT INTO actividades_log (
          id, usuario_id, usuario_nombre, tabla, accion, 
          entidad_tipo, entidad_id, entidad_nombre, descripcion,
          datos_previos, datos_nuevos, ip_address, user_agent
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        actividadId,
        usuarioId,
        usuarioNombre,
        'fiscalizacion_casos',
        'ELIMINAR',
        'caso_fiscalizacion',
        id,
        caso.titulo,
        'Caso de fiscalización archivado/eliminado del sistema',
        JSON.stringify({
          id: caso.id,
          titulo: caso.titulo,
          estado: caso.estado,
          gravedad: caso.gravedad,
          hermano_id: caso.hermano_id
        }),
        JSON.stringify({ 
          estado: 'archivado', 
          updated_at: new Date() 
        }),
        getRequestIP(event) || 'desconocida',
        getRequestHeader(event, 'user-agent') || 'desconocido'
      ])

      // 4. Registrar en fiscalizacion_actividades (si existe esta tabla)
      try {
        const fiscalizacionActividadId = generateUUID()
        await connection.execute(`
          INSERT INTO fiscalizacion_actividades (
            id, usuario_id, usuario_nombre, tabla, accion,
            entidad_tipo, entidad_id, entidad_nombre, descripcion,
            datos_previos, datos_nuevos, ip_address, user_agent
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        `, [
          fiscalizacionActividadId,
          usuarioId,
          usuarioNombre,
          'fiscalizacion_casos',
          'ELIMINAR',
          'caso',
          id,
          caso.titulo,
          `Caso "${caso.titulo}" archivado/eliminado`,
          JSON.stringify(caso),
          JSON.stringify({ estado: 'archivado', motivo_eliminacion: 'Eliminado por usuario' }),
          getRequestIP(event) || 'desconocida',
          getRequestHeader(event, 'user-agent') || 'desconocido'
        ])
      } catch (error) {
        console.log('Tabla fiscalizacion_actividades no disponible, omitiendo registro')
      }

      await connection.commit()

      return {
        success: true,
        message: 'Caso eliminado exitosamente',
        data: {
          caso_id: id,
          estado: 'archivado'
        }
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al eliminar caso:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al eliminar caso',
      data: { 
        message: error.message,
        suggestion: 'Verifique que el caso no tenga sanciones activas pendientes'
      }
    })
  }
})

function generateUUID(): string {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0
    const v = c === 'x' ? r : (r & 0x3 | 0x8)
    return v.toString(16)
  })
}

function getRequestIP(event: any): string | null {
  return event.node.req.socket.remoteAddress || 
         event.node.req.headers['x-forwarded-for'] || 
         null
}