<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-amber-50">
    <!-- Header -->
    <header class="bg-white shadow-sm border-b border-purple-100 sticky top-0 z-10">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between py-4">
          <div class="flex items-center gap-4">
            <button 
              @click="navigateTo(`/eventos/${eventId}`)"
              class="text-purple-700 hover:text-purple-900 transition-all flex items-center gap-2 font-medium bg-purple-50 hover:bg-purple-100 px-4 py-2 rounded-lg"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
              </svg>
              Volver al Evento
            </button>
            <h1 class="text-xl font-bold text-gray-900">Editar Evento</h1>
          </div>
        </div>
      </div>
    </header>

    <main class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Loading State -->
      <div v-if="loading" class="flex justify-center items-center py-20">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600"></div>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <div class="text-red-600 text-lg font-semibold mb-2">Error al cargar el evento</div>
        <p class="text-red-500 mb-4">{{ error }}</p>
        <button 
          @click="loadEventData"
          class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg transition-colors"
        >
          Reintentar
        </button>
      </div>

      <!-- Formulario de Edición -->
      <div v-else-if="event" class="bg-white rounded-xl shadow-sm border border-purple-100 overflow-hidden">
        <div class="bg-gradient-to-br from-purple-600 to-purple-700 px-6 py-4">
          <h2 class="text-lg md:text-xl font-bold text-white">Editar Información del Evento</h2>
        </div>

        <form @submit.prevent="guardarCambios" class="p-6 space-y-6">
          <!-- Información Básica -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Título del Evento *
              </label>
              <input
                v-model="formulario.asunto"
                type="text"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                placeholder="Nombre del evento"
              />
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Tipo de Evento *
              </label>
              <select
                v-model="formulario.codigo_tipo_evento"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
              >
                <option value="">Seleccione un tipo</option>
                <option v-for="tipo in tiposEvento" :key="tipo.codigo_evento" :value="tipo.codigo_evento">
                  {{ tipo.tipo_evento }}
                </option>
              </select>
            </div>

            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Descripción
              </label>
              <textarea
                v-model="formulario.descripcion"
                rows="3"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                placeholder="Descripción del evento..."
              ></textarea>
            </div>
          </div>

          <!-- Fecha y Hora -->
          <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Fecha del Evento *
              </label>
              <input
                v-model="formulario.fecha"
                type="date"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
              />
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Hora de Inicio
              </label>
              <input
                v-model="formulario.inicio"
                type="time"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
              />
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Hora de Fin
              </label>
              <input
                v-model="formulario.finalizado"
                type="time"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
              />
            </div>
          </div>

          <!-- Ubicación y Organizador -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Ubicación *
              </label>
              <select
                v-model="formulario.lugar"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
              >
                <option value="">Seleccione una ubicación</option>
                <option v-for="salon in salones" :key="salon.id" :value="salon.id">
                  {{ salon.nombre }} (Capacidad: {{ salon.capacidad }})
                </option>
                <option value="recorrido">Recorrido Procesional</option>
              </select>
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Organizador
              </label>
              <select
                v-model="formulario.organizado_por"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
              >
                <option value="">Seleccione un organizador</option>
                <option v-for="hermano in hermanos" :key="hermano.id" :value="hermano.id">
                  {{ hermano.nombre_completo }}
                </option>
              </select>
            </div>
          </div>

          <!-- Configuraciones -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Capacidad Máxima
              </label>
              <input
                v-model.number="formulario.capacidad_maxima"
                type="number"
                min="1"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                placeholder="Número de asistentes"
              />
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Código de Acceso
              </label>
              <input
                v-model="formulario.codigo_acceso"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                placeholder="Código para registro"
              />
            </div>
          </div>

          <!-- Opciones -->
          <div class="space-y-4">
            <div class="flex items-center">
              <input
                v-model="formulario.requiere_registro"
                type="checkbox"
                class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded"
              />
              <label class="ml-2 text-sm text-gray-700">
                Requiere registro de asistencia
              </label>
            </div>

            <div class="flex items-center">
              <input
                v-model="formulario.es_publico"
                type="checkbox"
                class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded"
              />
              <label class="ml-2 text-sm text-gray-700">
                Evento público
              </label>
            </div>
          </div>

          <!-- Botones de Acción -->
          <div class="flex justify-end gap-3 pt-6 border-t border-gray-200">
            <button
              type="button"
              @click="navigateTo(`/eventos/${eventId}`)"
              class="px-6 py-2 border border-gray-300 text-sm font-medium rounded-lg text-gray-700 bg-white hover:bg-gray-50 transition-colors"
            >
              Cancelar
            </button>
            <button
              type="submit"
              :disabled="guardando || !formularioValido"
              class="px-6 py-2 bg-purple-600 text-white text-sm font-medium rounded-lg hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed transition-colors flex items-center gap-2"
            >
              <svg v-if="guardando" class="animate-spin h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              {{ guardando ? 'Guardando...' : 'Guardar Cambios' }}
            </button>
          </div>
        </form>
      </div>
    </main>
  </div>
