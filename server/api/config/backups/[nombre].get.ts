import fs from 'fs'
import path from 'path'
import { getUserByToken } from '../../../utils/auth'
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    // Verificar autenticación usando JWT
    const authHeader = getHeader(event, 'authorization')
    
    // También permitir token en query params (para descargas directas)
    const query = getQuery(event)
    const tokenFromQuery = query.token as string
    
    let token: string | null = null
    
    if (authHeader && authHeader.startsWith('Bearer ')) {
      token = authHeader.substring(7)
    } else if (tokenFromQuery) {
      token = tokenFromQuery
    }
    
    if (!token) {
      throw createError({
        statusCode: 401,
        message: 'Token de autorización requerido'
      })
    }

    const user = await getUserByToken(token)

    if (!user) {
      throw createError({
        statusCode: 401,
        message: 'Token inválido o expirado'
      })
    }

    // Verificar si es administrador
    const allowedRoles = ['Superadministrador', 'admin', 'Administrador', 'superadmin']
    if (!allowedRoles.includes(user.role?.name || '')) {
      throw createError({
        statusCode: 403,
        message: 'Acceso denegado. Solo administradores pueden descargar backups.'
      })
    }

    // Obtener nombre del backup
    const { nombre } = event.context.params || {}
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
    const filePath = path.join(backupDir, nombre)

    // Verificar que el archivo existe
    if (!fs.existsSync(filePath)) {
      throw createError({
        statusCode: 404,
        message: 'Backup no encontrado'
      })
    }

    // Configurar headers para descarga
    const stats = fs.statSync(filePath)
    
    // Leer archivo
    const fileBuffer = fs.readFileSync(filePath)
    
    // Configurar headers de respuesta
    setHeader(event, 'Content-Type', 'application/gzip')
    setHeader(event, 'Content-Disposition', `attachment; filename="${nombre}"`)
    setHeader(event, 'Content-Length', stats.size.toString())
    setHeader(event, 'Cache-Control', 'no-cache')

    // Registrar descarga en log
    const ipAddress = event.node.req.headers['x-forwarded-for'] || 
                      event.node.req.headers['x-real-ip'] || 
                      event.node.req.socket?.remoteAddress || 
                      'desconocido'

    await executeQuery(
      `INSERT INTO actividades_log 
       (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, descripcion, ip_address, created_at) 
       VALUES (UUID(), ?, ?, 'sistema', 'descarga_backup', 'sistema', ?, ?, NOW())`,
      [user.id, user.name, `Descarga de backup: ${nombre}`, ipAddress]
    )

    // Retornar el archivo
    return fileBuffer

  } catch (error: any) {
    console.error('Error descargando backup:', error)
    throw createError({
      statusCode: 500,
      message: `Error descargando backup: ${error.message}`
    })
  }
})