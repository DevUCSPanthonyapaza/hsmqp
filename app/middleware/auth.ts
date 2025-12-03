//app/middleware/auth.ts
export default defineNuxtRouteMiddleware(() => {
  const { token, user, isInitializing } = useAuth()
  
  // Si está inicializando, esperar
  if (isInitializing.value) {
    return
  }
  
  // Verificar autenticación
  if (!token.value || !user.value) {
    return navigateTo('/login')
  }
})