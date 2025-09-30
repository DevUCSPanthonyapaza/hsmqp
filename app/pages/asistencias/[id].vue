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
            <div class="text-right">
              <div class="text-sm text-gray-500">% Asistencia</div>
              <div class="text-2xl font-bold text-purple-600">{{ porcentajeAsistencia }}%</div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Información del evento -->
    <div v-if="evento" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4">
      <div class="bg-white p-4 rounded-lg shadow-sm border border-gray-200">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
          <div>
            <div class="text-sm font-medium text-gray-500">Tipo de Evento</div>
            <div class="text-sm text-gray-900">{{ evento.tipo_evento || 'No especificado' }}</div>
          </div>
          <div>
            <div class="text-sm font-medium text-gray-500">Fecha y Hora</div>
            <div class="text-sm text-gray-900">
              {{ formatearFecha(evento.fecha) }}
              <span v-if="evento.hora_inicio">a las {{ evento.hora_inicio }}</span>
            </div>
          </div>
          <div>
            <div class="text-sm font-medium text-gray-500">Lugar</div>
            <div class="text-sm text-gray-900">{{ evento.lugar || 'No especificado' }}</div>
          </div>
          <div>
            <div class="text-sm font-medium text-gray-500">Organizado por</div>
            <div class="text-sm text-gray-900">{{ evento.organizado_por || 'No especificado' }}</div>
          </div>
        </div>
      </div>
    </div>

    <!-- Filtros -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4">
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
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Ordenar por</label>
            <select
              v-model="filtros.ordenar"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="nombres">Nombre</option>
              <option value="apellidos">Apellido</option>
              <option value="dni">DNI</option>
              <option value="created_at">Fecha de registro</option>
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
                  #
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Colegiado
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  DNI
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Contacto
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
              <tr v-for="(asistencia, index) in asistenciasFiltradas" :key="asistencia.id" class="hover:bg-gray-50">
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ (paginaActual - 1) * 20 + index + 1 }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="flex items-center">
                    <div>
                      <div class="text-sm font-medium text-gray-900">
                        {{ asistencia.nombres }} {{ asistencia.apellidos }}
                      </div>
                      <div v-if="asistencia.codigo" class="text-sm text-gray-500">
                        Código: {{ asistencia.codigo }}
                      </div>
                    </div>
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ asistencia.dni }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="text-sm text-gray-900">
                    <div v-if="asistencia.email">📧 {{ asistencia.email }}</div>
                    <div v-if="asistencia.telefono">📱 {{ asistencia.telefono }}</div>
                  </div>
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
                    <span
                      :class="[
                        'w-1.5 h-1.5 mr-1.5 rounded-full',
                        asistencia.asistencia === 1 ? 'bg-green-400' : 'bg-red-400'
                      ]"
                    ></span>
                    {{ asistencia.asistencia === 1 ? 'Asistió' : 'No asistió' }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ formatearFechaHora(asistencia.created_at) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-center text-sm font-medium">
                  <button
                    @click="toggleAsistencia(asistencia)"
                    :class="[
                      'px-3 py-1 rounded-md text-xs font-medium focus:outline-none focus:ring-2 focus:ring-offset-2',
                      asistencia.asistencia === 1
                        ? 'bg-red-100 text-red-700 hover:bg-red-200 focus:ring-red-500'
                        : 'bg-green-100 text-green-700 hover:bg-green-200 focus:ring-green-500'
                    ]"
                  >
                    {{ asistencia.asistencia === 1 ? 'Marcar ausente' : 'Marcar presente' }}
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        <!-- Mensaje si no hay datos -->
        <div v-if="asistenciasFiltradas.length === 0" class="text-center py-8">
          <div class="text-gray-500">
            <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
            </svg>
            <h3 class="mt-2 text-sm font-medium text-gray-900">No hay registros de asistencia</h3>
            <p class="mt-1 text-sm text-gray-500">
              {{ filtros.search || filtros.asistencia ? 'No se encontraron registros con los filtros aplicados.' : 'Aún no hay registros de asistencia para este evento.' }}
            </p>
          </div>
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
              <span class="font-medium">{{ Math.min(paginaActual * 20, totalRegistrados) }}</span>
              de
              <span class="font-medium">{{ totalRegistrados }}</span>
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

