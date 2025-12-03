import fs from 'fs'
import path from 'path'
import { getUserByToken } from '../../utils/auth'

export default defineEventHandler(async (event) => {
  try {
    // Verificar autenticación usando JWT
    const authHeader = getHeader(event, 'authorization')
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      throw createError({
        statusCode: 401,
        message: 'Token de autorización requerido'
      })
    }
    console.log('🔍 Autenticando con token desde header:', authHeader.substring(0, 50) + '...')
    const token = authHeader.substring(7)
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
        message: 'Acceso denegado. Solo administradores pueden ver backups.'
      })
    }

    // Directorio de backups
    const backupDir = path.join(process.cwd(), 'backups')
    
    // Si no existe el directorio, retornar vacío
    if (!fs.existsSync(backupDir)) {
      return {
        success: true,
        backups: [],
        total: 0,
        espacioTotal: '0 MB'
      }
    }
    console.log ('📂 Leyendo backups desde:', backupDir)
    // Leer archivos de backup
    const files = fs.readdirSync(backupDir)
      .filter(file => file.endsWith('.sql.gz'))
      .map(file => {
        const filePath = path.join(backupDir, file)
        const stats = fs.statSync(filePath)
        return {
          nombre: file,
          fecha: stats.mtime.toISOString(),
          fechaLegible: stats.mtime.toLocaleString('es-ES'),
          tamaño: (stats.size / (1024 * 1024)).toFixed(2) + ' MB',
          tamañoBytes: stats.size,
          ruta: `/api/config/backups/${encodeURIComponent(file)}`
        }
      })
      .sort((a, b) => new Date(b.fecha).getTime() - new Date(a.fecha).getTime())
    console.log(`✅ Encontrados ${files.length} backups.`)
    // Calcular espacio total
    const totalBytes = files.reduce((sum, file) => sum + file.tamañoBytes, 0)
    const espacioTotal = (totalBytes / (1024 * 1024)).toFixed(2) + ' MB'
    console.log(`📦 Espacio total ocupado por backups: ${espacioTotal}`)
    return {
      success: true,
      backups: files,
      total: files.length,
      espacioTotal,
      ultimoBackup: files[0] || null
    }

  } catch (error: any) {
    console.error('Error listando backups:', error)
    throw createError({
      statusCode: 500,
      message: `Error listando backups: ${error.message}`
    })
  }
})