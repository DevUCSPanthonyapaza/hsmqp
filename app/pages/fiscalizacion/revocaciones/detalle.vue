<!-- pages/fiscalizacion/revocaciones/detalle.vue -->
<template>
  <div class="min-h-screen bg-gradient-to-br from-red-50 via-white to-red-100 py-8">
    <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
      
      <!-- Header -->
      <div class="mb-8">
        <div class="flex items-center gap-2 text-sm text-gray-600 mb-4">
          <button @click="navigateTo('/fiscalizacion/revocaciones')" class="hover:text-red-600 transition-colors flex items-center gap-1">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
            </svg>
            Volver a Revocaciones
          </button>
        </div>
        
        <div class="flex justify-between items-start">
          <div>
            <h1 class="text-3xl font-bold text-gray-900 mb-2">Detalle de Solicitud de Revocación</h1>
            <div class="flex items-center gap-4 text-sm text-gray-600">
              <span class="flex items-center gap-1">
                <UserIcon class="w-4 h-4" />
                {{ revocacion.hermano_nombre }}
              </span>
              <span class="flex items-center gap-1">
                <CalendarIcon class="w-4 h-4" />
                {{ formatFecha(revocacion.fecha_solicitud) }}
              </span>
              <span :class="['px-3 py-1 rounded-full text-sm font-medium', getEstadoRevocacionBadgeClass(revocacion.estado)]">
                {{ getEstadoRevocacionLabel(revocacion.estado) }}
              </span>
            </div>
          </div>
          
          <div class="flex gap-3">
            <button 
              v-if="revocacion.estado === 'pendiente'"
              @click="evaluarRevocacion"
              class="px-4 py-2 bg-green-600 hover:bg-green-700 text-white rounded-lg transition-colors font-medium flex items-center gap-2"
            >
              <CheckIcon class="w-4 h-4" />
              Evaluar Solicitud
            </button>
            <button 
              @click="generarReporteRevocacion"
              class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors font-medium flex items-center gap-2"
            >
              <DocumentChartBarIcon class="w-4 h-4" />
              Generar Reporte
            </button>
          </div>
        </div>
      </div>

      <div class="grid grid-cols-1 xl:grid-cols-3 gap-6">
        
        <!-- Información Principal -->
        <div class="xl:col-span-2 space-y-6">
          
          <!-- Información de la Solicitud -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-xl font-bold text-gray-900 mb-4">📋 Información de la Solicitud</h3>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div class="space-y-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Motivo de la Solicitud</label>
                  <div class="bg-gray-50 rounded-lg p-4">
                    <p class="text-gray-700">{{ revocacion.motivo }}</p>
                  </div>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Argumentos Presentados</label>
                  <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
                    <p class="text-blue-800">{{ revocacion.argumentos }}</p>
                  </div>
                </div>
                
                <div v-if="revocacion.evidencia_adjunta">
                  <label class="block text-sm font-medium text-gray-700 mb-2">Evidencia Adjunta</label>
                  <div class="flex items-center gap-2">
                    <DocumentIcon class="w-5 h-5 text-gray-400" />
                    <span class="text-gray-700">{{ revocacion.evidencia_nombre }}</span>
                    <button 
                      @click="descargarEvidencia"
                      class="text-red-600 hover:text-red-700 text-sm font-medium"
                    >
                      Descargar
                    </button>
                  </div>
                </div>
              </div>
              
              <div class="space-y-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Sanción Relacionada</label>
                  <div class="border-l-4 border-yellow-500 bg-yellow-50 p-4 rounded-r-lg">
                    <h4 class="font-semibold text-gray-900">{{ revocacion.sancion_tipo }}</h4>
                    <p class="text-sm text-gray-600 mt-1">{{ revocacion.sancion_descripcion }}</p>
                    <div class="grid grid-cols-2 gap-4 text-sm mt-3">
                      <div>
                        <span class="text-gray-500">Fecha inicio:</span>
                        <p class="font-medium">{{ formatFecha(revocacion.sancion_fecha_inicio) }}</p>
                      </div>
                      <div>
                        <span class="text-gray-500">Fecha fin:</span>
                        <p class="font-medium">{{ formatFecha(revocacion.sancion_fecha_fin) }}</p>
                      </div>
                    </div>
                    <button 
                      @click="verSancionRelacionada"
                      class="mt-2 text-yellow-600 hover:text-yellow-700 text-sm font-medium"
                    >
                      Ver Sanción Completa
                    </button>
                  </div>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Información de Contacto</label>
                  <div class="space-y-2 text-sm">
                    <div class="flex justify-between">
                      <span class="text-gray-600">Solicitante:</span>
                      <span class="font-medium">{{ revocacion.solicitante_nombre }}</span>
                    </div>
                    <div class="flex justify-between">
                      <span class="text-gray-600">Teléfono:</span>
                      <span class="font-medium">{{ revocacion.solicitante_telefono }}</span>
                    </div>
                    <div class="flex justify-between">
                      <span class="text-gray-600">Email:</span>
                      <span class="font-medium">{{ revocacion.solicitante_email }}</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Evaluación y Decisión -->
          <div v-if="revocacion.estado !== 'pendiente'" class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-xl font-bold text-gray-900 mb-4">⚖️ Evaluación y Decisión</h3>
            
            <div class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Decisión</label>
                <div :class="['rounded-lg p-4', revocacion.estado === 'aprobada' ? 'bg-green-50 border border-green-200' : 'bg-red-50 border border-red-200']">
                  <div class="flex items-center gap-2">
                    <CheckIcon v-if="revocacion.estado === 'aprobada'" class="w-5 h-5 text-green-600" />
                    <XMarkIcon v-else class="w-5 h-5 text-red-600" />
                    <span :class="['font-semibold', revocacion.estado === 'aprobada' ? 'text-green-800' : 'text-red-800']">
                      {{ revocacion.estado === 'aprobada' ? 'APROBADA' : 'RECHAZADA' }}
                    </span>
                  </div>
                  <p class="mt-2 text-sm" :class="revocacion.estado === 'aprobada' ? 'text-green-700' : 'text-red-700'">
                    {{ revocacion.decision_justificacion }}
                  </p>
                </div>
              </div>
              
              <div class="grid grid-cols-2 gap-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Evaluado por</label>
                  <p class="font-medium">{{ revocacion.evaluador_nombre }}</p>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Fecha de evaluación</label>
                  <p class="font-medium">{{ formatFecha(revocacion.fecha_evaluacion) }}</p>
                </div>
              </div>
              
              <div v-if="revocacion.condiciones_aprobacion">
                <label class="block text-sm font-medium text-gray-700 mb-2">Condiciones de Aprobación</label>
                <div class="bg-yellow-50 border border-yellow-200 rounded-lg p-4">
                  <p class="text-yellow-800">{{ revocacion.condiciones_aprobacion }}</p>
                </div>
              </div>
            </div>
          </div>

          <!-- Comentarios y Seguimiento -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-xl font-bold text-gray-900 mb-4">💬 Comentarios y Seguimiento</h3>
            
            <div class="space-y-4">
              <div 
                v-for="comentario in revocacion.comentarios" 
                :key="comentario.id"
                class="border-l-4 border-gray-300 bg-gray-50 p-4 rounded-r-lg"
              >
                <div class="flex justify-between items-start mb-2">
                  <div>
                    <h4 class="font-semibold text-gray-900">{{ comentario.usuario_nombre }}</h4>
                    <p class="text-sm text-gray-600">{{ comentario.usuario_rol }}</p>
                  </div>
                  <span class="text-xs text-gray-500">{{ formatFecha(comentario.fecha) }}</span>
                </div>
                <p class="text-gray-700">{{ comentario.texto }}</p>
              </div>
              
              <!-- Formulario para nuevo comentario -->
              <div class="border-t pt-4">
                <h4 class="font-semibold text-gray-900 mb-3">Agregar Comentario</h4>
                <div class="space-y-3">
                  <div>
                    <textarea 
                      v-model="nuevoComentario"
                      rows="3"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
                      placeholder="Escribe tu comentario sobre esta solicitud..."
                    ></textarea>
                  </div>
                  <button 
                    @click="agregarComentario"
                    :disabled="!nuevoComentario.trim()"
                    :class="[
                      'px-4 py-2 rounded-lg font-medium transition-colors',
                      nuevoComentario.trim()
                        ? 'bg-red-600 hover:bg-red-700 text-white'
                        : 'bg-gray-300 text-gray-500 cursor-not-allowed'
                    ]"
                  >
                    Agregar Comentario
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Sidebar de Información -->
        <div class="space-y-6">
          
          <!-- Información del Hermano -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-lg font-bold text-gray-900 mb-4">👤 Hermano Solicitante</h3>
            
            <div class="flex items-center gap-3 mb-4">
              <div class="w-12 h-12 bg-red-100 rounded-full flex items-center justify-center">
                <UserIcon class="w-6 h-6 text-red-600" />
              </div>
              <div>
                <p class="font-semibold text-gray-900">{{ revocacion.hermano_nombre }}</p>
                <p class="text-sm text-gray-600">{{ revocacion.hermano_cuadrilla }}</p>
              </div>
            </div>
            
            <div class="space-y-3 text-sm">
              <div class="flex justify-between">
                <span class="text-gray-600">Estado:</span>
                <span class="font-medium">{{ revocacion.hermano_estado }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Categoría:</span>
                <span class="font-medium">{{ revocacion.hermano_categoria }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Antigüedad:</span>
                <span class="font-medium">{{ revocacion.hermano_antiguedad }} años</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Sanciones previas:</span>
                <span class="font-medium">{{ revocacion.hermano_sanciones_previas }}</span>
              </div>
            </div>
          </div>

          <!-- Estado de la Solicitud -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-lg font-bold text-gray-900 mb-4">📊 Estado de la Solicitud</h3>
            
            <div class="space-y-3">
              <div class="flex justify-between items-center">
                <span class="text-gray-600">Estado:</span>
                <span :class="['px-2 py-1 rounded text-sm font-medium', getEstadoRevocacionBadgeClass(revocacion.estado)]">
                  {{ getEstadoRevocacionLabel(revocacion.estado) }}
                </span>
              </div>
              
              <div class="flex justify-between items-center">
                <span class="text-gray-600">Días pendientes:</span>
                <span class="font-medium">{{ calcularDiasPendientes() }} días</span>
              </div>
              
              <div class="flex justify-between items-center">
                <span class="text-gray-600">Prioridad:</span>
                <span class="font-medium" :class="getPrioridadColor(revocacion.prioridad)">
                  {{ getPrioridadLabel(revocacion.prioridad) }}
                </span>
              </div>
              
              <div class="flex justify-between items-center">
                <span class="text-gray-600">Comentarios:</span>
                <span class="font-medium">{{ revocacion.comentarios.length }}</span>
              </div>
            </div>
          </div>

          <!-- Acciones Rápidas -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-lg font-bold text-gray-900 mb-4">🚀 Acciones Rápidas</h3>
            
            <div class="space-y-3">
              <button 
                v-if="revocacion.estado === 'pendiente'"
                @click="evaluarRevocacion"
                class="w-full px-4 py-3 bg-green-50 text-green-700 rounded-xl hover:bg-green-100 border border-green-200 text-left transition-all font-medium"
              >
                <div class="flex items-center gap-3">
                  <div class="w-8 h-8 bg-green-600 rounded-lg flex items-center justify-center text-white">
                    <CheckIcon class="w-4 h-4" />
                  </div>
                  <div>
                    <div class="font-semibold">Evaluar Solicitud</div>
                    <div class="text-sm opacity-75">Tomar decisión sobre la revocación</div>
                  </div>
                </div>
              </button>
              
              <button 
                @click="contactarSolicitante"
                class="w-full px-4 py-3 bg-blue-50 text-blue-700 rounded-xl hover:bg-blue-100 border border-blue-200 text-left transition-all font-medium"
              >
                <div class="flex items-center gap-3">
                  <div class="w-8 h-8 bg-blue-600 rounded-lg flex items-center justify-center text-white">
                    <PhoneIcon class="w-4 h-4" />
                  </div>
                  <div>
                    <div class="font-semibold">Contactar Solicitante</div>
                    <div class="text-sm opacity-75">Solicitar información adicional</div>
                  </div>
                </div>
              </button>
              
              <button 
                @click="generarReporteRevocacion"
                class="w-full px-4 py-3 bg-red-50 text-red-700 rounded-xl hover:bg-red-100 border border-red-200 text-left transition-all font-medium"
              >
                <div class="flex items-center gap-3">
                  <div class="w-8 h-8 bg-red-600 rounded-lg flex items-center justify-center text-white">
                    <DocumentChartBarIcon class="w-4 h-4" />
                  </div>
                  <div>
                    <div class="font-semibold">Generar Reporte</div>
                    <div class="text-sm opacity-75">Crear informe de la solicitud</div>
                  </div>
                </div>
              </button>
              
              <button 
                @click="notificarDecision"
                class="w-full px-4 py-3 bg-yellow-50 text-yellow-700 rounded-xl hover:bg-yellow-100 border border-yellow-200 text-left transition-all font-medium"
              >
                <div class="flex items-center gap-3">
                  <div class="w-8 h-8 bg-yellow-600 rounded-lg flex items-center justify-center text-white">
                    <BellIcon class="w-4 h-4" />
                  </div>
                  <div>
                    <div class="font-semibold">Notificar Decisión</div>
                    <div class="text-sm opacity-75">Informar al hermano sobre el resultado</div>
                  </div>
                </div>
              </button>
            </div>
          </div>

          <!-- Historial de Sanciones -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-lg font-bold text-gray-900 mb-4">📝 Historial de Sanciones</h3>
            
            <div class="space-y-2 text-sm">
              <div 
                v-for="sancion in revocacion.historial_sanciones" 
                :key="sancion.id"
                class="flex justify-between items-center p-2 hover:bg-gray-50 rounded"
              >
                <div>
                  <p class="font-medium">{{ sancion.tipo }}</p>
                  <p class="text-gray-500 text-xs">{{ formatFecha(sancion.fecha) }}</p>
                </div>
                <span :class="['px-2 py-1 rounded text-xs', sancion.estado === 'completada' ? 'bg-green-100 text-green-800' : 'bg-yellow-100 text-yellow-800']">
                  {{ sancion.estado }}
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'

// Iconos
import {
  UserIcon,
  CalendarIcon,
  DocumentChartBarIcon,
  CheckIcon,
  XMarkIcon,
  DocumentIcon,
  PhoneIcon,
  BellIcon
} from '@heroicons/vue/24/outline'

// Estado
const nuevoComentario = ref('')

// Datos simulados
const revocacion = ref({
  id: '1',
  motivo: 'Error en la aplicación de la sanción, el hermano no estaba presente en el evento reportado y cuenta con testigos que pueden confirmar su ausencia.',
  argumentos: 'Presento testigos y evidencia de que me encontraba fuera de la ciudad durante la fecha del incidente reportado. Adjunto boletos de viaje y reservas de hotel como comprobante.',
  hermano_nombre: 'Juan Pérez Rodríguez',
  hermano_cuadrilla: 'CDR-15',
  hermano_estado: 'Activo',
  hermano_categoria: 'Cargador',
  hermano_antiguedad: 5,
  hermano_sanciones_previas: 2,
  solicitante_nombre: 'Juan Pérez Rodríguez',
  solicitante_telefono: '+51 987 654 321',
  solicitante_email: 'juan.perez@email.com',
  sancion_tipo: 'Amonestación escrita',
  sancion_descripcion: 'Sanción por conducta inapropiada durante ceremonia principal',
  sancion_fecha_inicio: '2024-01-20',
  sancion_fecha_fin: '2024-02-20',
  sancion_id: '1',
  fecha_solicitud: '2024-01-25',
  estado: 'pendiente',
  prioridad: 'alta',
  evidencia_adjunta: true,
  evidencia_nombre: 'comprobante_viaje.pdf',
  decision_justificacion: '',
  evaluador_nombre: '',
  fecha_evaluacion: '',
  condiciones_aprobacion: '',
  comentarios: [
    {
      id: '1',
      usuario_nombre: 'Fiscalizador Principal',
      usuario_rol: 'Fiscalizador',
      fecha: '2024-01-26',
      texto: 'Se ha verificado la documentación presentada y se procederá con la evaluación formal de la solicitud.'
    }
  ],
  historial_sanciones: [
    {
      id: '1',
      tipo: 'Amonestación verbal',
      fecha: '2023-06-15',
      estado: 'completada'
    },
    {
      id: '2',
      tipo: 'Amonestación escrita',
      fecha: '2023-11-20',
      estado: 'completada'
    }
  ]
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
  if (!fecha) return 'No evaluada'
  return new Date(fecha).toLocaleDateString('es-ES')
}

const calcularDiasPendientes = () => {
  const solicitud = new Date(revocacion.value.fecha_solicitud)
  const hoy = new Date()
  const diffTime = Math.abs(hoy.getTime() - solicitud.getTime())
  return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
}

const evaluarRevocacion = () => {
  navigateTo(`/fiscalizacion/revocaciones/${revocacion.value.id}/evaluar`)
}

const verSancionRelacionada = () => {
  navigateTo(`/fiscalizacion/sanciones/${revocacion.value.sancion_id}`)
}

const descargarEvidencia = () => {
  console.log('Descargando evidencia:', revocacion.value.evidencia_nombre)
  // Implementar descarga
}

const contactarSolicitante = () => {
  console.log('Contactando al solicitante:', revocacion.value.solicitante_nombre)
  // Implementar contacto
}

const generarReporteRevocacion = () => {
  console.log('Generando reporte de revocación:', revocacion.value.id)
  // Implementar generación de reporte
}

const notificarDecision = () => {
  console.log('Notificando decisión al hermano:', revocacion.value.hermano_nombre)
  // Implementar notificación
}

const agregarComentario = () => {
  if (!nuevoComentario.value.trim()) return
  
  const nuevoComentarioObj = {
    id: (revocacion.value.comentarios.length + 1).toString(),
    usuario_nombre: 'Fiscalizador Actual',
    usuario_rol: 'Fiscalizador',
    fecha: new Date().toISOString().split('T')[0],
    texto: nuevoComentario.value
  }
  
  revocacion.value.comentarios.push(nuevoComentarioObj)
  nuevoComentario.value = ''
  
  console.log('Comentario agregado:', nuevoComentarioObj)
}

const navigateTo = (path: string) => {
  // Implementar navegación según el router
  console.log('Navegando a:', path)
}

onMounted(() => {
  console.log('Detalle de revocación cargado:', revocacion.value.id)
})
</script>