import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    const roles = await executeQuery(
      'SELECT * FROM roles ORDER BY name ASC'
    )

    const rolesFormatted = roles.map((role: any) => {
      let permissions = []
      
      try {
        if (role.permissions) {
          if (typeof role.permissions === 'string') {
            permissions = JSON.parse(role.permissions)
          } else if (typeof role.permissions === 'object') {
            permissions = role.permissions
          }
        }
      } catch (parseError) {
        console.warn(`Error parsing permissions for role ${role.id}:`, parseError)
        permissions = []
      }
      
      return {
        ...role,
        permissions
      }
    })

    return {
      success: true,
      data: rolesFormatted
    }
  } catch (error: any) {
    console.error('Error al obtener roles:', error)
    throw createError({
      statusCode: 500,
      message: error.message || 'Error al obtener roles'
    })
  }
})