<!-- pages/fiscalizacion/sanciones/index.vue -->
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
              <h1 class="text-2xl sm:text-3xl font-bold text-gray-900">Gestión de Sanciones</h1>
              <p class="text-gray-600 mt-1">Sanciones aplicadas y solicitudes de revocación</p>
            </div>
          </div>
        </div>
      
      </div>
    </div>

    <!-- Pestañas Principales -->
    <div class="mb-6">
      <div class="border-b border-gray-200">
        <nav class="-mb-px flex space-x-8">
          <button
            v-for="tab in tabs"
            :key="tab.id"
            @click="cambiarTab(tab.id)"
            :class="[
              'py-2 px-1 border-b-2 font-medium text-sm transition-colors whitespace-nowrap',
              tabActual === tab.id
                ? 'border-red-500 text-red-600'
                : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
            ]"
          >
            {{ tab.nombre }}
            <span v-if="tab.contador" class="ml-2 bg-gray-100 text-gray-900 py-0.5 px-2 rounded-full text-xs">
              {{ tab.contador }}
            </span>
          </button>
        </nav>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="cargando" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-red-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 mb-6">
      <div class="flex items-center gap-3">
        <ExclamationTriangleIcon class="w-6 h-6 text-red-600" />
        <div>
          <h3 class="text-red-800 font-semibold">Error al cargar datos</h3>
          <p class="text-red-600 text-sm mt-1">{{ error }}</p>
          <button 
            @click="cargarDatos"
            class="mt-3 px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm"
          >
            Reintentar
          </button>
        </div>
      </div>
    </div>

    <!-- Contenido Principal -->
    <template v-else>
      <!-- Estadísticas según pestaña -->
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
        <!-- Estadísticas para Sanciones -->
        <template v-if="tabActual === 'sanciones'">
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Sanciones Vigentes</p>
                <p class="text-2xl font-bold text-gray-900">{{ estadisticasSanciones.vigentes }}</p>
              </div>
              <div class="w-10 h-10 bg-yellow-100 rounded-lg flex items-center justify-center">
                <ClockIcon class="w-5 h-5 text-yellow-600" />
              </div>
            </div>
          </div>
          
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Completadas</p>
                <p class="text-2xl font-bold text-gray-900">{{ estadisticasSanciones.completadas }}</p>
              </div>
              <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
                <CheckCircleIcon class="w-5 h-5 text-green-600" />
              </div>
            </div>
          </div>
          
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Revocadas</p>
                <p class="text-2xl font-bold text-gray-900">{{ estadisticasSanciones.revocadas }}</p>
              </div>
              <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
                <ArrowPathIcon class="w-5 h-5 text-blue-600" />
              </div>
            </div>
          </div>
          
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Total Sanciones</p>
                <p class="text-2xl font-bold text-gray-900">{{ estadisticasSanciones.totales }}</p>
              </div>
              <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
                <ExclamationTriangleIcon class="w-5 h-5 text-red-600" />
              </div>
            </div>
          </div>
        </template>

        <!-- Estadísticas para Revocaciones -->
        <template v-else-if="tabActual === 'revocaciones'">
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Pendientes</p>
                <p class="text-2xl font-bold text-gray-900">{{ estadisticasRevocaciones.pendientes }}</p>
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
                <p class="text-2xl font-bold text-gray-900">{{ estadisticasRevocaciones.aprobadas }}</p>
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
                <p class="text-2xl font-bold text-gray-900">{{ estadisticasRevocaciones.rechazadas }}</p>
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
                <p class="text-2xl font-bold text-gray-900">{{ estadisticasRevocaciones.totales }}</p>
              </div>
              <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
                <ArrowPathIcon class="w-5 h-5 text-blue-600" />
              </div>
            </div>
          </div>
        </template>
      </div>

      <!-- Filtros -->
      <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 mb-6">
        <div class="flex flex-col sm:flex-row sm:items-center gap-4">
          <div class="flex-1 grid grid-cols-1 sm:grid-cols-3 gap-4">
            <!-- Filtros para Sanciones -->
            <template v-if="tabActual === 'sanciones'">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Estado</label>
                <select 
                  v-model="filtrosSanciones.estado"
                  @change="filtrarSanciones"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 text-sm"
                >
                  <option value="todos">Todos los estados</option>
                  <option value="vigente">Vigentes</option>
                  <option value="completada">Completadas</option>
                  <option value="revocada">Revocadas</option>
                </select>
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Tipo de Sanción</label>
                <select 
                  v-model="filtrosSanciones.tipo"
                  @change="filtrarSanciones"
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
                  v-model="filtrosSanciones.hermano"
                  @change="filtrarSanciones"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 text-sm"
                >
                  <option value="todos">Todos los hermanos</option>
                  <option 
                    v-for="hermano in hermanosSancionesUnicos" 
                    :key="hermano.id" 
                    :value="hermano.id"
                  >
                    {{ hermano.nombre }}
                  </option>
                </select>
              </div>
            </template>

            <!-- Filtros para Revocaciones -->
            <template v-else-if="tabActual === 'revocaciones'">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Estado</label>
                <select 
                  v-model="filtrosRevocaciones.estado"
                  @change="filtrarRevocaciones"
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
                  v-model="filtrosRevocaciones.tipoSancion"
                  @change="filtrarRevocaciones"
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
                  v-model="filtrosRevocaciones.hermano"
                  @change="filtrarRevocaciones"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 text-sm"
                >
                  <option value="todos">Todos los hermanos</option>
                  <option 
                    v-for="hermano in hermanosRevocacionesUnicos" 
                    :key="hermano.id" 
                    :value="hermano.id"
                  >
                    {{ hermano.nombre }}
                  </option>
                </select>
              </div>
            </template>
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

      <!-- Contenido de Pestañas -->
      
      <!-- Lista de Sanciones -->
      <div v-if="tabActual === 'sanciones'" class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
        
        <!-- Header de la Tabla -->
        <div class="border-b border-gray-200">
          <div class="grid grid-cols-12 gap-4 px-6 py-3 bg-gray-50 text-sm font-medium text-gray-700">
            <div class="col-span-4">Sanción</div>
            <div class="col-span-2">Hermano</div>
            <div class="col-span-2">Período</div>
            <div class="col-span-2">Estado</div>
            <div class="col-span-2">Acciones</div>
          </div>
        </div>

        <!-- Cuerpo de la Tabla -->
        <div class="divide-y divide-gray-200">
          <div 
            v-for="sancion in sancionesFiltradas" 
            :key="sancion.id"
            class="grid grid-cols-12 gap-4 px-6 py-4 hover:bg-gray-50 transition-colors"
          >
            <!-- Información de la Sanción -->
            <div class="col-span-4">
              <div class="flex items-start gap-3">
                <div class="w-10 h-10 bg-yellow-100 rounded-lg flex items-center justify-center flex-shrink-0 mt-1">
                  <ExclamationTriangleIcon class="w-5 h-5 text-yellow-600" />
                </div>
                <div>
                  <h4 class="font-semibold text-gray-900 text-sm mb-1">{{ sancion.tipo_sancion }}</h4>
                  <p class="text-gray-600 text-xs line-clamp-2">{{ sancion.descripcion }}</p>
                  <div class="flex items-center gap-2 mt-1">
                    <span class="text-xs text-gray-500">Caso: {{ sancion.caso_titulo }}</span>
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
                  <span class="text-sm text-gray-900 block">{{ sancion.hermano_nombre }}</span>
                  <span class="text-xs text-gray-500">{{ sancion.hermano_cuadrilla }}</span>
                </div>
              </div>
            </div>

            <!-- Período -->
            <div class="col-span-2">
              <div class="text-sm text-gray-900">{{ formatFecha(sancion.fecha_inicio) }}</div>
              <div class="text-xs text-gray-500">al {{ formatFecha(sancion.fecha_fin) }}</div>
              <div class="text-xs text-yellow-600 font-medium">
                {{ calcularDiasRestantes(sancion.fecha_fin) }}
              </div>
            </div>

            <!-- Estado -->
            <div class="col-span-2">
              <span :class="['px-2 py-1 rounded-full text-xs font-medium', getEstadoSancionBadgeClass(sancion.estado)]">
                {{ getEstadoSancionLabel(sancion.estado) }}
              </span>
              <div v-if="sancion.estado === 'vigente'" class="text-xs text-gray-500 mt-1">
                {{ sancion.progreso || calcularProgreso(sancion.fecha_inicio, sancion.fecha_fin) }}% completado
              </div>
              <div v-if="sancion.revocaciones_pendientes > 0" class="text-xs text-blue-600 font-medium mt-1">
                {{ sancion.revocaciones_pendientes }} solicitud(es)
              </div>
            </div>

            <!-- Acciones -->
            <div class="col-span-2">
              <div class="flex flex-col gap-2">
                <button 
                  @click="verDetalleSancion(sancion.id)"
                  class="px-3 py-1 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors text-xs flex items-center justify-center gap-1"
                >
                  <EyeIcon class="w-3 h-3" />
                  Ver Detalle
                </button>
                
                <button 
                  v-if="sancion.estado === 'vigente'"
                  @click="gestionarSancion(sancion.id)"
                  class="px-3 py-1 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-xs flex items-center justify-center gap-1"
                >
                  <ArrowPathIcon class="w-3 h-3" />
                  Gestionar
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- Estado Vacío -->
        <div v-if="sancionesFiltradas.length === 0" class="text-center py-12">
          <ExclamationTriangleIcon class="w-16 h-16 mx-auto text-gray-400 mb-4" aria-hidden="true" />
          <h3 class="text-lg font-semibold text-gray-900 mb-2">No se encontraron sanciones</h3>
          <p class="text-gray-600 mb-4">No hay sanciones que coincidan con los filtros aplicados</p>
        </div>
      </div>

      <!-- Lista de Revocaciones -->
      <div v-else-if="tabActual === 'revocaciones'" class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
        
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
              <div class="text-xs text-yellow-600">
                {{ calcularDiasRestantes(revocacion.sancion_fecha_fin) }}
              </div>
            </div>

            <!-- Estado -->
            <div class="col-span-2">
              <span :class="['px-2 py-1 rounded-full text-xs font-medium', getEstadoRevocacionBadgeClass(revocacion.estado)]">
                {{ getEstadoRevocacionLabel(revocacion.estado) }}
              </span>
              <div class="text-xs text-gray-500 mt-1">
                {{ revocacion.dias_pendientes || calcularDiasPendientes(revocacion.fecha_solicitud) }} días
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
    </template>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()

