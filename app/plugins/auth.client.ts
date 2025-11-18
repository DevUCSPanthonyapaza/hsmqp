import { useAuth } from '~/composables/useAuth'

export default defineNuxtPlugin(async () => {
  const { initAuth, isInitializing } = useAuth()
  if (process.client) {
    await initAuth()
  }
})