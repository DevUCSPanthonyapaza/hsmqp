<template>
  <div class="min-h-screen bg-gradient-to-br from-red-50 via-white to-red-100 p-4 sm:p-6 lg:p-8">
    
    <!-- Header -->
    <div class="mb-6 sm:mb-8">
      <div class="flex flex-col sm:flex-row sm:justify-between sm:items-center gap-4">
        <div>
          <div class="flex items-center gap-3">
            <div class="relative">
              <ScaleIcon class="w-8 h-8 text-red-600" aria-hidden="true" />
              <div v-if="totalCasosPendientes > 0" class="absolute -top-1 -right-1 w-4 h-4 bg-red-500 rounded-full border-2 border-white"></div>
            </div>
            <div>
              <h1 class="text-2xl sm:text-3xl font-bold text-gray-900">Fiscalización</h1>
              <p class="text-gray-600 mt-1">Hermandad Señor de los Milagros - Fiscalizador</p>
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
        </div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="text-center py-12">
      <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-red-600 mx-auto"></div>
      <p class="text-gray-600 mt-4">Cargando datos...</p>
    </div>

    <!-- Contenido Principal -->
    <div v-else>
      <!-- Estadísticas Rápidas -->
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">Casos Activos</p>
              <p class="text-2xl font-bold text-gray-900">{{ estadisticas.casos_investigacion || 0 }}</p>
            </div>
            <div class="w-12 h-12 bg-red-100 rounded-lg flex items-center justify-center">
              <ScaleIcon class="w-6 h-6 text-red-600" aria-hidden="true" />
            </div>
          </div>
        </div>
        
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">Sanciones Vigentes</p>
              <p class="text-2xl font-bold text-gray-900">{{ estadisticas.sanciones_vigentes || 0 }}</p>
            </div>
            <div class="w-12 h-12 bg-yellow-100 rounded-lg flex items-center justify-center">
              <ExclamationTriangleIcon class="w-6 h-6 text-yellow-600" aria-hidden="true" />
            </div>
          </div>
        </div>
        
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">Revocaciones Pendientes</p>
              <p class="text-2xl font-bold text-gray-900">{{ estadisticas.revocaciones_pendientes || 0 }}</p>
            </div>
            <div class="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center">
              <ClockIcon class="w-6 h-6 text-blue-600" aria-hidden="true" />
            </div>
          </div>
        </div>
        
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">Casos Este Mes</p>
              <p class="text-2xl font-bold text-gray-900">{{ estadisticas.casos_este_mes || 0 }}</p>
            </div>
            <div class="w-12 h-12 bg-green-100 rounded-lg flex items-center justify-center">
              <DocumentChartBarIcon class="w-6 h-6 text-green-600" aria-hidden="true" />
            </div>
          </div>
        </div>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        
        <!-- Columna Principal - Casos Recientes -->
        <div class="lg:col-span-2">
          
          <!-- Filtros -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 mb-6">
            <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
              <h3 class="text-lg font-semibold text-gray-900">Casos de Fiscalización</h3>
              
              <div class="flex items-center gap-3">
                <select 
                  v-model="filtroEstado"
                  @change="aplicarFiltros"
                  class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 text-sm"
                >
                  <option value="todos">Todos los estados</option>
                  <option value="investigacion">En Investigación</option>
                  <option value="sancionado">Sancionado</option>
                  <option value="resuelto">Resuelto</option>
                  <option value="archivado">Archivado</option>
                </select>
                
                <select 
                  v-model="filtroGravedad"
                  @change="aplicarFiltros"
                  class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 text-sm"
                >
                  <option value="todas">Todas las gravedades</option>
                  <option value="leve">Leve</option>
                  <option value="media">Media</option>
                  <option value="grave">Grave</option>
                </select>
              </div>
            </div>
          </div>

          <!-- Lista de Casos -->
          <div class="space-y-4">
            <div 
              v-for="caso in casos" 
              :key="caso.id"
              class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover:shadow-md transition-shadow"
            >
              <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-4">
                <div class="flex-1">
                  <div class="flex items-center gap-3 mb-2">
                    <ScaleIcon class="w-5 h-5 text-red-600" aria-hidden="true" />
                    <span class="text-lg font-semibold text-gray-900">{{ caso.titulo }}</span>
                    <span :class="['px-2 py-1 text-xs font-semibold rounded-full', getGravedadBadgeClass(caso.gravedad)]">
                      {{ caso.gravedad.toUpperCase() }}
                    </span>
                    <span :class="['px-2 py-1 text-xs font-semibold rounded-full', getEstadoBadgeClass(caso.estado)]">
                      {{ getEstadoLabel(caso.estado) }}
                    </span>
                  </div>
                  
                  <p class="text-gray-600 text-sm mb-3">{{ caso.descripcion }}</p>
                  
                  <div class="grid grid-cols-2 sm:grid-cols-4 gap-4 text-sm">
                    <div>
                      <span class="text-gray-500">Hermano:</span>
                      <p class="font-medium">{{ caso.hermano_nombre }}</p>
                    </div>
                    <div>
                      <span class="text-gray-500">Reportado por:</span>
                      <p class="font-medium">{{ caso.mayordomo_nombre || 'No especificado' }}</p>
                    </div>
                    <div>
                      <span class="text-gray-500">Fecha:</span>
                      <p class="font-medium">{{ formatearFecha(caso.fecha_reporte) }}</p>
                    </div>
                    <div>
                      <span class="text-gray-500">Sanciones:</span>
                      <p class="font-medium">{{ caso.total_sanciones_count || 0 }}</p>
                    </div>
                  </div>
                  
                  <!-- Progreso -->
                  <div class="mt-3">
                    <div class="flex justify-between text-sm text-gray-600 mb-1">
                      <span>Progreso del caso</span>
                      <span>{{ calcularProgreso(caso.estado) }}%</span>
                    </div>
                    <div class="w-full bg-gray-200 rounded-full h-2">
                      <div 
                        class="bg-red-600 h-2 rounded-full transition-all duration-500" 
                        :style="{ width: `${calcularProgreso(caso.estado)}%` }"
                      ></div>
                    </div>
                  </div>
                </div>
                
                <div class="flex flex-col gap-2">
                  <button 
                    @click="verDetalleCaso(caso.id)"
                    class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors text-sm font-medium flex items-center gap-2"
                  >
                    <EyeIcon class="w-4 h-4" aria-hidden="true" />
                    Ver Detalle
                  </button>
                  <button 
                    v-if="caso.estado === 'investigacion'"
                    @click="aplicarSancion(caso.id)"
                    class="px-4 py-2 bg-yellow-600 hover:bg-yellow-700 text-white rounded-lg transition-colors text-sm font-medium flex items-center gap-2"
                  >
                    <ExclamationTriangleIcon class="w-4 h-4" aria-hidden="true" />
                    Aplicar Sanción
                  </button>
                  <button 
                    @click="confirmDeleteFlow(caso.id, caso.titulo)"
                    class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors text-sm font-medium flex items-center gap-2"
                  >
                    <TrashIcon class="w-4 h-4" aria-hidden="true" />
                    Eliminar
                  </button>
                </div>
              </div>
            </div>
          </div>

          <!-- Estado Vacío -->
          <div v-if="casos.length === 0 && !loading" class="text-center py-12 bg-white rounded-xl border border-gray-200">
            <ScaleIcon class="w-16 h-16 mx-auto text-gray-400 mb-4" aria-hidden="true" />
            <h3 class="text-lg font-semibold text-gray-900 mb-2">No hay casos activos</h3>
            <p class="text-gray-600 mb-4">No se encontraron casos con los filtros aplicados</p>
            <button 
              @click="navigateTo('/fiscalizacion/nuevo')"
              class="bg-red-600 hover:bg-red-700 text-white px-6 py-3 rounded-lg font-semibold transition-colors inline-flex items-center gap-2"
            >
              <PlusIcon class="w-5 h-5" aria-hidden="true" />
              Crear Primer Caso
            </button>
          </div>

          <!-- Paginación -->
          <div v-if="casos.length > 0" class="flex justify-between items-center mt-6">
            <button 
              @click="cambiarPagina(paginacion.page - 1)"
              :disabled="paginacion.page <= 1"
              class="px-4 py-2 bg-gray-200 text-gray-700 rounded-lg hover:bg-gray-300 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Anterior
            </button>
            <span class="text-sm text-gray-600">
              Página {{ paginacion.page }} de {{ paginacion.pages }}
            </span>
            <button 
              @click="cambiarPagina(paginacion.page + 1)"
              :disabled="paginacion.page >= paginacion.pages"
              class="px-4 py-2 bg-gray-200 text-gray-700 rounded-lg hover:bg-gray-300 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Siguiente
            </button>
          </div>
        </div>

        <!-- Sidebar Derecho -->
        <div class="space-y-6">
          
          <!-- Sanciones Vigentes -->
          <div class="bg-white rounded-xl shadow-sm border border-red-200 p-6">
            <div class="flex items-center justify-between mb-4">
              <h3 class="text-lg font-semibold text-gray-900">Sanciones Vigentes</h3>
              <span class="text-sm text-red-600 font-medium">{{ sancionesVigentes.length }} activas</span>
            </div>
            <div class="space-y-3">
              <div 
                v-for="sancion in sancionesVigentes" 
                :key="sancion.id"
                class="p-3 bg-red-50 border border-red-200 rounded-lg"
              >
                <div class="flex items-center gap-2 mb-2">
                  <ExclamationTriangleIcon class="w-4 h-4 text-red-600" aria-hidden="true" />
                  <span class="text-sm font-medium text-gray-900">{{ sancion.tipo_sancion }}</span>
                </div>
                <p class="text-xs text-gray-600 mb-2">{{ sancion.hermano_nombre }}</p>
                <div class="flex items-center justify-between text-xs text-red-700">
                  <span>Vence: {{ formatearFecha(sancion.fecha_fin) }}</span>
                  <span class="bg-red-200 text-red-800 px-2 py-1 rounded-full">{{ sancion.dias_restantes }} días</span>
                </div>
                <button 
                  @click="verDetalleSancion(sancion.id)"
                  class="w-full mt-2 bg-red-600 hover:bg-red-700 text-white py-2 rounded-lg text-sm font-medium transition-colors"
                >
                  Ver Detalle
                </button>
              </div>
              <div v-if="sancionesVigentes.length === 0" class="text-center py-4 text-gray-500 text-sm">
                No hay sanciones vigentes
              </div>
            </div>
          </div>

          <!-- Revocaciones Pendientes -->
          <div class="bg-white rounded-xl shadow-sm border border-yellow-200 p-6">
            <div class="flex items-center justify-between mb-4">
              <h3 class="text-lg font-semibold text-gray-900">Revocaciones Pendientes</h3>
              <span class="text-sm text-yellow-600 font-medium">{{ revocacionesPendientes.length }} solicitudes</span>
            </div>
            <div class="space-y-3">
              <div 
                v-for="revocacion in revocacionesPendientes" 
                :key="revocacion.id"
                class="p-3 bg-yellow-50 border border-yellow-200 rounded-lg"
              >
                <div class="flex items-center gap-2 mb-2">
                  <ClockIcon class="w-4 h-4 text-yellow-600" aria-hidden="true" />
                  <span class="text-sm font-medium text-gray-900">Solicitud de Revocación</span>
                </div>
                <p class="text-xs text-gray-600 mb-2">{{ revocacion.hermano_nombre }}</p>
                <div class="flex items-center justify-between text-xs text-yellow-700">
                  <span>Solicitado: {{ formatearFecha(revocacion.fecha_solicitud) }}</span>
                </div>
                <button 
                  @click="revisarRevocacion(revocacion.id)"
                  class="w-full mt-2 bg-yellow-600 hover:bg-yellow-700 text-white py-2 rounded-lg text-sm font-medium transition-colors"
                >
                  Revisar Solicitud
                </button>
              </div>
              <div v-if="revocacionesPendientes.length === 0" class="text-center py-4 text-gray-500 text-sm">
                No hay revocaciones pendientes
              </div>
            </div>
          </div>

          <!-- Actividad Reciente -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
            <div class="flex items-center justify-between mb-4">
              <h3 class="text-lg font-semibold text-gray-900">Actividad Reciente</h3>
            </div>
            <div class="space-y-3 max-h-80 overflow-y-auto">
              <div 
                v-for="actividad in actividadReciente" 
                :key="actividad.id"
                class="p-3 rounded-lg border border-gray-200 hover:bg-gray-50 transition-colors"
              >
                <div class="flex items-start gap-3">
                  <div class="w-8 h-8 rounded-full bg-red-100 flex items-center justify-center flex-shrink-0">
                    <ScaleIcon class="w-4 h-4 text-red-600" aria-hidden="true" />
                  </div>
                  <div class="flex-1">
                    <p class="text-sm font-medium text-gray-900">{{ actividad.entidad_nombre || actividad.descripcion }}</p>
                    <p class="text-xs text-gray-600 mt-1">{{ actividad.descripcion }}</p>
                    <span class="text-xs text-gray-500 mt-1 block">{{ formatTiempo(actividad.created_at) }}</span>
                  </div>
                </div>
              </div>
              <div v-if="actividadReciente.length === 0" class="text-center py-4 text-gray-500 text-sm">
                No hay actividad reciente
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'