// Iconos
import {
  ScaleIcon,
  ExclamationTriangleIcon,
  DocumentChartBarIcon,
  ClockIcon,
  CheckCircleIcon,
  ArrowPathIcon,
  XCircleIcon,
  UserIcon,
  EyeIcon,
  CheckIcon
} from '@heroicons/vue/24/outline'

// Composable de Fiscalización
const { 
  obtenerSanciones,
  obtenerRevocaciones,
  obtenerTiposSancion,
  obtenerEstadisticas,
  obtenerSancionesVigentes,
  obtenerRevocacionesPendientes,
  formatearFecha,
  getEstadoBadgeClass,
  getEstadoLabel
} = useFiscalizacion()

// Estado
const tabActual = ref('sanciones')
const cargando = ref(false)
const error = ref<string | null>(null)

// Datos
const sanciones = ref<any[]>([])
const revocaciones = ref<any[]>([])
const tiposSancion = ref<any[]>([])
const estadisticasGenerales = ref<any>({})

// Filtros separados por pestaña
const filtrosSanciones = reactive({
  estado: 'todos',
  tipo: 'todos',
  hermano: 'todos'
})

const filtrosRevocaciones = reactive({
  estado: 'todos',
  tipoSancion: 'todos',
  hermano: 'todos'
})

