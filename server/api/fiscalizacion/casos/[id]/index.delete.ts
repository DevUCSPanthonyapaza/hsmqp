// api/fiscalizacion/casos/[id]/index.delete.ts
import { executeQuery } from '../../../../utils/database'
import { unlink } from 'fs/promises'
import path from 'path'
import { existsSync } from 'fs'

export default defineEventHandler(async (event) => {
  try {
    const { id } = getRouterParams(event)
    const { tipo, evidenciaId } = getQuery(event)

    if (!tipo || !evidenciaId) {
      return {
        success: false,
        message: 'Tipo y evidenciaId son requeridos'
      }
    }

    switch (tipo) {
      case 'evidencia':
        return await eliminarEvidencia(id as string, evidenciaId as string)
      default:
        return {
          success: false,
          message: 'Tipo de eliminación no válido'
        }
    }
  } catch (error: any) {
    return {
      success: false,
      message: `Error al procesar la solicitud: ${error.message}`
    }
  }
})

async function eliminarEvidencia(casoId: string, evidenciaId: string) {
  try {
    // Obtener información de la evidencia
    const evidenciaQuery = `
      SELECT nombre_archivo, ruta_archivo 
      FROM fiscalizacion_evidencias 
      WHERE id = ? AND caso_id = ?
    `
    
    const evidencias = await executeQuery(evidenciaQuery, [evidenciaId, casoId])
    
    if (evidencias.length === 0) {
      return {
        success: false,
        message: 'Evidencia no encontrada'
      }
    }

    const evidencia = evidencias[0]
    
    // Eliminar archivo físico
    if (evidencia.ruta_archivo) {
      const filePath = path.join(process.cwd(), 'public', evidencia.ruta_archivo)
      if (existsSync(filePath)) {
        await unlink(filePath)
      }
    }

    // Eliminar registro de la base de datos
    await executeQuery(
      'DELETE FROM fiscalizacion_evidencias WHERE id = ? AND caso_id = ?',
      [evidenciaId, casoId]
    )

    // Registrar actividad
    await executeQuery(
      `INSERT INTO fiscalizacion_actividades 
       (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, entidad_nombre, descripcion, created_at)
       VALUES (?, 'system', 'Sistema', 'fiscalizacion_evidencias', 'DELETE', 'evidencia', ?, ?, 'Evidencia eliminada', NOW())`,
      [generateId(), evidenciaId, evidencia.nombre_archivo]
    )

    return {
      success: true,
      message: 'Evidencia eliminada exitosamente'
    }
  } catch (error: any) {
    throw new Error(`Error al eliminar evidencia: ${error.message}`)
  }
}

function generateId(): string {
  return Math.random().toString(36).substr(2, 9)
}