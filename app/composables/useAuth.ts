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

// En useAuth.ts - AGREGAR ESTE MÉTODO
const clearExpiredToken = () => {
  if (!import.meta.client) return
  
  const storedToken = localStorage.getItem('auth_token')
  if (storedToken) {
    console.log('🧹 Limpiando token expirado')
    localStorage.removeItem('auth_token')
    token.value = null
    user.value = null
  }
}

// Y modificar initAuth para usar esta función
const initAuth = async () => {
  if (!import.meta.client) return

  isInitializing.value = true

  try {
    const storedToken = localStorage.getItem('auth_token')
    
    if (storedToken) {
      // Verificar si el token está expirado antes de usarlo
      const isExpired = checkTokenExpiry(storedToken)
      
      if (isExpired) {
        console.log('🗑️ Token expirado, limpiando...')
        clearExpiredToken()
      } else {
        token.value = storedToken
        const isValid = await verifyToken()
        
        if (!isValid) {
          clearExpiredToken()
        }
      }
    }
  } catch (error) {
    console.error('Error initializing auth:', error)
    clearExpiredToken()
  } finally {
    isInitializing.value = false
  }
}

// Nueva función para verificar expiración
const checkTokenExpiry = (token: string): boolean => {
  try {
    // Decodificar el token JWT (si es JWT)
    const payload = JSON.parse(atob(token.split('.')[1]))
    const expiry = payload.exp * 1000 // Convertir a milisegundos
    
    return Date.now() > expiry
  } catch {
    return true // Si hay error, asumir expirado
  }
}

const verifyToken = async (): Promise<boolean> => {
  if (!token.value) return false

  try {
    console.log('🌐 Llamando a /api/auth/me...') // <-- AGREGAR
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
    console.error('❌ Error verificando token:', error) // <-- AGREGAR
    return false
  }
}

const refreshTokenIfNeeded = async (): Promise<string | null> => {
  if (!token.value) return null
  
  try {
    const response = await $fetch<AuthResponse>('/api/auth/verify-token', {
      headers: {
        Authorization: `Bearer ${token.value}`
      }
    })
    
    if (response.success) {
      return token.value
    }
    
    // Intentar refresh si tu API lo soporta
    const refreshResponse = await $fetch<AuthResponse>('/api/auth/refresh', {
      method: 'POST',
      headers: {
        Authorization: `Bearer ${token.value}`
      }
    })
    
    if (refreshResponse.success && refreshResponse.token) {
      token.value = refreshResponse.token
      return refreshResponse.token
    }
    
    // Si no se pudo refrescar, limpiar
    logout()
    return null
    
  } catch (error) {
    console.error('Error refreshing token:', error)
    logout()
    return null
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
  // Limpiar todo inmediatamente
  user.value = null
  token.value = null
  
  if (import.meta.client) {
    localStorage.clear()
    sessionStorage.clear()
    
    // Forzar recarga completa
    window.location.href = '/login'
  }
  
  return { success: true }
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
    setInitialized,
    refreshTokenIfNeeded,
    clearExpiredToken
  }
}