// server/api/config/backups/[nombre].delete.ts
import fs from 'fs'
import path from 'path'
import { getUserByToken } from '../../../utils/auth'
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Verificar autenticación usando JWT
    console.log('🔐 Verificando autenticación para eliminar backup...')
    
    const authHeader = getHeader(event, 'authorization') // <-- ¡Faltaba esta línea!
    console.log('🔐 Authorization Header recibido:', authHeader?.substring(0, 50) + '...')

    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      console.error('❌ No hay token de autorización')
      throw createError({
        statusCode: 401,
        message: 'Token de autorización requerido'
      })
    }

    const token = authHeader.substring(7)
    console.log('🔐 Token extraído:', token.substring(0, 20) + '...')
    
    const user = await getUserByToken(token)

    if (!user) {
      console.error('❌ Token inválido según getUserByToken')
      throw createError({
        statusCode: 401,
        message: 'Token inválido o expirado'
      })
    }

    console.log('👤 Usuario autenticado:', user.username, 'Rol:', user.role?.name)

    // Verificar si es administrador
    const allowedRoles = ['Superadministrador', 'admin', 'Administrador', 'superadmin']
    const roleName = user.role?.name || ''
    
    if (!allowedRoles.includes(roleName)) {
      console.error('❌ Usuario no tiene permisos de administrador:', roleName)
      throw createError({
        statusCode: 403,
        message: 'Acceso denegado. Solo administradores pueden eliminar backups.'
      })
    }

    // Obtener nombre del backup
    const { nombre } = event.context.params || {}
    console.log('📂 Nombre del backup a eliminar:', nombre)

    if (!nombre) {
      throw createError({
        statusCode: 400,
        message: 'Nombre de backup requerido'
      })
    }

    // Validar nombre (prevenir path traversal)
    if (nombre.includes('..') || nombre.includes('/') || nombre.includes('\\')) {
      throw createError({
        statusCode: 400,
        message: 'Nombre de backup inválido'
      })
    }

    // Ruta del archivo
    const backupDir = path.join(process.cwd(), 'backups')
    console.log('📂 Directorio de backups:', backupDir)
    
    // Verificar si el directorio existe
    if (!fs.existsSync(backupDir)) {
      console.error('❌ Directorio de backups no existe:', backupDir)
      throw createError({
        statusCode: 404,
        message: 'Directorio de backups no encontrado'
      })
    }

    // Listar archivos en el directorio para debug
    const files = fs.readdirSync(backupDir)
    console.log('📂 Archivos en directorio:', files)
    
    // Buscar el archivo (puede que el nombre no sea exacto)
    let filePath: string | null = null
    let foundFile: string | null = null
    
    for (const file of files) {
      if (file === nombre || file.includes(nombre)) {
        foundFile = file
        filePath = path.join(backupDir, file)
        console.log('✅ Archivo encontrado:', foundFile)
        break
      }
    }

    if (!filePath || !foundFile) {
      console.error('❌ Archivo no encontrado en directorio:', nombre)
      console.error('❌ Archivos disponibles:', files)
      throw createError({
        statusCode: 404,
        message: `Backup no encontrado: ${nombre}. Archivos disponibles: ${files.join(', ')}`
      })
    }

    console.log('🗑️ Eliminando archivo:', filePath)

    // Verificar que el archivo existe
    if (!fs.existsSync(filePath)) {
      console.error('❌ Archivo no existe en ruta:', filePath)
      throw createError({
        statusCode: 404,
        message: 'Backup no encontrado en ruta especificada'
      })
    }

    // Obtener información antes de eliminar (para el log)
    const stats = fs.statSync(filePath)
    console.log(`📊 Tamaño del archivo: ${(stats.size / 1024).toFixed(2)} KB`)

    // Eliminar archivo
    fs.unlinkSync(filePath)
    console.log('✅ Archivo eliminado exitosamente')

    // Registrar eliminación en log
    const ipAddress = event.node.req.headers['x-forwarded-for'] || 
                      event.node.req.headers['x-real-ip'] || 
                      event.node.req.socket?.remoteAddress || 
                      'desconocido'

    console.log('📝 Registrando en actividades_log...')
    try {
      await executeQuery(
        `INSERT INTO actividades_log 
         (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, descripcion, ip_address, created_at) 
         VALUES (UUID(), ?, ?, 'sistema', 'eliminar_backup', 'sistema', ?, ?, NOW())`,
        [user.id, user.name || user.username, `Eliminación de backup: ${foundFile}`, ipAddress]
      )
      console.log('✅ Registro en log completado')
    } catch (logError: any) {
      console.error('⚠️ Error registrando en log:', logError.message)
      // No lanzar error, solo registrar
    }

    return {
      success: true,
      message: 'Backup eliminado exitosamente',
      archivo: foundFile,
      tamaño: `${(stats.size / (1024 * 1024)).toFixed(2)} MB`
    }

  } catch (error: any) {
    console.error('❌ Error eliminando backup:', error.message)
    console.error('❌ Stack trace:', error.stack)
    throw createError({
      statusCode: 500,
      message: `Error eliminando backup: ${error.message}`
    })
  }
})