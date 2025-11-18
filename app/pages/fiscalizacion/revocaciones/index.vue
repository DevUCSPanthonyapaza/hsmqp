<!-- pages/fiscalizacion/revocaciones/index.vue -->
<template>
  <div class="min-h-screen bg-gradient-to-br from-red-50 via-white to-red-100 p-4 sm:p-6 lg:p-8">
    
    <!-- Header -->
    <div class="mb-6 sm:mb-8">
      <div class="flex flex-col sm:flex-row sm:justify-between sm:items-center gap-4">
        <div>
          <div class="flex items-center gap-3">
            <div class="relative">
              <ArrowPathIcon class="w-8 h-8 text-green-600" aria-hidden="true" />
            </div>
            <div>
              <h1 class="text-2xl sm:text-3xl font-bold text-gray-900">Solicitudes de Revocación</h1>
              <p class="text-gray-600 mt-1">Gestión de solicitudes de levantamiento de sanciones</p>
            </div>
          </div>
        </div>
        
        <div class="flex items-center gap-3">
          <button 
            @click="exportarReporteRevocaciones"
            class="bg-green-600 hover:bg-green-700 text-white px-4 sm:px-6 py-2.5 sm:py-3 rounded-lg font-semibold transition-all shadow-md hover:shadow-lg flex items-center justify-center gap-2"
          >
            <DocumentChartBarIcon class="w-5 h-5" aria-hidden="true" />
            <span>Exportar Reporte</span>
          </button>
        </div>
      </div>
    </div>

    <!-- Estadísticas de Revocaciones -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
      <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-600">Pendientes</p>
            <p class="text-2xl font-bold text-gray-900">{{ estadisticas.pendientes }}</p>
          </div>
          <div class="w-10 h-10 bg-yellow-100 rounded-lg flex items-center justify-center">
            <ClockIcon class="w-5 h-5 text-yellow-600" />
          </div>
        </div>
      </div>
      
      <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-600">Aprobadas</p>
            <p class="text-2xl font-bold text-gray-900">{{ estadisticas.aprobadas }}</p>
          </div>
          <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
            <CheckCircleIcon class="w-5 h-5 text-green-600" />
          </div>
        </div>
      </div>
      
      <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-600">Rechazadas</p>
            <p class="text-2xl font-bold text-gray-900">{{ estadisticas.rechazadas }}</p>
          </div>
          <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
            <XCircleIcon class="w-5 h-5 text-red-600" />
          </div>
        </div>
      </div>
      
      <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-600">Total Solicitudes</p>
            <p class="text-2xl font-bold text-gray-900">{{ estadisticas.totales }}</p>
          </div>
          <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
            <ArrowPathIcon class="w-5 h-5 text-blue-600" />
          </div>
        </div>
      </div>
    </div>

    <!-- Filtros -->
    <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 mb-6">
      <div class="flex flex-col sm:flex-row sm:items-center gap-4">
        <div class="flex-1 grid grid-cols-1 sm:grid-cols-3 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Estado</label>
            <select 
              v-model="filtroEstado"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 text-sm"
            >
              <option value="todos">Todos los estados</option>
              <option value="pendiente">Pendientes</option>
              <option value="aprobada">Aprobadas</option>
              <option value="rechazada">Rechazadas</option>
            </select>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Tipo de Sanción</label>
            <select 
              v-model="filtroTipoSancion"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 text-sm"
            >
              <option value="todos">Todos los tipos</option>
              <option 
                v-for="tipo in tiposSancion" 
                :key="tipo.id" 
                :value="tipo.id"
              >
                {{ tipo.nombre }}
              </option>
            </select>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Hermano</label>
            <select 
              v-model="filtroHermano"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 text-sm"
            >
              <option value="todos">Todos los hermanos</option>
              <option 
                v-for="hermano in hermanosUnicos" 
                :key="hermano.id" 
                :value="hermano.id"
              >
                {{ hermano.nombre }}
              </option>
            </select>
          </div>
        </div>
        
        <div class="flex gap-2">
          <button 
            @click="limpiarFiltros"
            class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors text-sm"
          >
            Limpiar
          </button>
        </div>
      </div>
    </div>

    <!-- Lista de Revocaciones -->
    <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
      
      <!-- Header de la Tabla -->
      <div class="border-b border-gray-200">
        <div class="grid grid-cols-12 gap-4 px-6 py-3 bg-gray-50 text-sm font-medium text-gray-700">
          <div class="col-span-4">Solicitud</div>
          <div class="col-span-2">Hermano</div>
          <div class="col-span-2">Sanción</div>
          <div class="col-span-2">Estado</div>
          <div class="col-span-2">Acciones</div>
        </div>
      </div>

      <!-- Cuerpo de la Tabla -->
      <div class="divide-y divide-gray-200">
        <div 
          v-for="revocacion in revocacionesFiltradas" 
          :key="revocacion.id"
          class="grid grid-cols-12 gap-4 px-6 py-4 hover:bg-gray-50 transition-colors"
        >
          <!-- Información de la Revocación -->
          <div class="col-span-4">
            <div class="flex items-start gap-3">
              <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center flex-shrink-0 mt-1">
                <ArrowPathIcon class="w-5 h-5 text-green-600" />
              </div>
              <div>
                <h4 class="font-semibold text-gray-900 text-sm mb-1">Solicitud de Revocación</h4>
                <p class="text-gray-600 text-xs line-clamp-2">{{ revocacion.motivo }}</p>
                <div class="flex items-center gap-2 mt-1">
                  <span class="text-xs text-gray-500">Solicitado: {{ formatFecha(revocacion.fecha_solicitud) }}</span>
                </div>
              </div>
            </div>
          </div>

          <!-- Hermano -->
          <div class="col-span-2">
            <div class="flex items-center gap-2">
              <div class="w-6 h-6 bg-gray-100 rounded-full flex items-center justify-center">
                <UserIcon class="w-3 h-3 text-gray-600" />
              </div>
              <div>
                <span class="text-sm text-gray-900 block">{{ revocacion.hermano_nombre }}</span>
                <span class="text-xs text-gray-500">{{ revocacion.hermano_cuadrilla }}</span>
              </div>
            </div>
          </div>

          <!-- Sanción -->
          <div class="col-span-2">
            <div class="text-sm text-gray-900">{{ revocacion.sancion_tipo }}</div>
            <div class="text-xs text-gray-500">Vence: {{ formatFecha(revocacion.sancion_fecha_fin) }}</div>
          </div>

          <!-- Estado -->
          <div class="col-span-2">
            <span :class="['px-2 py-1 rounded-full text-xs font-medium', getEstadoRevocacionBadgeClass(revocacion.estado)]">
              {{ getEstadoRevocacionLabel(revocacion.estado) }}
            </span>
            <div class="text-xs text-gray-500 mt-1">
              {{ calcularDiasPendientes(revocacion.fecha_solicitud) }} días
            </div>
          </div>

          <!-- Acciones -->
          <div class="col-span-2">
            <div class="flex flex-col gap-2">
              <button 
                @click="verDetalleRevocacion(revocacion.id)"
                class="px-3 py-1 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors text-xs flex items-center justify-center gap-1"
              >
                <EyeIcon class="w-3 h-3" />
                Ver Detalle
              </button>
              
              <button 
                v-if="revocacion.estado === 'pendiente'"
                @click="evaluarRevocacion(revocacion.id)"
                class="px-3 py-1 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-xs flex items-center justify-center gap-1"
              >
                <CheckIcon class="w-3 h-3" />
                Evaluar
              </button>
            </div>
          </div>
        </div>
      </div>

      <!-- Estado Vacío -->
      <div v-if="revocacionesFiltradas.length === 0" class="text-center py-12">
        <ArrowPathIcon class="w-16 h-16 mx-auto text-gray-400 mb-4" aria-hidden="true" />
        <h3 class="text-lg font-semibold text-gray-900 mb-2">No se encontraron solicitudes</h3>
        <p class="text-gray-600 mb-4">No hay solicitudes de revocación que coincidan con los filtros aplicados</p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'

