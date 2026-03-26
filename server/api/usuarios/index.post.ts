import { executeQuery, executeQuerySingle } from '../../utils/database'
import bcrypt from 'bcryptjs'

// Función para generar UUID v4
function generateUUID() {
  return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
    const r = Math.random() * 16 | 0
    const v = c == 'x' ? r : (r & 0x3 | 0x8)
    return v.toString(16)
  })
}

// Función para generar UUID único verificando en la base de datos
async function generateUniqueUUID(maxAttempts = 5) {
  let attempts = 0
  
  while (attempts < maxAttempts) {
    const uuid = generateUUID()
    
    // Verificar si el UUID ya existe
    const existingUser = await executeQuerySingle(
      'SELECT id FROM users WHERE id = ?',
      [uuid]
    )
    
    if (!existingUser) {
      return uuid
    }
    
    attempts++
    console.warn(`UUID ${uuid} ya existe, generando nuevo...`)
  }
  
  throw new Error('No se pudo generar un UUID único después de varios intentos')
}

export default defineEventHandler(async (event) => {
  const body = await readBody(event)

  const { 
    name, 
    username, 
    email, 
    password, 
    role_id, 
    active = true 
  } = body

  // Validaciones
  if (!name || !email || !password) {
    throw createError({
      statusCode: 400,
      message: 'Nombre, email y contraseña son requeridos'
    })
  }

  // Validar formato de email
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
  if (!emailRegex.test(email)) {
    throw createError({
      statusCode: 400,
      message: 'Formato de email inválido'
    })
  }

  // Validar longitud de contraseña
  if (password.length < 6) {
    throw createError({
      statusCode: 400,
      message: 'La contraseña debe tener al menos 6 caracteres'
    })
  }

  try {
    // Verificar si el email ya existe
    const existingUser = await executeQuerySingle(
      'SELECT id FROM users WHERE email = ?',
      [email.toLowerCase().trim()]
    )

    if (existingUser) {
      throw createError({
        statusCode: 400,
        message: 'El email ya está registrado'
      })
    }

    const usernameValue = username?.toLowerCase().trim() || email.split('@')[0]

    // Verificar si el username ya existe
    const existingUsername = await executeQuerySingle(
      'SELECT id FROM users WHERE username = ?',
      [usernameValue]
    )

    if (existingUsername) {
      throw createError({
        statusCode: 400,
        message: 'El nombre de usuario ya está en uso'
      })
    }

    // Generar UUID único
    const uniqueId = await generateUniqueUUID()

    // Encriptar contraseña
    const hashedPassword = await bcrypt.hash(password, 10)

    // Crear usuario con UUID
    const result = await executeQuery(
      `INSERT INTO users 
       (id, name, username, email, password, role_id, active, created_at) 
       VALUES (?, ?, ?, ?, ?, ?, ?, NOW())`,
      [
        uniqueId,
        name.trim(),
        usernameValue,
        email.toLowerCase().trim(),
        hashedPassword,
        role_id || null,
        active ? 1 : 0
      ]
    )

    // Obtener usuario creado con role
    const usuarios = await executeQuery(
      `SELECT 
        u.id, u.name, u.email, u.username, 
        u.active, u.role_id, u.created_at, u.updated_at,
        r.id as role_id, r.name as role_name, r.description as role_description, 
        r.permissions as role_permissions
       FROM users u
       LEFT JOIN roles r ON u.role_id = r.id
       WHERE u.id = ?`,
      [uniqueId]
    )

    const usuario = usuarios[0]
    const usuarioFormatted = {
      id: usuario.id,
      name: usuario.name,
      email: usuario.email,
      username: usuario.username,
      active: usuario.active,
      role_id: usuario.role_id,
      created_at: usuario.created_at,
      updated_at: usuario.updated_at,
      role: usuario.role_id ? {
        id: usuario.role_id,
        name: usuario.role_name,
        description: usuario.role_description,
        permissions: parsePermissions(usuario.role_permissions)
      } : null
    }

    return {
      success: true,
      message: 'Usuario creado exitosamente',
      data: usuarioFormatted
    }
  } catch (error: any) {
    console.error('Error al crear usuario:', error)
    throw createError({
      statusCode: error.statusCode || 500,
      message: error.message || 'Error al crear usuario'
    })
  }
})

function parsePermissions(permissionsString: string): any[] {
  if (!permissionsString) return []
  
  try {
    // Intentar parsear como JSON
    return JSON.parse(permissionsString)
  } catch {
    // Si falla, intentar como string separado por comas
    if (typeof permissionsString === 'string') {
      return permissionsString.split(',').map(p => p.trim()).filter(p => p)
    }
    return []
  }
}