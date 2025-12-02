/**
 * DELETE /api/hermanos/:id
 * Eliminar (soft delete) hermano
 */

import { executeQuery, getConnection } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del hermano es requerido'
      })
    }

    // Verificar que existe en colegiado_data
    const existe = await executeQuery(`
      SELECT * FROM colegiado_data WHERE colegiado_id = ?
    `, [id])

    if (existe.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Hermano no encontrado'
      })
    }

    const hermano = existe[0] as any
    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // 1. Actualizar estado en colegiado_data (soft delete)
      await connection.execute(`
        UPDATE colegiado_data 
        SET estado_actual = 'eliminado', updated_at = NOW()
        WHERE colegiado_id = ?
      `, [id])

      // 2. Desactivar asignaciones activas
      await connection.execute(`
        UPDATE colegiado_asignaciones 
        SET activa = 0, fecha_fin = CURDATE(), updated_at = NOW()
        WHERE colegiado_id = ? AND activa = 1
      `, [id])

      // 3. Registrar en actividades_log
      const actividadId = generateUUID()
      const usuarioId = event.context.user?.id || 'sistema'
      const usuarioNombre = event.context.user?.name || 'Sistema'
      
      await connection.execute(`
        INSERT INTO actividades_log (
          id, usuario_id, usuario_nombre, tabla, accion, 
          entidad_tipo, entidad_id, entidad_nombre, descripcion,
          datos_previos, datos_nuevos, ip_address
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        actividadId,
        usuarioId,
        usuarioNombre,
        'colegiado_data',
        'ELIMINAR',
        'hermano',
        id,
        `${hermano.nombres} ${hermano.apellidos}`,
        'Hermano eliminado del sistema (soft delete)',
        JSON.stringify(hermano),
        JSON.stringify({ estado_actual: 'eliminado', updated_at: new Date() }),
        getRequestIP(event) || 'desconocida'
      ])

      await connection.commit()

      return {
        success: true,
        message: 'Hermano eliminado exitosamente'
      }

    } catch (error) {
      await connection.rollback()
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al eliminar hermano:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al eliminar hermano',
      data: { message: error.message }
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