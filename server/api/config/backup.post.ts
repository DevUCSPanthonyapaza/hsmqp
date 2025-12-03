import { executeQuery } from '../../utils/database'
import fs from 'fs'
import path from 'path'
import { promisify } from 'util'
import { exec } from 'child_process'

const execAsync = promisify(exec)

export default defineEventHandler(async (event) => {
  try {
    // Verificar autenticación usando JWT
    console.log('🔐 Verificando autenticación para crear backup...')
    
    const authHeader = getHeader(event, 'authorization')
    console.log('🔐 Authorization Header:', authHeader?.substring(0, 50) + '...')

    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      throw createError({
        statusCode: 401,
        message: 'Token de autorización requerido'
      })
    }

    const token = authHeader.substring(7)
    
    // Usar getUserByToken que ya funciona en tu sistema
    const { getUserByToken } = await import('../../utils/auth')
    const user = await getUserByToken(token)
    
    if (!user) {
      console.error('❌ Token inválido según getUserByToken')
      throw createError({
        statusCode: 401,
        message: 'Token inválido o expirado'
      })
    }

    const currentUser = user
    const allowedRoles = ['Superadministrador', 'admin', 'Administrador']
    const roleName = currentUser.role?.name || ''
    
    if (!allowedRoles.includes(roleName)) {
      throw createError({
        statusCode: 403,
        message: 'Acceso denegado. Solo administradores pueden crear backups.'
      })
    }

    // Leer configuración de BD
    const config = useRuntimeConfig()
    const dbHost = config.dbHost || 'localhost'
    const dbPort = config.dbPort || 3306
    const dbUser = config.dbUser || 'root'
    const dbPass = config.dbPassword || ''
    const dbName = config.dbName || 'hsmaqp'

    console.log(`📊 Configuración BD: Host=${dbHost}, Puerto=${dbPort}, DB=${dbName}, Usuario=${dbUser}`)

    // Crear directorio de backups
    const backupDir = path.join(process.cwd(), 'backups')
    if (!fs.existsSync(backupDir)) {
      fs.mkdirSync(backupDir, { recursive: true })
      console.log(`📁 Directorio creado: ${backupDir}`)
    }

    // Generar nombre de archivo
    const timestamp = new Date().toISOString().replace(/[:.]/g, '-')
    const backupFileName = `backup_${dbName}_${timestamp}.sql`
    const backupPath = path.join(backupDir, backupFileName)

    console.log(`💾 Creando backup: ${backupFileName}`)

    // Comando mysqldump con opciones para manejar vistas problemáticas
    // Opción 1: --skip-lock-tables (evita bloquear tablas)
    // Opción 2: --single-transaction (usa transacción para consistencia)
    // Opción 3: --no-data (solo estructura) - NO usar si quieres datos
    // Opción 4: --skip-triggers (omite triggers)
    
    let dumpCommand: string
    
    if (process.platform === 'win32') {
      // Windows - Opción con --skip-lock-tables
      dumpCommand = `mysqldump --host=${dbHost} --port=${dbPort} --user=${dbUser} --password=${dbPass} --skip-lock-tables --single-transaction ${dbName} -r "${backupPath}"`
    } else {
      // Linux/Mac - Opción con --skip-lock-tables
      dumpCommand = `mysqldump --host=${dbHost} --port=${dbPort} --user=${dbUser} --password=${dbPass} --skip-lock-tables --single-transaction ${dbName} > "${backupPath}"`
    }

    // Ejecutar backup
    console.log(`🔧 Ejecutando comando: ${dumpCommand.replace(dbPass, '***')}`)
    
    try {
      await execAsync(dumpCommand)
      console.log('✅ Backup creado exitosamente')
    } catch (execError: any) {
      console.error('❌ Error ejecutando mysqldump:', execError.message)
      
      // INTENTAR 2: Sin --skip-lock-tables pero excluyendo vistas problemáticas
      console.log('🔄 Intentando método alternativo excluyendo vistas...')
      
      // Obtener lista de vistas problemáticas
      const problemViews = ['v_eventos_proximos']
      
      // Obtener todas las tablas de la base de datos
      const tablesResult = await executeQuery<any[]>(`
        SELECT TABLE_NAME 
        FROM information_schema.TABLES 
        WHERE TABLE_SCHEMA = ? 
        AND TABLE_TYPE = 'BASE TABLE'
      `, [dbName])
      
      const tables = tablesResult.map(row => row.TABLE_NAME)
      
      // Crear comando excluyendo vistas
      if (tables.length > 0) {
        const tablesList = tables.join(' ')
        let altDumpCommand: string
        
        if (process.platform === 'win32') {
          altDumpCommand = `mysqldump --host=${dbHost} --port=${dbPort} --user=${dbUser} --password=${dbPass} --skip-lock-tables --single-transaction ${dbName} ${tablesList} -r "${backupPath}"`
        } else {
          altDumpCommand = `mysqldump --host=${dbHost} --port=${dbPort} --user=${dbUser} --password=${dbPass} --skip-lock-tables --single-transaction ${dbName} ${tablesList} > "${backupPath}"`
        }
        
        console.log(`🔄 Ejecutando comando alternativo: ${altDumpCommand.replace(dbPass, '***')}`)
        await execAsync(altDumpCommand)
        console.log('✅ Backup creado con método alternativo (solo tablas)')
      } else {
        // Si no hay tablas o falla, intentar backup básico
        console.log('⚠️ No se encontraron tablas, intentando backup básico...')
        
        let basicDumpCommand: string
        if (process.platform === 'win32') {
          basicDumpCommand = `mysqldump --host=${dbHost} --port=${dbPort} --user=${dbUser} --password=${dbPass} --no-data --skip-lock-tables ${dbName} -r "${backupPath}"`
        } else {
          basicDumpCommand = `mysqldump --host=${dbHost} --port=${dbPort} --user=${dbUser} --password=${dbPass} --no-data --skip-lock-tables ${dbName} > "${backupPath}"`
        }
        
        console.log(`🔄 Ejecutando backup de estructura: ${basicDumpCommand.replace(dbPass, '***')}`)
        await execAsync(basicDumpCommand)
        console.log('✅ Backup de estructura creado')
      }
    }

    // Función para comprimir y finalizar
    const compressAndFinalize = async () => {
      // Verificar que el archivo se creó
      if (!fs.existsSync(backupPath)) {
        throw new Error('No se pudo crear el archivo de backup')
      }

      // Comprimir backup
      const gzipCommand = process.platform === 'win32' 
        ? `gzip -f "${backupPath}"`
        : `gzip "${backupPath}"`
      
      console.log(`🗜️ Comprimiendo: ${gzipCommand}`)
      
      try {
        await execAsync(gzipCommand)
      } catch (compressError: any) {
        console.error('❌ Error comprimiendo:', compressError.message)
        
        // Intentar compresión alternativa
        console.log('🔄 Intentando compresión alternativa...')
        const zlib = await import('zlib')
        const { promisify } = await import('util')
        const gzipAsync = promisify(zlib.gzip)
        
        const fileContent = fs.readFileSync(backupPath)
        const compressed = await gzipAsync(fileContent)
        fs.writeFileSync(`${backupPath}.gz`, compressed)
        
        // Eliminar archivo sin comprimir
        fs.unlinkSync(backupPath)
      }

      const finalBackupPath = `${backupPath}.gz`
      
      if (!fs.existsSync(finalBackupPath)) {
        throw new Error('No se pudo crear el archivo comprimido de backup')
      }

      // Obtener tamaño
      const stats = fs.statSync(finalBackupPath)
      const fileSize = (stats.size / (1024 * 1024)).toFixed(2) // MB

      // Registrar en actividades_log
      const ipAddress = event.node.req.headers['x-forwarded-for'] || 
                        event.node.req.headers['x-real-ip'] || 
                        event.node.req.socket?.remoteAddress || 
                        'desconocido'

      await executeQuery(
        `INSERT INTO actividades_log 
         (id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, descripcion, ip_address, created_at) 
         VALUES (UUID(), ?, ?, 'sistema', 'backup', 'sistema', ?, ?, NOW())`,
        [currentUser.id, currentUser.name, `Backup creado: ${backupFileName}.gz (${fileSize} MB)`, ipAddress]
      )

      return {
        success: true,
        message: 'Backup creado exitosamente',
        backup: {
          nombre: `${backupFileName}.gz`,
          tamaño: `${fileSize} MB`,
          fecha: new Date().toISOString(),
          ruta: `/api/config/backups/${backupFileName}.gz`
        }
      }
    }

    return await compressAndFinalize()

  } catch (error: any) {
    console.error('❌ Error creando backup:', error)
    
    // Intentar crear un backup mínimo de tablas esenciales
    try {
      console.log('🔄 Intentando crear backup de emergencia...')
      const config = useRuntimeConfig()
      const dbName = config.dbName || 'hsmaqp'
      const backupDir = path.join(process.cwd(), 'backups')
      
      if (!fs.existsSync(backupDir)) {
        fs.mkdirSync(backupDir, { recursive: true })
      }
      
      const timestamp = new Date().toISOString().replace(/[:.]/g, '-')
      const emergencyFileName = `emergency_backup_${dbName}_${timestamp}.txt`
      const emergencyPath = path.join(backupDir, emergencyFileName)
      
      const emergencyContent = `
        Backup de emergencia creado el: ${new Date().toISOString()}
        Base de datos: ${dbName}
        Error original: ${error.message}
        
        Este es un backup de emergencia que solo contiene información básica.
        Para restaurar completamente, se necesita un backup completo.
        
        Instrucciones:
        1. Verificar la vista 'v_eventos_proximos' en la base de datos
        2. Ejecutar: SHOW CREATE VIEW v_eventos_proximos;
        3. Corregir o eliminar la vista si tiene problemas
        4. Volver a intentar el backup completo
      `
      
      fs.writeFileSync(emergencyPath, emergencyContent)
      
      return {
        success: false,
        message: 'Backup parcial creado debido a errores en vistas',
        warning: 'Se creó un backup de emergencia debido a problemas con vistas de la base de datos',
        emergencyBackup: emergencyFileName,
        error: error.message
      }
      
    } catch (emergencyError: any) {
      console.error('❌ Error creando backup de emergencia:', emergencyError)
    }
    
    throw createError({
      statusCode: 500,
      message: `Error creando backup: ${error.message}`
    })
  }
})