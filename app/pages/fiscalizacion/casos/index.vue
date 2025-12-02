<!-- pages/fiscalizacion/casos/index.vue -->
<template>
  <div class="min-h-screen bg-gradient-to-br from-red-50 via-white to-red-100 p-4 sm:p-6 lg:p-8">
    
    <!-- Header -->
    <div class="mb-6 sm:mb-8">
      <div class="flex flex-col sm:flex-row sm:justify-between sm:items-center gap-4">
        <div>
          <div class="flex items-center gap-3">
            <div class="relative">
              <ScaleIcon class="w-8 h-8 text-red-600" aria-hidden="true" />
            </div>
            <div>
              <h1 class="text-2xl sm:text-3xl font-bold text-gray-900">Todos los Casos</h1>
              <p class="text-gray-600 mt-1">Historial completo de casos de fiscalización</p>
            </div>
          </div>
        </div>
        
        <div class="flex items-center gap-3">
          <button 
            @click="navigateTo('/fiscalizacion/nuevo')"
            class="bg-red-600 hover:bg-red-700 text-white px-4 sm:px-6 py-2.5 sm:py-3 rounded-lg font-semibold transition-all shadow-md hover:shadow-lg flex items-center justify-center gap-2"
          >
            <PlusIcon class="w-5 h-5" aria-hidden="true" />
            <span>Nuevo Caso</span>
          </button>
          <button 
            @click="exportarReporte"
            class="bg-green-600 hover:bg-green-700 text-white px-4 sm:px-6 py-2.5 sm:py-3 rounded-lg font-semibold transition-all shadow-md hover:shadow-lg flex items-center justify-center gap-2"
          >
            <DocumentChartBarIcon class="w-5 h-5" aria-hidden="true" />
            <span>Exportar</span>
          </button>
        </div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-red-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-lg p-6 mb-6">
      <div class="flex items-center gap-3">
        <ExclamationTriangleIcon class="w-6 h-6 text-red-600" />
        <div>
          <h3 class="text-red-800 font-semibold">Error al cargar los casos</h3>
          <p class="text-red-600 mt-1">{{ error }}</p>
        </div>
      </div>
      <button 
        @click="cargarCasos" 
        class="mt-4 bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg text-sm font-medium"
      >
        Reintentar
      </button>
    </div>

    <!-- Content -->
    <div v-else>
      <!-- Filtros y Estadísticas -->
      <div class="grid grid-cols-1 lg:grid-cols-4 gap-6 mb-6">
        
        <!-- Estadísticas Rápidas -->
        <div class="lg:col-span-3">
          <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
            <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
              <div class="flex items-center justify-between">
                <div>
                  <p class="text-sm font-medium text-gray-600">Total Casos</p>
                  <p class="text-2xl font-bold text-gray-900">{{ estadisticas.totalCasos }}</p>
                </div>
                <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
                  <ScaleIcon class="w-5 h-5 text-red-600" />
                </div>
              </div>
            </div>
            
            <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
              <div class="flex items-center justify-between">
                <div>
                  <p class="text-sm font-medium text-gray-600">En Investigación</p>
                  <p class="text-2xl font-bold text-gray-900">{{ estadisticas.enInvestigacion }}</p>
                </div>
                <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
                  <MagnifyingGlassIcon class="w-5 h-5 text-blue-600" />
                </div>
              </div>
            </div>
            
            <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
              <div class="flex items-center justify-between">
                <div>
                  <p class="text-sm font-medium text-gray-600">Sancionados</p>
                  <p class="text-2xl font-bold text-gray-900">{{ estadisticas.sancionados }}</p>
                </div>
                <div class="w-10 h-10 bg-yellow-100 rounded-lg flex items-center justify-center">
                  <ExclamationTriangleIcon class="w-5 h-5 text-yellow-600" />
                </div>
              </div>
            </div>
            
            <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
              <div class="flex items-center justify-between">
                <div>
                  <p class="text-sm font-medium text-gray-600">Resueltos</p>
                  <p class="text-2xl font-bold text-gray-900">{{ estadisticas.resueltos }}</p>
                </div>
                <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
                  <CheckCircleIcon class="w-5 h-5 text-green-600" />
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Filtro Rápido -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
          <h3 class="text-sm font-medium text-gray-900 mb-3">Filtro Rápido</h3>
          <select 
            v-model="filtroRapido"
            @change="aplicarFiltroRapido"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 text-sm"
          >
            <option value="todos">Todos los casos</option>
            <option value="investigacion">En investigación</option>
            <option value="sancionado">Sancionados</option>
            <option value="resuelto">Resueltos</option>
            <option value="archivado">Archivados</option>
          </select>
        </div>
      </div>

      <!-- Filtros Avanzados -->
      <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 mb-6">
        <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 mb-4">
          <h3 class="text-lg font-semibold text-gray-900">Filtros Avanzados</h3>
          
          <div class="flex items-center gap-3">
            <button 
              @click="mostrarFiltrosAvanzados = !mostrarFiltrosAvanzados"
              class="flex items-center gap-2 px-3 py-2 border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors text-sm"
            >
              <FunnelIcon class="w-4 h-4" aria-hidden="true" />
              <span>{{ mostrarFiltrosAvanzados ? 'Ocultar' : 'Mostrar' }} Filtros</span>
            </button>
            
            <button 
              @click="limpiarFiltros"
              class="px-3 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors text-sm"
            >
              Limpiar
            </button>
          </div>
        </div>

        <!-- Filtros Avanzados Expandibles -->
        <div v-if="mostrarFiltrosAvanzados" class="border-t border-gray-200 pt-4 mt-4">
          <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Gravedad</label>
              <select v-model="filtros.gravedad" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm">
                <option value="">Todas</option>
                <option value="leve">Leve</option>
                <option value="media">Media</option>
                <option value="grave">Grave</option>
              </select>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Hermano</label>
              <select v-model="filtros.hermano_id" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm">
                <option value="">Todos los hermanos</option>
                <option 
                  v-for="hermano in hermanosUnicos" 
                  :key="hermano.id" 
                  :value="hermano.id"
                >
                  {{ hermano.nombre }}
                </option>
              </select>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Fecha Inicio</label>
              <input 
                v-model="filtros.fecha_inicio" 
                type="date" 
                class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Fecha Fin</label>
              <input 
                v-model="filtros.fecha_fin" 
                type="date" 
                class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm"
              >
            </div>
          </div>
          
          <div class="flex justify-end gap-3 mt-4">
            <button 
              @click="aplicarFiltros"
              class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors text-sm"
            >
              Aplicar Filtros
            </button>
          </div>
        </div>
      </div>

      <!-- Lista de Casos -->
      <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
        
        <!-- Header de la Tabla -->
        <div class="border-b border-gray-200">
          <div class="grid grid-cols-12 gap-4 px-6 py-3 bg-gray-50 text-sm font-medium text-gray-700">
            <div class="col-span-4">Caso</div>
            <div class="col-span-2">Hermano</div>
            <div class="col-span-1">Gravedad</div>
            <div class="col-span-2">Estado</div>
            <div class="col-span-2">Fecha</div>
            <div class="col-span-1">Acciones</div>
          </div>
        </div>

        <!-- Cuerpo de la Tabla -->
        <div class="divide-y divide-gray-200">
          <div 
            v-for="caso in casos" 
            :key="caso.id"
            class="grid grid-cols-12 gap-4 px-6 py-4 hover:bg-gray-50 transition-colors"
          >
            <!-- Información del Caso -->
            <div class="col-span-4 cursor-pointer" @click="verDetalleCaso(caso.id)">
              <div class="flex items-start gap-3">
                <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center flex-shrink-0 mt-1">
                  <ScaleIcon class="w-5 h-5 text-red-600" />
                </div>
                <div>
                  <h4 class="font-semibold text-gray-900 text-sm mb-1">{{ caso.titulo }}</h4>
                  <p class="text-gray-600 text-xs line-clamp-2">{{ caso.descripcion }}</p>
                </div>
              </div>
            </div>

            <!-- Hermano -->
            <div class="col-span-2 cursor-pointer" @click="verDetalleCaso(caso.id)">
              <div class="flex items-center gap-2">
                <div class="w-6 h-6 bg-gray-100 rounded-full flex items-center justify-center">
                  <UserIcon class="w-3 h-3 text-gray-600" />
                </div>
                <span class="text-sm text-gray-900">{{ caso.hermano_nombre }}</span>
              </div>
            </div>

            <!-- Gravedad -->
            <div class="col-span-1 cursor-pointer" @click="verDetalleCaso(caso.id)">
              <span :class="['px-2 py-1 rounded-full text-xs font-medium', fiscalizacion.getGravedadBadgeClass(caso.gravedad)]">
                {{ caso.gravedad.toUpperCase() }}
              </span>
            </div>

            <!-- Estado -->
            <div class="col-span-2 cursor-pointer" @click="verDetalleCaso(caso.id)">
              <span :class="['px-2 py-1 rounded-full text-xs font-medium', fiscalizacion.getEstadoBadgeClass(caso.estado)]">
                {{ fiscalizacion.getEstadoLabel(caso.estado) }}
              </span>
            </div>

            <!-- Fecha -->
            <div class="col-span-2 cursor-pointer" @click="verDetalleCaso(caso.id)">
              <div class="text-sm text-gray-900">{{ fiscalizacion.formatearFecha(caso.fecha_reporte) }}</div>
              <div class="text-xs text-gray-500">{{ fiscalizacion.calcularDiasTranscurridos(caso.fecha_reporte) }} días</div>
            </div>

            <!-- Acciones -->
            <div class="col-span-1">
              <div class="flex items-center gap-2">
                <button 
                  @click="verDetalleCaso(caso.id)"
                  class="p-1.5 text-blue-600 hover:bg-blue-50 rounded-lg transition-colors"
                  title="Ver detalle"
                >
                  <EyeIcon class="w-4 h-4" />
                </button>
                <button 
                  @click="confirmarEliminarCaso(caso.id, caso.titulo)"
                  class="p-1.5 text-red-600 hover:bg-red-50 rounded-lg transition-colors"
                  title="Eliminar caso"
                >
                  <TrashIcon class="w-4 h-4" />
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- Estado Vacío -->
        <div v-if="casos.length === 0 && !loading" class="text-center py-12">
          <ScaleIcon class="w-16 h-16 mx-auto text-gray-400 mb-4" aria-hidden="true" />
          <h3 class="text-lg font-semibold text-gray-900 mb-2">No se encontraron casos</h3>
          <p class="text-gray-600 mb-4">No hay casos que coincidan con los filtros aplicados</p>
          <button 
            @click="navigateTo('/fiscalizacion/nuevo')"
            class="bg-red-600 hover:bg-red-700 text-white px-6 py-3 rounded-lg font-semibold transition-colors inline-flex items-center gap-2"
          >
            <PlusIcon class="w-5 h-5" aria-hidden="true" />
            Crear Primer Caso
          </button>
        </div>

        <!-- Paginación -->
        <div v-if="paginacion.total > 0" class="border-t border-gray-200 px-6 py-4">
          <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
            <div class="text-sm text-gray-700">
              Mostrando 
              <span class="font-medium">{{ ((paginacion.page - 1) * paginacion.limit) + 1 }}</span> 
              a 
              <span class="font-medium">{{ Math.min(paginacion.page * paginacion.limit, paginacion.total) }}</span> 
              de 
              <span class="font-medium">{{ paginacion.total }}</span> 
              casos
            </div>
            
            <div class="flex items-center gap-2">
              <button 
                @click="cambiarPagina(paginacion.page - 1)"
                :disabled="paginacion.page <= 1"
                class="px-3 py-1 border border-gray-300 rounded text-sm hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
              >
                Anterior
              </button>
              
              <!-- Números de página -->
              <div class="flex items-center gap-1">
                <button
                  v-for="pageNum in paginasVisibles"
                  :key="pageNum"
                  @click="cambiarPagina(pageNum)"
                  :class="[
                    'px-3 py-1 border text-sm rounded transition-colors',
                    pageNum === paginacion.page 
                      ? 'bg-red-600 text-white border-red-600' 
                      : 'border-gray-300 text-gray-700 hover:bg-gray-50'
                  ]"
                >
                  {{ pageNum }}
                </button>
                
                <!-- Elipsis para muchas páginas -->
                <span v-if="paginacion.pages > 7 && paginacion.page < paginacion.pages - 3" class="px-2 text-gray-500">
                  ...
                </span>
                
                <!-- Última página -->
                <button
                  v-if="paginacion.pages > 7 && paginacion.page < paginacion.pages - 2"
                  @click="cambiarPagina(paginacion.pages)"
                  :class="[
                    'px-3 py-1 border text-sm rounded transition-colors',
                    paginacion.pages === paginacion.page 
                      ? 'bg-red-600 text-white border-red-600' 
                      : 'border-gray-300 text-gray-700 hover:bg-gray-50'
                  ]"
                >
                  {{ paginacion.pages }}
                </button>
              </div>
              
              <button 
                @click="cambiarPagina(paginacion.page + 1)"
                :disabled="paginacion.page >= paginacion.pages"
                class="px-3 py-1 border border-gray-300 rounded text-sm hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
              >
                Siguiente
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'