</template>

<script setup lang="ts">
// Types
interface Evento {
  id: string;
  asunto: string;
  descripcion: string;
  fecha: string;
  inicio: string;
  finalizado: string;
  lugar: string;
  organizado_por: string;
  codigo_tipo_evento: string;
  tipo_evento: string;
  requiere_registro: boolean;
  es_publico: boolean;
  capacidad_maxima: number;
  codigo_acceso: string;
}

interface TipoEvento {
  id: string;
  codigo_evento: string;
  tipo_evento: string;
  descripcion: string;
  estado: string;
}

interface Salon {
  id: string;
  nombre: string;
  capacidad: number;
  descripcion: string;
  ubicacion: string;
}

interface Hermano {
  id: string;
  nombre_completo: string;
  codigo: string;
  dni: string;
  categoria: string;
}

// Route and State
const route = useRoute()
const eventId = route.params.id as string
const eventosStore = useEventos()

// Estado reactivo
const event = ref<Evento | null>(null)
const loading = ref(true)
const error = ref<string | null>(null)
const guardando = ref(false)

// Datos para formulario
const tiposEvento = ref<TipoEvento[]>([])
const salones = ref<Salon[]>([])
const hermanos = ref<Hermano[]>([])

// Formulario
const formulario = reactive({
  asunto: '',
  descripcion: '',
  fecha: '',
  inicio: '',
  finalizado: '',
  lugar: '',
  organizado_por: '',
  codigo_tipo_evento: '',
  requiere_registro: false,
  es_publico: true,
  capacidad_maxima: 0,
  codigo_acceso: ''
})

// Computed
const formularioValido = computed(() => {
  return formulario.asunto && formulario.fecha && formulario.lugar
})

// Métodos
const loadEventData = async () => {
  loading.value = true
  error.value = null
  
  try {
    const response = await $fetch(`/api/eventos/${eventId}`)
    console.log('🚀 Evento cargado:', response);
    if (response.success) {
      event.value = response.data
      
      // Mapear datos del evento al formulario
      Object.assign(formulario, {
        asunto: event.value.title,
        descripcion: event.value.fullDescription,
        fecha: new Date(event.value.date).toISOString().split('T')[0],
        inicio: event.value.startTime || '',
        finalizado: event.value.endTime || '',
        lugar: event.value.locationId,
        organizado_por: event.value.organizer_id || '',
        codigo_tipo_evento: event.value.code,
        requiere_registro: event.value.requiere_registro || false,
        es_publico: event.value.es_publico !== false,
        capacidad_maxima: event.value.capacity || 0,
        codigo_acceso: event.value.accessCode || ''
      })
    } else {
      error.value = response.message || 'Error al cargar el evento'
    }
  } catch (err: any) {
    console.error('Error loading event:', err)
    error.value = err.message || 'Error de conexión al cargar el evento'
  } finally {
    loading.value = false
  }
}

const loadDatosFormulario = async () => {
  try {
    // Cargar tipos de evento
    const tiposResponse = await $fetch('/api/eventos/tipos')
    if (tiposResponse.success) {
      tiposEvento.value = tiposResponse.data
    }

    // Cargar salones
    const salonesResponse = await $fetch('/api/eventos/salones')
    if (salonesResponse.success) {
      salones.value = salonesResponse.data
    }

    // Cargar hermanos
    hermanos.value = await eventosStore.obtenerHermanos()
    
  } catch (err: any) {
    console.error('Error loading form data:', err)
  }
}

const guardarCambios = async () => {
  if (!formularioValido.value) {
    alert('Por favor complete todos los campos requeridos')
    return
  }

  guardando.value = true
  
  try {
    const response = await $fetch(`/api/eventos/${eventId}`, {
      method: 'PUT',
      body: formulario
    })

    if (response.success) {
      // Mostrar mensaje de éxito
      useToast().success('Evento actualizado', 'Los cambios se guardaron correctamente')
      
      // Redirigir a la página del evento
      await navigateTo(`/eventos/${eventId}`)
    } else {
      throw new Error(response.message || 'Error al guardar los cambios')
    }
  } catch (err: any) {
    console.error('Error saving event:', err)
    useToast().error('Error', err.message || 'Error al guardar los cambios')
  } finally {
    guardando.value = false
  }
}

// Lifecycle
onMounted(async () => {
  await Promise.all([
    loadEventData(),
    loadDatosFormulario()
  ])
})
</script>

<style scoped>
/* Estilos adicionales si son necesarios */
</style>