// Iconos
import {
  ScaleIcon,
  PlusIcon,
  EyeIcon,
  ExclamationTriangleIcon,
  ClockIcon,
  DocumentChartBarIcon,
  TrashIcon
} from '@heroicons/vue/24/outline'

// Composables
const {
  obtenerEstadisticas,
  obtenerCasos,
  eliminarCaso,
  obtenerSancionesVigentes,
  obtenerRevocacionesPendientes,
  obtenerActividadReciente,
  formatearFecha,
  calcularProgreso,
  getGravedadBadgeClass,
  getEstadoBadgeClass,
  getEstadoLabel
} = useFiscalizacion()

// Estado
const loading = ref(true)
const filtroEstado = ref('todos')
const filtroGravedad = ref('todas')
const toast = useToast()
// Datos reactivos
const casos = ref([])
const sancionesVigentes = ref([])
const revocacionesPendientes = ref([])
const actividadReciente = ref([])
const estadisticas = reactive({
  total_casos: 0,
  casos_investigacion: 0,
  casos_sancionados: 0,
  casos_resueltos: 0,
  casos_archivados: 0,
  sanciones_vigentes: 0,
  revocaciones_pendientes: 0,
  casos_este_mes: 0
})

const paginacion = reactive({
  page: 1,
  limit: 5,
  total: 0,
  pages: 0
})

