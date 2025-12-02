<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-purple-100 p-4 sm:p-6 lg:p-8">
    
    <!-- Header Mejorado -->
    <div class="mb-6 sm:mb-8">
      <div class="flex flex-col sm:flex-row sm:justify-between sm:items-center gap-4">
        <div>
          <div class="flex items-center gap-3">
            <div class="relative">
              <ShieldCheckIcon class="w-8 h-8 text-purple-600" aria-hidden="true" />
              <div v-if="totalPendingApprovals > 0" class="absolute -top-1 -right-1 w-4 h-4 bg-red-500 rounded-full border-2 border-white"></div>
            </div>
            <div>
              <h1 class="text-2xl sm:text-3xl font-bold text-gray-900">Estado Documental</h1>
              <p class="text-gray-600 mt-1">Hermandad Señor de los Milagros - {{ currentUser.role }}</p>
            </div>
          </div>
        </div>
        
        <div class="flex items-center gap-3">
          <!-- Botones de Acción Principales -->
          <button 
            @click="navigateTo('/secretaria/activos/nuevo')"
            class="bg-purple-600 hover:bg-purple-700 text-white px-4 sm:px-6 py-2.5 sm:py-3 rounded-lg font-semibold transition-all shadow-md hover:shadow-lg flex items-center justify-center gap-2"
          >
            <PlusIcon class="w-5 h-5" aria-hidden="true" />
            <span>Nuevo Flujo</span>
          </button>
          
          <button 
            @click="navigateTo('/secretaria/aprobaciones')"
            class="bg-green-600 hover:bg-green-700 text-white px-4 sm:px-6 py-2.5 sm:py-3 rounded-lg font-semibold transition-all shadow-md hover:shadow-lg flex items-center justify-center gap-2"
          >
            <CheckCircleIcon class="w-5 h-5" aria-hidden="true" />
            <span>Ver Aprobaciones</span>
          </button>
        </div>
      </div>
    </div>

    <!-- Layout Principal -->
    <div class="grid grid-cols-1 lg:grid-cols-4 gap-6">
      
      <!-- Columna Principal - Flujos (3/4) -->
      <div class="lg:col-span-3">
        
        <!-- Filtros de Flujos -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 mb-6">
          <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 mb-4">
            <h3 class="text-lg font-semibold text-gray-900">Flujos Documentales</h3>
            
            <div class="flex items-center gap-3">
              <!-- Filtro Rápido -->
              <select 
                v-model="quickFilter"
                class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 text-sm"
              >
                <option value="">Todos los flujos</option>
                <option value="baja">Baja</option>
                <option value="media">Media</option>
                <option value="alta">Alta</option>
                <option value="urgente">Urgente</option>
              </select>
              
              <!-- Filtros Avanzados -->
              <button 
                @click="showAdvancedFilters = !showAdvancedFilters"
                class="flex items-center gap-2 px-3 py-2 border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors text-sm"
              >
                <FunnelIcon class="w-4 h-4" aria-hidden="true" />
                <span>Filtros Avanzados</span>
              </button>
            </div>
          </div>

          <!-- Filtros Avanzados -->
          <div v-if="showAdvancedFilters" class="border-t border-gray-200 pt-4 mt-4">
            <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Tipo de Flujo</label>
                <select v-model="advancedFilters.type" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm">
                  <option value="">Todos los tipos</option>
                  <option v-for="tipoDoc in filtroTiposDocumento" :key="tipoDoc.id" :value="tipoDoc.id">
                    {{ tipoDoc.name }}
                  </option>
                </select>
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Estado</label>
                <select v-model="advancedFilters.status" class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm">
                  <option value="">Todos los estados</option>
                  <option value="borrador">Borrador</option>
                  <option value="en_proceso">En Proceso</option>
                  <option value="en_revision">En Revisión</option>
                  <option value="aprobado">Aprobado</option>
                  <option value="completado">Completado</option>
                  <option value="archivado">Archivado</option>
                </select>
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Fecha Inicio</label>
                <input 
                  v-model="advancedFilters.startDate" 
                  type="date" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm"
                >
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Fecha Fin</label>
                <input 
                  v-model="advancedFilters.endDate" 
                  type="date" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm"
                >
              </div>
            </div>
            
            <div class="flex justify-end gap-3 mt-4">
              <button 
                @click="clearAdvancedFilters"
                class="px-4 py-2 text-gray-700 hover:bg-gray-100 rounded-lg transition-colors text-sm"
              >
                Limpiar
              </button>
              <button 
                @click="applyAdvancedFilters"
                class="px-4 py-2 bg-purple-600 hover:bg-purple-700 text-white rounded-lg transition-colors text-sm"
              >
                Aplicar Filtros
              </button>
            </div>
          </div>
        </div>

        <!-- Lista de Flujos -->
        <div class="space-y-4">
          <!-- Flujos Urgentes/Vencidos -->
          <div v-if="paginatedUrgentFlows.length > 0">
            <div class="flex items-center justify-between mb-3">
              <h4 class="text-lg font-semibold text-red-700 flex items-center gap-2">
                <ExclamationTriangleIcon class="w-5 h-5" aria-hidden="true" />
                Flujos Urgentes y Vencidos
              </h4>
              <div class="flex items-center gap-2 text-sm text-gray-600">
                <span>Página {{ urgentCurrentPage }} de {{ urgentTotalPages }}</span>
                <div class="flex gap-1">
                  <button 
                    @click="urgentPrevPage"
                    :disabled="urgentCurrentPage === 1"
                    class="p-1 rounded hover:bg-gray-200 disabled:opacity-50 disabled:cursor-not-allowed"
                  >
                    <ChevronLeftIcon class="w-4 h-4" />
                  </button>
                  <button 
                    @click="urgentNextPage"
                    :disabled="urgentCurrentPage === urgentTotalPages"
                    class="p-1 rounded hover:bg-gray-200 disabled:opacity-50 disabled:cursor-not-allowed"
                  >
                    <ChevronRightIcon class="w-4 h-4" />
                  </button>
                </div>
              </div>
            </div>
            <div class="space-y-3">
              <div 
                v-for="flow in paginatedUrgentFlows" 
                :key="flow.id"
                class="bg-white rounded-xl shadow-sm border-2 border-red-200 p-6 hover:shadow-md transition-shadow"
              >
                <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-4">
                  <div class="flex-1">
                    <div class="flex items-center gap-3 mb-2">
                      <component 
                        :is="getFlowIcon(flow.type)" 
                        class="w-5 h-5 text-red-600"
                        aria-hidden="true"
                      />
                      <span class="text-lg font-semibold text-gray-900">{{ flow.title }}</span>
                      <span class="px-2 py-1 bg-red-100 text-red-800 text-xs font-semibold rounded-full">
                        {{ flow.priority }}
                      </span>
                    </div>
                    
                    <p class="text-gray-600 text-sm mb-3">{{ flow.description }}</p>
                    
                    <div class="grid grid-cols-2 sm:grid-cols-4 gap-4 text-sm">
                      <div>
                        <span class="text-gray-500">Solicitante:</span>
                        <p class="font-medium">{{ flow.requester }}</p>
                      </div>
                      <div>
                        <span class="text-gray-500">Fecha Límite:</span>
                        <p class="font-medium text-red-600">{{ flow.dueDate }}</p>
                      </div>
                      <div>
                        <span class="text-gray-500">Documentos:</span>
                        <p class="font-medium">{{ flow.documents }} archivos</p>
                      </div>
                      <div>
                        <span class="text-gray-500">Estado:</span>
                        <p class="font-medium">{{ formatEstado(flow.status) }}</p>
                      </div>
                    </div>
                    
                    <!-- Progreso -->
                    <div class="mt-3">
                      <div class="flex justify-between text-sm text-gray-600 mb-1">
                        <span>Progreso del flujo</span>
                        <span>{{ flow.progress }}%</span>
                      </div>
                      <div class="w-full bg-gray-200 rounded-full h-2">
                        <div 
                          class="bg-red-600 h-2 rounded-full transition-all duration-500" 
                          :style="{ width: `${flow.progress}%` }"
                        ></div>
                      </div>
                    </div>
                  </div>
                  
                  <div class="flex flex-col gap-2">
                    <button 
                      @click="openFlowDetail(flow.id)"
                      class="px-4 py-2 bg-purple-600 hover:bg-purple-700 text-white rounded-lg transition-colors text-sm font-medium flex items-center gap-2"
                    >
                      <EyeIcon class="w-4 h-4" aria-hidden="true" />
                      Ver Detalle
                    </button>
                    <button 
                      v-if="flow.requiresApproval"
                      @click="navigateToApproval(flow.id)"
                      class="px-4 py-2 bg-green-600 hover:bg-green-700 text-white rounded-lg transition-colors text-sm font-medium flex items-center gap-2"
                    >
                      <CheckCircleIcon class="w-4 h-4" aria-hidden="true" />
                      Revisar
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Flujos Normales -->
          <div>
            <div class="flex items-center justify-between mb-3">
              <h4 class="text-lg font-semibold text-gray-900">Flujos en Proceso</h4>
              <div class="flex items-center gap-2 text-sm text-gray-600">
                <span>Página {{ normalCurrentPage }} de {{ normalTotalPages }}</span>
                <div class="flex gap-1">
                  <button 
                    @click="normalPrevPage"
                    :disabled="normalCurrentPage === 1"
                    class="p-1 rounded hover:bg-gray-200 disabled:opacity-50 disabled:cursor-not-allowed"
                  >
                    <ChevronLeftIcon class="w-4 h-4" />
                  </button>
                  <button 
                    @click="normalNextPage"
                    :disabled="normalCurrentPage === normalTotalPages"
                    class="p-1 rounded hover:bg-gray-200 disabled:opacity-50 disabled:cursor-not-allowed"
                  >
                    <ChevronRightIcon class="w-4 h-4" />
                  </button>
                </div>
              </div>
            </div>
            
            <!-- Loading State -->
            <div v-if="loading" class="text-center py-8">
              <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600 mx-auto"></div>
              <p class="text-gray-600 mt-2">Cargando flujos...</p>
            </div>
            
            <!-- Flujos Normales Content -->
            <div v-else>
              <div class="space-y-3">
                <div 
                  v-for="flow in paginatedNormalFlows" 
                  :key="flow.id"
                  class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover:shadow-md transition-shadow"
                >
                  <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-4">
                    <div class="flex-1">
                      <div class="flex items-center gap-3 mb-2">
                        <component 
                          :is="getFlowIcon(flow.type)" 
                          class="w-5 h-5 text-purple-600"
                          aria-hidden="true"
                        />
                        <span class="text-lg font-semibold text-gray-900">{{ flow.title }}</span>
                        <span :class="['px-2 py-1 text-xs font-semibold rounded-full', getPriorityBadgeClass(flow.priority)]">
                          {{ flow.priority }}
                        </span>
                      </div>
                      
                      <p class="text-gray-600 text-sm mb-3">{{ flow.description }}</p>
                      
                      <div class="grid grid-cols-2 sm:grid-cols-4 gap-4 text-sm">
                        <div>
                          <span class="text-gray-500">Solicitante:</span>
                          <p class="font-medium">{{ flow.requester }}</p>
                        </div>
                        <div>
                          <span class="text-gray-500">Fecha Límite:</span>
                          <p class="font-medium">{{ flow.dueDate }}</p>
                        </div>
                        <div>
                          <span class="text-gray-500">Documentos:</span>
                          <p class="font-medium">{{ flow.documents }} archivos</p>
                        </div>
                        <div>
                          <span class="text-gray-500">Estado:</span>
                          <p class="font-medium">{{ formatEstado(flow.status) }}</p>
                        </div>
                      </div>
                      
                      <!-- Progreso -->
                      <div class="mt-3">
                        <div class="flex justify-between text-sm text-gray-600 mb-1">
                          <span>Progreso del flujo</span>
                          <span>{{ flow.progress }}%</span>
                        </div>
                        <div class="w-full bg-gray-200 rounded-full h-2">
                          <div 
                            class="bg-purple-600 h-2 rounded-full transition-all duration-500" 
                            :style="{ width: `${flow.progress}%` }"
                          ></div>
                        </div>
                      </div>
                    </div>
                    
                    <div class="flex flex-col gap-2">
                      <button 
                        @click="openFlowDetail(flow.id)"
                        class="px-4 py-2 bg-purple-600 hover:bg-purple-700 text-white rounded-lg transition-colors text-sm font-medium flex items-center gap-2"
                      >
                        <EyeIcon class="w-4 h-4" aria-hidden="true" />
                        Ver Detalle
                      </button>
                      <!-- BOTÓN ELIMINAR - AGREGAR ESTE NUEVO BOTÓN -->
                      <button 
                        @click="confirmDeleteFlow(flow.id, flow.title)"
                        class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors text-sm font-medium flex items-center gap-2"
                      >
                        <TrashIcon class="w-4 h-4" aria-hidden="true" />
                        Eliminar
                      </button>
                      <button 
                        v-if="flow.requiresApproval"
                        @click="navigateToApproval(flow.id)"
                        class="px-4 py-2 bg-green-600 hover:bg-green-700 text-white rounded-lg transition-colors text-sm font-medium flex items-center gap-2"
                      >
                        <CheckCircleIcon class="w-4 h-4" aria-hidden="true" />
                        Revisar
                      </button>
                    </div>
                  </div>
                </div>
              </div>
              
              <!-- Estado Vacío -->
              <div v-if="paginatedNormalFlows.length === 0 && !loading" class="text-center py-12 bg-white rounded-xl border border-gray-200">
                <DocumentTextIcon class="w-16 h-16 mx-auto text-gray-400 mb-4" aria-hidden="true" />
                <h3 class="text-lg font-semibold text-gray-900 mb-2">No hay flujos activos</h3>
                <p class="text-gray-600 mb-4">No se encontraron flujos con los filtros aplicados</p>
                <button 
                  @click="navigateTo('/secretaria/activos/nuevo')"
                  class="bg-purple-600 hover:bg-purple-700 text-white px-6 py-3 rounded-lg font-semibold transition-colors inline-flex items-center gap-2"
                >
                  <PlusIcon class="w-5 h-5" aria-hidden="true" />
                  Crear Primer Flujo
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Sidebar Derecho (1/4) -->
      <div class="space-y-6">
        
        <!-- Actividad Reciente -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
          <div class="flex items-center justify-between mb-4">
            <h3 class="text-lg font-semibold text-gray-900">Actividad Reciente</h3>
            <span class="text-sm text-purple-600 font-medium">{{ recentActivities.length }} eventos</span>
          </div>
          <div class="space-y-3 max-h-96 overflow-y-auto">
            <div 
              v-for="activity in recentActivities" 
              :key="activity.id"
              class="p-3 rounded-lg border cursor-pointer transition-colors"
              :class="activity.read ? 'bg-gray-50 border-gray-200' : 'bg-purple-50 border-purple-200'"
              @click="handleActivity(activity)"
            >
              <div class="flex items-start gap-3">
                <component 
                  :is="getActivityIcon(activity.type)" 
                  class="w-5 h-5 mt-0.5 flex-shrink-0"
                  :class="getActivityColor(activity.type)"
                  aria-hidden="true"
                />
                <div class="flex-1">
                  <p class="text-sm font-medium text-gray-900">{{ activity.title }}</p>
                  <p class="text-xs text-gray-600 mt-1">{{ activity.description }}</p>
                  <span class="text-xs text-gray-500 mt-1 block">{{ formatTime(activity.timestamp) }}</span>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Requiere Tu Aprobación -->
        <div class="bg-white rounded-xl shadow-sm border border-yellow-200 p-6">
          <div class="flex items-center justify-between mb-4">
            <h3 class="text-lg font-semibold text-gray-900">Requiere Tu Aprobación</h3>
            <span class="text-sm text-yellow-600 font-medium">{{ pendingApprovals.length }} pendientes</span>
          </div>
          <div class="space-y-3 max-h-64 overflow-y-auto">
            <div 
              v-for="approval in visiblePendingApprovals" 
              :key="approval.id"
              class="p-3 bg-yellow-50 border border-yellow-200 rounded-lg"
            >
              <div class="flex items-center gap-2 mb-2">
                <ExclamationCircleIcon class="w-4 h-4 text-yellow-600" aria-hidden="true" />
                <span class="text-sm font-medium text-gray-900">{{ approval.documentType }}</span>
              </div>
              <p class="text-xs text-gray-600 mb-2">{{ approval.description }}</p>
              <div class="flex items-center justify-between text-xs text-yellow-700">
                <span>Solicitante: {{ approval.requester }}</span>
                <span>{{ approval.waitingSince }}</span>
              </div>
              <button 
                @click="navigateToApproval(approval.flowId)"
                class="w-full mt-2 bg-yellow-600 hover:bg-yellow-700 text-white py-2 rounded-lg text-sm font-medium transition-colors"
              >
                Revisar Documento
              </button>
            </div>
          </div>
          <button 
            v-if="pendingApprovals.length > maxVisibleSidebarItems"
            @click="navigateTo('/secretaria/aprobaciones')"
            class="w-full mt-4 text-center text-sm text-yellow-700 font-semibold hover:text-yellow-800 py-2 border border-yellow-300 rounded-lg hover:bg-yellow-50 transition-colors"
          >
            Ver Todas las Aprobaciones ({{ pendingApprovals.length }})
          </button>
        </div>

        <!-- Documentos Urgentes -->
        <div class="bg-white rounded-xl shadow-sm border border-red-200 p-6">
          <div class="flex items-center justify-between mb-4">
            <h3 class="text-lg font-semibold text-gray-900">Documentos Urgentes</h3>
            <span class="text-sm text-red-600 font-medium">{{ urgentDocuments.length }} críticos</span>
          </div>
          <div class="space-y-3 max-h-64 overflow-y-auto">
            <div 
              v-for="doc in visibleUrgentDocuments" 
              :key="doc.id"
              class="p-3 bg-red-50 border border-red-200 rounded-lg"
            >
              <div class="flex items-center gap-2 mb-2">
                <ClockIcon class="w-4 h-4 text-red-600" aria-hidden="true" />
                <span class="text-sm font-medium text-red-800">{{ doc.type }}</span>
              </div>
              <p class="text-xs text-gray-600 mb-2">{{ doc.description }}</p>
              <div class="flex items-center justify-between text-xs text-red-700">
                <span>Vence: {{ doc.dueDate }}</span>
                <span class="bg-red-200 text-red-800 px-2 py-1 rounded-full">{{ doc.priority }}</span>
              </div>
              <button 
                @click="openDocumentDetail(doc.id)"
                class="w-full mt-2 bg-red-600 hover:bg-red-700 text-white py-2 rounded-lg text-sm font-medium transition-colors"
              >
                Ver Detalle
              </button>
            </div>
          </div>
          <button 
            v-if="urgentDocuments.length > maxVisibleSidebarItems"
            @click="navigateTo('/secretaria/documentos/urgentes')"
            class="w-full mt-4 text-center text-sm text-red-700 font-semibold hover:text-red-800 py-2 border border-red-300 rounded-lg hover:bg-red-50 transition-colors"
          >
            Ver Todos los Urgentes ({{ urgentDocuments.length }})
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted, watch } from 'vue'

