<template>
  <div class="min-h-screen flex items-center justify-center bg-gray-50 py-12 px-4 sm:px-6 lg:px-8">
    <div class="max-w-md w-full space-y-8">
      <div>
        <h2 class="mt-6 text-center text-3xl font-extrabold text-gray-900">
          Crear nueva cuenta
        </h2>
        <p class="mt-2 text-center text-sm text-gray-600">
          Completa los datos para registrarte
        </p>
      </div>
      
      <form class="mt-8 space-y-6" @submit.prevent="handleRegister">
        <div class="rounded-md shadow-sm -space-y-px">
          <!-- Nombre completo -->
          <div>
            <label for="fullName" class="sr-only">Nombre completo</label>
            <input
              id="fullName"
              v-model="form.fullName"
              name="fullName"
              type="text"
              required
              class="appearance-none rounded-none relative block w-full px-3 py-2 border border-gray-300 placeholder-gray-500 text-gray-900 rounded-t-md focus:outline-none focus:ring-purple-500 focus:border-purple-500 focus:z-10 sm:text-sm"
              placeholder="Nombre completo"
            />
          </div>
          
          <!-- Username -->
          <div>
            <label for="username" class="sr-only">Nombre de usuario</label>
            <input
              id="username"
              v-model="form.username"
              name="username"
              type="text"
              required
              class="appearance-none rounded-none relative block w-full px-3 py-2 border border-gray-300 placeholder-gray-500 text-gray-900 focus:outline-none focus:ring-purple-500 focus:border-purple-500 focus:z-10 sm:text-sm"
              placeholder="Nombre de usuario"
            />
          </div>
          
          <!-- Email -->
          <div>
            <label for="email" class="sr-only">Correo electrónico</label>
            <input
              id="email"
              v-model="form.email"
              name="email"
              type="email"
              required
              class="appearance-none rounded-none relative block w-full px-3 py-2 border border-gray-300 placeholder-gray-500 text-gray-900 focus:outline-none focus:ring-purple-500 focus:border-purple-500 focus:z-10 sm:text-sm"
              placeholder="Correo electrónico"
            />
          </div>
          
          <!-- Password -->
          <div>
            <label for="password" class="sr-only">Contraseña</label>
            <input
              id="password"
              v-model="form.password"
              name="password"
              type="password"
              required
              class="appearance-none rounded-none relative block w-full px-3 py-2 border border-gray-300 placeholder-gray-500 text-gray-900 focus:outline-none focus:ring-purple-500 focus:border-purple-500 focus:z-10 sm:text-sm"
              placeholder="Contraseña"
            />
          </div>
          
          <!-- Confirm Password -->
          <div>
            <label for="confirmPassword" class="sr-only">Confirmar contraseña</label>
            <input
              id="confirmPassword"
              v-model="form.confirmPassword"
              name="confirmPassword"
              type="password"
              required
              class="appearance-none rounded-none relative block w-full px-3 py-2 border border-gray-300 placeholder-gray-500 text-gray-900 rounded-b-md focus:outline-none focus:ring-purple-500 focus:border-purple-500 focus:z-10 sm:text-sm"
              placeholder="Confirmar contraseña"
            />
          </div>
        </div>

        <!-- Selector de categoría de hermano (solo para administradores) -->
        <div class="mt-6">
          <label class="flex items-center">
            <input
              v-model="form.asignarCategoriaEspecifica"
              type="checkbox"
              class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded"
            />
            <span class="ml-2 text-sm text-gray-700">Asignar categoría específica de hermano</span>
          </label>
        </div>

        <!-- Componente selector de categoría -->
        <div v-if="form.asignarCategoriaEspecifica" class="mt-4">
          <HermanoCategoriaSelector v-model="form.categoriaHermano" />
        </div>

        <!-- Mensajes de error/éxito -->
        <div v-if="errorMessage" class="rounded-md bg-red-50 p-4">
          <div class="flex">
            <div class="ml-3">
              <h3 class="text-sm font-medium text-red-800">
                Error en el registro
              </h3>
              <div class="mt-2 text-sm text-red-700">
                {{ errorMessage }}
              </div>
            </div>
          </div>
        </div>

        <div v-if="successMessage" class="rounded-md bg-green-50 p-4">
          <div class="flex">
            <div class="ml-3">
              <h3 class="text-sm font-medium text-green-800">
                Registro exitoso
              </h3>
              <div class="mt-2 text-sm text-green-700">
                {{ successMessage }}
              </div>
            </div>
          </div>
        </div>

        <!-- Botón de registro -->
        <div>
          <button
            type="submit"
            :disabled="loading"
            class="group relative w-full flex justify-center py-2 px-4 border border-transparent text-sm font-medium rounded-md text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 disabled:opacity-50"
          >
            <span v-if="loading" class="mr-2">
              <svg class="animate-spin h-4 w-4" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
            </span>
            {{ loading ? 'Registrando...' : 'Registrarse' }}
          </button>
        </div>

        <!-- Link al login -->
        <div class="text-center">
          <p class="text-sm text-gray-600">
            ¿Ya tienes una cuenta?
            <NuxtLink to="/login" class="font-medium text-purple-600 hover:text-purple-500">
              Inicia sesión aquí
            </NuxtLink>
          </p>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup lang="ts">
const { register } = useAuth()

// Estados reactivos
const loading = ref(false)
const errorMessage = ref('')
const successMessage = ref('')

// Formulario
const form = ref({
  fullName: '',
  username: '',
  email: '',
  password: '',
  confirmPassword: '',
  asignarCategoriaEspecifica: false,
  categoriaHermano: null as any
})

// Función de registro
const handleRegister = async () => {
  errorMessage.value = ''
  successMessage.value = ''

  // Validar contraseñas
  if (form.value.password !== form.value.confirmPassword) {
    errorMessage.value = 'Las contraseñas no coinciden'
    return
  }

  loading.value = true

  try {
    // Datos básicos del usuario (usando 'name' en lugar de 'fullName' según RegisterRequest)
    const userData = {
      name: form.value.fullName,
      username: form.value.username,
      email: form.value.email,
      password: form.value.password
    }

    // Registrar usuario
    const result = await register(userData)

    if (result.success) {
      successMessage.value = 'Usuario registrado exitosamente'

      // Si se debe asignar categoría específica
      if (form.value.asignarCategoriaEspecifica && form.value.categoriaHermano && result.user?.id) {
        try {
          // Llamar directamente a la API de asignaciones
          await $fetch('/api/hermanos/asignaciones', {
            method: 'POST',
            body: {
              colegiado_id: result.user.id,
              categoria_id: form.value.categoriaHermano.categoria_id,
              cuadrilla_id: form.value.categoriaHermano.cuadrilla_id,
              instrumento_id: form.value.categoriaHermano.instrumento_id,
              rol_especifico: form.value.categoriaHermano.rol_especifico,
              observaciones: form.value.categoriaHermano.observaciones
            }
          })
        } catch (categoriaError) {
          console.error('Error al asignar categoría:', categoriaError)
          // No mostramos error aquí porque el usuario ya se registró exitosamente
        }
      }

      // Redirigir al login después de un breve delay
      setTimeout(() => {
        navigateTo('/login')
      }, 2000)
    } else {
      errorMessage.value = result.message || 'Error en el registro'
    }
  } catch (error: any) {
    errorMessage.value = error.message || 'Error en el registro'
    console.error('Error en registro:', error)
  } finally {
    loading.value = false
  }
}
</script>