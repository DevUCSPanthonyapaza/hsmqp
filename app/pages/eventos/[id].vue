<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b border-gray-200">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <h1 class="text-2xl font-bold text-gray-900">Editar Evento</h1>
            <p class="mt-1 text-sm text-gray-500">
              Modifica la información del evento
            </p>
          </div>
          <div class="flex space-x-3">
            <NuxtLink
              to="/eventos"
              class="inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path>
              </svg>
              Volver a Eventos
            </NuxtLink>
          </div>
        </div>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-8">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error -->
    <div v-else-if="error" class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <div class="bg-red-50 border border-red-200 rounded-md p-4">
        <div class="flex">
          <svg class="h-5 w-5 text-red-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
          </svg>
          <div class="ml-3">
            <h3 class="text-sm font-medium text-red-800">Error al cargar el evento</h3>
            <p class="mt-1 text-sm text-red-700">{{ error }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Formulario -->
    <div v-else class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <div class="bg-white shadow-sm rounded-lg">
        <form @submit.prevent="guardarEvento" class="p-6 space-y-6">
          <!-- Información básica -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Asunto *</label>
              <input
                v-model="formulario.asunto"
                type="text"
                required
                maxlength="150"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                placeholder="Título del evento"
              />
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Evento *</label>
              <select
                v-model="formulario.codigo_tipo_evento"
                @change="actualizarTipoEvento"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Seleccionar tipo</option>
                <option v-for="tipo in tiposEventos" :key="tipo.id" :value="tipo.codigo_evento">
                  {{ tipo.tipo_evento }}
                </option>
              </select>
            </div>
          </div>

          <!-- Fecha -->
          <div class="grid grid-cols-1 md:grid-cols-1 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Fecha *</label>
              <input
                v-model="formulario.fecha"
                type="date"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
          </div>

          <!-- Lugar y organizador -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Lugar</label>
              <input
                v-model="formulario.lugar"
                type="text"
                maxlength="150"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                placeholder="Ubicación del evento"
              />
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Organizado por</label>
              <input
                v-model="formulario.organizado_por"
                type="text"
                maxlength="150"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                placeholder="Nombre del organizador"
              />
            </div>
          </div>

          <!-- Horarios -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Hora de Inicio</label>
              <input
                v-model="formulario.inicio"
                type="time"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Hora de Finalización</label>
              <input
                v-model="formulario.finalizado"
                type="time"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
          </div>

          <!-- Descripción -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Descripción</label>
            <textarea
              v-model="formulario.descripcion"
              rows="4"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="Descripción detallada del evento"
            ></textarea>
          </div>

          <!-- Botones de acción -->
          <div class="flex justify-end space-x-3 pt-6 border-t border-gray-200">
            <NuxtLink
              to="/eventos"
              class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 hover:bg-gray-200 rounded-md focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-500"
            >
              Cancelar
            </NuxtLink>
            <button
              type="submit"
              :disabled="guardando"
              class="px-4 py-2 text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 rounded-md focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50"
            >
              {{ guardando ? 'Guardando...' : 'Actualizar Evento' }}
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Obtener el ID del evento desde la ruta
const route = useRoute()
const eventoId = route.params.id

// Estados reactivos
const loading = ref(true)
const guardando = ref(false)
const error = ref('')
const evento = ref<any>(null)
const tiposEventos = ref<any[]>([])

// Formulario reactivo
const formulario = ref({
  codigo_tipo_evento: '',
  tipo_evento: '',
  asunto: '',
  descripcion: '',
  fecha: '',
  lugar: '',
  inicio: '',
  finalizado: '',
  organizado_por: ''
})

// Actualizar tipo de evento cuando se selecciona
const actualizarTipoEvento = () => {
  const tipoSeleccionado = tiposEventos.value.find(tipo => tipo.codigo_evento === formulario.value.codigo_tipo_evento)
  if (tipoSeleccionado) {
    formulario.value.tipo_evento = tipoSeleccionado.tipo_evento
  }
}

// Cargar tipos de eventos
const cargarTiposEventos = async () => {
  try {
    const response = await $fetch('/api/evento-tipos?estado=ACTIVO') as any
    tiposEventos.value = response.data || []
  } catch (error) {
    console.error('Error al cargar tipos de eventos:', error)
  }
}

// Cargar evento
const cargarEvento = async () => {
  try {
    loading.value = true
    error.value = ''
    
    const response = await $fetch(`/api/eventos/${eventoId}`) as any
    
    if (response?.success && response.data) {
      evento.value = response.data
      
      // Llenar el formulario con los datos del evento
      formulario.value = {
        codigo_tipo_evento: evento.value.codigo_tipo_evento || '',
        tipo_evento: evento.value.tipo_evento || '',
        asunto: evento.value.asunto || '',
        descripcion: evento.value.descripcion || '',
        fecha: evento.value.fecha ? evento.value.fecha.split('T')[0] : '',
        lugar: evento.value.lugar || '',
        inicio: evento.value.inicio || '',
        finalizado: evento.value.finalizado || '',
        organizado_por: evento.value.organizado_por || ''
      }
    } else {
      error.value = 'Evento no encontrado'
    }
  } catch (err: any) {
    console.error('Error al cargar evento:', err)
    error.value = err?.data?.message || 'Error al cargar el evento'
  } finally {
    loading.value = false
  }
}

// Guardar evento
const guardarEvento = async () => {
  try {
    guardando.value = true
    
    const response = await $fetch(`/api/eventos/${eventoId}`, {
      method: 'PUT',
      body: formulario.value
    }) as any
    
    if (response?.success) {
      // Redirigir a la lista de eventos
      await navigateTo('/eventos')
    }
  } catch (error) {
    console.error('Error al actualizar evento:', error)
  } finally {
    guardando.value = false
  }
}

// Formatear fecha
const formatearFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
    hour: '2-digit',
    minute: '2-digit'
  })
}

// Cargar datos al montar el componente
onMounted(async () => {
  await Promise.all([
    cargarTiposEventos(),
    cargarEvento()
  ])
})
</script>