// Heroicons Imports
import {
  ShieldCheckIcon,
  PlusIcon,
  CheckCircleIcon,
  FunnelIcon,
  ExclamationTriangleIcon,
  EyeIcon,
  DocumentTextIcon,
  ClockIcon,
  ExclamationCircleIcon,
  UserPlusIcon,
  CurrencyDollarIcon,
  CalendarDaysIcon,
  WrenchScrewdriverIcon,
  EnvelopeIcon,
  BellIcon,
  ChevronLeftIcon,
  ChevronRightIcon,
  TrashIcon
} from '@heroicons/vue/24/outline';

// Import toast
import { useToast } from '~/composables/useToast';
const toast = useToast();

// Composables de Secretaría
const {
  obtenerDocumentos,
  eliminarDocumento,
  obtenerTiposDocumentos,
  obtenerDocumentoPorId,
  loading: loadingDocumentos,
  error: errorDocumentos
} = useSecretariaDocumentos()

const {
  obtenerEstadisticasDashboard,
  obtenerActividadReciente,
  obtenerPendientesAprobacion,
  obtenerDocumentosUrgentes,
  formatearFechaRelativa,
  obtenerColorPrioridad,
  loading: loadingEstadisticas,
  error: errorEstadisticas
} = useSecretariaEstadisticas()

