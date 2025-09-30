<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b border-gray-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <h1 class="text-2xl font-bold text-gray-900">Registro de Asistencias</h1>
            <p class="mt-1 text-sm text-gray-500">
              Últimos registros de asistencia a eventos
            </p>
          </div>
          <div class="flex items-center space-x-4">
            <div class="text-right">
              <div class="text-sm text-gray-500">Total Registros</div>
              <div class="text-2xl font-bold text-blue-600">{{ totalAsistencias }}</div>
            </div>
            <div class="text-right">
              <div class="text-sm text-gray-500">Asistentes</div>
              <div class="text-2xl font-bold text-green-600">{{ totalAsistentes }}</div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Filtros -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <div class="bg-white p-4 rounded-lg shadow-sm border border-gray-200">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Buscar</label>
            <input
              v-model="filtros.search"
              type="text"
              placeholder="Nombre, apellido o DNI..."
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Evento</label>
            <select
              v-model="filtros.id_evento"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="">Todos los eventos</option>
              <option v-for="evento in eventos" :key="evento.id" :value="evento.id">
                {{ evento.asunto }} - {{ formatearFecha(evento.fecha) }}
              </option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
            <select
              v-model="filtros.asistencia"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="">Todos</option>
              <option value="true">Asistió</option>
              <option value="false">No asistió</option>
            </select>
          </div>
          <div class="flex items-end space-x-2">
            <button
              @click="aplicarFiltros"
              class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2"
            >
              Filtrar
            </button>
            <button
              @click="limpiarFiltros"
              class="px-4 py-2 bg-gray-300 text-gray-700 rounded-md hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2"
            >
              Limpiar
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-8">
        <div class="flex justify-center">
          <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        </div>
      </div>
    </div>

    <!-- Lista de asistencias -->
    <div v-else class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pb-8">
      <div class="bg-white shadow-sm rounded-lg border border-gray-200 overflow-hidden">
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Participante
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Evento
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Fecha del Evento
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Estado
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Fecha de Registro
                </th>
                <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Acciones
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="asistencia in asistencias" :key="asistencia.id" class="hover:bg-gray-50">
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="flex items-center">
                    <div>
                      <div class="text-sm font-medium text-gray-900">
                        {{ asistencia.nombres }} {{ asistencia.apellidos }}
                      </div>
                      <div class="text-sm text-gray-500">
                        DNI: {{ asistencia.dni }}
                      </div>
                      <div v-if="asistencia.email" class="text-sm text-gray-500">
                        {{ asistencia.email }}
                      </div>
                    </div>
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="text-sm font-medium text-gray-900">
                    {{ asistencia.evento_nombre }}
                  </div>
                  <div v-if="asistencia.evento_tipo" class="text-sm text-gray-500">
                    {{ asistencia.evento_tipo }}
                  </div>
                  <div v-if="asistencia.evento_lugar" class="text-sm text-gray-500">
                    📍 {{ asistencia.evento_lugar }}
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ formatearFecha(asistencia.evento_fecha) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span
                    :class="[
                      'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                      asistencia.asistencia === 1
                        ? 'bg-green-100 text-green-800'
                        : 'bg-red-100 text-red-800'
                    ]"
                  >
                    {{ asistencia.asistencia === 1 ? 'Asistió' : 'No asistió' }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ formatearFechaHora(asistencia.created_at) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-center text-sm font-medium">
                  <NuxtLink
                    :to="`/eventos/${asistencia.id_evento}/asistencias`"
                    class="text-blue-600 hover:text-blue-900"
                    title="Ver todas las asistencias del evento"
                  >
                    Ver evento
                  </NuxtLink>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Paginación -->
      <div v-if="totalPaginas > 1" class="mt-6 flex items-center justify-between">
        <div class="flex-1 flex justify-between sm:hidden">
          <button
            @click="paginaAnterior"
            :disabled="paginaActual === 1"
            class="relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Anterior
          </button>
          <button
            @click="paginaSiguiente"
            :disabled="paginaActual === totalPaginas"
            class="ml-3 relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Siguiente
          </button>
        </div>
        <div class="hidden sm:flex-1 sm:flex sm:items-center sm:justify-between">
          <div>
            <p class="text-sm text-gray-700">
              Mostrando
              <span class="font-medium">{{ (paginaActual - 1) * 20 + 1 }}</span>
              a
              <span class="font-medium">{{ Math.min(paginaActual * 20, totalAsistencias) }}</span>
              de
              <span class="font-medium">{{ totalAsistencias }}</span>
              resultados
            </p>
          </div>
          <div>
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
                :class="[
                  'relative inline-flex items-center px-4 py-2 border text-sm font-medium',
                  pagina === paginaActual
                    ? 'z-10 bg-blue-50 border-blue-500 text-blue-600'
                    : 'bg-white border-gray-300 text-gray-500 hover:bg-gray-50'
                ]"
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
    </div>
  </div>
