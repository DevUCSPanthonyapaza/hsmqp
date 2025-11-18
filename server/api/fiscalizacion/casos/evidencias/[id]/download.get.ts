//api/fiscalizacion/casos/evidencias/[id]/download.get.ts
import { executeQuery } from '../../../../../utils/database'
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

    // Obtener información de la evidencia - CORREGIDO para usar tipo_mime
    const evidenciaQuery = `
      SELECT nombre_archivo, nombre_original, ruta_archivo, tipo_mime, tamano_bytes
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
    
    console.log('📁 Buscando archivo en:', filePath)
    
    if (!existsSync(filePath)) {
      console.error('❌ Archivo no encontrado en:', filePath)
      throw createError({
        statusCode: 404,
        statusMessage: 'Archivo físico no encontrado'
      })
    }

    // Leer el archivo
    const fileBuffer = await readFile(filePath)
    console.log('✅ Archivo leído, tamaño:', fileBuffer.length, 'bytes')
    
    // Obtener nombre de archivo seguro
    const fileName = evidencia.nombre_original || evidencia.nombre_archivo || 'evidencia'
    
    // Limpiar nombre de archivo para el header
    const cleanFileName = fileName.replace(/[^\x20-\x7E]/g, '').replace(/[^a-zA-Z0-9._-]/g, '_')
    
    // Determinar content type - USAR tipo_mime de la base de datos
    const contentType = evidencia.tipo_mime || getContentType(path.extname(fileName))
    
    console.log('📄 Configurando descarga:', {
      fileName: cleanFileName,
      contentType: contentType,
      fileSize: fileBuffer.length
    })
    
    // Configurar headers CORRECTAMENTE
    setResponseHeaders(event, {
      'Content-Type': contentType,
      'Content-Disposition': `attachment; filename="${cleanFileName}"`,
      'Content-Length': fileBuffer.length.toString(),
      'Cache-Control': 'no-cache',
      'Access-Control-Expose-Headers': 'Content-Disposition'
    })

    // Devolver el buffer directamente
    return fileBuffer
  } catch (error: any) {
    console.error('❌ Error en descarga de evidencia:', error)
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