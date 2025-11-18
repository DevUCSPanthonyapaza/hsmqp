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
          <div class="col-span-5">Caso</div>
          <div class="col-span-2">Hermano</div>
          <div class="col-span-1">Gravedad</div>
          <div class="col-span-2">Estado</div>
          <div class="col-span-2">Fecha</div>
        </div>
      </div>

      <!-- Cuerpo de la Tabla -->
      <div class="divide-y divide-gray-200">
        <div 
          v-for="caso in casosFiltrados" 
          :key="caso.id"
          class="grid grid-cols-12 gap-4 px-6 py-4 hover:bg-gray-50 transition-colors cursor-pointer"
          @click="verDetalleCaso(caso.id)"
        >
          <!-- Información del Caso -->
          <div class="col-span-5">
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
          <div class="col-span-2">
            <div class="flex items-center gap-2">
              <div class="w-6 h-6 bg-gray-100 rounded-full flex items-center justify-center">
                <UserIcon class="w-3 h-3 text-gray-600" />
              </div>
              <span class="text-sm text-gray-900">{{ caso.hermano_nombre }}</span>
            </div>
          </div>

          <!-- Gravedad -->
          <div class="col-span-1">
            <span :class="['px-2 py-1 rounded-full text-xs font-medium', getGravedadBadgeClass(caso.gravedad)]">
              {{ caso.gravedad.toUpperCase() }}
            </span>
          </div>

          <!-- Estado -->
          <div class="col-span-2">
            <span :class="['px-2 py-1 rounded-full text-xs font-medium', getEstadoBadgeClass(caso.estado)]">
              {{ getEstadoLabel(caso.estado) }}
            </span>
          </div>

          <!-- Fecha -->
          <div class="col-span-2">
            <div class="text-sm text-gray-900">{{ formatFecha(caso.fecha_reporte) }}</div>
            <div class="text-xs text-gray-500">{{ calcularDiasTranscurridos(caso.fecha_reporte) }} días</div>
          </div>
        </div>
      </div>

      <!-- Estado Vacío -->
      <div v-if="casosFiltrados.length === 0" class="text-center py-12">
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
      <div v-if="casosFiltrados.length > 0" class="border-t border-gray-200 px-6 py-4">
        <div class="flex items-center justify-between">
          <div class="text-sm text-gray-700">
            Mostrando <span class="font-medium">{{ casosFiltrados.length }}</span> de <span class="font-medium">{{ casos.length }}</span> casos
          </div>
          
          <div class="flex items-center gap-2">
            <button 
              @click="paginaActual--"
              :disabled="paginaActual === 1"
              class="px-3 py-1 border border-gray-300 rounded text-sm hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Anterior
            </button>
            <span class="text-sm text-gray-700">Página {{ paginaActual }}</span>
            <button 
              @click="paginaActual++"
              :disabled="paginaActual * casosPorPagina >= casosFiltrados.length"
              class="px-3 py-1 border border-gray-300 rounded text-sm hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Siguiente
            </button>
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
  DocumentChartBarIcon,
  MagnifyingGlassIcon,
  ExclamationTriangleIcon,
  CheckCircleIcon,
  FunnelIcon,
  UserIcon
} from '@heroicons/vue/24/outline'

// Estado
const filtroRapido = ref('todos')
const mostrarFiltrosAvanzados = ref(false)
const paginaActual = ref(1)
const casosPorPagina = ref(10)

const filtros = reactive({
  gravedad: '',
  hermano_id: '',
  fecha_inicio: '',
  fecha_fin: ''
})