const {
  obtenerFlujos,
  obtenerFlujosActivos,
  loading: loadingFlujos,
  error: errorFlujos
} = useSecretariaFlujos()

definePageMeta({
  middleware: 'auth',
  layout: 'default'
});

// State
const showAdvancedFilters = ref(false);
const quickFilter = ref('');
const currentUser = ref({
  name: 'Carlos Rodríguez',
  role: 'Mayordomo'
});
const filtroTiposDocumento = ref([]);

// Configuración de paginación - PAGINACIÓN DEL SERVIDOR
const normalCurrentPage = ref(1);
const normalPageSize = 5; // Mostrar 5 flujos normales por página
const urgentCurrentPage = ref(1);
const urgentPageSize = 2; // Mostrar 2 flujos urgentes por página
const maxVisibleSidebarItems = 2; // Mostrar máximo 2 items en sidebar con scroll

const advancedFilters = reactive({
  type: '',
  status: '',
  startDate: '',
  endDate: ''
});

// Datos de la aplicación
const allFlows = ref([])
const recentActivities = ref([])
const pendingApprovals = ref([])
const urgentDocuments = ref([])
const paginationData = ref({
  total: 0,
  totalPages: 0
})

// Computed para loading
const loading = computed(() => loadingDocumentos.value || loadingEstadisticas.value)

