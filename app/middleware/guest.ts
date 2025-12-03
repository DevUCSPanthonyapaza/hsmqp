//app/middleware/guest.ts
export default defineNuxtRouteMiddleware(() => {
  const { isLoggedIn } = useAuth()
  
  // Si ya está logueado, redirigir al dashboard
  if (isLoggedIn.value) {
    return navigateTo('/dashboard')
  }
})