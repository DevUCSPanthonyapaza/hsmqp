<template>
  <div class="p-6 pl-12 bg-gradient-to-br from-purple-50 via-purple-100 to-indigo-100 min-h-screen">
    <!-- Header -->
    <header class="flex items-center justify-between mb-6 sticky top-0 bg-white py-4 px-6 rounded-lg shadow-sm z-10">
      <div class="flex items-center gap-3">
        <h1 class="text-xl font-bold">Gestión de Hermanos</h1>
        <span class="text-sm text-gray-500">({{ stats.total || 0 }} registros)</span>
      </div>
      <NuxtLink 
        to="/hermanos/crear" 
        class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors flex items-center gap-2"
      >
        <span class="text-lg">➕</span>
        Nuevo Hermano
      </NuxtLink>
    </header>

    <!-- Quick stats -->
    <section class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-4 mb-6">
      <div class="bg-white p-4 rounded-lg border shadow-sm hover:shadow-md transition-shadow">
        <div class="text-sm text-gray-600">TOTAL</div>
        <div class="text-2xl font-bold text-purple-600">{{ stats.total ?? '—' }}</div>
      </div>
      <div class="bg-white p-4 rounded-lg border shadow-sm hover:shadow-md transition-shadow">
        <div class="text-sm text-gray-600">ASPIRANTES</div>
        <div class="text-2xl font-bold text-blue-600">{{ stats.aspirantes ?? '—' }}</div>
      </div>
      <div class="bg-white p-4 rounded-lg border shadow-sm hover:shadow-md transition-shadow">
        <div class="text-sm text-gray-600">HERMANOS ACTIVOS</div>
        <div class="text-2xl font-bold text-green-600">{{ stats.hermanos_activos ?? '—' }}</div>
      </div>
      <div class="bg-white p-4 rounded-lg border shadow-sm hover:shadow-md transition-shadow">
        <div class="text-sm text-gray-600">HABILITADOS</div>
        <div class="text-2xl font-bold text-teal-600">{{ stats.habilitados ?? '—' }}</div>
      </div>
      <div class="bg-white p-4 rounded-lg border shadow-sm hover:shadow-md transition-shadow">
        <div class="text-sm text-gray-600">SUSPENDIDOS</div>
        <div class="text-2xl font-bold text-red-600">{{ stats.suspendidos ?? '—' }}</div>
      </div>
      <div class="bg-white p-4 rounded-lg border shadow-sm hover:shadow-md transition-shadow">
        <div class="text-sm text-gray-600">NUEVOS (MES)</div>
        <div class="text-2xl font-bold text-orange-600">{{ stats.nuevos_mes ?? '—' }}</div>
      </div>
    </section>

    <!-- Search and Filters Section -->
    <section class="mb-6">
      <div class="flex flex-col gap-4">
        
        <!-- Barra de búsqueda -->
        <div class="bg-white border rounded-lg px-4 py-3 flex items-center gap-3 shadow-sm hover:shadow-md transition-shadow">
          <span class="text-gray-500 flex-shrink-0">🔍</span>
          <input
            v-model="query"
            @input="onInput"
            placeholder="Buscar por código, DNI, nombre o apellido..."
            class="flex-1 bg-transparent outline-none text-base placeholder-gray-400"
          />
          <button 
            @click="showAdvancedFilters = !showAdvancedFilters" 
            :class="[
              'px-4 py-2 rounded-lg text-sm font-medium transition-all flex items-center gap-2',
              showAdvancedFilters 
                ? 'bg-purple-600 text-white shadow-md' 
                : 'bg-purple-100 text-purple-700 hover:bg-purple-200'
            ]"
          >
            <span>{{ showAdvancedFilters ? '✖' : '⚙️' }}</span>
            {{ showAdvancedFilters ? 'Cerrar Filtros' : '+ Filtros' }}
          </button>
        </div>

        <!-- Filtros rápidos de estados -->
        <div class="flex flex-wrap gap-2">
          <button
            v-for="f in filtrosRapidos"
            :key="f.id"
            @click="selectEstado(f.id)"
            :class="[
              'px-4 py-2 rounded-full border cursor-pointer transition-all text-sm font-medium whitespace-nowrap hover:scale-105',
              selectedEstado === f.id
                ? 'bg-purple-600 text-white border-purple-600 shadow-md' 
                : 'bg-purple-50 text-purple-700 border-purple-200 hover:bg-purple-500 hover:text-white hover:border-purple-500'
            ]"
          >
            {{ f.nombre }}
          </button>
        </div>




        

        <!-- Panel de Filtros Avanzados -->
        <transition name="slide-down">
          <div v-if="showAdvancedFilters" class="bg-white border rounded-lg p-5 shadow-lg">
            <h3 class="font-semibold text-gray-800 mb-4 flex items-center gap-2">
              <span class="text-xl">🎯</span>
              Filtros Avanzados
            </h3>
            
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
              <!-- Filtro por Estado -->
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  <span class="flex items-center gap-1">
                    <span>📍</span> Estado
                  </span>
                </label>
                <select 
                  v-model="selectedEstadoAvanzado"
                  @change="applyFilters"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md focus:ring-purple-500 focus:border-purple-500 bg-white"
                >
                  <option value="">Todos los estados</option>
                  <option v-for="est in filtrosEstados" :key="est.id" :value="est.id">
                    {{ est.nombre }}
                  </option>
                </select>
              </div>

              <!-- Filtro por Categoría -->
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  <span class="flex items-center gap-1">
                    <span>🏷️</span> Categoría Principal
                  </span>
                </label>
                <select 
                  v-model="selectedCategoria"
                  @change="applyFilters"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md focus:ring-purple-500 focus:border-purple-500 bg-white"
                >
                  <option value="">Todas las categorías</option>
                  <option v-for="cat in filtrosCategorias" :key="cat.id" :value="cat.id">
                    {{ cat.nombre }}
                  </option>
                </select>
              </div>

              <!-- Filtro por Cuadrilla -->
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  <span class="flex items-center gap-1">
                    <span>👥</span> Cuadrilla
                  </span>
                </label>
                <select 
                  v-model="selectedCuadrilla"
                  @change="applyFilters"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md focus:ring-purple-500 focus:border-purple-500 bg-white"
                >
                  <option value="">Todas las cuadrillas</option>
                  <option v-for="cuad in filtrosCuadrillas" :key="cuad.id" :value="cuad.id">
                    Cuadrilla Cargadores - {{ cuad.nombre }}
                  </option>
                </select>
              </div>
            </div>

            <!-- Botones de acción -->
            <div class="mt-4 flex gap-2 justify-end">
              <button 
                @click="clearFilters" 
                class="px-4 py-2 bg-gray-100 text-gray-700 rounded-md hover:bg-gray-200 transition-colors font-medium"
              >
                Limpiar Filtros
              </button>
              <button 
                @click="showAdvancedFilters = false" 
                class="px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 transition-colors font-medium shadow"
              >
                Aplicar y Cerrar
              </button>
            </div>
          </div>
        </transition>
      </div>
    </section>


    <!-- Results -->
    <section v-if="loading" class="text-center py-12">
      <div class="inline-block animate-spin text-4xl">⏳</div>
      <p class="mt-4 text-gray-600">Cargando hermanos...</p>
    </section>

    <section v-else-if="hermanos.length === 0" class="bg-white rounded-lg border p-12 text-center">
      <div class="text-6xl mb-4">🔍</div>
      <h3 class="text-xl font-semibold text-gray-700 mb-2">No se encontraron hermanos</h3>
      <p class="text-gray-500">Prueba con otros términos de búsqueda o filtros</p>
      <button 
        @click="clearFilters" 
        class="mt-4 px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors"
      >
        Limpiar búsqueda
      </button>
    </section>

    <section v-else>
      <div class="mb-4 text-sm text-gray-700">
        👥 <span class="font-semibold">{{ total }}</span> hermanos encontrados
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
        <article
          v-for="h in hermanos"
          :key="h.colegiado_id"
          class="bg-white border rounded-lg overflow-hidden shadow hover:shadow-xl transition-all transform hover:scale-[1.02] cursor-pointer"
          @click="openHermanoModal(h)"
        >
          <!-- Header con estado -->
          <div class="h-2" :class="getEstadoColor(h.estado || '')"></div>
          <!-- Botón eliminar (icono) -->
          <button
            @click.stop="confirmDelete(h)"
            class="absolute top-2 right-2 w-8 h-8 bg-red-500 hover:bg-red-600 text-white rounded-full flex items-center justify-center transition-colors z-10"
            title="Eliminar hermano"
          >
            🗑️
          </button>
          <!-- Contenido -->
          <div class="p-4">
            <!-- Avatar y código -->
            <div class="flex items-start gap-3 mb-3">
              <div class="w-14 h-14 rounded-full bg-gradient-to-br from-purple-400 to-purple-600 flex items-center justify-center text-white text-xl font-bold flex-shrink-0">
                {{ getInitials(h.nombres, h.apellidos) }}
              </div>
              <div class="flex-1 min-w-0">
                <div class="text-xs text-gray-500 font-mono">{{ h.codigo_hermano || '—' }}</div>
                <h3 class="font-semibold text-gray-900 truncate">{{ h.nombres }}</h3>
                <p class="text-sm text-gray-600 truncate">{{ h.apellidos }}</p>
              </div>
            </div>

            <!-- Info adicional -->
            <div class="space-y-2 text-sm text-gray-600">
              <div class="flex items-center gap-2">
                <span class="text-gray-400">📋</span>
                <span class="truncate">{{ h.dni || 'Sin DNI' }}</span>
              </div>
              <div class="flex items-center gap-2">
                <span class="text-gray-400">📍</span>
                <span class="truncate">{{ h.estado_nombre || h.estado || 'Sin estado' }}</span>
              </div>
              <div v-if="h.categorias" class="flex items-center gap-2">
                <span class="text-gray-400">🏷️</span>
                <span class="truncate text-xs">{{ h.categorias }}</span>
              </div>
              <div v-if="h.cuadrilla" class="flex items-center gap-2">
                <span class="text-gray-400">👥</span>
                <span class="truncate">{{ h.cuadrilla }}</span>
              </div>
            </div>

            <!-- Estado badge -->
            <div class="mt-3 pt-3 border-t">
              <span 
                :class="['inline-block px-2 py-1 rounded text-xs font-medium', getEstadoBadgeClass(h.estado || '')]"
              >
                {{ h.estado_nombre || h.estado || 'Sin estado' }}
              </span>
            </div>
          </div>
        </article>
      </div>

      <!-- Paginación -->
      <div v-if="totalPages > 1" class="mt-6 flex justify-center gap-2">
        <button
          @click="prevPage"
          :disabled="page === 1"
          :class="['px-4 py-2 rounded-lg border transition-colors', page === 1 ? 'bg-gray-100 text-gray-400 cursor-not-allowed' : 'bg-white hover:bg-purple-50 text-purple-600 border-purple-300']"
        >
          ← Anterior
        </button>
        <div class="flex items-center px-4 text-gray-700">
          Página {{ page }} de {{ totalPages }}
        </div>
        <button
          @click="nextPage"
          :disabled="page >= totalPages"
          :class="['px-4 py-2 rounded-lg border transition-colors', page >= totalPages ? 'bg-gray-100 text-gray-400 cursor-not-allowed' : 'bg-white hover:bg-purple-50 text-purple-600 border-purple-300']"
        >
          Siguiente →
        </button>
      </div>
    </section>
    
    <!-- Modal de Hermano -->
    <HermanoModal 
      :open="showHermanoModal" 
      :hermanoData="selectedHermano"
      @close="closeHermanoModal"
    />

     <!-- Modal de confirmación para eliminar -->
    <div v-if="showDeleteModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-lg max-w-md w-full p-6">
        <div class="flex items-center gap-3 mb-4">
          <div class="w-10 h-10 bg-red-100 rounded-full flex items-center justify-center">
            <span class="text-red-600 text-xl">⚠️</span>
          </div>
          <h3 class="text-lg font-semibold text-gray-900">Confirmar eliminación</h3>
        </div>
        
        <p class="text-gray-600 mb-6">
          ¿Estás seguro de que deseas eliminar a 
          <strong>{{ hermanoToDelete?.nombres }} {{ hermanoToDelete?.apellidos }}</strong>?
          Esta acción no se puede deshacer.
        </p>

        <div class="flex gap-3 justify-end">
          <button
            @click="showDeleteModal = false"
            class="px-4 py-2 text-gray-600 hover:text-gray-800 transition-colors"
          >
            Cancelar
          </button>
          <button
            @click="deleteHermano"
            :disabled="deleting"
            class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors disabled:opacity-50 disabled:cursor-not-allowed flex items-center gap-2"
          >
            <span v-if="deleting" class="animate-spin">⏳</span>
            {{ deleting ? 'Eliminando...' : 'Sí, eliminar' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ middleware: 'auth' })

