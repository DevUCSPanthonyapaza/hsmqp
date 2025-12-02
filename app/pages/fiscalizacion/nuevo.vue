<!-- pages/fiscalizacion/casos/nuevo.vue -->
<template>
  <div class="min-h-screen bg-gradient-to-br from-red-50 via-white to-red-100 py-8">
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
      
      <!-- Header -->
      <div class="mb-8">
        <div class="flex items-center gap-2 text-sm text-gray-600 mb-4">
          <button @click="navigateTo('/fiscalizacion')" class="hover:text-red-600 transition-colors flex items-center gap-1">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
            </svg>
            Volver al Dashboard
          </button>
        </div>
        
        <div class="text-center">
          <div class="flex justify-center items-center gap-3 mb-4">
            <div class="w-12 h-12 bg-gradient-to-r from-red-600 to-orange-500 rounded-full flex items-center justify-center text-white font-bold text-lg">
              ⚖️
            </div>
            <h1 class="text-4xl font-bold text-gray-900">Nuevo Caso de Fiscalización</h1>
          </div>
          <p class="text-xl text-gray-600">
            Registra un nuevo caso de conducta indebida en la hermandad
          </p>
        </div>
      </div>

      <!-- Formulario de Nuevo Caso -->
      <div class="bg-white rounded-2xl shadow-xl border border-gray-200 overflow-hidden">
        
        <!-- Progress Steps -->
        <div class="bg-gradient-to-r from-red-600 to-orange-500 px-6 py-4">
          <div class="flex items-center justify-between">
            <div 
              v-for="(step, index) in progressSteps" 
              :key="index"
              class="flex items-center"
            >
              <div 
                :class="[
                  'w-8 h-8 rounded-full flex items-center justify-center text-sm font-bold border-2 transition-all',
                  currentStep >= index + 1 
                    ? 'bg-white text-red-600 border-white' 
                    : 'bg-transparent text-white border-white border-opacity-50'
                ]"
              >
                {{ currentStep > index + 1 ? '✓' : index + 1 }}
              </div>
              <span 
                :class="[
                  'ml-2 text-sm font-medium transition-all',
                  currentStep >= index + 1 ? 'text-white' : 'text-white text-opacity-70'
                ]"
              >
                {{ step }}
              </span>
              <div 
                v-if="index < progressSteps.length - 1"
                :class="[
                  'w-8 h-0.5 mx-2 transition-all',
                  currentStep > index + 1 ? 'bg-white' : 'bg-white bg-opacity-50'
                ]"
              ></div>
            </div>
          </div>
        </div>

        <div class="p-6">
          
          <!-- Paso 1: Información Básica -->
          <div v-if="currentStep === 1" class="space-y-6">
            <div class="text-center mb-8">
              <h2 class="text-2xl font-bold text-gray-900 mb-2">Información Básica del Caso</h2>
              <p class="text-gray-600">Proporciona la información fundamental sobre el caso</p>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
              
              <!-- Información del Hermano -->
              <div class="space-y-6">
                <h3 class="text-lg font-semibold text-gray-900">Hermano Involucrado</h3>
                
                <div class="space-y-4">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Buscar Hermano *
                    </label>
                    <div class="relative">
                      <input
                        v-model="busquedaHermano"
                        type="text"
                        placeholder="Buscar por DNI, código o nombre..."
                        class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-colors"
                        @input="buscarHermanos"
                        @focus="mostrarResultados = true"
                      >
                      <div v-if="buscandoHermanos" class="absolute right-3 top-3">
                        <div class="animate-spin rounded-full h-5 w-5 border-b-2 border-red-600"></div>
                      </div>
                    </div>

                    <!-- Resultados de búsqueda -->
                    <div v-if="mostrarResultados && resultadosBusqueda.length > 0" class="mt-2 border border-gray-200 rounded-lg bg-white shadow-lg max-h-60 overflow-y-auto">
                      <div 
                        v-for="hermano in resultadosBusqueda" 
                        :key="hermano.colegiado_id"
                        class="p-3 hover:bg-gray-50 cursor-pointer border-b border-gray-100 last:border-b-0"
                        @click="seleccionarHermano(hermano)"
                      >
                        <div class="flex items-center gap-3">
                          <div class="w-10 h-10 bg-red-100 rounded-full flex items-center justify-center">
                            <UserIcon class="w-5 h-5 text-red-600" />
                          </div>
                          <div class="flex-1">
                            <p class="font-semibold text-gray-900">{{ hermano.nombre }}</p>
                            <div class="flex items-center gap-2 text-sm text-gray-600">
                              <span>DNI: {{ hermano.dni }}</span>
                              <span>•</span>
                              <span>Código: {{ hermano.codigo_hermano }}</span>
                            </div>
                            <div class="text-xs text-gray-500 mt-1">
                              {{ hermano.cuadrilla }} • {{ hermano.estado_nombre }}
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>

                    <div v-if="mostrarResultados && busquedaHermano && resultadosBusqueda.length === 0 && !buscandoHermanos" class="mt-2 p-4 text-center text-gray-500 border border-gray-200 rounded-lg">
                      No se encontraron hermanos con "{{ busquedaHermano }}"
                    </div>
                  </div>

                  <div v-if="casoForm.hermano_id" class="bg-green-50 border border-green-200 rounded-lg p-4">
                    <div class="flex items-center justify-between">
                      <div class="flex items-center gap-3">
                        <div class="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center">
                          <UserIcon class="w-6 h-6 text-green-600" />
                        </div>
                        <div>
                          <p class="font-semibold text-gray-900">{{ hermanoSeleccionado?.nombre }}</p>
                          <div class="flex items-center gap-2 text-sm text-gray-600">
                            <span>DNI: {{ hermanoSeleccionado?.dni }}</span>
                            <span>•</span>
                            <span>Código: {{ hermanoSeleccionado?.codigo_hermano }}</span>
                          </div>
                          <p class="text-xs text-gray-500">{{ hermanoSeleccionado?.cuadrilla }} • {{ hermanoSeleccionado?.estado_nombre }}</p>
                        </div>
                      </div>
                      <button 
                        @click="deseleccionarHermano"
                        class="text-red-600 hover:text-red-700 p-1"
                      >
                        <TrashIcon class="w-4 h-4" />
                      </button>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Información del Caso -->
              <div class="space-y-6">
                <h3 class="text-lg font-semibold text-gray-900">Detalles del Caso</h3>
                
                <div class="space-y-4">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Título del Caso *
                    </label>
                    <input
                      v-model="casoForm.titulo"
                      type="text"
                      placeholder="Ej: Falta de respeto durante ceremonia"
                      class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-colors"
                      required
                    >
                  </div>

                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Gravedad *
                    </label>
                    <select
                      v-model="casoForm.gravedad"
                      class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-colors"
                      required
                    >
                      <option value="">Seleccionar gravedad...</option>
                      <option value="leve">🟢 Leve</option>
                      <option value="media">🟡 Media</option>
                      <option value="grave">🔴 Grave</option>
                    </select>
                  </div>

                  <!-- Selector de Usuario -->
                  <div>
                  
                    <label class="block text-sm font-medium text-gray-700 mb-2">Seleccione Fiscalizador *</label>
                    <select 
                      v-model="casoForm.fiscalizador_id"
                      class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-colors"
                      required
                    >
                      <option value="">Seleccionar usuario...</option>
                      <option 
                        v-for="usuario in usuariosDisponibles" 
                        :key="usuario.id" 
                        :value="usuario.id"
                      >
                        {{ usuario.nombre }} ({{ usuario.rol.nombre }})
                      </option>
                    </select>
                 
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Paso 2: Descripción Detallada -->
          <div v-if="currentStep === 2" class="space-y-6">
            <div class="text-center mb-8">
              <h2 class="text-2xl font-bold text-gray-900 mb-2">Descripción Detallada</h2>
              <p class="text-gray-600">Describe completamente los hechos y circunstancias</p>
            </div>

            <div class="space-y-6">
              
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Descripción Completa *
                </label>
                <textarea
                  v-model="casoForm.descripcion"
                  rows="8"
                  placeholder="Describe en detalle los hechos ocurridos, incluyendo fechas, lugares, personas involucradas y cualquier información relevante..."
                  class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-colors resize-none"
                  required
                ></textarea>
                <p class="text-sm text-gray-500 mt-2">
                  {{ casoForm.descripcion.length }}/5000 caracteres
                </p>
              </div>

              <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Fecha de los Hechos *
                  </label>
                  <input
                    v-model="casoForm.fecha_hechos"
                    type="date"
                    class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-colors"
                    required
                  >
                </div>

                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Lugar de los Hechos
                  </label>
                  <input
                    v-model="casoForm.lugar_hechos"
                    type="text"
                    placeholder="Ej: Templo principal, Sala de reuniones..."
                    class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-colors"
                  >
                </div>
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Testigos o Personas Involucradas
                </label>
                <textarea
                  v-model="casoForm.testigos"
                  rows="3"
                  placeholder="Lista de personas que presenciaron los hechos o están relacionadas con el caso..."
                  class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-colors resize-none"
                ></textarea>
              </div>
            </div>
          </div>

          <!-- Paso 3: Evidencia Inicial -->
          <div v-if="currentStep === 3" class="space-y-6">
            <div class="text-center mb-8">
              <h2 class="text-2xl font-bold text-gray-900 mb-2">Evidencia Inicial</h2>
              <p class="text-gray-600">Adjunta cualquier evidencia disponible al momento del reporte</p>
            </div>

            <div class="space-y-6">
              
              <!-- Subida de Archivos -->
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Evidencias y Documentos
                </label>
                <div class="border-2 border-dashed border-gray-300 rounded-lg p-8 text-center">
                  <DocumentIcon class="w-16 h-16 text-gray-400 mx-auto mb-4" />
                  <p class="text-gray-600 mb-2">Arrastra tus archivos aquí o haz clic para seleccionar</p>
                  <input 
                    type="file" 
                    multiple
                    @change="seleccionarArchivos"
                    class="hidden"
                    ref="fileInput"
                    accept=".pdf,.jpg,.jpeg,.png,.doc,.docx"
                  >
                  <button 
                    @click="$refs.fileInput?.click()"
                    class="px-6 py-3 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors font-medium flex items-center gap-2 mx-auto"
                  >
                    <ArrowUpTrayIcon class="w-5 h-5" />
                    Seleccionar Archivos
                  </button>
                  <p class="text-xs text-gray-500 mt-2">PDF, JPG, PNG, DOC hasta 10MB cada uno</p>
                </div>
              </div>

              <!-- Archivos Seleccionados -->
              <div v-if="archivosSeleccionados.length > 0" class="space-y-3">
                <h4 class="font-medium text-gray-900">Archivos seleccionados:</h4>
                <div 
                  v-for="(archivo, index) in archivosSeleccionados" 
                  :key="index"
                  class="flex items-center justify-between p-3 bg-gray-50 rounded-lg"
                >
                  <div class="flex items-center gap-3">
                    <DocumentIcon class="w-8 h-8 text-gray-400" />
                    <div>
                      <p class="font-medium text-gray-900">{{ archivo.name }}</p>
                      <p class="text-sm text-gray-600">{{ formatTamañoArchivo(archivo.size) }}</p>
                    </div>
                  </div>
                  <button 
                    @click="eliminarArchivo(index)"
                    class="text-red-600 hover:text-red-700"
                  >
                    <TrashIcon class="w-5 h-5" />
                  </button>
                </div>
              </div>

              <!-- Información Adicional -->
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Información Adicional
                </label>
                <textarea
                  v-model="casoForm.informacion_adicional"
                  rows="4"
                  placeholder="Cualquier información adicional que consideres relevante para la investigación..."
                  class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-colors resize-none"
                ></textarea>
              </div>
            </div>
          </div>

          <!-- Paso 4: Resumen y Confirmación -->
          <div v-if="currentStep === 4" class="space-y-6">
            <div class="text-center mb-8">
              <h2 class="text-2xl font-bold text-gray-900 mb-2">Resumen del Caso</h2>
              <p class="text-gray-600">Revisa toda la información antes de crear el caso</p>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
              
              <!-- Resumen General -->
              <div class="space-y-6">
                <h3 class="text-lg font-semibold text-gray-900">Detalles del Caso</h3>
                
                <div class="bg-gray-50 rounded-xl p-6 space-y-4">
                  <div class="flex items-center justify-between">
                    <span class="text-gray-600">Hermano:</span>
                    <span class="font-medium">{{ hermanoSeleccionado?.nombre }}</span>
                  </div>
                  <div class="flex items-center justify-between">
                    <span class="text-gray-600">DNI:</span>
                    <span class="font-medium">{{ hermanoSeleccionado?.dni }}</span>
                  </div>
                  <div class="flex items-center justify-between">
                    <span class="text-gray-600">Código:</span>
                    <span class="font-medium">{{ hermanoSeleccionado?.codigo_hermano }}</span>
                  </div>
                  <div class="flex items-center justify-between">
                    <span class="text-gray-600">Título:</span>
                    <span class="font-medium">{{ casoForm.titulo }}</span>
                  </div>
                  <div class="flex items-center justify-between">
                    <span class="text-gray-600">Gravedad:</span>
                    <span :class="['px-2 py-1 rounded text-sm font-medium', getGravedadBadgeClass(casoForm.gravedad)]">
                      {{ casoForm.gravedad?.toUpperCase() }}
                    </span>
                  </div>
                  <div class="flex items-center justify-between">
                    <span class="text-gray-600">Fecha de hechos:</span>
                    <span class="font-medium">{{ formatFecha(casoForm.fecha_hechos) }}</span>
                  </div>
                  <div class="flex items-center justify-between">
                    <span class="text-gray-600">Archivos adjuntos:</span>
                    <span class="font-medium">{{ archivosSeleccionados.length }}</span>
                  </div>
                </div>

                <div class="bg-blue-50 border border-blue-200 rounded-xl p-4">
                  <div class="flex items-start gap-3">
                    <InformationCircleIcon class="w-5 h-5 text-blue-600 mt-0.5 flex-shrink-0" />
                    <div>
                      <p class="text-blue-800 font-medium">Caso listo para crear</p>
                      <p class="text-blue-600 text-sm mt-1">
                        Una vez creado, el caso será asignado para investigación y seguimiento.
                        Podrás agregar más evidencia y realizar el seguimiento desde el dashboard.
                      </p>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Vista Previa -->
              <div class="space-y-4">
                <h3 class="text-lg font-semibold text-gray-900">Vista Previa</h3>
                
                <div class="bg-white border border-gray-200 rounded-xl p-4 space-y-3">
                  <h4 class="font-bold text-gray-900">{{ casoForm.titulo }}</h4>
                  <p class="text-gray-700 text-sm line-clamp-3">{{ casoForm.descripcion }}</p>
                  
                  <div class="flex items-center gap-2 text-xs text-gray-500">
                    <CalendarIcon class="w-4 h-4" />
                    <span>{{ formatFecha(casoForm.fecha_hechos) }}</span>
                    <span class="text-gray-400">•</span>
                    <MapPinIcon class="w-4 h-4" />
                    <span>{{ casoForm.lugar_hechos || 'No especificado' }}</span>
                  </div>
                </div>

                <div class="bg-yellow-50 border border-yellow-200 rounded-xl p-4">
                  <div class="flex items-start gap-3">
                    <ExclamationTriangleIcon class="w-5 h-5 text-yellow-600 mt-0.5 flex-shrink-0" />
                    <div>
                      <p class="text-yellow-800 font-medium">Próximos pasos</p>
                      <ul class="text-yellow-600 text-sm mt-1 list-disc list-inside space-y-1">
                        <li>Investigación inicial del caso</li>
                        <li>Recolección de evidencia adicional</li>
                        <li>Entrevistas con testigos</li>
                        <li>Determinación de sanción si aplica</li>
                      </ul>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Navegación -->
        <div class="flex flex-col sm:flex-row gap-3 justify-between px-6 py-4 bg-gray-50 border-t border-gray-200">
          <button
            @click="previousStep"
            v-if="currentStep > 1"
            class="px-6 py-3 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium flex items-center gap-2"
          >
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
            </svg>
            Anterior
          </button>
          <div v-else></div>

          <div class="flex gap-3">
            <button
              @click="navigateTo('/fiscalizacion')"
              class="px-6 py-3 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium"
            >
              Cancelar
            </button>
            <button
              @click="nextStep"
              v-if="currentStep < 4"
              :class="[
                'px-6 py-3 rounded-lg font-semibold transition-colors flex items-center gap-2',
                canProceedToNextStep
                  ? 'bg-gradient-to-r from-red-600 to-orange-500 hover:from-red-700 hover:to-orange-600 text-white shadow-lg hover:shadow-xl'
                  : 'bg-gray-300 text-gray-500 cursor-not-allowed'
              ]"
            >
              Siguiente
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
              </svg>
            </button>
            <button
              @click="crearCaso"
              v-else
              :disabled="!canCreateCase || isCreating"
              :class="[
                'px-6 py-3 rounded-lg font-semibold transition-colors flex items-center gap-2',
                canCreateCase && !isCreating
                  ? 'bg-gradient-to-r from-green-500 to-green-600 hover:from-green-600 hover:to-green-700 text-white shadow-lg hover:shadow-xl'
                  : 'bg-gray-300 text-gray-500 cursor-not-allowed'
              ]"
            >
              <CheckIcon class="w-5 h-5" />
              {{ isCreating ? 'Creando...' : 'Crear Caso' }}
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
  UserIcon,
  DocumentIcon,
  ArrowUpTrayIcon,
  TrashIcon,
  CalendarIcon,
  MapPinIcon,
  ExclamationTriangleIcon,
  InformationCircleIcon,
  CheckIcon
} from '@heroicons/vue/24/outline'

