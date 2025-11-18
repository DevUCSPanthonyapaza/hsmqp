// utils/database.ts
import mysql from 'mysql2/promise'

let pool: mysql.Pool | null = null

export function getPool() {
  if (!pool) {
    pool = mysql.createPool({
      host: process.env.DB_HOST || 'localhost',
      user: process.env.DB_USER || 'root',
      password: process.env.DB_PASSWORD || '',
      database: process.env.DB_NAME || 'hermandad',
      waitForConnections: true,
      connectionLimit: 15,
      queueLimit: 0,
      enableKeepAlive: true,
      keepAliveInitialDelay: 0
    })
  }
  return pool
}

export async function executeQuery<T = any>(query: string, params: any[] = []): Promise<T[]> {
  try {
    const pool = getPool()
    const [rows] = await pool.execute(query, params)
    return rows as T[]
  } catch (error) {
    console.error('Error ejecutando query:', error)
    throw error
  }
}

export async function executeTransaction<T = any>(queries: { query: string; params: any[] }[]): Promise<void> {
  const connection = await getPool().getConnection()
  
  try {
    await connection.beginTransaction()

    for (const { query, params } of queries) {
      await connection.execute(query, params)
    }

    await connection.commit()
  } catch (error) {
    await connection.rollback()
    throw error
  } finally {
    connection.release()
  }
}

export async function executeQuerySingle<T = any>(query: string, params: any[] = []): Promise<T | null> {
  try {
    const results = await executeQuery<T>(query, params)
    return results.length > 0 ? results[0] : null
  } catch (error) {
    console.error('Error ejecutando query single:', error)
    throw error
  }
}

export async function getConnection() {
  try {
    const pool = getPool()
    return await pool.getConnection()
  } catch (error) {
    console.error('Error obteniendo conexión:', error)
    throw error
  }
}

export async function closePool() {
  if (pool) {
    await pool.end()
    pool = null
  }
}