interface Hermano {
  colegiado_id: string
  codigo_hermano: string
  nombres: string
  apellidos: string
  dni: string
  telefono?: string
  estado?: string
  estado_nombre?: string
  categorias?: string
  cuadrilla?: string
}

interface Filtro {
  key: string
  label: string
  icon: string
}

interface Categoria {
  id: number
  nombre: string
}

interface Cuadrilla {
  id: number
  nombre: string
  numero_cuadrilla: string
}
interface Estado {
  id: number
  nombre: string
}

// Agregar nuevas variables reactivas
const showDeleteModal = ref(false)
const hermanoToDelete = ref<Hermano | null>(null)
const deleting = ref(false)
const confirmDelete = (hermano: Hermano) => {
  hermanoToDelete.value = hermano
  showDeleteModal.value = true
}

// Función para eliminar hermano - VERSIÓN CORREGIDA
const deleteHermano = async () => {
  if (!hermanoToDelete.value) return

  deleting.value = true
  try {
    const response = await $fetch(`/api/hermanos/${hermanoToDelete.value.colegiado_id}`, {
      method: 'DELETE'
    })

    if (response.success) {
      // Mostrar notificación de éxito - CORREGIDO
      useToast().success(
        'Hermano eliminado',
        `${hermanoToDelete.value.nombres} ${hermanoToDelete.value.apellidos} ha sido eliminado exitosamente.`,
        5000 // 5 segundos
      )

      // Recargar la lista
      await fetchHermanos()
      await fetchStats()
    }
  } catch (error: any) {
    console.error('Error al eliminar hermano:', error)
    
    // Mostrar notificación de error - CORREGIDO
    useToast().error(
      'Error al eliminar',
      error.data?.message || 'No se pudo eliminar el hermano',
      5000
    )
  } finally {
    deleting.value = false
    showDeleteModal.value = false
    hermanoToDelete.value = null
  }
}

