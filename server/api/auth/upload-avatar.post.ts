import { promises as fs } from 'fs'
import { join } from 'path'
import { executeQuery } from '../../utils/database'
import { verifyToken, getClientIPAddress } from '../../utils/auth'
import { validateImageFile, ensureDirectoryExists, cleanupTempFiles } from '../../utils/fileValidation'
import { logResourceAccess, AuditEventType } from '../../utils/auditLogger'

export default defineEventHandler(async (event) => {
  try {
    // Verificar autenticación
    const authHeader = getHeader(event, 'authorization')
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      throw createError({
        statusCode: 401,
        statusMessage: 'Token de autorización requerido'
      })
    }

    const token = authHeader.substring(7)
    const payload = verifyToken(token)
    
    if (!payload) {
      throw createError({
        statusCode: 401,
        statusMessage: 'Token inválido'
      })
    }

    const ipAddress = getClientIPAddress(event)
    const userAgent = getHeader(event, 'user-agent')

    // Leer el archivo del formulario
    const form = await readMultipartFormData(event)
    
    if (!form || form.length === 0) {
      await logResourceAccess(
        AuditEventType.SUSPICIOUS_ACTIVITY,
        'upload_avatar_failed',
        'avatar',
        'unknown',
        payload.userId,
        payload.email,
        ipAddress,
        userAgent,
        { reason: 'No file provided' },
        false,
        'No se proporcionó ningún archivo'
      )
      
      throw createError({
        statusCode: 400,
        statusMessage: 'No se proporcionó ningún archivo'
      })
    }

    const fileData = form.find(item => item.name === 'avatar')
    
    if (!fileData || !fileData.data || !fileData.filename) {
      await logResourceAccess(
        AuditEventType.SUSPICIOUS_ACTIVITY,
        'upload_avatar_failed',
        'avatar',
        'unknown',
        payload.userId,
        payload.email,
        ipAddress,
        userAgent,
        { reason: 'Invalid file data' },
        false,
        'Datos de archivo inválidos'
      )
      
      throw createError({
        statusCode: 400,
        statusMessage: 'Datos de archivo inválidos'
      })
    }

    // Crear objeto file para validación
    const file = {
      name: fileData.filename,
      type: fileData.type || 'application/octet-stream',
      size: fileData.data.length
    }

    // Validar archivo
    const validation = await validateImageFile(file, fileData.data)
    
    if (!validation.isValid) {
      await logResourceAccess(
        AuditEventType.SUSPICIOUS_ACTIVITY,
        'upload_avatar_failed',
        'avatar',
        'unknown',
        payload.userId,
        payload.email,
        ipAddress,
        userAgent,
        { 
          reason: 'File validation failed',
          errors: validation.errors,
          filename: fileData.filename,
          fileSize: file.size,
          mimeType: file.type
        },
        false,
        `Validación de archivo falló: ${validation.errors.join(', ')}`
      )
      
      throw createError({
        statusCode: 400,
        statusMessage: 'Archivo inválido',
        data: {
          success: false,
          message: 'Archivo inválido',
          errors: validation.errors
        }
      })
    }

    // Configurar directorio de uploads
    const uploadsDir = join(process.cwd(), 'public', 'uploads', 'avatars')
    await ensureDirectoryExists(uploadsDir)

    // Limpiar archivos temporales antiguos (opcional)
    await cleanupTempFiles(uploadsDir, 7 * 24 * 60 * 60 * 1000) // 7 días

    // Generar nombre de archivo sanitizado
    const sanitizedFilename = validation.sanitizedName!
    const filePath = join(uploadsDir, sanitizedFilename)

    // Verificar que el archivo no existe (evitar sobrescritura)
    try {
      await fs.access(filePath)
      // Si llegamos aquí, el archivo existe
      throw createError({
        statusCode: 409,
        statusMessage: 'Un archivo con este nombre ya existe'
      })
    } catch (error: any) {
      // Si el error es ENOENT, el archivo no existe (lo que queremos)
      if (error.code !== 'ENOENT') {
        throw error
      }
    }

    // Guardar archivo
    await fs.writeFile(filePath, fileData.data)

    // Actualizar base de datos
    const avatarUrl = `/uploads/avatars/${sanitizedFilename}`
    
    await executeQuery(`
      UPDATE users 
      SET pic_user = ?, updated_at = CURRENT_TIMESTAMP 
      WHERE id = ?
    `, [avatarUrl, payload.userId])

    // Log del upload exitoso
    await logResourceAccess(
      AuditEventType.PROFILE_UPDATE,
      'upload_avatar_success',
      'avatar',
      sanitizedFilename,
      payload.userId,
      payload.email,
      ipAddress,
      userAgent,
      {
        filename: sanitizedFilename,
        originalFilename: fileData.filename,
        fileSize: file.size,
        mimeType: file.type,
        fileHash: validation.fileHash
      },
      true,
      'Avatar subido exitosamente'
    )

    return {
      success: true,
      message: 'Avatar subido exitosamente',
      avatarUrl,
      filename: sanitizedFilename
    }

  } catch (error: any) {
    console.error('Error en upload de avatar:', error)
    
    // Log del error si tenemos información del usuario
    const authHeader = getHeader(event, 'authorization')
    if (authHeader && authHeader.startsWith('Bearer ')) {
      try {
        const token = authHeader.substring(7)
        const payload = verifyToken(token)
        
        if (payload) {
          await logResourceAccess(
            AuditEventType.SUSPICIOUS_ACTIVITY,
            'upload_avatar_error',
            'avatar',
            'unknown',
            payload.userId,
            payload.email,
            getClientIPAddress(event),
            getHeader(event, 'user-agent'),
            { 
              error: error.message,
              statusCode: error.statusCode || 500
            },
            false,
            `Error en upload de avatar: ${error.message}`
          )
        }
      } catch (tokenError) {
        // Ignorar errores de token en el manejo de errores
      }
    }

    // Si es un error controlado, re-lanzarlo
    if (error.statusCode) {
      throw error
    }

    // Error genérico para errores no controlados
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor'
    })
  }
})