// Computed
const totalCasosPendientes = computed(() => {
  return casos.value.filter(caso => caso.estado === 'investigacion').length
})

// Métodos
const cargarDashboard = async () => {
  loading.value = true
  try {
    const [
      estadisticasRes,
      casosRes,
      sancionesRes,
      revocacionesRes,
      actividadRes
    ] = await Promise.all([
      obtenerEstadisticas(),
      obtenerCasos({
        estado: filtroEstado.value === 'todos' ? undefined : filtroEstado.value,
        gravedad: filtroGravedad.value === 'todas' ? undefined : filtroGravedad.value,
        page: paginacion.page,
        limit: paginacion.limit
      }),
      obtenerSancionesVigentes(5),
      obtenerRevocacionesPendientes(3),
      obtenerActividadReciente(10)
    ])

    // Asignar datos
    if (estadisticasRes.success) {
      Object.assign(estadisticas, estadisticasRes.data)
    }

    if (casosRes.success) {
      casos.value = casosRes.data
      console.log('Casos cargados:', casos.value)
      Object.assign(paginacion, casosRes.pagination)
    }

    if (sancionesRes.success) {
      sancionesVigentes.value = sancionesRes.data
    }

    if (revocacionesRes.success) {
      revocacionesPendientes.value = revocacionesRes.data
    }

    if (actividadRes.success) {
      actividadReciente.value = actividadRes.data
    }

  } catch (error) {
    console.error('Error cargando dashboard:', error)
    // Mostrar datos vacíos en caso de error
    casos.value = []
    sancionesVigentes.value = []
    revocacionesPendientes.value = []
    actividadReciente.value = []
  } finally {
    loading.value = false
  }
}