const query = ref('')
const page = ref(1)
const limit = ref(20)
const selectedEstado = ref<string>('') // Para filtros rápidos
const selectedEstadoAvanzado = ref<string>('') // Para select de filtros avanzados
const selectedCategoria = ref<string>('')
const selectedCuadrilla = ref<string>('')
const showAdvancedFilters = ref(false)

const hermanos = ref<Hermano[]>([])
const total = ref(0)
const loading = ref(false)
const stats = ref<Record<string, number>>({})

// Modal de hermano
const showHermanoModal = ref(false)
const selectedHermano = ref<Hermano | null>(null)

// Datos dinámicos de filtros desde API
const filtrosEstados = ref<Estado[]>([])
const filtrosCategorias = ref<Categoria[]>([])
const filtrosCuadrillas = ref<Cuadrilla[]>([])

// Filtros rápidos (solo los más comunes)
const filtrosRapidos = ref<Array<{ id: string; key: string; nombre: string; label: string; icon: string }>>([])

// Fetch filtros dinámicos
const fetchFiltrosRapidos = async () => {
  try {
    const frapid = await $fetch<any>('/api/hermanos/filtros')
    if (frapid?.success) {
      // Agregar filtro "Todos" al inicio
      const filtroTodos = {
        id: '',
        key: '',
        nombre: 'Todos',
        label: 'Todos',
        icon: '👥'
      }
      
      filtrosRapidos.value = [filtroTodos, ...(frapid.data.filtRapidoPrincipal || [])]
    }
  } catch (error) {
    console.error('Error al cargar filtros:', error)
  }
}