// Iconos
import {
  ArrowPathIcon,
  DocumentChartBarIcon,
  ClockIcon,
  CheckCircleIcon,
  XCircleIcon,
  UserIcon,
  EyeIcon,
  CheckIcon
} from '@heroicons/vue/24/outline'

// Estado
const filtroEstado = ref('todos')
const filtroTipoSancion = ref('todos')
const filtroHermano = ref('todos')

// Datos simulados
const revocaciones = ref([
  {
    id: '1',
    motivo: 'Error en la aplicación de la sanción, el hermano no estaba presente en el evento',
    hermano_nombre: 'Juan Pérez Rodríguez',
    hermano_cuadrilla: 'CDR-15',
    sancion_tipo: 'Amonestación escrita',
    sancion_fecha_fin: '2024-02-20',
    fecha_solicitud: '2024-01-25',
    estado: 'pendiente',
    sancion_id: '1',
    tipo_sancion_id: '2'
  },
  {
    id: '2',
    motivo: 'El hermano ha cumplido con todas las condiciones establecidas antes del plazo',
    hermano_nombre: 'María García Silva',
    hermano_cuadrilla: 'CDR-08',
    sancion_tipo: 'Suspensión temporal',
    sancion_fecha_fin: '2024-04-15',
    fecha_solicitud: '2024-01-20',
    estado: 'aprobada',
    sancion_id: '2',
    tipo_sancion_id: '3'
  },
  {
    id: '3',
    motivo: 'Circunstancias familiares que impiden el cumplimiento de la sanción',
    hermano_nombre: 'Roberto Díaz Mendoza',
    hermano_cuadrilla: 'CDR-22',
    sancion_tipo: 'Amonestación verbal',
    sancion_fecha_fin: '2024-01-25',
    fecha_solicitud: '2024-01-18',
    estado: 'rechazada',
    sancion_id: '3',
    tipo_sancion_id: '1'
  }
])

