//api/fiscalizacion/casos/evidencias/[id].delete.ts
import { executeQuery } from '../../../../utils/database'
import { unlink } from 'fs/promises'
import path from 'path'
import { existsSync } from 'fs'

export default defineEventHandler(async (event) => {
  try {
    const { id } = getRouterParams(event)
    
    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID de evidencia es requerido'
      })
    }

    // Obtener información de la evidencia
    const evidenciaQuery = `
      SELECT id, caso_id, nombre_archivo, ruta_archivo 
      FROM fiscalizacion_evidencias 
      WHERE id = ?
    `
    
    const evidencias = await executeQuery(evidenciaQuery, [id])
    
    if (evidencias.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Evidencia no encontrada'
      })
    }

    const evidencia = evidencias[0]
    
    // Eliminar archivo físico si existe
    if (evidencia.ruta_archivo) {
      try {
        const filePath = path.join(process.cwd(), 'public', evidencia.ruta_archivo)
        if (existsSync(filePath)) {
          await unlink(filePath)
          console.log(`Archivo eliminado: ${filePath}`)
        }
      } catch (fileError) {
        console.error('Error eliminando archivo físico:', fileError)
        // Continuamos aunque falle la eliminación del archivo físico
      }
    }

    // Eliminar registro de la base de datos
    await executeQuery(
      'DELETE FROM fiscalizacion_evidencias WHERE id = ?',
      [id]
    )

    // Registrar actividad
    await executeQuery(
      `INSERT INTO fiscalizacion_actividades 
       (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, entidad_nombre, descripcion, created_at)
       VALUES (UUID(), 'system', 'Sistema', 'fiscalizacion_evidencias', 'DELETE', 'evidencia', ?, ?, 'Evidencia eliminada', NOW())`,
      [id, evidencia.nombre_archivo]
    )

    return {
      success: true,
      message: 'Evidencia eliminada exitosamente',
      data: { id }
    }
  } catch (error: any) {
    console.error('Error en eliminar evidencia:', error)
    throw createError({
      statusCode: 500,
      statusMessage: `Error al eliminar evidencia: ${error.message}`
    })
  }
})