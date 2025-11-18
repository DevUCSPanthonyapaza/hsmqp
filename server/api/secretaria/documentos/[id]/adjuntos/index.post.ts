/**
 * POST /api/secretaria/documentos/:id/adjuntos
 * Subir adjunto a un documento - CORREGIDO
 */

import { executeQuery } from '../../../../../../server/utils/database'
import { writeFile, mkdir, unlink } from 'fs/promises'
import { existsSync } from 'fs'
import { join } from 'path'

const MAX_FILE_SIZE = 10 * 1024 * 1024 // 10MB
const UPLOAD_DIR = 'public/uploads/secretaria/adjuntos'

export default defineEventHandler(async (event) => {
  try {
    const id = getRouterParam(event, 'id')

    if (!id) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento es requerido'
      })
    }

    // Verificar que el documento existe
    const docExiste = await executeQuery(`
      SELECT id FROM secretaria_documentos WHERE id = ?
    `, [id])

    if (docExiste.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }

    // Leer datos del formulario multipart
    const formData = await readMultipartFormData(event)

    if (!formData || formData.length === 0) {
      throw createError({
        statusCode: 400,
        statusMessage: 'No se recibió ningún archivo'
      })
    }

    // Buscar el archivo y datos
    const fileData = formData.find(item => item.name === 'file')
    const descripcionData = formData.find(item => item.name === 'descripcion')
    const usuarioIdData = formData.find(item => item.name === 'usuario_id')

    if (!fileData || !fileData.data) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Archivo es requerido'
      })
    }

    // Validar tamaño
    const fileSize = fileData.data.length
    if (fileSize > MAX_FILE_SIZE) {
      throw createError({
        statusCode: 400,
        statusMessage: `El archivo excede el tamaño máximo de ${MAX_FILE_SIZE / 1024 / 1024}MB`
      })
    }

    // Extraer información del archivo
    const fileName = fileData.filename || 'archivo_sin_nombre'
    const fileExt = fileName.split('.').pop()?.toLowerCase() || ''
    const mimeType = fileData.type || 'application/octet-stream'

    // Generar nombre único
    const timestamp = Date.now()
    const uniqueFileName = `${timestamp}_${fileName.replace(/[^a-zA-Z0-9.-]/g, '_')}`

    // Crear directorio si no existe
    const uploadPath = join(process.cwd(), UPLOAD_DIR)
    if (!existsSync(uploadPath)) {
      await mkdir(uploadPath, { recursive: true })
    }

    // Guardar archivo
    const filePath = join(uploadPath, uniqueFileName)
    await writeFile(filePath, fileData.data)

    // Ruta relativa para la BD
    const rutaRelativa = `/uploads/secretaria/adjuntos/${uniqueFileName}`

    const connection = await getConnection()

    try {
      await connection.beginTransaction()

      // Insertar registro en BD - CORREGIDO con campos coherentes
      const adjuntoId = generateUUID()
      const usuarioId = usuarioIdData?.data.toString() || null
      const descripcion = descripcionData?.data.toString() || ''

      // CORRECCIÓN: Usar campos correctos según la estructura de la BD
      await connection.execute(`
        INSERT INTO secretaria_documentos_adjuntos (
          id, documento_id, nombre_archivo, nombre_original,
          ruta_archivo, tipo_mime, tamano_bytes, es_requerido, uploaded_by
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        adjuntoId,
        id,
        uniqueFileName, // nombre_archivo
        fileName,       // nombre_original
        rutaRelativa,
        mimeType,
        fileSize,
        0, // es_requerido por defecto false
        usuarioId       // uploaded_by
      ])

      // Registrar en historial
      const historialId = generateUUID()
      
      await connection.execute(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, tipo_cambio, comentario, usuario_id
        ) VALUES (?, ?, ?, ?, ?)
      `, [
        historialId,
        id,
        'adjunto_agregado',
        `Adjunto agregado: ${fileName}${descripcion ? ` - ${descripcion}` : ''}`,
        usuarioId
      ])

      await connection.commit()

      return {
        success: true,
        message: 'Archivo subido exitosamente',
        data: {
          id: adjuntoId,
          documento_id: id,
          nombre_archivo: uniqueFileName,
          nombre_original: fileName,
          ruta_archivo: rutaRelativa,
          tipo_mime: mimeType,
          tamano_bytes: fileSize, // CORREGIDO: tamano_bytes (sin tilde)
          es_requerido: false,
          uploaded_by: usuarioId,
          descripcion: descripcion, // Agregado para coherencia
          created_at: new Date().toISOString()
        }
      }

    } catch (error) {
      await connection.rollback()
      
      // Eliminar archivo físico si hubo error en BD
      try {
        if (existsSync(filePath)) {
          await unlink(filePath)
        }
      } catch (fileError) {
        console.warn('No se pudo eliminar el archivo físico tras error:', fileError)
      }
      
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al subir adjunto:', error)

    if (error.statusCode) {
      throw error
    }

    throw createError({
      statusCode: 500,
      statusMessage: 'Error al subir adjunto',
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