// Computed
const tabs = computed(() => [
  { 
    id: 'sanciones', 
    nombre: 'Sanciones Aplicadas', 
    contador: sanciones.value.length 
  },
  { 
    id: 'revocaciones', 
    nombre: 'Solicitudes de Revocación', 
    contador: revocaciones.value.length 
  }
])

const estadisticasSanciones = computed(() => {
  const vigentes = sanciones.value.filter(s => s.estado === 'vigente').length
  const completadas = sanciones.value.filter(s => s.estado === 'completada').length
  const revocadas = sanciones.value.filter(s => s.estado === 'revocada').length
  
  return {
    vigentes,
    completadas,
    revocadas,
    totales: sanciones.value.length
  }
})

const estadisticasRevocaciones = computed(() => {
  const pendientes = revocaciones.value.filter(r => r.estado === 'pendiente').length
  const aprobadas = revocaciones.value.filter(r => r.estado === 'aprobada').length
  const rechazadas = revocaciones.value.filter(r => r.estado === 'rechazada').length
  
  return {
    pendientes,
    aprobadas,
    rechazadas,
    totales: revocaciones.value.length
  }
})

const hermanosSancionesUnicos = computed(() => {
  const hermanos = sanciones.value.map(sancion => ({
    id: sancion.hermano_id,
    nombre: sancion.hermano_nombre
  }))
  return [...new Map(hermanos.map(item => [item.id, item])).values()]
})