// Cargar datos al montar
onMounted(async () => {
  await cargarDatos()
})

// Función para cargar los datos del dashboard
const cargarDatos = async () => {
  try {
    const loadTipoDocumento = await obtenerFlujosActivos();
    console.log('📂 Tipos de Documentos cargados:', loadTipoDocumento)
    filtroTiposDocumento.value = loadTipoDocumento
    console.log('📑 Filtros de Tipo de Documento establecidos:', filtroTiposDocumento.value)
    // Cargar documentos/flujos CON paginación del servidor
    console.log('🔄 Cargando documentos con filtros:', { advancedFilters, quickFilter: quickFilter.value, page: normalCurrentPage.value })
    const filtros = {
      estado: advancedFilters.status || undefined,
      prioridad: quickFilter.value || undefined,
      documento_tipo_id: advancedFilters.type || undefined,
      page: normalCurrentPage.value,
      limit: normalPageSize,
      incluir_detalles: true
    }
    console.log('📋 Filtros preparados para la solicitud:', filtros)
    const respuesta = await obtenerDocumentos(filtros)
    console.log('📊 Respuesta de obtenerDocumentos:', respuesta)

    // ✅ CORRECCIÓN: Acceder a respuesta.data en lugar de respuesta directamente
    allFlows.value = respuesta.data.map(doc => ({
      id: doc.id,
      title: doc.asunto || `Documento ${doc.folio}`, // Usar asunto o folio como título
      type: 'document', // Por defecto
      description: doc.descripcion || doc.asunto || 'Sin descripción',
      status: doc.estado,
      priority: (doc.prioridad || 'media').toUpperCase(),
      dueDate: doc.fecha_vencimiento ? new Date(doc.fecha_vencimiento).toLocaleDateString('es-ES') : 'Sin fecha',
      requester: doc.solicitante || 'No asignado',
      documents: doc.total_adjuntos || 0,
      progress: calcularProgreso(doc.estado),
      requiresApproval: doc.estado === 'pendiente_aprobacion',
      isUrgent: doc.prioridad === 'urgente',
      createdAt: doc.created_at
    }))

    // Guardar información de paginación del servidor
    paginationData.value = {
      total: respuesta.pagination?.total || 0,
      totalPages: respuesta.pagination?.totalPages || 1
    }

    console.log('📄 Flujos procesados:', allFlows.value)
    console.log('🔢 Total documentos del servidor:', paginationData.value.total)

    // Cargar actividad reciente
    const actividadesResp = await obtenerActividadReciente(10)
    console.log('🚀 Actividad reciente:', actividadesResp)
    
    recentActivities.value = Array.isArray(actividadesResp) ? actividadesResp.map(act => ({
      id: act.id,
      title: act.tipo_cambio || 'Actividad',
      description: act.comentario || act.descripcion || 'Sin descripción',
      type: act.tipo_documento || 'document',
      timestamp: new Date(act.created_at),
      read: false,
      flowId: act.documento_id
    })) : []
    
    // Cargar documentos pendientes de aprobación
    const pendientesResp = await obtenerPendientesAprobacion()  
    pendingApprovals.value = Array.isArray(pendientesResp) ? pendientesResp.map(pend => ({
      id: pend.documento_id,
      documentType: pend.flujo_nombre || pend.tipo_documento || 'Documento',
      description: pend.documento_titulo || 'Sin descripción',
      requester: pend.solicitante || 'No asignado',
      waitingSince: new Date(pend.fecha_solicitud).toLocaleDateString('es-ES'),
      flowId: pend.documento_id,
      priority: (pend.prioridad || 'media').toUpperCase()
    })) : []

    // Cargar documentos urgentes
    const urgentesResp = await obtenerDocumentosUrgentes()
    urgentDocuments.value = Array.isArray(urgentesResp) ? urgentesResp.map(urg => ({
      id: urg.documento_id,
      type: urg.tipo || 'Documento',
      description: urg.documento_titulo || 'Sin descripción',
      dueDate: new Date(urg.fecha_limite).toLocaleDateString('es-ES'),
      priority: 'URGENTE',
      flowId: urg.documento_id
    })) : []

  } catch (err) {
    console.error('Error cargando datos del dashboard:', err)
    toast.error('Error al cargar los datos del dashboard')
  }
}

