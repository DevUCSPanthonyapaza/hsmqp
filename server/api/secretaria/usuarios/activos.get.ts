// server/api/secretaria/usuarios/activos.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const usuarios = await executeQuery(`
      SELECT 
        u.id,
        u.username,
        u.email,
        u.name,
        u.pic_user,
        r.name as rol_nombre,
        r.id as rol_id
      FROM users u
      LEFT JOIN roles r ON u.role_id = r.id
      WHERE u.active = 1
      ORDER BY u.name
    `)

    return {
      success: true,
      data: usuarios.map((user: any) => ({
        id: user.id,
        username: user.username,
        email: user.email,
        nombre: user.name,
        avatar: user.pic_user,
        rol: {
          id: user.rol_id,
          nombre: user.rol_nombre
        }
      })),
      total: usuarios.length
    }

  } catch (error: any) {
    console.error('Error al obtener usuarios:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener usuarios'
    })
  }
})