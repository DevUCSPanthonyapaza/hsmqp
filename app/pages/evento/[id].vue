<template>
  <div class="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100">
    <!-- Loading -->
    <div v-if="loading" class="flex items-center justify-center min-h-screen">
      <div class="text-center">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-blue-600 mx-auto"></div>
        <p class="mt-4 text-gray-600">Cargando evento...</p>
      </div>
    </div>

    <!-- Evento no encontrado -->
    <div v-else-if="!evento" class="flex items-center justify-center min-h-screen">
      <div class="text-center">
        <svg class="mx-auto h-16 w-16 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.172 16.172a4 4 0 015.656 0M9 12h6m-6-4h6m2 5.291A7.962 7.962 0 0112 15c-2.34 0-4.29-1.007-5.824-2.709M15 17H9v-2.5A2.5 2.5 0 0111.5 12h1A2.5 2.5 0 0115 14.5V17z"></path>
        </svg>
        <h2 class="mt-4 text-2xl font-bold text-gray-900">Evento no encontrado</h2>
        <p class="mt-2 text-gray-600">El evento que buscas no existe o ya no está disponible.</p>
      </div>
    </div>

    <!-- Contenido principal -->
    <div v-else class="container mx-auto px-4 py-8">
      <div class="max-w-2xl mx-auto">
        <!-- Header del evento -->
        <div class="bg-white rounded-lg shadow-lg overflow-hidden mb-8">
          <div class="bg-gradient-to-r from-blue-600 to-indigo-600 px-6 py-8 text-white">
            <div class="text-center">
              <h1 class="text-3xl font-bold mb-2">{{ evento.asunto }}</h1>
              <p class="text-blue-100 text-lg">{{ evento.tipo_evento }}</p>
            </div>
          </div>
          
          <div class="px-6 py-6">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div class="flex items-center">
                <svg class="w-5 h-5 text-gray-400 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                </svg>
                <div>
                  <p class="text-sm text-gray-500">Fecha</p>
                  <p class="font-medium">{{ formatearFecha(evento.fecha) }}</p>
                </div>
              </div>
              
              <div v-if="evento.lugar" class="flex items-center">
                <svg class="w-5 h-5 text-gray-400 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path>
                </svg>
                <div>
                  <p class="text-sm text-gray-500">Lugar</p>
                  <p class="font-medium">{{ evento.lugar }}</p>
                </div>
              </div>
              
              <div v-if="evento.inicio" class="flex items-center">
                <svg class="w-5 h-5 text-gray-400 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                </svg>
                <div>
                  <p class="text-sm text-gray-500">Hora de inicio</p>
                  <p class="font-medium">{{ formatearHora(evento.inicio) }}</p>
                </div>
              </div>
              
              <div v-if="evento.organizado_por" class="flex items-center">
                <svg class="w-5 h-5 text-gray-400 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                </svg>
                <div>
                  <p class="text-sm text-gray-500">Organizado por</p>
                  <p class="font-medium">{{ evento.organizado_por }}</p>
                </div>
              </div>
            </div>
            
            <div v-if="evento.descripcion" class="mt-6 pt-6 border-t border-gray-200">
              <h3 class="text-lg font-medium text-gray-900 mb-2">Descripción</h3>
              <p class="text-gray-600 leading-relaxed">{{ evento.descripcion }}</p>
            </div>
          </div>
        </div>

        <!-- Formulario de registro -->
        <div class="bg-white rounded-lg shadow-lg p-6">
          <div class="text-center mb-6">
            <h2 class="text-2xl font-bold text-gray-900 mb-2">Registrar Asistencia</h2>
            <p class="text-gray-600">Ingresa tu DNI para confirmar tu asistencia al evento</p>
          </div>

          <!-- Mensaje de éxito -->
          <div v-if="mensajeExito" class="mb-6 p-4 bg-green-50 border border-green-200 rounded-md">
            <div class="flex">
              <svg class="w-5 h-5 text-green-400 mr-3 mt-0.5" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"></path>
              </svg>
              <div>
                <h3 class="text-sm font-medium text-green-800">¡Registro exitoso!</h3>
                <p class="text-sm text-green-700 mt-1">{{ mensajeExito }}</p>
              </div>
            </div>
          </div>

          <!-- Mensaje de error -->
          <div v-if="mensajeError" class="mb-6 p-4 bg-red-50 border border-red-200 rounded-md">
            <div class="flex">
              <svg class="w-5 h-5 text-red-400 mr-3 mt-0.5" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd"></path>
              </svg>
              <div>
                <h3 class="text-sm font-medium text-red-800">Error en el registro</h3>
                <p class="text-sm text-red-700 mt-1">{{ mensajeError }}</p>
              </div>
            </div>
          </div>

          <form @submit.prevent="registrarAsistencia" class="space-y-6">
            <div>
              <label for="dni" class="block text-sm font-medium text-gray-700 mb-2">
                Número de DNI *
              </label>
              <input
                id="dni"
                v-model="formulario.dni"
                type="text"
                required
                maxlength="8"
                pattern="[0-9]{8}"
                placeholder="Ingresa tu DNI (8 dígitos)"
                class="w-full px-4 py-3 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500 text-lg"
                :disabled="registrando"
              />
              <p class="mt-1 text-sm text-gray-500">
                Ingresa tu DNI de 8 dígitos para registrar tu asistencia
              </p>
            </div>

            <div class="flex items-center">
              <input
                id="confirmar-asistencia"
                v-model="formulario.asistencia"
                type="checkbox"
                class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
                :disabled="registrando"
              />
              <label for="confirmar-asistencia" class="ml-2 block text-sm text-gray-900">
                Confirmo mi asistencia a este evento
              </label>
            </div>

            <button
              type="submit"
              :disabled="registrando || !formulario.dni || formulario.dni.length !== 8"
              class="w-full flex justify-center py-3 px-4 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <svg v-if="registrando" class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              {{ registrando ? 'Registrando...' : 'Registrar Asistencia' }}
            </button>
          </form>

          <div class="mt-6 pt-6 border-t border-gray-200 text-center">
            <p class="text-sm text-gray-500">
              ¿Problemas con el registro? Contacta al organizador del evento.
            </p>
          </div>
        </div>

        <!-- Estadísticas del evento -->
        <div class="mt-8 bg-white rounded-lg shadow-lg p-6">
          <h3 class="text-lg font-medium text-gray-900 mb-4 text-center">Estadísticas del Evento</h3>
          <div class="grid grid-cols-2 gap-4">
            <div class="text-center">
              <div class="text-3xl font-bold text-blue-600">{{ evento.total_registrados || 0 }}</div>
              <div class="text-sm text-gray-500">Registrados</div>
            </div>
            <div class="text-center">
              <div class="text-3xl font-bold text-green-600">{{ evento.total_asistentes || 0 }}</div>
              <div class="text-sm text-gray-500">Asistentes</div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'