// Computed
const totalPages = computed(() => Math.max(1, Math.ceil(total.value / limit.value)))

// Fetch stats
const fetchStats = async () => {
  try {
    // Si hay filtros activos, usar el endpoint filtrado
    const categoriaFiltro = selectedEstado.value || selectedCategoria.value
    const estadoFiltro = selectedEstadoAvanzado.value
    const cuadrillaFiltro = selectedCuadrilla.value
    if (categoriaFiltro || estadoFiltro || cuadrillaFiltro) {
      const params: Record<string, any> = {}
      if (categoriaFiltro) params.categoria_id = categoriaFiltro
      if (estadoFiltro) params.estado = estadoFiltro
      if (cuadrillaFiltro) params.cuadrilla_id = cuadrillaFiltro
      
      const res = await $fetch<any>('/api/hermanos/stats-filtered', { params })
      if (res?.success) {
        stats.value = res.data || {}
      }
    } else {
      // Sin filtros, usar stats generales
      const res = await $fetch<any>('/api/hermanos/stats')
      if (res?.success) {
        stats.value = res.data || {}
      }
    }
  } catch (error) {
    console.error('Error al cargar estadísticas:', error)
  }
}

// Fetch filtros dinámicos
const fetchFiltros = async () => {
  try {
    const res = await $fetch<any>('/api/hermanos/filtros')
    if (res?.success) {
      filtrosEstados.value = res.data.estados || []
      filtrosCategorias.value = res.data.categorias || []
      filtrosCuadrillas.value = res.data.cuadrillas || []
    }
  } catch (error) {
    console.error('Error al cargar filtros:', error)
  }
}

