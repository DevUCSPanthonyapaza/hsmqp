<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b border-gray-200">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <h1 class="text-2xl font-bold text-gray-900">Crear Nuevo Evento</h1>
            <p class="mt-1 text-sm text-gray-500">
              Completa la información para crear un nuevo evento
            </p>
          </div>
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

    <!-- Formulario -->
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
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
              {{ guardando ? 'Guardando...' : 'Crear Evento' }}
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

// Estados reactivos
const guardando = ref(false)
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

// Guardar evento
const guardarEvento = async () => {
  try {
    guardando.value = true
    
    const response = await $fetch('/api/eventos', {
      method: 'POST',
      body: formulario.value
    }) as any
    
    if (response?.success) {
      // Redirigir a la lista de eventos
      await navigateTo('/eventos')
    }
  } catch (error) {
    console.error('Error al crear evento:', error)
  } finally {
    guardando.value = false
  }
}

// Cargar datos al montar el componente
onMounted(() => {
  cargarTiposEventos()
})
</script>