const { user: usuario, hasRole } = useAuth()

// Composable
const fiscalizacion = useFiscalizacion()
const usuariosDisponibles = ref<any[]>([])
const cargandoUsuarios = ref(false)

// Estado
const currentStep = ref(1)
const isCreating = ref(false)
const archivosSeleccionados = ref<File[]>([])
const busquedaHermano = ref('')
const resultadosBusqueda = ref<any[]>([])
const mostrarResultados = ref(false)
const buscandoHermanos = ref(false)
const debounceTimer = ref<NodeJS.Timeout>()

// Constants
const progressSteps = ['Información', 'Descripción', 'Evidencia', 'Confirmación']

// Formulario del caso
const casoForm = reactive({
  hermano_id: '',
  titulo: '',
  descripcion: '',
  gravedad: '',
  fecha_hechos: '',
  lugar_hechos: '',
  testigos: '',
  informacion_adicional: '',
  fiscalizador_id: ''
})

// Computed
const hermanoSeleccionado = computed(() => {
  return resultadosBusqueda.value.find(h => h.colegiado_id === casoForm.hermano_id)
})

const canProceedToNextStep = computed(() => {
  switch (currentStep.value) {
    case 1:
      return !!casoForm.hermano_id && !!casoForm.titulo && !!casoForm.gravedad
    case 2:
      return !!casoForm.descripcion.trim() && !!casoForm.fecha_hechos
    case 3:
      return true // La evidencia es opcional
    default:
      return true
  }
})