// Fetch hermanos
const fetchHermanos = async () => {
  loading.value = true
  try {
    const params: Record<string, any> = {
      page: page.value,
      limit: limit.value
    }
    
    if (query.value) params.q = query.value
    
    // Priorizar filtro rápido (categoría ID) sobre filtro avanzado
    if (selectedEstado.value) {
      params.categoria_id = selectedEstado.value
    } else if (selectedCategoria.value) {
      params.categoria_id = selectedCategoria.value
    }
    
    // Filtro de estado avanzado (de la tabla estados)
    if (selectedEstadoAvanzado.value) {
      params.estado = selectedEstadoAvanzado.value
    }
    
    // Filtro de cuadrilla
    if (selectedCuadrilla.value) {
      params.cuadrilla_id = selectedCuadrilla.value
    }
    
    const res = await $fetch<any>('/api/hermanos/search', { params })
    
    if (res?.success) {
      hermanos.value = res.data || []
      total.value = res.total || 0
    }
  } catch (error) {
    console.error('Error al buscar hermanos:', error)
    hermanos.value = []
    total.value = 0
  } finally {
    loading.value = false
  }
}

// Event handlers
let debounceTimer: any = null
const onInput = () => {
  clearTimeout(debounceTimer)
  debounceTimer = setTimeout(() => {
    page.value = 1
    fetchHermanos()
  }, 400)
}