// Composables
const fiscalizacion = useFiscalizacion()
const toast = useToast()

// Iconos
import {
  ScaleIcon,
  PlusIcon,
  DocumentChartBarIcon,
  MagnifyingGlassIcon,
  ExclamationTriangleIcon,
  CheckCircleIcon,
  FunnelIcon,
  UserIcon,
  EyeIcon,
  TrashIcon
} from '@heroicons/vue/24/outline'

// Estado
const filtroRapido = ref('todos')
const mostrarFiltrosAvanzados = ref(false)
const loading = ref(false)
const error = ref<string | null>(null)

const filtros = reactive({
  estado: '',
  gravedad: '',
  hermano_id: '',
  fecha_inicio: '',
  fecha_fin: ''
})

// Datos y paginación
const casos = ref<any[]>([])
const paginacion = reactive({
  page: 1,
  limit: 10,
  total: 0,
  pages: 0
})

const estadisticas = reactive({
  totalCasos: 0,
  enInvestigacion: 0,
  sancionados: 0,
  resueltos: 0
})

// Computed
const hermanosUnicos = computed(() => {
  const hermanos = casos.value.map(caso => ({
    id: caso.id,
    nombre: caso.hermano_nombre
  }))
  return [...new Map(hermanos.map(item => [item.id, item])).values()]
})

