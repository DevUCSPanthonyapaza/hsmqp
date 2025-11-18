// server/api/secretaria/documentos/[id]/anexos/index.post.ts
import { executeQuery, getConnection } from '../../../../../../server/utils/database'
import { writeFile, mkdir, unlink } from 'fs/promises'
import { existsSync } from 'fs'
import { join } from 'path'

const UPLOAD_DIR = 'public/uploads/secretaria/anexos'
const MAX_FILE_SIZE = 10 * 1024 * 1024 // 10MB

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
      SELECT id, estado FROM secretaria_documentos WHERE id = ?
    `, [id])
    
    if (docExiste.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }

    const formData = await readMultipartFormData(event)
    if (!formData) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Datos de formulario requeridos'
      })
    }

    // Extraer datos del formulario
    const fileData = formData.find(item => item.name === 'file')
    const anexoTipoIdData = formData.find(item => item.name === 'anexo_tipo_id')
    const pasoOrdenData = formData.find(item => item.name === 'paso_orden')
    const observacionesData = formData.find(item => item.name === 'observaciones')
    const usuarioIdData = formData.find(item => item.name === 'usuario_id')

    if (!fileData || !anexoTipoIdData || !pasoOrdenData) {
      throw createError({
        statusCode: 400,
        statusMessage: 'Archivo, tipo de anexo y paso son requeridos'
      })
    }

    const anexoTipoId = anexoTipoIdData.data.toString()
    const pasoOrden = parseInt(pasoOrdenData.data.toString())
    const observaciones = observacionesData?.data.toString() || ''
    const usuarioId = usuarioIdData?.data.toString()

    // Validar tipo de anexo
    const tipoAnexo = await executeQuery(`
      SELECT * FROM secretaria_documentos_tipos_anexos 
      WHERE id = ? AND activo = 1
    `, [anexoTipoId])

    if (tipoAnexo.length === 0) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Tipo de anexo no encontrado'
      })
    }
    
    const tipoAnexoData = tipoAnexo[0] as any

    // Validar archivo
    if (fileData.data.length > MAX_FILE_SIZE) {
      throw createError({
        statusCode: 400,
        statusMessage: `El archivo excede el tamaño máximo de ${MAX_FILE_SIZE / 1024 / 1024}MB`
      })
    }

    // Generar nombre único
    const fileName = fileData.filename || 'archivo_sin_nombre'
    const timestamp = Date.now()
    const uniqueFileName = `${timestamp}_${fileName.replace(/[^a-zA-Z0-9.-]/g, '_')}`

    // Crear directorio
    const uploadPath = join(process.cwd(), UPLOAD_DIR)
    if (!existsSync(uploadPath)) {
      await mkdir(uploadPath, { recursive: true })
    }

    // Guardar archivo
    const filePath = join(uploadPath, uniqueFileName)
    await writeFile(filePath, fileData.data)

    const rutaRelativa = `/uploads/secretaria/anexos/${uniqueFileName}`

    const connection = await getConnection()

    console.log("Iniciando transacción para subir anexo del documento:", id, "Tipo de anexo:", anexoTipoId, "Paso orden:", pasoOrden, "Usuario ID:", usuarioId)
    try {
      await connection.beginTransaction()

      // Insertar anexo
      const anexoId = generateUUID()
      
      await connection.execute(`
        INSERT INTO secretaria_documentos_anexos (
          id, documento_id, anexo_tipo_id, paso_orden,
          nombre_archivo, nombre_original, ruta_archivo,
          tipo_mime, tamano_bytes, estado_actual,
          uploaded_by, observaciones
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        anexoId,
        id,
        anexoTipoId,
        pasoOrden,
        uniqueFileName,
        fileName,
        rutaRelativa,
        fileData.type || 'application/octet-stream',
        fileData.data.length,
        'subido',
        usuarioId,
        observaciones
      ])

      // Registrar estado inicial
      const estadoId = generateUUID()
      
      await connection.execute(`
        INSERT INTO secretaria_documentos_anexos_estados (
          id, anexo_id, estado, observaciones,
          usuario_id, usuario_nombre
        ) VALUES (?, ?, ?, ?, ?, ?)
      `, [
        estadoId,
        anexoId,
        'subido',
        'Archivo subido inicialmente',
        usuarioId,
        'Usuario Sistema' // Deberías obtener el nombre real del usuario
      ])

      // Registrar en historial del documento
      const historialId = generateUUID()
      
      await connection.execute(`
        INSERT INTO secretaria_documentos_historial (
          id, documento_id, accion, paso_numero,
          anexo_id, usuario_id, usuario_nombre,
          comentarios
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
      `, [
        historialId,
        id,
        'anexo_subido',
        pasoOrden,
        anexoId,
        usuarioId,
        'Usuario Sistema',
        `Anexo "${tipoAnexoData.nombre}" subido`
      ])

      await connection.commit()

      return {
        success: true,
        message: 'Anexo subido exitosamente',
        data: {
          id: anexoId,
          documento_id: id,
          anexo_tipo_id: anexoTipoId,
          nombre: tipoAnexoData.nombre,
          estado_actual: 'subido',
          archivo_adjunto: {
            nombre_archivo: uniqueFileName,
            nombre_original: fileName,
            ruta_archivo: rutaRelativa
          }
        }
      }

    } catch (error) {
      await connection.rollback()
      // Eliminar archivo si hubo error
      try {
        if (existsSync(filePath)) {
          await unlink(filePath)
        }
      } catch (fileError) {
        console.warn('No se pudo eliminar archivo tras error:', fileError)
      }
      throw error
    } finally {
      connection.release()
    }

  } catch (error: any) {
    console.error('Error al subir anexo:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al subir anexo'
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