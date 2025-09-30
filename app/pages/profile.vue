<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Main Content -->
    <main class="max-w-4xl mx-auto py-6 sm:px-6 lg:px-8">
      <div class="mb-6">
        <div class="flex items-center space-x-4">
          <NuxtLink to="/dashboard" class="text-purple-600 hover:text-purple-500">
            ← Volver al Dashboard
          </NuxtLink>
          <h1 class="text-xl font-semibold text-gray-900">Mi Perfil</h1>
        </div>
      </div>
      <div class="px-4 py-6 sm:px-0">
        <div class="grid grid-cols-1 gap-6 lg:grid-cols-2">
          
          <!-- Actualizar Perfil -->
          <div class="bg-white shadow rounded-lg">
            <div class="px-4 py-5 sm:p-6">
              <h3 class="text-lg font-medium text-gray-900 mb-4">
                Actualizar Información Personal
              </h3>
              
              <form @submit.prevent="handleUpdateProfile" class="space-y-4">
                <div>
                  <label for="name" class="form-label">Nombre completo</label>
                  <input
                    id="name"
                    v-model="profileForm.name"
                    type="text"
                    class="form-input"
                    placeholder="Tu nombre completo"
                  />
                </div>
                
                <div>
                  <label for="username" class="form-label">Usuario</label>
                  <input
                    id="username"
                    v-model="profileForm.username"
                    type="text"
                    class="form-input"
                    placeholder="Nombre de usuario"
                  />
                </div>
                
                <div>
                  <label for="email" class="form-label">Email</label>
                  <input
                    id="email"
                    v-model="profileForm.email"
                    type="email"
                    class="form-input"
                    placeholder="tu@email.com"
                  />
                </div>

                <div v-if="profileError" class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded">
                  {{ profileError }}
                </div>

                <div v-if="profileSuccess" class="bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded">
                  {{ profileSuccess }}
                </div>

                <div class="flex justify-end space-x-3">
                  <button
                    type="button"
                    @click="resetProfileForm"
                    class="btn-secondary"
                  >
                    Cancelar
                  </button>
                  <button
                    type="submit"
                    :disabled="profileLoading"
                    class="w-full flex justify-center py-2 px-4 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 disabled:opacity-50 disabled:cursor-not-allowed"
                  >
                    <span v-if="profileLoading">Actualizando...</span>
                    <span v-else>Actualizar Perfil</span>
                  </button>
                </div>
              </form>
            </div>
          </div>

          <!-- Cambiar Contraseña -->
          <div class="bg-white shadow rounded-lg">
            <div class="px-4 py-5 sm:p-6">
              <h3 class="text-lg font-medium text-gray-900 mb-4">
                Cambiar Contraseña
              </h3>
              
              <form @submit.prevent="handleChangePassword" class="space-y-4">
                <div>
                  <label for="currentPassword" class="form-label">Contraseña actual</label>
                  <input
                    id="currentPassword"
                    v-model="passwordForm.currentPassword"
                    type="password"
                    autocomplete="current-password"
                    class="form-input"
                    placeholder="Tu contraseña actual"
                    required
                  />
                </div>
                
                <div>
                  <label for="newPassword" class="form-label">Nueva contraseña</label>
                  <input
                    id="newPassword"
                    v-model="passwordForm.newPassword"
                    type="password"
                    autocomplete="new-password"
                    class="form-input"
                    placeholder="Mínimo 6 caracteres"
                    required
                  />
                </div>
                
                <div>
                  <label for="confirmPassword" class="form-label">Confirmar nueva contraseña</label>
                  <input
                    id="confirmPassword"
                    v-model="passwordForm.confirmPassword"
                    type="password"
                    autocomplete="new-password"
                    class="form-input"
                    placeholder="Confirma tu nueva contraseña"
                    required
                  />
                </div>

                <div v-if="passwordError" class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded">
                  {{ passwordError }}
                </div>

                <div v-if="passwordSuccess" class="bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded">
                  {{ passwordSuccess }}
                </div>

                <div class="flex justify-end space-x-3">
                  <button
                    type="button"
                    @click="resetPasswordForm"
                    class="btn-secondary"
                  >
                    Cancelar
                  </button>
                  <button
                    type="submit"
                    :disabled="passwordLoading"
                    class="btn-primary"
                  >
                    <span v-if="passwordLoading">Cambiando...</span>
                    <span v-else>Cambiar Contraseña</span>
                  </button>
                </div>
              </form>
            </div>
          </div>

        </div>

        <!-- Información Actual -->
        <div class="mt-6 bg-white shadow rounded-lg">
          <div class="px-4 py-5 sm:p-6">
            <h3 class="text-lg font-medium text-gray-900 mb-4">
              Información Actual
            </h3>
            
            <dl class="grid grid-cols-1 gap-x-4 gap-y-3 sm:grid-cols-2">
              <div>
                <dt class="text-sm font-medium text-gray-500">Nombre</dt>
                <dd class="mt-1 text-sm text-gray-900">{{ user?.name }}</dd>
              </div>
              <div>
                <dt class="text-sm font-medium text-gray-500">Usuario</dt>
                <dd class="mt-1 text-sm text-gray-900">{{ user?.username }}</dd>
              </div>
              <div>
                <dt class="text-sm font-medium text-gray-500">Email</dt>
                <dd class="mt-1 text-sm text-gray-900">{{ user?.email }}</dd>
              </div>
              <div>
                <dt class="text-sm font-medium text-gray-500">Rol</dt>
                <dd class="mt-1">
                  <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-purple-100 text-purple-800">
                    {{ user?.role?.name }}
                  </span>
                </dd>
              </div>
              <div>
                <dt class="text-sm font-medium text-gray-500">Estado</dt>
                <dd class="mt-1">
                  <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                    {{ user?.active ? 'Activo' : 'Inactivo' }}
                  </span>
                </dd>
              </div>
              <div>
                <dt class="text-sm font-medium text-gray-500">Miembro desde</dt>
                <dd class="mt-1 text-sm text-gray-900">
                  {{ user?.created_at ? new Date(user.created_at).toLocaleDateString() : 'N/A' }}
                </dd>
              </div>
            </dl>
          </div>
        </div>

      </div>
    </main>
  </div>