const paginasVisibles = computed(() => {
  const totalPages = paginacion.pages
  const currentPage = paginacion.page
  const delta = 2 // Número de páginas a mostrar a cada lado de la página actual
  
  if (totalPages <= 7) {
    return Array.from({ length: totalPages }, (_, i) => i + 1)
  }
  
  if (currentPage <= 4) {
    return [1, 2, 3, 4, 5, 6, 7]
  }
  
  if (currentPage >= totalPages - 3) {
    return Array.from({ length: 7 }, (_, i) => totalPages - 6 + i)
  }
  
  return Array.from({ length: 5 }, (_, i) => currentPage - 2 + i)
})

// Métodos
const cargarCasos = async () => {
  try {
    loading.value = true
    error.value = null
    
    // Construir parámetros de filtro
    const params: any = {
      page: paginacion.page,
      limit: paginacion.limit
    }
    
    // Aplicar filtro rápido
    if (filtroRapido.value !== 'todos') {
      params.estado = filtroRapido.value
    }
    
    // Aplicar filtros avanzados
    if (filtros.gravedad) {
      params.gravedad = filtros.gravedad
    }
    
    if (filtros.hermano_id) {
      params.hermano_id = filtros.hermano_id
    }
    
    if (filtros.fecha_inicio) {
      params.fecha_inicio = filtros.fecha_inicio
    }
    
    if (filtros.fecha_fin) {
      params.fecha_fin = filtros.fecha_fin
    }
    
    // Cargar casos con paginación
    const casosData = await fiscalizacion.obtenerCasos(params)
    if (!casosData || (casosData.success === false)) {
      throw new Error(casosData.message || 'Error al obtener los casos')
    }
    
    casos.value = casosData.data || []
    
    // Actualizar información de paginación
    if (casosData.pagination) {
      Object.assign(paginacion, casosData.pagination)
    }
    
    // Cargar estadísticas (solo una vez)
    if (paginacion.page === 1) {
      await cargarEstadisticas()
    }
    
  } catch (err: any) {
    console.error('Error al cargar casos:', err)
    error.value = err.message || 'Error al cargar los casos'
    casos.value = []
  } finally {
    loading.value = false
  }
}