const calcularProgreso = (estado) => {
  const progresos = {
    'borrador': 25,
    'en_proceso': 50,
    'en_revision': 75,
    'aprobado': 90,
    'completado': 100,
    'archivado': 100,
    'rechazado': 0,
    'cancelado': 0
  }
  return progresos[estado] || 25
}

const formatEstado = (estado) => {
  const estados: Record<string, string> = {
    'borrador': 'Borrador',
    'en_proceso': 'En Proceso',
    'en_revision': 'En Revisión',
    'aprobado': 'Aprobado',
    'completado': 'Completado',
    'archivado': 'Archivado',
    'rechazado': 'Rechazado',
    'cancelado': 'Cancelado'
  }
  return estados[estado] || estado
}

// Computed Properties para Paginación
const filteredFlows = computed(() => {
  // Para paginación del servidor, usamos directamente allFlows
  return allFlows.value
})

const urgentFlows = computed(() => {
  return filteredFlows.value.filter(flow => 
    flow.isUrgent || (flow.dueDate && flow.dueDate !== 'Sin fecha' && new Date(flow.dueDate) < new Date())
  )
})

const normalFlows = computed(() => {
  return filteredFlows.value.filter(flow => 
    !flow.isUrgent && (!flow.dueDate || flow.dueDate === 'Sin fecha' || new Date(flow.dueDate) >= new Date())
  )
})

