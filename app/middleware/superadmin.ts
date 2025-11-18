/**
 * Middleware para verificar que solo los superadministradores puedan acceder
 */
export default defineNuxtRouteMiddleware(async (to) => {
  const { user } = useAuth()

  // Si aún no hay usuario, redirigir al login
  if (!user.value) {
    return navigateTo('/login')
  }

  // Verificar si es superadministrador
  if (user.value.role?.name !== 'Superadministrador') {
    return navigateTo('/dashboard?error=admin_only')
  }
})