// Esta página no requiere autenticación
definePageMeta({
  layout: false
})

// Obtener el ID del evento de la ruta
const route = useRoute()
const eventoId = route.params.id as string

// Estado reactivo
const loading = ref(false)
const registrando = ref(false)
const evento = ref<any>(null)
const mensajeExito = ref('')
const mensajeError = ref('')

const formulario = reactive({
  dni: '',
  asistencia: true
})

// Métodos
const cargarEvento = async () => {
  loading.value = true
  try {
    const response: any = await $fetch(`/api/eventos/publico/${eventoId}`)
    
    if (response.success) {
      evento.value = response.data
    } else {
      evento.value = null
    }
  } catch (error) {
    console.error('Error al cargar evento:', error)
    evento.value = null
  } finally {
    loading.value = false
  }
}

const registrarAsistencia = async () => {
  if (!formulario.dni || formulario.dni.length !== 8) {
    mensajeError.value = 'Por favor, ingresa un DNI válido de 8 dígitos.'
    return
  }

  registrando.value = true
  mensajeError.value = ''
  mensajeExito.value = ''

  try {
    const response: any = await $fetch(`/api/eventos/publico/${eventoId}/registrar-asistencia`, {
      method: 'POST',
      body: {
        dni: formulario.dni,
        asistencia: formulario.asistencia
      }
    })

    if (response?.success) {
      mensajeExito.value = response.message || 'Tu asistencia ha sido registrada correctamente.'
      
      // Limpiar formulario
      formulario.dni = ''
      formulario.asistencia = true
      
      // Recargar estadísticas del evento
      await cargarEvento()
    } else {
      mensajeError.value = response?.message || 'Error al registrar la asistencia. Inténtalo nuevamente.'
    }
  } catch (error: any) {
    console.error('Error al registrar asistencia:', error)
    mensajeError.value = error?.data?.message || 'Error al registrar la asistencia. Inténtalo nuevamente.'
  } finally {
    registrando.value = false
  }
}

const formatearFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const formatearHora = (fechaHora: string) => {
  return new Date(fechaHora).toLocaleTimeString('es-ES', {
    hour: '2-digit',
    minute: '2-digit'
  })
}

// Validar DNI mientras se escribe
watch(() => formulario.dni, (newDni) => {
  // Solo permitir números
  formulario.dni = newDni.replace(/\D/g, '')
  
  // Limpiar mensajes cuando se empiece a escribir
  if (mensajeError.value || mensajeExito.value) {
    mensajeError.value = ''
    mensajeExito.value = ''
  }
})

// Cargar datos al montar
onMounted(() => {
  cargarEvento()
})

useHead({
  title: computed(() => evento.value ? `${evento.value.asunto} - Registro de Asistencia` : 'Evento - Registro de Asistencia')
})
</script>

<style scoped>
/* Estilos adicionales si son necesarios */
</style>