const selectEstado = (key: string) => {
  // Toggle: si ya está seleccionado el mismo, lo deselecciona
  selectedEstado.value = selectedEstado.value === key ? '' : key
  selectedEstadoAvanzado.value = '' // Limpiar filtro avanzado
  page.value = 1
  fetchHermanos()
  fetchStats() // Actualizar estadísticas
}

const applyFilters = () => {
  // Al usar filtros avanzados, limpiar filtro rápido
  if (selectedEstadoAvanzado.value) {
    selectedEstado.value = ''
  }
  page.value = 1
  fetchHermanos()
  fetchStats() // Actualizar estadísticas
}

const clearFilters = () => {
  query.value = ''
  selectedEstado.value = ''
  selectedEstadoAvanzado.value = ''
  selectedCategoria.value = ''
  selectedCuadrilla.value = ''
  page.value = 1
  fetchHermanos()
  fetchStats() // Actualizar estadísticas
}

const prevPage = () => {
  if (page.value > 1) {
    page.value--
    fetchHermanos()
  }
}

const nextPage = () => {
  if (page.value < totalPages.value) {
    page.value++
    fetchHermanos()
  }
}

// Abrir modal de hermano
const openHermanoModal = async (hermano: Hermano) => {
  try {
    // Cargar datos completos del hermano
    const res = await $fetch<any>(`/api/hermanos/${hermano.colegiado_id}`)
    if (res?.success) {
      selectedHermano.value = res.data
      console.log('Abriendo modal para hermano:', selectedHermano.value)
      showHermanoModal.value = true
    }
  } catch (error) {
    console.error('Error al cargar hermano:', error)
  }
}

const closeHermanoModal = () => {
  showHermanoModal.value = false
  selectedHermano.value = null
}

// Utility functions
const getInitials = (nombres: string, apellidos: string) => {
  const n = (nombres || '').trim()[0] || '?'
  const a = (apellidos || '').trim()[0] || '?'
  return `${n}${a}`.toUpperCase()
}

const getEstadoColor = (estado?: string) => {
  const key = (estado || '').toLowerCase()
  if (key.includes('activo') || key.includes('habilitado')) return 'bg-green-500'
  if (key.includes('suspendido')) return 'bg-red-500'
  if (key.includes('vitalicio')) return 'bg-blue-500'
  if (key.includes('fallecido')) return 'bg-gray-500'
  if (key.includes('moroso')) return 'bg-orange-500'
  if (key.includes('compromiso')) return 'bg-yellow-500'
  return 'bg-gray-300'
}

const getEstadoBadgeClass = (estado?: string) => {
  const key = (estado || '').toLowerCase()
  if (key.includes('activo') || key.includes('habilitado')) return 'bg-green-100 text-green-800'
  if (key.includes('suspendido')) return 'bg-red-100 text-red-800'
  if (key.includes('vitalicio')) return 'bg-blue-100 text-blue-800'
  if (key.includes('fallecido')) return 'bg-gray-100 text-gray-800'
  if (key.includes('moroso')) return 'bg-orange-100 text-orange-800'
  if (key.includes('compromiso')) return 'bg-yellow-100 text-yellow-800'
  return 'bg-gray-100 text-gray-600'
}

// Lifecycle
onMounted(async () => {
  await Promise.all([
    fetchStats(),
    fetchFiltros(),
    fetchFiltrosRapidos(),
    fetchHermanos()
  ])
})
</script>

<style scoped>
.slide-down-enter-active,
.slide-down-leave-active {
  transition: all 0.3s ease;
  max-height: 500px;
  overflow: hidden;
}

.slide-down-enter-from,
.slide-down-leave-to {
  max-height: 0;
  opacity: 0;
  transform: translateY(-10px);
}
</style>