const cargarEstadisticas = async () => {
  try {
    const estadisticasData = await fiscalizacion.obtenerEstadisticas()
    if (!estadisticasData || (estadisticasData.success === false)) {
      throw new Error(estadisticasData.message || 'Error al obtener las estadísticas')
    }
    estadisticas.totalCasos = parseInt(estadisticasData.data.total_casos) || 0
    estadisticas.enInvestigacion = parseInt(estadisticasData.data.casos_investigacion) || 0
    estadisticas.sancionados = parseInt(estadisticasData.data.casos_sancionados) || 0
    estadisticas.resueltos = parseInt(estadisticasData.data.casos_resueltos) || 0
  } catch (err: any) {
    console.error('Error al cargar estadísticas:', err)
  }
}

const aplicarFiltroRapido = () => {
  paginacion.page = 1
  cargarCasos()
}

const aplicarFiltros = () => {
  mostrarFiltrosAvanzados.value = false
  paginacion.page = 1
  cargarCasos()
}

const limpiarFiltros = () => {
  filtroRapido.value = 'todos'
  filtros.estado = ''
  filtros.gravedad = ''
  filtros.hermano_id = ''
  filtros.fecha_inicio = ''
  filtros.fecha_fin = ''
  paginacion.page = 1
  cargarCasos()
}