// Datos simulados
const casos = ref([
  {
    id: '1',
    titulo: 'Falta de respeto durante ceremonia',
    descripcion: 'Conducta inapropiada durante la procesión principal',
    hermano_nombre: 'Juan Pérez Rodríguez',
    gravedad: 'media',
    estado: 'investigacion',
    fecha_reporte: '2024-01-15'
  },
  {
    id: '2',
    titulo: 'Incumplimiento de cuotas',
    descripcion: 'Falta de pago de cuotas por 3 meses consecutivos',
    hermano_nombre: 'María García Silva',
    gravedad: 'leve',
    estado: 'sancionado',
    fecha_reporte: '2024-01-10'
  },
  {
    id: '3',
    titulo: 'Conducta antirreglamentaria grave',
    descripcion: 'Actitudes que afectan la armonía de la hermandad',
    hermano_nombre: 'Roberto Díaz Mendoza',
    gravedad: 'grave',
    estado: 'resuelto',
    fecha_reporte: '2024-01-05'
  },
  {
    id: '4',
    titulo: 'Falta de asistencia injustificada',
    descripcion: 'Ausencia repetida a reuniones importantes',
    hermano_nombre: 'Ana López Torres',
    gravedad: 'leve',
    estado: 'archivado',
    fecha_reporte: '2023-12-20'
  },
  {
    id: '5',
    titulo: 'Uso indebido de instalaciones',
    descripcion: 'Utilización no autorizada del salón principal',
    hermano_nombre: 'Carlos Ruiz Herrera',
    gravedad: 'media',
    estado: 'investigacion',
    fecha_reporte: '2024-01-18'
  }
])

const estadisticas = reactive({
  totalCasos: 15,
  enInvestigacion: 3,
  sancionados: 8,
  resueltos: 4
})

// Computed
const hermanosUnicos = computed(() => {
  const hermanos = casos.value.map(caso => ({
    id: caso.id,
    nombre: caso.hermano_nombre
  }))
  return [...new Map(hermanos.map(item => [item.id, item])).values()]
})

const casosFiltrados = computed(() => {
  let filtered = [...casos.value]
  
  // Filtro rápido
  if (filtroRapido.value !== 'todos') {
    filtered = filtered.filter(caso => caso.estado === filtroRapido.value)
  }
  
  // Filtros avanzados
  if (filtros.gravedad) {
    filtered = filtered.filter(caso => caso.gravedad === filtros.gravedad)
  }
  
  if (filtros.hermano_id) {
    filtered = filtered.filter(caso => caso.id === filtros.hermano_id)
  }
  
  if (filtros.fecha_inicio) {
    filtered = filtered.filter(caso => new Date(caso.fecha_reporte) >= new Date(filtros.fecha_inicio))
  }
  
  if (filtros.fecha_fin) {
    filtered = filtered.filter(caso => new Date(caso.fecha_reporte) <= new Date(filtros.fecha_fin))
  }
  
  return filtered
})

// Métodos
const getGravedadBadgeClass = (gravedad: string) => {
  const classes = {
    'leve': 'bg-green-100 text-green-800',
    'media': 'bg-yellow-100 text-yellow-800',
    'grave': 'bg-red-100 text-red-800'
  }
  return classes[gravedad as keyof typeof classes] || 'bg-gray-100 text-gray-800'
}

const getEstadoBadgeClass = (estado: string) => {
  const classes = {
    'investigacion': 'bg-blue-100 text-blue-800',
    'sancionado': 'bg-yellow-100 text-yellow-800',
    'resuelto': 'bg-green-100 text-green-800',
    'archivado': 'bg-gray-100 text-gray-800'
  }
  return classes[estado as keyof typeof classes] || 'bg-gray-100 text-gray-800'
}

const getEstadoLabel = (estado: string) => {
  const labels = {
    'investigacion': 'En Investigación',
    'sancionado': 'Sancionado',
    'resuelto': 'Resuelto',
    'archivado': 'Archivado'
  }
  return labels[estado as keyof typeof labels] || estado
}

const formatFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES')
}

const calcularDiasTranscurridos = (fechaInicio: string) => {
  const inicio = new Date(fechaInicio)
  const hoy = new Date()
  const diffTime = Math.abs(hoy.getTime() - inicio.getTime())
  return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
}

const aplicarFiltros = () => {
  mostrarFiltrosAvanzados.value = false
  paginaActual.value = 1
}

const limpiarFiltros = () => {
  filtroRapido.value = 'todos'
  filtros.gravedad = ''
  filtros.hermano_id = ''
  filtros.fecha_inicio = ''
  filtros.fecha_fin = ''
  paginaActual.value = 1
}

const exportarReporte = () => {
  console.log('Exportando reporte de casos...')
  // Implementar exportación
}

const verDetalleCaso = (casoId: string) => {
  navigateTo(`/fiscalizacion/casos/${casoId}`)
}

const navigateTo = (path: string) => {
  // Implementar navegación según el router
  console.log('Navegando a:', path)
}

onMounted(() => {
  console.log('Lista de casos cargada')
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