const canCreateCase = computed(() => {
  return canProceedToNextStep.value && currentStep.value === 4
})

// Métodos
const buscarHermanos = async () => {
  if (debounceTimer.value) {
    clearTimeout(debounceTimer.value)
  }

  if (!busquedaHermano.value.trim()) {
    resultadosBusqueda.value = []
    mostrarResultados.value = false
    return
  }

  debounceTimer.value = setTimeout(async () => {
    try {
      buscandoHermanos.value = true
      const response = await fiscalizacion.buscarHermanos(busquedaHermano.value)
      
      if (response.success) {
        resultadosBusqueda.value = response.data
        mostrarResultados.value = true
      }
    } catch (error) {
      console.error('Error buscando hermanos:', error)
      resultadosBusqueda.value = []
    } finally {
      buscandoHermanos.value = false
    }
  }, 300)
}

const seleccionarHermano = (hermano: any) => {
  casoForm.hermano_id = hermano.colegiado_id
  busquedaHermano.value = hermano.nombre
  mostrarResultados.value = false
  resultadosBusqueda.value = [hermano] // Mantener solo el seleccionado
}

const deseleccionarHermano = () => {
  casoForm.hermano_id = ''
  busquedaHermano.value = ''
  resultadosBusqueda.value = []
}

const getGravedadBadgeClass = (gravedad: string) => {
  const classes = {
    'leve': 'bg-green-100 text-green-800',
    'media': 'bg-yellow-100 text-yellow-800',
    'grave': 'bg-red-100 text-red-800'
  }
  return classes[gravedad as keyof typeof classes] || 'bg-gray-100 text-gray-800'
}



