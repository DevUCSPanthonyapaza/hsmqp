//app/middleware/role-permissions.ts
export default defineNuxtRouteMiddleware(async (to) => {
  const { user } = useAuth()

  // Si aún no hay usuario, redirigir al login
  if (!user.value) {
    return navigateTo('/login')
  }

  // Verificar si el usuario está activo
  if (!user.value.active) {
    return navigateTo('/login?error=account_inactive')
  }

  // Definir permisos por rol
  const rolePermissions: Record<string, string[]> = {
    'Superadministrador': ['*'], // Acceso total
    'Mayordomo': [
      'dashboard',
      'hermanos',
      'hermanos/*',
      'secretaria',
      'secretaria/*',
      'eventos',
      'eventos/*',
      'asistencias',
      'asistencias/*',
      'certificados',
      'certificados/*',
      'egresos',
      'egresos/*',
      'ingresos',
      'ingresos/*',
      'inventario',
      'inventario/*',
      'reportes',
      'reportes/*',
      'profile',
      'configuracion'
    ],
    'Secretaria': [
      'dashboard',
      'hermanos',
      'hermanos/*',
      'secretaria',
      'secretaria/*',
      'eventos',
      'eventos/*',
      'asistencias',
      'asistencias/*',
      'certificados',
      'certificados/*',
      'profile'
    ],
    'Tesorero': [
      'dashboard',
      'egresos',
      'egresos/*',
      'ingresos',
      'ingresos/*',
      'inventario',
      'inventario/*',
      'reportes',
      'reportes/*',
      'profile'
    ]
  }

  // Obtener el rol del usuario
  const userRole = user.value.role?.name

  if (!userRole) {
    return navigateTo('/dashboard?error=no_role')
  }

  // Obtener los permisos del rol
  const permissions = rolePermissions[userRole] || []

  // Si el rol tiene acceso total (*)
  if (permissions.includes('*')) {
    return
  }

  // Extraer la ruta principal (primera parte después del /)
  const pathParts = to.path.split('/').filter(Boolean)
  const mainPath = pathParts[0] || 'dashboard'

  // Verificar si la ruta completa está permitida
  const fullPath = pathParts.join('/')
  
  // Verificar si tiene permiso para la ruta exacta
  if (permissions.includes(fullPath)) {
    return
  }

  // Verificar si tiene permiso para la ruta principal
  if (permissions.includes(mainPath)) {
    return
  }

  // Verificar si tiene permiso con wildcard (ej: hermanos/*)
  const wildcardPath = `${mainPath}/*`
  if (permissions.includes(wildcardPath)) {
    return
  }

  // Si llegamos aquí, no tiene permisos
  console.warn(`Acceso denegado a ${to.path} para el rol ${userRole}`)
  
  return navigateTo('/dashboard?error=access_denied')
})