// Paginación para flujos normales - USANDO PAGINACIÓN DEL SERVIDOR
const normalTotalPages = computed(() => {
  return paginationData.value.totalPages
})

const paginatedNormalFlows = computed(() => {
  return normalFlows.value
})

// Paginación para flujos urgentes - DEL LADO DEL CLIENTE (pocos datos)
const urgentTotalPages = computed(() => {
  return Math.ceil(urgentFlows.value.length / urgentPageSize)
})

const paginatedUrgentFlows = computed(() => {
  const start = (urgentCurrentPage.value - 1) * urgentPageSize
  const end = start + urgentPageSize
  return urgentFlows.value.slice(start, end)
})

// Items visibles en sidebar con scroll
const visiblePendingApprovals = computed(() => {
  return pendingApprovals.value.slice(0, maxVisibleSidebarItems)
})

const visibleUrgentDocuments = computed(() => {
  return urgentDocuments.value.slice(0, maxVisibleSidebarItems)
})

const totalPendingApprovals = computed(() => {
  return pendingApprovals.value.length
})

// Métodos de Navegación de Páginas
const normalNextPage = async () => {
  if (normalCurrentPage.value < normalTotalPages.value) {
    normalCurrentPage.value++
    await cargarDatos()
  }
}

const normalPrevPage = async () => {
  if (normalCurrentPage.value > 1) {
    normalCurrentPage.value--
    await cargarDatos()
  }
}

