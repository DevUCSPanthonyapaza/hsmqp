import mysql from 'mysql2/promise'
import { useRuntimeConfig } from '#imports'

let pool: mysql.Pool | null = null

function getPool(): mysql.Pool {
  if (!pool) {
    const config = useRuntimeConfig()

    console.log('🔍 DEBUG - Creando pool de conexiones:', {
      dbHost: config.dbHost,
      dbPort: config.dbPort,
      dbUser: config.dbUser,
      dbPassword: config.dbPassword ? '[EXISTE]' : '[VACÍO]',
      dbName: config.dbName,
      //socketPath: '/Applications/MAMP/tmp/mysql/mysql.sock'
    })

    pool = mysql.createPool({
      host: config.dbHost,
      port: parseInt(config.dbPort),
      user: config.dbUser,
      password: config.dbPassword,
      database: config.dbName,
      charset: 'utf8mb4',
      waitForConnections: true,
      connectionLimit: 10, // Ajusta según tu carga
      queueLimit: 0,
      //socketPath: '/Applications/MAMP/tmp/mysql/mysql.sock'
      //acquireTimeout: 60000, // 60 segundos
      //timeout: 60000, // 60 segundos
      //reconnect: true
    })

    // Manejar eventos del pool
    pool.on('connection', (connection) => {
      console.log('🔗 Nueva conexión establecida como id ' + connection.threadId)
    })

    pool.on('error', (err: any) => {
      console.error('❌ Error en el pool de conexiones:', err)
      if (err.code === 'PROTOCOL_CONNECTION_LOST') {
        console.log('🔄 Reconectando...')
      }
    })
  }
  return pool
}

// Mantener la función getConnection para compatibilidad con código existente
export async function getConnection(): Promise<mysql.PoolConnection> {
  const poolInstance = getPool()
  return await poolInstance.getConnection()
}

export async function executeQuery<T = any>(
  query: string, 
  params: any[] = []
): Promise<T[]> {
  const poolInstance = getPool()
  const [rows] = await poolInstance.execute(query, params)
  return rows as T[]
}

export async function executeQuerySingle<T = any>(
  query: string, 
  params: any[] = []
): Promise<T | null> {
  const results = await executeQuery<T>(query, params)
  return results.length > 0 ? results[0] : null
}

// Función para cerrar el pool (útil para testing o shutdown)
export async function closePool(): Promise<void> {
  if (pool) {
    await pool.end()
    pool = null
    console.log('🔒 Pool de conexiones cerrado')
  }
}