const aplicarFiltros = () => {
  paginacion.page = 1
  cargarDashboard()
}

const cambiarPagina = (nuevaPagina) => {
  if (nuevaPagina >= 1 && nuevaPagina <= paginacion.pages) {
    paginacion.page = nuevaPagina
    cargarDashboard()
  }
}

// Métodos de Acción - AGREGAR ESTAS NUEVAS FUNCIONES
const confirmDeleteFlow = async (casoId: number, casoTitulo: string) => {
  if (confirm(`¿Estás seguro de que deseas eliminar el flujo "${casoTitulo}"? Esta acción no se puede deshacer.`)) {
    await deleteFlow(casoId);
  }
}

const deleteFlow = async (casoId: number) => {
  try {
    loading.value = true;
    
    // Usar el composable para eliminar el documento
    await eliminarCaso(casoId.toString());
    
    toast.success('Flujo eliminado', 'El flujo ha sido eliminado correctamente');
    
    // Recargar los datos para actualizar la lista
    await cargarDashboard();
    
  } catch (err) {
    console.error('Error eliminando flujo:', err);
    toast.error('Error al eliminar', 'No se pudo eliminar el flujo');
  } finally {
    loading.value = false;
  }
}

const formatTiempo = (fechaString) => {
  const fecha = new Date(fechaString)
  const ahora = new Date()
  const diff = ahora.getTime() - fecha.getTime()
  const minutos = Math.floor(diff / 60000)
  const horas = Math.floor(diff / 3600000)
  const dias = Math.floor(diff / 86400000)

  if (minutos < 60) return `Hace ${minutos} min`
  if (horas < 24) return `Hace ${horas} h`
  if (dias < 7) return `Hace ${dias} d`
  return formatearFecha(fechaString)
}

const verDetalleCaso = (casoId) => {
  navigateTo(`/fiscalizacion/casos/${casoId}`)
}

const aplicarSancion = (casoId) => {
  navigateTo(`/fiscalizacion/casos/${casoId}/sancion`)
}

const verDetalleSancion = (sancionId) => {
  navigateTo(`/fiscalizacion/sanciones/${sancionId}`)
}

const revisarRevocacion = (revocacionId) => {
  navigateTo(`/fiscalizacion/revocaciones/${revocacionId}`)
}

const navigateTo = (path) => {
  // Usar el router de Nuxt 3
  if (process.client) {
    window.location.href = path
  }
}

// Ciclo de vida
onMounted(() => {
  cargarDashboard()
})
</script>

<style scoped>
/* Estilos personalizados */
.max-h-80::-webkit-scrollbar {
  width: 4px;
}

.max-h-80::-webkit-scrollbar-track {
  background: #f1f5f9;
  border-radius: 10px;
}

.max-h-80::-webkit-scrollbar-thumb {
  background: #fecaca;
  border-radius: 10px;
}

.max-h-80::-webkit-scrollbar-thumb:hover {
  background: #fca5a5;
}
</style>