<!-- pages/fiscalizacion/casos/[id]/sancion.vue -->
<template>
  <div class="min-h-screen bg-gradient-to-br from-red-50 via-white to-red-100 py-8">
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
      
      <!-- Header -->
      <div class="mb-8">
        <div class="flex items-center gap-2 text-sm text-gray-600 mb-4">
          <button @click="navigateTo(`/fiscalizacion/casos/${$route.params.id}`)" class="hover:text-red-600 transition-colors flex items-center gap-1">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
            </svg>
            Volver al caso
          </button>
        </div>
        
        <div class="text-center">
          <div class="flex justify-center items-center gap-3 mb-4">
            <div class="w-12 h-12 bg-gradient-to-r from-red-600 to-yellow-500 rounded-full flex items-center justify-center text-white font-bold text-lg">
              ⚖️
            </div>
            <h1 class="text-4xl font-bold text-gray-900">Aplicar Sanción</h1>
          </div>
          <p class="text-xl text-gray-600">
            Determinar la sanción apropiada para {{ caso?.hermano_nombre || 'el hermano' }}
          </p>
        </div>
      </div>

      <!-- Loading State -->
      <div v-if="loading" class="text-center py-12">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-red-600 mx-auto"></div>
        <p class="mt-4 text-gray-600">Cargando información del caso...</p>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <div class="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4">
          <svg class="w-8 h-8 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
          </svg>
        </div>
        <h3 class="text-lg font-semibold text-red-800 mb-2">Error al cargar el caso</h3>
        <p class="text-red-600 mb-4">{{ error }}</p>
        <button @click="cargarCaso" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors">
          Reintentar
        </button>
      </div>

      <!-- Formulario de Sanción -->
      <div v-else class="bg-white rounded-2xl shadow-xl border border-gray-200 overflow-hidden">
        
        <!-- Información del Caso -->
        <div class="bg-gray-50 px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-900">Caso: {{ caso?.titulo }}</h3>
          <p class="text-gray-600 text-sm">
            Hermano: {{ caso?.hermano_nombre }} • 
            Gravedad: <span :class="getGravedadBadgeClass(caso?.gravedad)">{{ caso?.gravedad?.toUpperCase() }}</span>
          </p>
        </div>

        <div class="p-6">
          <div class="space-y-6">
            
            <!-- Selección de Tipo de Sanción -->
            <div>
              <h3 class="text-lg font-semibold text-gray-900 mb-4">1. Tipo de Sanción</h3>
              <div v-if="loadingTipos" class="text-center py-4">
                <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-red-600 mx-auto"></div>
                <p class="mt-2 text-sm text-gray-600">Cargando tipos de sanción...</p>
              </div>
              <div v-else-if="errorTipos" class="bg-red-50 border border-red-200 rounded-lg p-4 text-center">
                <p class="text-red-600 text-sm">Error al cargar tipos de sanción: {{ errorTipos }}</p>
                <button @click="cargarTiposSancion" class="mt-2 text-sm text-red-600 hover:text-red-700">
                  Reintentar
                </button>
              </div>
              <div v-else class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div
                  v-for="tipo in tiposSancion"
                  :key="tipo.id"
                  @click="seleccionarTipoSancion(tipo)"
                  :class="[
                    'p-4 border-2 rounded-xl cursor-pointer transition-all hover:shadow-lg',
                    sancionForm.tipo_sancion_id === tipo.id
                      ? 'border-red-500 bg-red-50 shadow-md'
                      : 'border-gray-200 hover:border-red-300'
                  ]"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
                      <ScaleIcon class="w-6 h-6 text-red-600" />
                    </div>
                    <div>
                      <h4 class="font-bold text-gray-900">{{ tipo.nombre }}</h4>
                      <p class="text-sm text-gray-600">{{ tipo.descripcion }}</p>
                      <div class="flex items-center gap-2 mt-2 text-xs text-gray-500">
                        <ClockIcon class="w-4 h-4" />
                        <span>{{ tipo.duracion_dias }} días</span>
                        <span class="text-gray-400">•</span>
                        <span :class="getGravedadBadgeClass(tipo.gravedad_minima)">{{ tipo.gravedad_minima?.toUpperCase() }}</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Configuración de la Sanción -->
            <div v-if="sancionForm.tipo_sancion_id" class="space-y-6">
              
              <!-- Descripción de la Sanción -->
              <div>
                <h3 class="text-lg font-semibold text-gray-900 mb-4">2. Descripción de la Sanción</h3>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Descripción detallada *</label>
                  <textarea 
                    v-model="sancionForm.descripcion"
                    rows="3"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
                    placeholder="Describe detalladamente la sanción que se aplicará..."
                    required
                  ></textarea>
                  <p class="text-xs text-gray-500 mt-1">Este campo es obligatorio para aplicar la sanción</p>
                </div>
              </div>

              <!-- Duración Personalizada -->
              <div>
                <h3 class="text-lg font-semibold text-gray-900 mb-4">3. Duración de la Sanción</h3>
                <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Fecha de inicio *</label>
                    <input 
                      v-model="sancionForm.fecha_inicio"
                      type="date" 
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
                      required
                    >
                  </div>
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Duración (días) *</label>
                    <input 
                      v-model.number="sancionForm.duracion_dias"
                      type="number" 
                      min="1"
                      max="365"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
                      required
                    >
                  </div>
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Fecha de fin</label>
                    <input 
                      :value="calcularFechaFin()"
                      type="text" 
                      readonly
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg bg-gray-50 text-gray-600"
                    >
                  </div>
                </div>
              </div>

              <!-- Observaciones y Condiciones -->
              <div>
                <h3 class="text-lg font-semibold text-gray-900 mb-4">4. Observaciones y Condiciones</h3>
                <div class="space-y-4">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Observaciones</label>
                    <textarea 
                      v-model="sancionForm.observaciones"
                      rows="4"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
                      placeholder="Describe las razones específicas de la sanción y cualquier condición especial..."
                    ></textarea>
                  </div>
                  
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Condiciones para levantar la sanción</label>
                    <textarea 
                      v-model="sancionForm.condiciones_levantamiento"
                      rows="3"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
                      placeholder="Especifica los requisitos que debe cumplir el hermano para solicitar la revocación..."
                    ></textarea>
                  </div>
                </div>
              </div>

              <!-- Notificación al Hermano -->
              <div>
                <h3 class="text-lg font-semibold text-gray-900 mb-4">5. Notificación</h3>
                <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
                  <div class="flex items-start gap-3">
                    <BellIcon class="w-5 h-5 text-blue-600 mt-0.5" />
                    <div>
                      <p class="font-medium text-blue-800">Notificación automática</p>
                      <p class="text-sm text-blue-600 mt-1">
                        Al aplicar la sanción, se enviará una notificación automática al hermano {{ caso?.hermano_nombre }} 
                        informándole sobre la sanción aplicada y las condiciones.
                      </p>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Resumen de la Sanción -->
            <div v-if="sancionForm.tipo_sancion_id" class="bg-gray-50 rounded-xl p-6">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">Resumen de la Sanción</h3>
              
              <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div class="space-y-3">
                  <div class="flex justify-between">
                    <span class="text-gray-600">Tipo de sanción:</span>
                    <span class="font-medium">{{ tipoSancionSeleccionado?.nombre }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Hermano:</span>
                    <span class="font-medium">{{ caso?.hermano_nombre }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Fecha inicio:</span>
                    <span class="font-medium">{{ sancionForm.fecha_inicio || 'No especificada' }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Duración:</span>
                    <span class="font-medium">{{ sancionForm.duracion_dias }} días</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Fecha fin:</span>
                    <span class="font-medium">{{ calcularFechaFin() || 'No calculada' }}</span>
                  </div>
                </div>
                
                <div class="space-y-3">
                  <div class="flex justify-between">
                    <span class="text-gray-600">Aplicada por:</span>
                    <span class="font-medium">{{ usuarioActual?.nombre || 'Fiscalizador' }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Estado:</span>
                    <span class="font-medium text-yellow-600">Pendiente de aplicación</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Caso relacionado:</span>
                    <span class="font-medium">{{ caso?.titulo }}</span>
                  </div>
                </div>
              </div>
              
              <div v-if="sancionForm.descripcion" class="mt-4 p-3 bg-white rounded border">
                <p class="text-sm text-gray-700"><strong>Descripción:</strong> {{ sancionForm.descripcion }}</p>
              </div>
              
              <div v-if="sancionForm.observaciones" class="mt-2 p-3 bg-white rounded border">
                <p class="text-sm text-gray-700"><strong>Observaciones:</strong> {{ sancionForm.observaciones }}</p>
              </div>
            </div>
          </div>
        </div>

        <!-- Navegación -->
        <div class="flex justify-between px-6 py-4 bg-gray-50 border-t border-gray-200">
          <button
            @click="navigateTo(`/fiscalizacion/casos/${$route.params.id}`)"
            class="px-6 py-3 border border-gray-300 text-gray-700 rounded-lg hover:border-gray-400 transition-colors font-medium"
          >
            Cancelar
          </button>
          
          <div class="flex gap-3">
            <button
              @click="guardarBorrador"
              :disabled="guardandoBorrador"
              :class="[
                'px-6 py-3 border rounded-lg font-medium transition-colors flex items-center gap-2',
                guardandoBorrador
                  ? 'border-gray-300 text-gray-500 cursor-not-allowed'
                  : 'border-gray-300 text-gray-700 hover:border-gray-400'
              ]"
            >
              <svg v-if="guardandoBorrador" class="animate-spin h-5 w-5 text-gray-400" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              <span>{{ guardandoBorrador ? 'Guardando...' : 'Guardar Borrador' }}</span>
            </button>
            <button
              @click="aplicarSancionBoton"
              :disabled="!puedeAplicarSancion || aplicandoSancion"
              :class="[
                'px-6 py-3 rounded-lg font-semibold transition-colors flex items-center gap-2',
                !puedeAplicarSancion || aplicandoSancion
                  ? 'bg-gray-300 text-gray-500 cursor-not-allowed'
                  : 'bg-red-600 hover:bg-red-700 text-white shadow-lg hover:shadow-xl'
              ]"
            >
              <svg v-if="aplicandoSancion" class="animate-spin h-5 w-5 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              <CheckIcon v-else class="w-5 h-5" />
              {{ aplicandoSancion ? 'Aplicando...' : 'Aplicar Sanción' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'

// Iconos
import {
  ScaleIcon,
  ClockIcon,
  BellIcon,
  CheckIcon
} from '@heroicons/vue/24/outline'

// Composables
const { 
  obtenerCasoPorId, 
  obtenerTiposSancion, 
  aplicarSancion,
  getGravedadBadgeClass 
} = useFiscalizacion()

// Router
const route = useRoute()
const router = useRouter()

// Estado
const loading = ref(true)
const error = ref('')
const loadingTipos = ref(false)
const errorTipos = ref('')
const guardandoBorrador = ref(false)
const aplicandoSancion = ref(false)

const caso = ref<any>(null)
const tiposSancion = ref<any[]>([])

// Obtener usuario actual desde useAuth()
const { user: usuarioActual, hasRole } = useAuth()

// Verificar si es mayordomo usando el composable de auth
const esMayordomo = computed(() => hasRole('Mayordomo') || hasRole('Superadministrador'))
const esSuperadministrador = computed(() => hasRole('Superadministrador'))


const sancionForm = reactive({
  tipo_sancion_id: '',
  descripcion: '',
  fecha_inicio: '',
  duracion_dias: 30,
  observaciones: '',
  condiciones_levantamiento: '',
  aplicada_por: ''
})

// Computed
const tipoSancionSeleccionado = computed(() => {
  return tiposSancion.value.find(tipo => tipo.id === sancionForm.tipo_sancion_id)
})

const puedeAplicarSancion = computed(() => {
  return sancionForm.tipo_sancion_id && 
         sancionForm.descripcion &&
         sancionForm.fecha_inicio && 
         sancionForm.duracion_dias > 0
})

// Métodos
const seleccionarTipoSancion = (tipo: any) => {
  sancionForm.tipo_sancion_id = tipo.id
  sancionForm.duracion_dias = tipo.duracion_dias
  
  // Establecer fecha de inicio por defecto (hoy)
  if (!sancionForm.fecha_inicio) {
    const hoy = new Date()
    sancionForm.fecha_inicio = hoy.toISOString().split('T')[0]
  }
}

const calcularFechaFin = () => {
  if (!sancionForm.fecha_inicio || !sancionForm.duracion_dias) return ''
  
  const fechaInicio = new Date(sancionForm.fecha_inicio)
  const fechaFin = new Date(fechaInicio)
  fechaFin.setDate(fechaFin.getDate() + sancionForm.duracion_dias)
  
  return fechaFin.toISOString().split('T')[0]
}

const cargarCaso = async () => {
  try {
    loading.value = true
    error.value = ''
    const casoId = route.params.id as string
    
    const response = await obtenerCasoPorId(casoId)
    
    if (response.success) {
      caso.value = response.data
    } else {
      throw new Error(response.message || 'Error al cargar el caso')
    }
  } catch (err: any) {
    console.error('Error al cargar caso:', err)
    error.value = err.message || 'Error desconocido al cargar el caso'
  } finally {
    loading.value = false
  }
}

const cargarTiposSancion = async () => {
  try {
    loadingTipos.value = true
    errorTipos.value = ''
    
    const response = await obtenerTiposSancion()
    
    if (response.success) {
      tiposSancion.value = response.data
    } else {
      throw new Error(response.message || 'Error al cargar tipos de sanción')
    }
  } catch (err: any) {
    console.error('Error al cargar tipos de sanción:', err)
    errorTipos.value = err.message || 'Error desconocido al cargar tipos de sanción'
  } finally {
    loadingTipos.value = false
  }
}

const guardarBorrador = async () => {
  try {
    guardandoBorrador.value = true
    
    // Validaciones básicas
    if (!sancionForm.tipo_sancion_id) {
      alert('Seleccione un tipo de sanción para guardar el borrador')
      return
    }

    // En una implementación real, aquí se guardaría en una tabla de borradores
    const borradorData = {
      ...sancionForm,
      caso_id: route.params.id,
      estado: 'borrador',
      fecha_creacion: new Date().toISOString()
    }

    console.log('Guardando borrador:', borradorData)
    
    // Simular guardado
    await new Promise(resolve => setTimeout(resolve, 1000))
    
    alert('Borrador guardado exitosamente')
    
  } catch (error) {
    console.error('Error al guardar borrador:', error)
    alert('Error al guardar el borrador: ' + error.message)
  } finally {
    guardandoBorrador.value = false
  }
}

const aplicarSancionBoton = async () => {
  try {
    if (!puedeAplicarSancion.value) return
    
    const confirmacion = confirm(`¿Estás seguro de que quieres aplicar esta sanción a ${caso.value.hermano_nombre}?\n\nEsta acción no se puede deshacer.`)
    if (!confirmacion) return
    
    aplicandoSancion.value = true
    const datosSancion = {
      tipo_sancion_id: sancionForm.tipo_sancion_id,
      descripcion: sancionForm.descripcion,
      fecha_inicio: sancionForm.fecha_inicio,
      duracion_dias: sancionForm.duracion_dias,
      observaciones: sancionForm.observaciones,
      condiciones_levantamiento: sancionForm.condiciones_levantamiento,
      aplicada_por: usuarioActual.value.id
    }

    const response = await aplicarSancion(route.params.id as string, datosSancion)
    
    if (response.success) {
      alert('Sanción aplicada exitosamente')
      
      // Navegar a la página de detalle de la sanción
      router.push(`/fiscalizacion/sanciones/${response.data.id}`)
    } else {
      throw new Error(response.message || 'Error al aplicar sanción')
    }
    
  } catch (error: any) {
    console.error('Error al aplicar sanción:', error)
    alert('Error al aplicar sanción: ' + error.message)
  } finally {
    aplicandoSancion.value = false
  }
}

const navigateTo = (path: string) => {
  router.push(path)
}

// Lifecycle
onMounted(async () => {
  await Promise.all([
    cargarCaso(),
    cargarTiposSancion()
  ])
  
  // Establecer fecha de inicio por defecto
  const hoy = new Date()
  sancionForm.fecha_inicio = hoy.toISOString().split('T')[0]
})
</script>

<style scoped>
/* Estilos personalizados si son necesarios */
</style>