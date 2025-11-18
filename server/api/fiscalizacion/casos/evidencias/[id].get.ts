import { executeQuery } from '../../../../utils/database'
import { readFile } from 'fs/promises'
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
      SELECT nombre_archivo, nombre_original, ruta_archivo, tipo_mime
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
    
    if (!evidencia.ruta_archivo) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Archivo no disponible'
      })
    }

    // Construir ruta completa al archivo
    const filePath = path.join(process.cwd(), 'public', evidencia.ruta_archivo)
    
    if (!existsSync(filePath)) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Archivo físico no encontrado'
      })
    }

    // Leer el archivo
    const fileBuffer = await readFile(filePath)
    
    // Obtener nombre de archivo seguro
    const fileName = evidencia.nombre_original || evidencia.nombre_archivo || 'evidencia'
    
    // Limpiar nombre de archivo para el header
    const cleanFileName = fileName.replace(/[^\x20-\x7E]/g, '').replace(/[^a-zA-Z0-9._-]/g, '_')
    
    // Determinar content type
    const contentType = getContentType(evidencia.tipo_archivo || path.extname(fileName))
    
    // Configurar headers
    setResponseHeaders(event, {
      'Content-Type': contentType,
      'Content-Disposition': `attachment; filename="${cleanFileName}"`,
      'Content-Length': fileBuffer.length.toString(),
      'Cache-Control': 'no-cache'
    })

    return fileBuffer
  } catch (error: any) {
    console.error('Error en descarga de evidencia:', error)
    throw createError({
      statusCode: 500,
      statusMessage: `Error al descargar evidencia: ${error.message}`
    })
  }
})

function getContentType(fileExtension: string): string {
  const types: { [key: string]: string } = {
    '.pdf': 'application/pdf',
    '.jpg': 'image/jpeg',
    '.jpeg': 'image/jpeg',
    '.png': 'image/png',
    '.gif': 'image/gif',
    '.doc': 'application/msword',
    '.docx': 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    '.xls': 'application/vnd.ms-excel',
    '.xlsx': 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    '.txt': 'text/plain',
    '.zip': 'application/zip'
  }
  
  return types[fileExtension.toLowerCase()] || 'application/octet-stream'
}