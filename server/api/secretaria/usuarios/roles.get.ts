// server/api/secretaria/usuarios/roles.get.ts
import { executeQuery } from '../../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const roles = await executeQuery(`
      SELECT 
        id,
        name as nombre,
        description as descripcion,
        permissions
      FROM roles
      WHERE name IN ('secretaria', 'mayordomo', 'tesorero', 'super_administrador')
      ORDER BY name
    `)

    return {
      success: true,
      data: roles,
      total: roles.length
    }

  } catch (error: any) {
    console.error('Error al obtener roles:', error)
    throw createError({
      statusCode: 500,
      statusMessage: 'Error al obtener roles'
    })
  }
})