const urgentNextPage = () => {
  if (urgentCurrentPage.value < urgentTotalPages.value) {
    urgentCurrentPage.value++
  }
}

const urgentPrevPage = () => {
  if (urgentCurrentPage.value > 1) {
    urgentCurrentPage.value--
  }
}

// Métodos de Utilidad
const getFlowIcon = (type: string) => {
  const icons = {
    membership: UserPlusIcon,
    purchase: CurrencyDollarIcon,
    event: CalendarDaysIcon,
    maintenance: WrenchScrewdriverIcon,
    document: DocumentTextIcon
  }
  return icons[type as keyof typeof icons] || DocumentTextIcon
}

const getPriorityBadgeClass = (priority: string) => {
  const classes = {
    'URGENTE': 'bg-red-100 text-red-800',
    'ALTA': 'bg-orange-100 text-orange-800',
    'MEDIA': 'bg-yellow-100 text-yellow-800',
    'BAJA': 'bg-green-100 text-green-800',
    'CRÍTICO': 'bg-red-200 text-red-900'
  }
  return classes[priority as keyof typeof classes] || 'bg-gray-100 text-gray-800'
}

const getActivityIcon = (type: string) => {
  const icons = {
    membership: UserPlusIcon,
    approval: CheckCircleIcon,
    reminder: ClockIcon,
    correspondence: EnvelopeIcon,
    completion: CheckCircleIcon,
    document: DocumentTextIcon
  }
  return icons[type as keyof typeof icons] || BellIcon
}

const getActivityColor = (type: string) => {
  const colors = {
    membership: 'text-blue-600',
    approval: 'text-green-600',
    reminder: 'text-orange-600',
    correspondence: 'text-purple-600',
    completion: 'text-green-600',
    document: 'text-gray-600'
  }
  return colors[type as keyof typeof colors] || 'text-gray-600'
}