</template>

<script setup lang="ts">
definePageMeta({
  middleware: 'auth'
})

const { user, updateProfile, changePassword } = useAuth()

// Formulario de perfil
const profileForm = reactive({
  name: '',
  username: '',
  email: ''
})

const profileLoading = ref(false)
const profileError = ref('')
const profileSuccess = ref('')

// Formulario de contraseña
const passwordForm = reactive({
  currentPassword: '',
  newPassword: '',
  confirmPassword: ''
})

const passwordLoading = ref(false)
const passwordError = ref('')
const passwordSuccess = ref('')

// Inicializar formulario con datos actuales
const initializeProfileForm = () => {
  if (user.value) {
    profileForm.name = user.value.name || ''
    profileForm.username = user.value.username || ''
    profileForm.email = user.value.email || ''
  }
}

// Resetear formularios
const resetProfileForm = () => {
  initializeProfileForm()
  profileError.value = ''
  profileSuccess.value = ''
}

const resetPasswordForm = () => {
  Object.assign(passwordForm, {
    currentPassword: '',
    newPassword: '',
    confirmPassword: ''
  })
  passwordError.value = ''
  passwordSuccess.value = ''
}

// Manejar actualización de perfil
const handleUpdateProfile = async () => {
  if (profileLoading.value) return
  
  profileLoading.value = true
  profileError.value = ''
  profileSuccess.value = ''

  try {
    // Solo enviar campos que han cambiado
    const updates: any = {}
    
    if (profileForm.name !== user.value?.name) {
      updates.name = profileForm.name
    }
    if (profileForm.username !== user.value?.username) {
      updates.username = profileForm.username
    }
    if (profileForm.email !== user.value?.email) {
      updates.email = profileForm.email
    }

    if (Object.keys(updates).length === 0) {
      profileError.value = 'No hay cambios para actualizar'
      return
    }

    const response = await updateProfile(updates)
    
    if (response.success) {
      profileSuccess.value = 'Perfil actualizado exitosamente'
      // Actualizar formulario con nuevos datos
      initializeProfileForm()
    } else {
      profileError.value = response.message
    }
  } catch (err) {
    profileError.value = 'Error de conexión'
  } finally {
    profileLoading.value = false
  }
}

// Manejar cambio de contraseña
const handleChangePassword = async () => {
  if (passwordLoading.value) return
  
  passwordLoading.value = true
  passwordError.value = ''
  passwordSuccess.value = ''

  // Validar que las contraseñas coincidan
  if (passwordForm.newPassword !== passwordForm.confirmPassword) {
    passwordError.value = 'Las nuevas contraseñas no coinciden'
    passwordLoading.value = false
    return
  }

  try {
    const response = await changePassword(passwordForm)
    
    if (response.success) {
      passwordSuccess.value = 'Contraseña actualizada exitosamente'
      resetPasswordForm()
    } else {
      passwordError.value = response.message
    }
  } catch (err) {
    passwordError.value = 'Error de conexión'
  } finally {
    passwordLoading.value = false
  }
}



// Inicializar formulario cuando el componente se monta
onMounted(() => {
  initializeProfileForm()
})

// Reinicializar si el usuario cambia
watch(user, () => {
  initializeProfileForm()
}, { deep: true })
</script>