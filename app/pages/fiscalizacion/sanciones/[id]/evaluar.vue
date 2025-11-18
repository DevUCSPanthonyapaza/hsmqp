<!-- pages/fiscalizacion/revocaciones/[id]/evaluar.vue -->
<template>
  <div class="min-h-screen bg-gradient-to-br from-red-50 via-white to-red-100 py-8">
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
      
      <!-- Header -->
      <div class="mb-8">
        <div class="flex items-center gap-2 text-sm text-gray-600 mb-4">
          <button @click="navigateTo(`/fiscalizacion/sanciones/${sancion.id}`)" class="hover:text-red-600 transition-colors flex items-center gap-1">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
            </svg>
            Volver a la sanción
          </button>
        </div>
        
        <div class="text-center">
          <div class="flex justify-center items-center gap-3 mb-4">
            <div class="w-12 h-12 bg-gradient-to-r from-green-600 to-blue-500 rounded-full flex items-center justify-center text-white font-bold text-lg">
              ⚖️
            </div>
            <h1 class="text-4xl font-bold text-gray-900">Evaluar Revocación</h1>
          </div>
          <p class="text-xl text-gray-600">
            Evaluar solicitud de revocación para {{ sancion.hermano_nombre }}
          </p>
        </div>
      </div>

      <!-- Información de Contexto -->
      <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6 mb-6">
        <h3 class="text-lg font-bold text-gray-900 mb-4">📋 Información de Contexto</h3>
        
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <!-- Información de la Sanción -->
          <div class="space-y-3">
            <h4 class="font-semibold text-gray-900">Sanción Relacionada</h4>
            <div class="space-y-2 text-sm">
              <div class="flex justify-between">
                <span class="text-gray-600">Tipo:</span>
                <span class="font-medium">{{ sancion.tipo_sancion }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Hermano:</span>
                <span class="font-medium">{{ sancion.hermano_nombre }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Período:</span>
                <span class="font-medium">{{ formatFecha(sancion.fecha_inicio) }} - {{ formatFecha(sancion.fecha_fin) }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Días restantes:</span>
                <span class="font-medium">{{ calcularDiasRestantes(sancion.fecha_fin) }}</span>
              </div>
            </div>
          </div>
          
          <!-- Información de la Revocación -->
          <div class="space-y-3">
            <h4 class="font-semibold text-gray-900">Solicitud de Revocación</h4>
            <div class="space-y-2 text-sm">
              <div class="flex justify-between">
                <span class="text-gray-600">Solicitante:</span>
                <span class="font-medium">{{ revocacion.solicitante_nombre }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Fecha solicitud:</span>
                <span class="font-medium">{{ formatFecha(revocacion.fecha_solicitud) }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Días pendiente:</span>
                <span class="font-medium">{{ calcularDiasPendientes(revocacion.fecha_solicitud) }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Prioridad:</span>
                <span :class="['font-medium', getPrioridadColor(revocacion.prioridad)]">
                  {{ getPrioridadLabel(revocacion.prioridad) }}
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Contenido de la Solicitud -->
      <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6 mb-6">
        <h3 class="text-xl font-bold text-gray-900 mb-4">📝 Contenido de la Solicitud</h3>
        
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Motivo de la Solicitud</label>
            <div class="bg-gray-50 rounded-lg p-4 border">
              <p class="text-gray-700">{{ revocacion.motivo }}</p>
            </div>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Argumentos Presentados</label>
            <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
              <p class="text-blue-800">{{ revocacion.argumentos }}</p>
            </div>
          </div>
          
          <div v-if="revocacion.evidencia_adjunta" class="bg-yellow-50 border border-yellow-200 rounded-lg p-4">
            <div class="flex items-center gap-2 mb-2">
              <DocumentIcon class="w-5 h-5 text-yellow-600" />
              <span class="font-medium text-yellow-800">Evidencia Adjunta</span>
            </div>
            <p class="text-yellow-700 text-sm">{{ revocacion.evidencia_nombre }}</p>
            <button 
              @click="descargarEvidencia"
              class="mt-2 text-yellow-600 hover:text-yellow-700 text-sm font-medium flex items-center gap-1"
            >
              <ArrowDownTrayIcon class="w-4 h-4" />
              Descargar evidencia
            </button>
          </div>
        </div>
      </div>

      <!-- Formulario de Evaluación -->
      <div class="bg-white rounded-2xl shadow-xl border border-gray-200 overflow-hidden">
        
        <!-- Header del Formulario -->
        <div class="bg-gradient-to-r from-green-600 to-blue-500 px-6 py-4">
          <h3 class="text-lg font-bold text-white">⚖️ Formulario de Evaluación</h3>
          <p class="text-green-100 text-sm">Evalúa la solicitud de revocación y toma una decisión</p>
        </div>

        <div class="p-6">
          <div class="space-y-6">
            
            <!-- Decisión -->
            <div>
              <h3 class="text-lg font-semibold text-gray-900 mb-4">1. Decisión</h3>
              <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div
                  @click="seleccionarDecision('aprobada')"
                  :class="[
                    'p-4 border-2 rounded-xl cursor-pointer transition-all hover:shadow-lg',
                    evaluacionForm.decision === 'aprobada'
                      ? 'border-green-500 bg-green-50 shadow-md'
                      : 'border-gray-200 hover:border-green-300'
                  ]"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
                      <CheckIcon class="w-6 h-6 text-green-600" />
                    </div>
                    <div>
                      <h4 class="font-bold text-gray-900">Aprobar Revocación</h4>
                      <p class="text-sm text-gray-600">La sanción será levantada inmediatamente</p>
                    </div>
                  </div>
                </div>

                <div
                  @click="seleccionarDecision('rechazada')"
                  :class="[
                    'p-4 border-2 rounded-xl cursor-pointer transition-all hover:shadow-lg',
                    evaluacionForm.decision === 'rechazada'
                      ? 'border-red-500 bg-red-50 shadow-md'
                      : 'border-gray-200 hover:border-red-300'
                  ]"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
                      <XMarkIcon class="w-6 h-6 text-red-600" />
                    </div>
                    <div>
                      <h4 class="font-bold text-gray-900">Rechazar Solicitud</h4>
                      <p class="text-sm text-gray-600">La sanción continuará su curso normal</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Justificación de la Decisión -->
            <div v-if="evaluacionForm.decision">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">2. Justificación de la Decisión</h3>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Fundamentos de la decisión *
                  <span class="text-gray-500 font-normal">(Explica detalladamente los motivos de tu decisión)</span>
                </label>
                <textarea 
                  v-model="evaluacionForm.justificacion"
                  rows="4"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
                  placeholder="Describe los fundamentos legales, reglamentarios y de contexto que respaldan tu decisión..."
                  required
                ></textarea>
                <p class="text-xs text-gray-500 mt-1">Este campo es obligatorio para completar la evaluación</p>
              </div>
            </div>

            <!-- Condiciones Adicionales (solo para aprobación) -->
            <div v-if="evaluacionForm.decision === 'aprobada'">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">3. Condiciones Adicionales</h3>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Condiciones especiales
                  <span class="text-gray-500 font-normal">(Opcional - especifica condiciones si aplican)</span>
                </label>
                <textarea 
                  v-model="evaluacionForm.condiciones"
                  rows="3"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
                  placeholder="Ej: El hermano debe completar formación adicional, presentar disculpas formales, etc."
                ></textarea>
              </div>
            </div>

            <!-- Recomendaciones (solo para rechazo) -->
            <div v-if="evaluacionForm.decision === 'rechazada'">
              <h3 class="text-lg font-semibold text-gray-900 mb-4">3. Recomendaciones</h3>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Recomendaciones para el hermano
                  <span class="text-gray-500 font-normal">(Opcional - sugerencias para futuras solicitudes)</span>
                </label>
                <textarea 
                  v-model="evaluacionForm.recomendaciones"
                  rows="3"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
                  placeholder="Ej: Sugerir presentar nueva solicitud cuando se cumplan ciertas condiciones..."
                ></textarea>
              </div>
            </div>

            <!-- Notificación al Hermano -->
            <div>
              <h3 class="text-lg font-semibold text-gray-900 mb-4">4. Notificación</h3>
              <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
                <div class="flex items-start gap-3">
                  <BellIcon class="w-5 h-5 text-blue-600 mt-0.5" />
                  <div>
                    <p class="font-medium text-blue-800">Notificación automática</p>
                    <p class="text-sm text-blue-600 mt-1">
                      Al completar la evaluación, se enviará una notificación automática a 
                      {{ sancion.hermano_nombre }} informándole sobre la decisión tomada.
                    </p>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Resumen de la Evaluación -->
        <div v-if="evaluacionForm.decision" class="bg-gray-50 px-6 py-4 border-t border-gray-200">
          <h3 class="text-lg font-semibold text-gray-900 mb-3">Resumen de la Evaluación</h3>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="space-y-3">
              <div class="flex justify-between">
                <span class="text-gray-600">Decisión:</span>
                <span :class="['font-medium', evaluacionForm.decision === 'aprobada' ? 'text-green-600' : 'text-red-600']">
                  {{ evaluacionForm.decision === 'aprobada' ? 'APROBAR' : 'RECHAZAR' }}
                </span>
              </div>
              
              <div class="flex justify-between">
                <span class="text-gray-600">Evaluado por:</span>
                <span class="font-medium">{{ usuarioActual.nombre }}</span>
              </div>
              
              <div class="flex justify-between">
                <span class="text-gray-600">Fecha evaluación:</span>
                <span class="font-medium">{{ new Date().toLocaleDateString('es-ES') }}</span>
              </div>
            </div>
            
            <div class="space-y-3">
              <div class="flex justify-between">
                <span class="text-gray-600">Hermano:</span>
                <span class="font-medium">{{ sancion.hermano_nombre }}</span>
              </div>
              
              <div class="flex justify-between">
                <span class="text-gray-600">Sanción:</span>
                <span class="font-medium">{{ sancion.tipo_sancion }}</span>
              </div>
              
              <div class="flex justify-between">
                <span class="text-gray-600">Estado actual:</span>
                <span class="font-medium">{{ sancion.estado }}</span>
              </div>
            </div>
          </div>
          
          <div v-if="evaluacionForm.justificacion" class="mt-4 p-3 bg-white rounded border">
            <p class="text-sm text-gray-700"><strong>Justificación:</strong> {{ evaluacionForm.justificacion }}</p>
          </div>
        </div>

        <!-- Navegación -->
        <div class="flex justify-between px-6 py-4 bg-gray-50 border-t border-gray-200">
          <button
            @click="navigateTo(`/fiscalizacion/sanciones/${sancion.id}`)"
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
              @click="enviarEvaluacion"
              :disabled="!puedeEnviarEvaluacion || enviandoEvaluacion"
              :class="[
                'px-6 py-3 rounded-lg font-semibold transition-colors flex items-center gap-2',
                !puedeEnviarEvaluacion || enviandoEvaluacion
                  ? 'bg-gray-300 text-gray-500 cursor-not-allowed'
                  : evaluacionForm.decision === 'aprobada'
                    ? 'bg-green-600 hover:bg-green-700 text-white shadow-lg hover:shadow-xl'
                    : 'bg-red-600 hover:bg-red-700 text-white shadow-lg hover:shadow-xl'
              ]"
            >
              <svg v-if="enviandoEvaluacion" class="animate-spin h-5 w-5 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              <CheckIcon v-else class="w-5 h-5" />
              {{ enviandoEvaluacion ? 'Enviando...' : evaluacionForm.decision === 'aprobada' ? 'Aprobar Revocación' : 'Rechazar Solicitud' }}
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
  CheckIcon,
  XMarkIcon,
  BellIcon,
  DocumentIcon,
  ArrowDownTrayIcon
} from '@heroicons/vue/24/outline'

// Composables
const route = useRoute()
const router = useRouter()

// Estado
const guardandoBorrador = ref(false)
const enviandoEvaluacion = ref(false)

// Usuario actual (simulado)
const usuarioActual = ref({
  id: '1',
  nombre: 'Fiscalizador Principal',
  rol: 'fiscalizador'
})

// Datos simulados
const sancion = ref({
  id: '1',
  tipo_sancion: 'Amonestación escrita',
  descripcion: 'Sanción por conducta inapropiada durante ceremonia principal',
  hermano_nombre: 'Juan Pérez Rodríguez',
  hermano_cuadrilla: 'CDR-15',
  fecha_inicio: '2024-01-20',
  fecha_fin: '2024-02-20',
  estado: 'vigente',
  aplicada_por: 'Fiscalizador Principal'
})

const revocacion = ref({
  id: '1',
  sancion_id: '1',
  motivo: 'Error en la aplicación de la sanción, existían circunstancias atenuantes no consideradas. El hermano no estaba presente en el evento reportado.',
  argumentos: 'Presento testigos que pueden confirmar que mi conducta fue malinterpretada. Además, he sido hermano ejemplar por 5 años sin antecedentes previos. Adjunto declaraciones de testigos y comprobante de asistencia a evento alternativo.',
  fecha_solicitud: '2024-01-25',
  estado: 'pendiente',
  prioridad: 'alta',
  solicitante_nombre: 'Juan Pérez Rodríguez',
  solicitante_telefono: '+51 987 654 321',
  solicitante_email: 'juan.perez@email.com',
  evidencia_adjunta: true,
  evidencia_nombre: 'declaraciones_testigos.pdf'
})

// Formulario de evaluación
const evaluacionForm = reactive({
  decision: '',
  justificacion: '',
  condiciones: '',
  recomendaciones: '',
  evaluador_id: usuarioActual.value.id
})

// Computed
const puedeEnviarEvaluacion = computed(() => {
  return evaluacionForm.decision && evaluacionForm.justificacion
})

// Métodos
const seleccionarDecision = (decision: string) => {
  evaluacionForm.decision = decision
}

const getPrioridadColor = (prioridad: string) => {
  const colors = {
    'baja': 'text-green-600',
    'media': 'text-yellow-600',
    'alta': 'text-red-600'
  }
  return colors[prioridad as keyof typeof colors] || 'text-gray-600'
}

const getPrioridadLabel = (prioridad: string) => {
  const labels = {
    'baja': 'Baja',
    'media': 'Media',
    'alta': 'Alta'
  }
  return labels[prioridad as keyof typeof labels] || prioridad
}

const formatFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES')
}

const calcularDiasRestantes = (fechaFin: string) => {
  const fin = new Date(fechaFin)
  const hoy = new Date()
  const diffTime = fin.getTime() - hoy.getTime()
  const diasRestantes = Math.ceil(diffTime / (1000 * 60 * 60 * 24))
  return `${diasRestantes} días`
}

const calcularDiasPendientes = (fechaSolicitud: string) => {
  const solicitud = new Date(fechaSolicitud)
  const hoy = new Date()
  const diffTime = Math.abs(hoy.getTime() - solicitud.getTime())
  return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
}

const descargarEvidencia = () => {
  console.log('Descargando evidencia:', revocacion.value.evidencia_nombre)
  // Implementar descarga real
  alert(`Descargando: ${revocacion.value.evidencia_nombre}`)
}

const guardarBorrador = async () => {
  try {
    guardandoBorrador.value = true
    
    // Validaciones básicas
    if (!evaluacionForm.decision) {
      alert('Seleccione una decisión para guardar el borrador')
      return
    }

    // En una implementación real, aquí se guardaría en una tabla de borradores
    const borradorData = {
      ...evaluacionForm,
      revocacion_id: revocacion.value.id,
      sancion_id: sancion.value.id,
      estado: 'borrador',
      fecha_creacion: new Date().toISOString()
    }

    console.log('Guardando borrador:', borradorData)
    
    // Simular guardado
    await new Promise(resolve => setTimeout(resolve, 1000))
    
    alert('Borrador guardado exitosamente')
    
  } catch (error: any) {
    console.error('Error al guardar borrador:', error)
    alert('Error al guardar el borrador: ' + error.message)
  } finally {
    guardandoBorrador.value = false
  }
}

const enviarEvaluacion = async () => {
  try {
    if (!puedeEnviarEvaluacion.value) return
    
    const confirmacion = confirm(
      `¿Estás seguro de que quieres ${evaluacionForm.decision === 'aprobada' ? 'APROBAR' : 'RECHAZAR'} esta solicitud de revocación?\n\nEsta acción no se puede deshacer.`
    )
    
    if (!confirmacion) return
    
    enviandoEvaluacion.value = true
    
    // Simular envío a backend
    await new Promise(resolve => setTimeout(resolve, 2000))
    
    // Actualizar estado de la revocación
    revocacion.value.estado = evaluacionForm.decision
    
    // Si se aprueba, actualizar estado de la sanción
    if (evaluacionForm.decision === 'aprobada') {
      sancion.value.estado = 'revocada'
    }
    
    // En una implementación real, aquí se guardaría en la base de datos
    const evaluacionData = {
      ...evaluacionForm,
      revocacion_id: revocacion.value.id,
      sancion_id: sancion.value.id,
      fecha_evaluacion: new Date().toISOString(),
      estado: 'completada'
    }
    
    console.log('Evaluación enviada:', evaluacionData)
    
    // Mostrar mensaje de éxito y redirigir
    const mensaje = evaluacionForm.decision === 'aprobada' 
      ? 'Revocación aprobada exitosamente. La sanción ha sido levantada.'
      : 'Solicitud rechazada exitosamente. La sanción continuará su curso normal.'
    
    alert(mensaje)
    
    // Redirigir al detalle de la sanción
    navigateTo(`/fiscalizacion/sanciones/${sancion.value.id}`)
    
  } catch (error: any) {
    console.error('Error al enviar evaluación:', error)
    alert('Error al enviar evaluación: ' + error.message)
  } finally {
    enviandoEvaluacion.value = false
  }
}

const navigateTo = (path: string) => {
  router.push(path)
}

// Lifecycle
onMounted(() => {
  console.log('Página de evaluación de revocación cargada')
  
  // En una implementación real, cargaríamos los datos basados en los parámetros de la ruta
  const revocacionId = route.params.id
  const sancionId = route.query.sancion_id
  
  console.log('Evaluando revocación:', revocacionId, 'para sanción:', sancionId)
})
</script>

<style scoped>
/* Estilos personalizados si son necesarios */
</style>