// Obtener el ID del evento desde la ruta
const route = useRoute()
const eventoId = route.params.id

// Estados reactivos
const loading = ref(true)
const evento = ref(null)
const asistencias = ref([])
const totalRegistrados = ref(0)
const totalAsistentes = ref(0)
const paginaActual = ref(1)
const totalPaginas = ref(0)

// Filtros
const filtros = reactive({
  search: '',
  asistencia: '',
  ordenar: 'nombres'
})

// Computed
const porcentajeAsistencia = computed(() => {
  if (totalRegistrados.value === 0) return 0
  return Math.round((totalAsistentes.value / totalRegistrados.value) * 100)
})

const asistenciasFiltradas = computed(() => {
  let resultado = [...asistencias.value]
  
  if (filtros.search) {
    const busqueda = filtros.search.toLowerCase()
    resultado = resultado.filter(a => 
      a.nombres.toLowerCase().includes(busqueda) ||
      a.apellidos.toLowerCase().includes(busqueda) ||
      a.dni.includes(busqueda)
    )
  }
  
  if (filtros.asistencia !== '') {
    resultado = resultado.filter(a => a.asistencia === parseInt(filtros.asistencia))
  }
  
  // Ordenar
  resultado.sort((a, b) => {
    const campo = filtros.ordenar
    if (campo === 'created_at') {
      return new Date(b[campo]) - new Date(a[campo])
    }
    return a[campo]?.localeCompare(b[campo]) || 0
  })
  
  return resultado
})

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
const cargarEvento = async () => {
  try {
    const response = await $fetch(`/api/eventos/${eventoId}`)
    if (response.success) {
      evento.value = response.data
    }
  } catch (error) {
    console.error('Error al cargar evento:', error)
  }
}

const cargarAsistencias = async () => {
  try {
    loading.value = true
    
    const params = new URLSearchParams({
      page: paginaActual.value.toString(),
      limit: '20'
    })
    
    const response = await $fetch(`/api/eventos/${eventoId}/asistencias?${params}`)
    
    if (response.success) {
      asistencias.value = response.data
      totalRegistrados.value = response.total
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

const toggleAsistencia = async (asistencia) => {
  try {
    const nuevoEstado = asistencia.asistencia === 1 ? 0 : 1
    
    const response = await $fetch(`/api/eventos/${eventoId}/asistencias/${asistencia.id}`, {
      method: 'PUT',
      body: {
        asistencia: nuevoEstado
      }
    })
    
    if (response.success) {
      // Actualizar el estado local
      asistencia.asistencia = nuevoEstado
      
      // Recalcular totales
      totalAsistentes.value = asistencias.value.filter(a => a.asistencia === 1).length
      
      // Mostrar notificación
      const mensaje = nuevoEstado === 1 ? 'Asistencia marcada como presente' : 'Asistencia marcada como ausente'
      // Aquí podrías agregar una notificación toast
      console.log(mensaje)
    }
  } catch (error) {
    console.error('Error al actualizar asistencia:', error)
  }
}

const aplicarFiltros = () => {
  paginaActual.value = 1
  cargarAsistencias()
}

const limpiarFiltros = () => {
  filtros.search = ''
  filtros.asistencia = ''
  filtros.ordenar = 'nombres'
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
    cargarEvento(),
    cargarAsistencias()
  ])
})

// Watchers para recargar cuando cambien los filtros
watch(() => filtros.search, () => {
  if (filtros.search.length === 0 || filtros.search.length >= 3) {
    aplicarFiltros()
  }
}, { debounce: 500 })

watch(() => [filtros.asistencia, filtros.ordenar], () => {
  aplicarFiltros()
})
</script>