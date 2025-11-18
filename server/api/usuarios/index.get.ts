import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  const query = getQuery(event)

  const page = parseInt(query.page as string) || 1
  const limit = parseInt(query.limit as string) || 10
  const offset = (page - 1) * limit
  const busqueda = query.busqueda as string
  const role = query.role as string
  const estado = query.estado as string

  try {
    const conditions: string[] = []
    const params: any[] = []

    // Filtros
    if (busqueda) {
      conditions.push('(u.name LIKE ? OR u.email LIKE ? OR u.username LIKE ?)')
      params.push(`%${busqueda}%`, `%${busqueda}%`, `%${busqueda}%`)
    }

    if (role) {
      conditions.push('u.role_id = ?')
      params.push(role)
    }

    if (estado !== undefined && estado !== '') {
      const estadoBool = estado === 'true' || estado === '1' ? 1 : 0
      conditions.push('u.active = ?')
      params.push(estadoBool)
    }

    const whereClause = conditions.length > 0 ? `WHERE ${conditions.join(' AND ')}` : ''

    // Contar total
    const countResult = await executeQuery(
      `SELECT COUNT(*) as total FROM users u ${whereClause}`,
      params
    ) as any[]
    const total = countResult[0]?.total || 0
  
    // Obtener usuarios con role
    const usuarios = await executeQuery(
      `SELECT 
        u.id, u.name, u.email, u.username ,
        u.active, u.role_id, u.created_at, u.updated_at,
        r.id as role_id, r.name as role_name, r.description as role_description, 
        r.permissions as role_permissions
      FROM users u
      LEFT JOIN roles r ON u.role_id = r.id
      ${whereClause}
      ORDER BY u.created_at DESC
      LIMIT ${limit} OFFSET ${offset}`,
      params // Solo los parámetros del where
    );

    // Formatear respuesta
    const usuariosFormatted = usuarios.map((u: any) => ({
      id: u.id,
      name: u.name,
      email: u.email,
      username: u.username,
      telefono: u.telefono,
      direccion: u.direccion,
      active: u.active,
      role_id: u.role_id,
      created_at: u.created_at,
      updated_at: u.updated_at,
      role: u.role_id ? {
        id: u.role_id,
        name: u.role_name,
        description: u.role_description,
        permissions: parsePermissions(u.role_permissions)
      } : null
    }))

    return {
      success: true,
      data: usuariosFormatted,
      total,
      page,
      limit,
      total_pages: Math.ceil(total / limit)
    }
  } catch (error: any) {
    console.error('Error al obtener usuarios:', error)
    throw createError({
      statusCode: 500,
      message: error.message || 'Error al obtener usuarios'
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