const nextStep = () => {
  if (canProceedToNextStep.value && currentStep.value < 4) {
    currentStep.value++
  }
}

const previousStep = () => {
  if (currentStep.value > 1) {
    currentStep.value--
  }
}

const seleccionarArchivos = (event: Event) => {
  const target = event.target as HTMLInputElement
  if (target.files && target.files.length > 0) {
    const nuevosArchivos = Array.from(target.files)
    archivosSeleccionados.value = [...archivosSeleccionados.value, ...nuevosArchivos]
  }
}

const eliminarArchivo = (index: number) => {
  archivosSeleccionados.value.splice(index, 1)
}

const formatTamañoArchivo = (bytes: number) => {
  if (bytes === 0) return '0 Bytes'
  const k = 1024
  const sizes = ['Bytes', 'KB', 'MB', 'GB']
  const i = Math.floor(Math.log(bytes) / Math.log(k))
  return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i]
}

const formatFecha = (fecha: string) => {
  if (!fecha) return 'No especificada'
  return new Date(fecha).toLocaleDateString('es-ES')
}

const crearCaso = async () => {
  if (!canCreateCase.value || isCreating.value) return

  isCreating.value = true
  
  try {
    // 1. Crear el caso
    const datosCaso = {
      ...casoForm,
      mayordomo_id: usuario.value?.id,
      created_by: usuario.value?.id,
      archivos: archivosSeleccionados.value
    }
    console.log('Datos del caso a crear:', datosCaso)
    const response = await fiscalizacion.crearCaso(datosCaso)
    
    if (response.success) {
      const casoId = response.data.id
      
      // 2. Subir archivos si hay
      if (archivosSeleccionados.value.length > 0) {
        console.log('📎 Subiendo evidencias para el caso ID:', casoId)
        
        for (const archivo of archivosSeleccionados.value) {
          try {
            await fiscalizacion.subirEvidenciaCaso(
              casoId,
              archivo,
              `Evidencia inicial del caso: ${archivo.name}`,
              'documento',
              usuario.value?.id
            )
            console.log(`✅ Evidencia subida: ${archivo.name}`)
          } catch (error) {
            console.error(`❌ Error subiendo ${archivo.name}:`, error)
            // Continuar con los demás archivos aunque falle uno
          }
        }
      }
      
      // 3. Navegar al detalle del caso
      alert('✅ Caso creado exitosamente')
      navigateTo(`/fiscalizacion/casos/${casoId}`)
    } else {
      throw new Error(response.message)
    }
    
  } catch (error: any) {
    console.error('Error creando caso:', error)
    alert(`❌ Error al crear el caso: ${error.message}`)
  } finally {
    isCreating.value = false
  }
}

// Cargar usuarios disponibles
const cargarUsuariosDisponibles = async () => {
  try {
    cargandoUsuarios.value = true
    usuariosDisponibles.value = await fiscalizacion.obtenerUsuariosActivos()
  } catch (error) {
    console.error('Error cargando usuarios:', error)
    // Para pruebas, crear usuarios de ejemplo
    usuariosDisponibles.value = []
  } finally {
    cargandoUsuarios.value = false
  }
}

// Cerrar resultados al hacer clic fuera
onMounted(() => {
  cargarUsuariosDisponibles()
  document.addEventListener('click', (e) => {
    const target = e.target as HTMLElement
    if (!target.closest('.relative')) {
      mostrarResultados.value = false
    }
  })

  // Establecer fecha de hechos por defecto (hoy)
  const hoy = new Date()
  casoForm.fecha_hechos = hoy.toISOString().split('T')[0]
})
</script>

<style scoped>
.line-clamp-3 {
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.bg-gradient-to-r {
  background-size: 200% 200%;
  animation: gradient 3s ease infinite;
}

@keyframes gradient {
  0% {
    background-position: 0% 50%;
  }
  50% {
    background-position: 100% 50%;
  }
  100% {
    background-position: 0% 50%;
  }
}
</style>