const hermanosRevocacionesUnicos = computed(() => {
  const hermanos = revocaciones.value.map(revocacion => ({
    id: revocacion.hermano_id,
    nombre: revocacion.hermano_nombre
  }))
  return [...new Map(hermanos.map(item => [item.id, item])).values()]
})

const sancionesFiltradas = computed(() => {
  let filtered = [...sanciones.value]
  
  // Filtro por estado
  if (filtrosSanciones.estado !== 'todos') {
    filtered = filtered.filter(sancion => sancion.estado === filtrosSanciones.estado)
  }
  
  // Filtro por tipo
  if (filtrosSanciones.tipo !== 'todos') {
    filtered = filtered.filter(sancion => sancion.tipo_sancion_id === filtrosSanciones.tipo)
  }
  
  // Filtro por hermano
  if (filtrosSanciones.hermano !== 'todos') {
    filtered = filtered.filter(sancion => sancion.hermano_id === filtrosSanciones.hermano)
  }
  
  return filtered
})

const revocacionesFiltradas = computed(() => {
  let filtered = [...revocaciones.value]
  
  // Filtro por estado
  if (filtrosRevocaciones.estado !== 'todos') {
    filtered = filtered.filter(revocacion => revocacion.estado === filtrosRevocaciones.estado)
  }
  
  // Filtro por tipo de sanción
  if (filtrosRevocaciones.tipoSancion !== 'todos') {
    filtered = filtered.filter(revocacion => revocacion.tipo_sancion_id === filtrosRevocaciones.tipoSancion)
  }
  
  // Filtro por hermano
  if (filtrosRevocaciones.hermano !== 'todos') {
    filtered = filtered.filter(revocacion => revocacion.hermano_id === filtrosRevocaciones.hermano)
  }
  
  return filtered
})

// Métodos
const cargarDatos = async () => {
  try {
    cargando.value = true
    error.value = null

    // Cargar datos en paralelo
    const [
      sancionesData,
      revocacionesData,
      tiposData,
      estadisticasData
    ] = await Promise.all([
      obtenerSanciones(),
      obtenerRevocaciones(),
      obtenerTiposSancion(),
      obtenerEstadisticas()
    ])

    if (sancionesData.success) {
      sanciones.value = sancionesData.data || []
    } else {
      throw new Error(sancionesData.message || 'Error al cargar sanciones')
    }

    if (revocacionesData.success) {
      revocaciones.value = revocacionesData.data || []
    } else {
      throw new Error(revocacionesData.message || 'Error al cargar revocaciones')
    }

    if (tiposData.success) {
      tiposSancion.value = tiposData.data || []
    } else {
      throw new Error(tiposData.message || 'Error al cargar tipos de sanción')
    }

    if (estadisticasData.success) {
      estadisticasGenerales.value = estadisticasData.data || {}
    }

  } catch (err: any) {
    console.error('Error cargando datos:', err)
    error.value = err.message || 'Error al cargar los datos'
  } finally {
    cargando.value = false
  }
}

const cambiarTab = (tabId: string) => {
  tabActual.value = tabId
  // Recargar datos específicos de la pestaña si es necesario
  if (tabId === 'sanciones') {
    cargarSancionesVigentes()
  } else if (tabId === 'revocaciones') {
    cargarRevocacionesPendientes()
  }
}

const cargarSancionesVigentes = async () => {
  try {
    const response = await obtenerSancionesVigentes()
    if (response.success) {
      // Actualizar datos específicos si es necesario
      console.log('Sanciones vigentes:', response.data)
    }
  } catch (err) {
    console.error('Error cargando sanciones vigentes:', err)
  }
}