const formatTime = (timestamp: Date) => {
  const now = new Date()
  const diff = now.getTime() - timestamp.getTime()
  const minutes = Math.floor(diff / 60000)
  const hours = Math.floor(diff / 3600000)
  const days = Math.floor(diff / 86400000)

  if (minutes < 60) return `Hace ${minutes} min`
  if (hours < 24) return `Hace ${hours} h`
  if (days < 7) return `Hace ${days} d`
  return timestamp.toLocaleDateString('es-PE')
}

// Métodos de Acción
const openFlowDetail = (flowId: number) => {
  navigateTo(`/secretaria/activos/${flowId}`)
}

// Métodos de Acción - AGREGAR ESTAS NUEVAS FUNCIONES
const confirmDeleteFlow = async (flowId: number, flowTitle: string) => {
  if (confirm(`¿Estás seguro de que deseas eliminar el flujo "${flowTitle}"? Esta acción no se puede deshacer.`)) {
    await deleteFlow(flowId);
  }
}

const deleteFlow = async (flowId: number) => {
  try {
    loading.value = true;
    
    // Usar el composable para eliminar el documento
    await eliminarDocumento(flowId.toString());
    
    toast.success('Flujo eliminado', 'El flujo ha sido eliminado correctamente');
    
    // Recargar los datos para actualizar la lista
    await cargarDatos();
    
  } catch (err) {
    console.error('Error eliminando flujo:', err);
    toast.error('Error al eliminar', 'No se pudo eliminar el flujo');
  } finally {
    loading.value = false;
  }
}

const navigateToApproval = (flowId: number) => {
  navigateTo(`/secretaria/aprobaciones?flow=${flowId}`)
}

const openDocumentDetail = (docId: number) => {
  navigateTo(`/secretaria/documentos/${docId}`)
}

const handleActivity = (activity: any) => {
  activity.read = true
  if (activity.flowId) {
    navigateTo(`/secretaria/activos/${activity.flowId}`)
  }
}

const applyAdvancedFilters = async () => {
  showAdvancedFilters.value = false
  // Resetear paginación al aplicar filtros
  normalCurrentPage.value = 1
  urgentCurrentPage.value = 1
  await cargarDatos()
  toast.success('Filtros aplicados', `${paginationData.value.total} flujos encontrados`)
}

const clearAdvancedFilters = async () => {
  advancedFilters.type = ''
  advancedFilters.status = ''
  advancedFilters.startDate = ''
  advancedFilters.endDate = ''
  quickFilter.value = 'all'
  // Resetear paginación al limpiar filtros
  normalCurrentPage.value = 1
  urgentCurrentPage.value = 1
  await cargarDatos()
  toast.info('Filtros limpiados', 'Mostrando todos los flujos')
}

// Watch para cambios en filtros - resetear paginación y recargar datos
watch([quickFilter, advancedFilters], async () => {
  normalCurrentPage.value = 1
  urgentCurrentPage.value = 1
  await cargarDatos()
})

// Watch para cambios de página - recargar datos
watch(normalCurrentPage, async () => {
  await cargarDatos()
})

// Meta
useSeoMeta({
  title: 'HSM - Estado Documental',
  description: 'Dashboard de gestión documental para la Hermandad del Señor de los Milagros'
})
</script>

<style scoped>
/* Estilos personalizados para scrollbar */
.max-h-96::-webkit-scrollbar,
.max-h-64::-webkit-scrollbar {
  width: 4px;
}

.max-h-96::-webkit-scrollbar-track,
.max-h-64::-webkit-scrollbar-track {
  background: #f1f5f9;
  border-radius: 10px;
}

.max-h-96::-webkit-scrollbar-thumb,
.max-h-64::-webkit-scrollbar-thumb {
  background: #c7d2fe;
  border-radius: 10px;
}

.max-h-96::-webkit-scrollbar-thumb:hover,
.max-h-64::-webkit-scrollbar-thumb:hover {
  background: #a5b4fc;
}

/* Smooth scrolling */
.max-h-64 {
  scroll-behavior: smooth;
}

/* Loading animation */
.animate-spin {
  animation: spin 1s linear infinite;
}

@keyframes spin {
  from {
    transform: rotate(0deg);
  }
  to {
    transform: rotate(360deg);
  }
}
</style>