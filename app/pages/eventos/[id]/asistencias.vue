<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b border-gray-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <div class="flex items-center space-x-3">
              <button
                @click="$router.back()"
                class="text-gray-400 hover:text-gray-600"
              >
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
                </svg>
              </button>
              <div>
                <h1 class="text-2xl font-bold text-gray-900">Asistencias del Evento</h1>
                <p v-if="evento" class="mt-1 text-sm text-gray-500">
                  {{ evento.asunto }} - {{ formatearFecha(evento.fecha) }}
                </p>
              </div>
            </div>
          </div>
          <div class="flex items-center space-x-3">
            <div class="text-right">
              <div class="text-sm text-gray-500">Total Registrados</div>
              <div class="text-2xl font-bold text-blue-600">{{ totalRegistrados }}</div>
            </div>
            <div class="text-right">
              <div class="text-sm text-gray-500">Total Asistentes</div>
              <div class="text-2xl font-bold text-green-600">{{ totalAsistentes }}</div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Filtros -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <div class="bg-white p-4 rounded-lg shadow-sm border border-gray-200">
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Buscar</label>
            <input
              v-model="filtros.search"
              type="text"
              placeholder="Nombre o DNI..."
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Estado de Asistencia</label>
            <select
              v-model="filtros.asistencia"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="">Todos</option>
              <option value="1">Asistió</option>
              <option value="0">No asistió</option>
            </select>
          </div>
          <div class="flex items-end">
            <button
              @click="limpiarFiltros"
              class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 hover:bg-gray-200 rounded-md focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-500"
            >
              Limpiar
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-8">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <!-- Tabla de asistencias -->
    <div v-else class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pb-8">
      <div class="bg-white shadow-sm rounded-lg border border-gray-200 overflow-hidden">
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Colegiado
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  DNI
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Estado
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Fecha de Registro
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Acciones
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="asistencia in asistencias" :key="asistencia.id" class="hover:bg-gray-50">
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="flex items-center">
                    <div class="flex-shrink-0 h-10 w-10">
                      <div class="h-10 w-10 rounded-full bg-gray-300 flex items-center justify-center">
                        <span class="text-sm font-medium text-gray-700">
                          {{ obtenerIniciales(asistencia.nombres, asistencia.apellidos) }}
                        </span>
                      </div>
                    </div>
                    <div class="ml-4">
                      <div class="text-sm font-medium text-gray-900">
                        {{ asistencia.nombres }} {{ asistencia.apellidos }}
                      </div>
                      <div class="text-sm text-gray-500">
                        {{ asistencia.email }}
                      </div>
                    </div>
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ asistencia.dni }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span
                    :class="{
                      'bg-green-100 text-green-800': asistencia.asistencia,
                      'bg-red-100 text-red-800': !asistencia.asistencia
                    }"
                    class="inline-flex px-2 py-1 text-xs font-semibold rounded-full"
                  >
                    {{ asistencia.asistencia ? 'Asistió' : 'No asistió' }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  {{ formatearFechaHora(asistencia.created_at) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                  <button
                    @click="cambiarEstadoAsistencia(asistencia)"
                    :class="{
                      'text-red-600 hover:text-red-900': asistencia.asistencia,
                      'text-green-600 hover:text-green-900': !asistencia.asistencia
                    }"
                    class="mr-3"
                  >
                    {{ asistencia.asistencia ? 'Marcar como ausente' : 'Marcar como presente' }}
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        <!-- Empty state -->
        <div v-if="asistencias.length === 0" class="text-center py-12">
          <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
          </svg>
          <h3 class="mt-2 text-sm font-medium text-gray-900">No hay registros de asistencia</h3>
          <p class="mt-1 text-sm text-gray-500">Aún no se han registrado asistencias para este evento.</p>
        </div>
      </div>

      <!-- Paginación -->
      <div v-if="totalPaginas > 1" class="mt-8 flex justify-center">
        <nav class="relative z-0 inline-flex rounded-md shadow-sm -space-x-px">
          <button
            @click="paginaAnterior"
            :disabled="paginaActual === 1"
            class="relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
            </svg>
          </button>
          
          <button
            v-for="pagina in paginasVisibles"
            :key="pagina"
            @click="irAPagina(pagina)"
            :class="{
              'bg-blue-50 border-blue-500 text-blue-600': pagina === paginaActual,
              'bg-white border-gray-300 text-gray-500 hover:bg-gray-50': pagina !== paginaActual
            }"
            class="relative inline-flex items-center px-4 py-2 border text-sm font-medium"
          >
            {{ pagina }}
          </button>
          
          <button
            @click="paginaSiguiente"
            :disabled="paginaActual === totalPaginas"
            class="relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
            </svg>
          </button>
        </nav>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted, watch } from 'vue'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Obtener el ID del evento de la ruta