const cambiarPagina = (nuevaPagina: number) => {
  if (nuevaPagina >= 1 && nuevaPagina <= paginacion.pages) {
    paginacion.page = nuevaPagina
    cargarCasos()
    // Scroll to top para mejor UX
    if (process.client) {
      window.scrollTo({ top: 0, behavior: 'smooth' })
    }
  }
}

const exportarReporte = async () => {
  try {
    console.log('Exportando reporte de casos...')
    // Aquí puedes implementar la exportación usando el composable
    // Por ejemplo: await fiscalizacion.generarReporteCasos(filtros)
  } catch (err) {
    console.error('Error al exportar reporte:', err)
    alert('Error al exportar el reporte')
  }
}

const verDetalleCaso = (casoId: string) => {
  navigateTo(`/fiscalizacion/casos/${casoId}`)
}

const confirmarEliminarCaso = async (casoId: string, casoTitulo: string) => {
  if (confirm(`¿Estás seguro de que deseas eliminar el caso "${casoTitulo}"? Esta acción no se puede deshacer.`)) {
    await eliminarCaso(casoId)
  }
}

const eliminarCaso = async (casoId: string) => {
  try {
    loading.value = true
    
    // Usar el composable para eliminar el caso
    await fiscalizacion.eliminarCaso(casoId)
    
    toast.success('Caso eliminado', 'El caso ha sido eliminado correctamente')
    
    // Recargar los datos para actualizar la lista
    await cargarCasos()
    
  } catch (err: any) {
    console.error('Error eliminando caso:', err)
    toast.error('Error al eliminar', 'No se pudo eliminar el caso')
  } finally {
    loading.value = false
  }
}

const navigateTo = (path: string) => {
  // Usar el router de Nuxt 3
  if (process.client) {
    window.location.href = path
  }
}

// Lifecycle
onMounted(() => {
  cargarCasos()
})
</script>

<style scoped>
.line-clamp-2 {
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}
</style>