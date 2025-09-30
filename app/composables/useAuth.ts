import type { User, LoginRequest, RegisterRequest, AuthResponse, UpdateProfileRequest, ChangePasswordRequest } from '~/shared/types/auth'

export const useAuth = () => {
  const user = useState<User | null>('auth.user', () => null)
  const token = useState<string | null>('auth.token', () => null)
  const isInitializing = useState<boolean>('auth.initializing', () => true)
  const isLoggedIn = computed(() => !!user.value && !!token.value)

  // Función para marcar inicialización como completa
  const setInitialized = () => {
    isInitializing.value = false
  }

  // Sincronizar token con localStorage (solo en cliente)
  if (import.meta.client) {
    watch(token, (newToken) => {
      try {
        if (newToken) {
          localStorage.setItem('auth_token', newToken)
        } else {
          localStorage.removeItem('auth_token')
        }
      } catch (error) {
        console.warn('Error accessing localStorage:', error)
      }
    }, { immediate: false })
  }

  // Inicializar autenticación
  const initAuth = async () => {
    if (!import.meta.client) return

    isInitializing.value = true

    try {
      const storedToken = localStorage.getItem('auth_token')
      
      if (storedToken) {
        token.value = storedToken
        await verifyToken()
      }
    } catch (error) {
      console.error('Error initializing auth:', error)
      user.value = null
      token.value = null
    } finally {
      isInitializing.value = false
    }
  }

  // Verificar token con el servidor
  const verifyToken = async (): Promise<boolean> => {
    if (!token.value) return false

    try {
      const response = await $fetch<AuthResponse>('/api/auth/me', {
        headers: {
          Authorization: `Bearer ${token.value}`
        }
      })

      if (response.success && response.user) {
        user.value = response.user
        return true
      } else {
        return false
      }
    } catch (error) {
      console.error('Error verificando token:', error)
      return false
    }
  }

  // Login
  const login = async (credentials: LoginRequest): Promise<AuthResponse> => {
    try {
      const response = await $fetch<AuthResponse>('/api/auth/login', {
        method: 'POST',
        body: credentials
      })

      if (response.success && response.user && response.token) {
        user.value = response.user
        token.value = response.token
        // El watcher se encarga de guardar en localStorage
      }

      return response
    } catch (error) {
      return {
        success: false,
        message: 'Error de conexión'
      }
    }
  }

  // Register
  const register = async (userData: RegisterRequest): Promise<AuthResponse> => {
    try {
      const response = await $fetch<AuthResponse>('/api/auth/register', {
        method: 'POST',
        body: userData
      })

      return response
    } catch (error) {
      return {
        success: false,
        message: 'Error de conexión'
      }
    }
  }

  // Logout
  const logout = async () => {
    try {
      if (token.value) {
        await $fetch('/api/auth/logout', {
          method: 'POST',
          headers: {
            Authorization: `Bearer ${token.value}`
          }
        })
      }
    } catch (error) {
      // Error silencioso en logout
    } finally {
      // Limpiar estado local
      user.value = null
      token.value = null
    }
  }

  // Verificar permisos
  const hasPermission = (permission: string): boolean => {
    return user.value?.role?.permissions?.[permission] || false
  }

  // Verificar rol
  const hasRole = (roleName: string): boolean => {
    return user.value?.role?.name === roleName
  }

  // Actualizar perfil
  const updateProfile = async (profileData: UpdateProfileRequest): Promise<AuthResponse> => {
    try {
      const response = await $fetch<AuthResponse>('/api/auth/update-profile', {
        method: 'PUT',
        headers: {
          Authorization: `Bearer ${token.value}`
        },
        body: profileData
      })

      if (response.success && response.user) {
        user.value = response.user
      }

      return response
    } catch (error) {
      return {
        success: false,
        message: 'Error de conexión'
      }
    }
  }

  // Cambiar contraseña
  const changePassword = async (passwordData: ChangePasswordRequest): Promise<AuthResponse> => {
    try {
      const response = await $fetch<AuthResponse>('/api/auth/change-password', {
        method: 'PUT',
        headers: {
          Authorization: `Bearer ${token.value}`
        },
        body: passwordData
      })

      return response
    } catch (error) {
      return {
        success: false,
        message: 'Error de conexión'
      }
    }
  }

  return {
    user: readonly(user),
    token: readonly(token),
    isLoggedIn,
    isInitializing: readonly(isInitializing),
    initAuth,
    verifyToken,
    login,
    register,
    logout,
    updateProfile,
    changePassword,
    hasPermission,
    hasRole,
    setInitialized
  }
}