const route = useRoute()
const eventoId = route.params.id as string

// Estado reactivo
const loading = ref(false)
const evento = ref<any>(null)
const asistencias = ref<any[]>([])
const total = ref(0)
const paginaActual = ref(1)
const limite = ref(20)

const filtros = reactive({
  search: '',
  asistencia: ''
})

// Computed
const totalPaginas = computed(() => Math.ceil(total.value / limite.value))

const paginasVisibles = computed(() => {
  const paginas = []
  const inicio = Math.max(1, paginaActual.value - 2)
  const fin = Math.min(totalPaginas.value, paginaActual.value + 2)
  
  for (let i = inicio; i <= fin; i++) {
    paginas.push(i)
  }
  
  return paginas
})

const totalRegistrados = computed(() => {
  return asistencias.value.length
})

const totalAsistentes = computed(() => {
  return asistencias.value.filter(a => a.asistencia).length
})

// Watchers
watch(filtros, () => {
  paginaActual.value = 1
  cargarAsistencias()
}, { deep: true })

// Métodos
const cargarEvento = async () => {
  try {
    const response: any = await $fetch(`/api/eventos/${eventoId}`)
    
    if (response.success) {
      evento.value = response.data
    }
  } catch (error) {
    console.error('Error al cargar evento:', error)
    // Redirigir si el evento no existe
    navigateTo('/eventos')
  }
}

const cargarAsistencias = async () => {
  loading.value = true
  try {
    const query: any = {
      page: paginaActual.value,
      limit: limite.value
    }
    
    if (filtros.search) query.search = filtros.search
    if (filtros.asistencia !== '') query.asistencia = filtros.asistencia

    const response: any = await $fetch(`/api/eventos/${eventoId}/asistencias`, { query })
    
    if (response.success) {
      asistencias.value = response.data || []
      total.value = response.total || 0
    }
  } catch (error) {
    console.error('Error al cargar asistencias:', error)
  } finally {
    loading.value = false
  }
}

const cambiarEstadoAsistencia = async (asistencia: any) => {
  try {
    const nuevoEstado = !asistencia.asistencia
    
    const response: any = await $fetch(`/api/eventos/publico/${eventoId}/registrar-asistencia`, {
      method: 'POST',
      body: {
        dni: asistencia.dni,
        asistencia: nuevoEstado
      }
    })

    if (response?.success) {
      // Actualizar el estado local
      asistencia.asistencia = nuevoEstado
      // Recargar las asistencias para obtener datos actualizados
      await cargarAsistencias()
    } else {
      console.error('Error al cambiar estado:', response?.message)
    }
  } catch (error) {
    console.error('Error al cambiar estado de asistencia:', error)
  }
}

const limpiarFiltros = () => {
  filtros.search = ''
  filtros.asistencia = ''
}

const formatearFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const formatearFechaHora = (fechaHora: string) => {
  return new Date(fechaHora).toLocaleString('es-ES', {
    year: 'numeric',
    month: 'short',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

const obtenerIniciales = (nombres: string, apellidos: string) => {
  const inicialNombre = nombres ? nombres.charAt(0).toUpperCase() : ''
  const inicialApellido = apellidos ? apellidos.charAt(0).toUpperCase() : ''
  return inicialNombre + inicialApellido
}

// Paginación
const paginaAnterior = () => {
  if (paginaActual.value > 1) {
    paginaActual.value--
    cargarAsistencias()
  }
}

const paginaSiguiente = () => {
  if (paginaActual.value < totalPaginas.value) {
    paginaActual.value++
    cargarAsistencias()
  }
}

const irAPagina = (pagina: number) => {
  paginaActual.value = pagina
  cargarAsistencias()
}

// Cargar datos al montar
onMounted(() => {
  cargarEvento()
  cargarAsistencias()
})

useHead({
  title: 'Asistencias del Evento'
})
</script>