</template>

<script setup>
definePageMeta({
  middleware: 'auth'
})

// Estados reactivos
const loading = ref(true)
const asistencias = ref([])
const eventos = ref([])
const totalAsistencias = ref(0)
const totalAsistentes = ref(0)
const paginaActual = ref(1)
const totalPaginas = ref(0)

// Filtros
const filtros = reactive({
  search: '',
  id_evento: '',
  asistencia: ''
})

// Computed
const paginasVisibles = computed(() => {
  const paginas = []
  const inicio = Math.max(1, paginaActual.value - 2)
  const fin = Math.min(totalPaginas.value, paginaActual.value + 2)
  
  for (let i = inicio; i <= fin; i++) {
    paginas.push(i)
  }
  
  return paginas
})

// Métodos
const cargarAsistencias = async () => {
  try {
    loading.value = true
    
    const params = new URLSearchParams({
      page: paginaActual.value.toString(),
      limit: '20'
    })
    
    if (filtros.search) params.append('search', filtros.search)
    if (filtros.id_evento) params.append('id_evento', filtros.id_evento)
    if (filtros.asistencia) params.append('asistencia', filtros.asistencia)
    
    const response = await $fetch(`/api/asistencias?${params}`)
    
    if (response.success) {
      asistencias.value = response.data
      totalAsistencias.value = response.total
      totalPaginas.value = response.totalPages
      
      // Calcular total de asistentes
      totalAsistentes.value = response.data.filter(a => a.asistencia === 1).length
    }
  } catch (error) {
    console.error('Error al cargar asistencias:', error)
  } finally {
    loading.value = false
  }
}

const cargarEventos = async () => {
  try {
    const response = await $fetch('/api/eventos?limit=100')
    if (response.success) {
      eventos.value = response.data
    }
  } catch (error) {
    console.error('Error al cargar eventos:', error)
  }
}

const aplicarFiltros = () => {
  paginaActual.value = 1
  cargarAsistencias()
}

const limpiarFiltros = () => {
  filtros.search = ''
  filtros.id_evento = ''
  filtros.asistencia = ''
  paginaActual.value = 1
  cargarAsistencias()
}

const formatearFecha = (fecha) => {
  return new Date(fecha).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const formatearFechaHora = (fechaHora) => {
  return new Date(fechaHora).toLocaleString('es-ES', {
    year: 'numeric',
    month: 'short',
    day: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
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

const irAPagina = (pagina) => {
  paginaActual.value = pagina
  cargarAsistencias()
}

// Lifecycle
onMounted(async () => {
  await Promise.all([
    cargarEventos(),
    cargarAsistencias()
  ])
})

// Watchers para recargar cuando cambien los filtros
watch(() => filtros.search, () => {
  if (filtros.search.length === 0 || filtros.search.length >= 3) {
    aplicarFiltros()
  }
}, { debounce: 500 })

watch(() => [filtros.id_evento, filtros.asistencia], () => {
  aplicarFiltros()
})
</script>