const tiposSancion = ref([
  { id: '1', nombre: 'Amonestación verbal' },
  { id: '2', nombre: 'Amonestación escrita' },
  { id: '3', nombre: 'Suspensión temporal' },
  { id: '4', nombre: 'Suspensión prolongada' }
])

const estadisticas = reactive({
  pendientes: 1,
  aprobadas: 1,
  rechazadas: 1,
  totales: 3
})

// Computed
const hermanosUnicos = computed(() => {
  const hermanos = revocaciones.value.map(revocacion => ({
    id: revocacion.id,
    nombre: revocacion.hermano_nombre
  }))
  return [...new Map(hermanos.map(item => [item.id, item])).values()]
})

const revocacionesFiltradas = computed(() => {
  let filtered = [...revocaciones.value]
  
  // Filtro por estado
  if (filtroEstado.value !== 'todos') {
    filtered = filtered.filter(revocacion => revocacion.estado === filtroEstado.value)
  }
  
  // Filtro por tipo de sanción
  if (filtroTipoSancion.value !== 'todos') {
    filtered = filtered.filter(revocacion => revocacion.tipo_sancion_id === filtroTipoSancion.value)
  }
  
  // Filtro por hermano
  if (filtroHermano.value !== 'todos') {
    filtered = filtered.filter(revocacion => revocacion.id === filtroHermano.value)
  }
  
  return filtered
})

// Métodos
const getEstadoRevocacionBadgeClass = (estado: string) => {
  const classes = {
    'pendiente': 'bg-yellow-100 text-yellow-800',
    'aprobada': 'bg-green-100 text-green-800',
    'rechazada': 'bg-red-100 text-red-800'
  }
  return classes[estado as keyof typeof classes] || 'bg-gray-100 text-gray-800'
}

const getEstadoRevocacionLabel = (estado: string) => {
  const labels = {
    'pendiente': 'Pendiente',
    'aprobada': 'Aprobada',
    'rechazada': 'Rechazada'
  }
  return labels[estado as keyof typeof labels] || estado
}

const formatFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES')
}

const calcularDiasPendientes = (fechaSolicitud: string) => {
  const solicitud = new Date(fechaSolicitud)
  const hoy = new Date()
  const diffTime = Math.abs(hoy.getTime() - solicitud.getTime())
  return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
}

const limpiarFiltros = () => {
  filtroEstado.value = 'todos'
  filtroTipoSancion.value = 'todos'
  filtroHermano.value = 'todos'
}

const exportarReporteRevocaciones = () => {
  console.log('Exportando reporte de revocaciones...')
  // Implementar exportación
}

const verDetalleRevocacion = (revocacionId: string) => {
  navigateTo(`/fiscalizacion/revocaciones/${revocacionId}`)
}

const evaluarRevocacion = (revocacionId: string) => {
  navigateTo(`/fiscalizacion/revocaciones/${revocacionId}/evaluar`)
}

const navigateTo = (path: string) => {
  // Implementar navegación según el router
  console.log('Navegando a:', path)
}

onMounted(() => {
  console.log('Lista de revocaciones cargada')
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