const cargarRevocacionesPendientes = async () => {
  try {
    const response = await obtenerRevocacionesPendientes()
    if (response.success) {
      // Actualizar datos específicos si es necesario
      console.log('Revocaciones pendientes:', response.data)
    }
  } catch (err) {
    console.error('Error cargando revocaciones pendientes:', err)
  }
}

const filtrarSanciones = () => {
  // Los filtros se aplican automáticamente a través de computed properties
  console.log('Filtrando sanciones:', filtrosSanciones)
}

const filtrarRevocaciones = () => {
  // Los filtros se aplican automáticamente a través de computed properties
  console.log('Filtrando revocaciones:', filtrosRevocaciones)
}

const getEstadoSancionBadgeClass = (estado: string) => {
  return getEstadoBadgeClass(estado)
}

const getEstadoRevocacionBadgeClass = (estado: string) => {
  return getEstadoBadgeClass(estado)
}

const getEstadoSancionLabel = (estado: string) => {
  return getEstadoLabel(estado)
}

const getEstadoRevocacionLabel = (estado: string) => {
  return getEstadoLabel(estado)
}

const formatFecha = (fecha: string) => {
  return formatearFecha(fecha)
}

const calcularDiasRestantes = (fechaFin: string) => {
  const fin = new Date(fechaFin)
  const hoy = new Date()
  const diffTime = fin.getTime() - hoy.getTime()
  const diasRestantes = Math.ceil(diffTime / (1000 * 60 * 60 * 24))
  
  if (diasRestantes > 0) {
    return `${diasRestantes} días restantes`
  } else if (diasRestantes === 0) {
    return 'Vence hoy'
  } else {
    return 'Vencida'
  }
}

const calcularDiasPendientes = (fechaSolicitud: string) => {
  const solicitud = new Date(fechaSolicitud)
  const hoy = new Date()
  const diffTime = Math.abs(hoy.getTime() - solicitud.getTime())
  return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
}

const calcularProgreso = (fechaInicio: string, fechaFin: string) => {
  const inicio = new Date(fechaInicio)
  const fin = new Date(fechaFin)
  const hoy = new Date()
  
  const total = fin.getTime() - inicio.getTime()
  const transcurrido = hoy.getTime() - inicio.getTime()
  
  if (transcurrido <= 0) return 0
  if (transcurrido >= total) return 100
  
  return Math.round((transcurrido / total) * 100)
}

const limpiarFiltros = () => {
  if (tabActual.value === 'sanciones') {
    filtrosSanciones.estado = 'todos'
    filtrosSanciones.tipo = 'todos'
    filtrosSanciones.hermano = 'todos'
  } else {
    filtrosRevocaciones.estado = 'todos'
    filtrosRevocaciones.tipoSancion = 'todos'
    filtrosRevocaciones.hermano = 'todos'
  }
}

const exportarReporteCompleto = () => {
  console.log('Exportando reporte completo...')
  alert(`Exportando reporte de ${tabActual.value === 'sanciones' ? 'sanciones' : 'revocaciones'}`)
}

const verDetalleSancion = (sancionId: string) => {
  navigateTo(`/fiscalizacion/sanciones/${sancionId}`)
}

const gestionarSancion = (sancionId: string) => {
  navigateTo(`/fiscalizacion/sanciones/${sancionId}`)
}

const verDetalleRevocacion = (revocacionId: string) => {
  // Navegar a la página de detalle de sanción con la revocación seleccionada
  const revocacion = revocaciones.value.find(r => r.id === revocacionId)
  if (revocacion) {
    navigateTo(`/fiscalizacion/sanciones/${revocacion.sancion_id}?revocacion=${revocacionId}`)
  }
}

const evaluarRevocacion = (revocacionId: string) => {
  // Navegar a la página de detalle de sanción para evaluar
  const revocacion = revocaciones.value.find(r => r.id === revocacionId)
  if (revocacion) {
    navigateTo(`/fiscalizacion/sanciones/${revocacion.sancion_id}?evaluar=${revocacionId}`)
  }
}

const navigateTo = async (path: string) => {
  try {
    await router.push(path)
  } catch (error) {
    // navigateTo arroja error cuando se redirige a misma ruta
    console.log('Navegación cancelada o misma ruta', path, error)
  }
}

// Lifecycle
onMounted(() => {
  console.log('Dashboard unificado de sanciones y revocaciones cargado')
  cargarDatos()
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