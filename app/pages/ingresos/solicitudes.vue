<template>
  <div class="min-h-screen bg-gray-50 p-6">
    <!-- Header -->
    <div class="mb-8">
      <div class="flex justify-between items-center">
        <div>
          <h1 class="text-2xl font-semibold text-gray-900">Solicitudes de Aprobación</h1>
          <p class="text-gray-600 mt-1">Revisar y aprobar solicitudes de pagos especiales</p>
        </div>
        <div class="flex gap-3">
          <NuxtLink
            to="/ingresos"
            class="bg-gray-600 hover:bg-gray-700 text-white px-6 py-3 rounded-lg font-medium transition-colors shadow-sm flex items-center gap-2"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path>
            </svg>
            Volver a Ingresos
          </NuxtLink>
        </div>
      </div>
    </div>

    <!-- Filtros -->
    <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6 mb-8">
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
          <select
            v-model="filtros.estado"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="">Todos</option>
            <option value="pendiente">Pendientes</option>
            <option value="aprobado">Aprobados</option>
            <option value="rechazado">Rechazados</option>
          </select>
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Tipo</label>
          <select
            v-model="filtros.tipo"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="">Todos</option>
            <option value="individual">Individual</option>
            <option value="grupo">Grupal</option>
          </select>
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Fecha Inicio</label>
          <input
            v-model="filtros.fechaInicio"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Fecha Fin</label>
          <input
            v-model="filtros.fechaFin"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>
      </div>
      
      <div class="flex justify-end gap-3 mt-4">
        <button
          @click="limpiarFiltros"
          class="text-gray-700 font-semibold py-2 px-4 rounded-lg hover:bg-gray-100 transition-colors"
        >
          Limpiar
        </button>
        <button
          @click="cargarSolicitudes"
          class="bg-purple-600 hover:bg-purple-700 text-white font-bold py-2 px-4 rounded-lg shadow-md transition-colors flex items-center gap-2"
        >
          <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 4a1 1 0 011-1h16a1 1 0 011 1v2.586a1 1 0 01-.293.707l-6.414 6.414a1 1 0 00-.293.707V17l-4 4v-6.586a1 1 0 00-.293-.707L3.293 7.207A1 1 0 013 6.5V4z"></path>
          </svg>
          Filtrar
        </button>
      </div>
    </div>

    <!-- Estadísticas Rápidas -->
    <div class="grid grid-cols-1 sm:grid-cols-3 gap-6 mb-8">
      <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
        <div class="flex items-center justify-between">
          <h3 class="text-sm font-medium text-gray-600 uppercase">Pendientes</h3>
          <div class="w-10 h-10 bg-yellow-100 rounded-lg flex items-center justify-center">
            <svg class="w-5 h-5 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
            </svg>
          </div>
        </div>
        <p class="text-2xl font-bold text-gray-900 mt-2">{{ estadisticas.pendientes }}</p>
        <p class="text-sm text-gray-500 mt-1">Esperando revisión</p>
      </div>

      <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
        <div class="flex items-center justify-between">
          <h3 class="text-sm font-medium text-gray-600 uppercase">Aprobadas</h3>
          <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
            <svg class="w-5 h-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
            </svg>
          </div>
        </div>
        <p class="text-2xl font-bold text-gray-900 mt-2">{{ estadisticas.aprobadas }}</p>
        <p class="text-sm text-gray-500 mt-1">Este mes</p>
      </div>

      <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
        <div class="flex items-center justify-between">
          <h3 class="text-sm font-medium text-gray-600 uppercase">Rechazadas</h3>
          <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
            <svg class="w-5 h-5 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
            </svg>
          </div>
        </div>
        <p class="text-2xl font-bold text-gray-900 mt-2">{{ estadisticas.rechazadas }}</p>
        <p class="text-sm text-gray-500 mt-1">Este mes</p>
      </div>
    </div>

    <!-- Lista de Solicitudes -->
    <div class="bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden">
      <!-- Loading state -->
      <div v-if="loading" class="p-8 text-center">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-purple-600 mx-auto mb-2"></div>
        <p class="text-gray-600">Cargando solicitudes...</p>
      </div>

      <!-- Empty state -->
      <div v-else-if="solicitudes.length === 0" class="p-8 text-center">
        <svg class="w-12 h-12 mx-auto mb-4 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
        </svg>
        <h3 class="text-lg font-medium text-gray-900 mb-2">No hay solicitudes</h3>
        <p class="text-gray-600 mb-4">No se encontraron solicitudes con los filtros aplicados</p>
      </div>

      <!-- Lista con datos -->
      <div v-else class="divide-y divide-gray-200">
        <div 
          v-for="solicitud in solicitudes" 
          :key="solicitud.id"
          class="p-6 hover:bg-gray-50 transition-colors"
        >
          <div class="flex items-start justify-between">
            <div class="flex-1">
              <!-- Header de la solicitud -->
              <div class="flex items-center gap-3 mb-3">
                <div class="flex items-center gap-2">
                  <div 
                    class="w-3 h-3 rounded-full"
                    :class="{
                      'bg-yellow-500': solicitud.estado === 'pendiente',
                      'bg-green-500': solicitud.estado === 'aprobado',
                      'bg-red-500': solicitud.estado === 'rechazado'
                    }"
                  ></div>
                  <span class="text-sm font-medium text-gray-900">
                    {{ solicitud.tipo === 'individual' ? 'Solicitud Individual' : 'Solicitud Grupal' }}
                  </span>
                </div>
                <span 
                  class="px-2 py-1 text-xs font-semibold rounded-full"
                  :class="{
                    'text-yellow-800 bg-yellow-100': solicitud.estado === 'pendiente',
                    'text-green-800 bg-green-100': solicitud.estado === 'aprobado',
                    'text-red-800 bg-red-100': solicitud.estado === 'rechazado'
                  }"
                >
                  {{ solicitud.estado }}
                </span>
                <span class="text-sm text-gray-500">
                  {{ formatearFecha(solicitud.fecha_solicitud) }}
                </span>
              </div>

              <!-- Información del solicitante -->
              <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
                <div>
                  <h4 class="text-sm font-medium text-gray-700 mb-2">Información del Solicitante</h4>
                  <div class="space-y-1 text-sm">
                    <p><span class="font-medium">Solicitante:</span> {{ solicitud.solicitante_nombre }}</p>
                    <p><span class="font-medium">Documento:</span> {{ solicitud.solicitante_documento }}</p>
                    <p><span class="font-medium">Tipo de Operación:</span> {{ solicitud.tipo_operacion }}</p>
                  </div>
                </div>

                <div>
                  <h4 class="text-sm font-medium text-gray-700 mb-2">Detalles de la Solicitud</h4>
                  <div class="space-y-1 text-sm">
                    <p><span class="font-medium">Justificación:</span> {{ solicitud.justificacion }}</p>
                    <p><span class="font-medium">Monto:</span> {{ formatearMoneda(solicitud.monto_total) }}</p>
                    <p v-if="solicitud.hermanos_afectados" class="text-purple-600 font-medium">
                      {{ solicitud.hermanos_afectados.length }} hermano(s) afectado(s)
                    </p>
                  </div>
                </div>
              </div>

              <!-- Lista de hermanos (para solicitudes grupales) -->
              <div v-if="solicitud.tipo === 'grupo' && solicitud.hermanos_afectados" class="mb-4">
                <h4 class="text-sm font-medium text-gray-700 mb-2">Hermanos Incluidos</h4>
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-2">
                  <div 
                    v-for="hermano in solicitud.hermanos_afectados.slice(0, 6)" 
                    :key="hermano.id"
                    class="bg-gray-50 rounded-lg p-2 text-sm"
                  >
                    <p class="font-medium">{{ hermano.nombre }}</p>
                    <p class="text-gray-600 text-xs">{{ hermano.documento }}</p>
                  </div>
                  <div v-if="solicitud.hermanos_afectados.length > 6" class="bg-gray-50 rounded-lg p-2 text-sm text-center">
                    <p class="text-gray-600">+{{ solicitud.hermanos_afectados.length - 6 }} más</p>
                  </div>
                </div>
              </div>

              <!-- Comentarios de aprobación/rechazo -->
              <div v-if="solicitud.estado !== 'pendiente'" class="bg-blue-50 border border-blue-200 rounded-lg p-3">
                <div class="flex items-start gap-2">
                  <svg class="w-4 h-4 text-blue-600 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                  </svg>
                  <div>
                    <p class="text-sm font-medium text-blue-900">
                      {{ solicitud.estado === 'aprobado' ? 'Aprobado por' : 'Rechazado por' }}: 
                      {{ solicitud.revisor_nombre }}
                    </p>
                    <p v-if="solicitud.comentarios_revisor" class="text-sm text-blue-700 mt-1">
                      {{ solicitud.comentarios_revisor }}
                    </p>
                    <p class="text-xs text-blue-600 mt-1">
                      {{ formatearFecha(solicitud.fecha_revision) }}
                    </p>
                  </div>
                </div>
              </div>
            </div>

            <!-- Acciones - CORREGIR llamadas a métodos -->
  <div class="ml-6 flex flex-col gap-2" v-if="solicitud.estado === 'pendiente'">
    <button
      @click="aprobarSolicitudHandler(solicitud)" <!-- Cambiado a Handler -->
      class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm font-medium flex items-center gap-2"
    >
      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
      </svg>
      Aprobar
    </button>
    <button
      @click="rechazarSolicitudHandler(solicitud)" <!-- Cambiado a Handler -->
      class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm font-medium flex items-center gap-2"
    >
      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
      </svg>
      Rechazar
    </button>
  </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal de Aprobación/Rechazo -->
    <div v-if="mostrarModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-lg max-w-md w-full">
        <div class="p-6">
          <h3 class="text-lg font-semibold mb-4">
            {{ accionModal === 'aprobar' ? 'Aprobar Solicitud' : 'Rechazar Solicitud' }}
          </h3>
          
          <div class="mb-4">
            <p class="text-sm text-gray-600 mb-2">
              {{ accionModal === 'aprobar' 
                ? '¿Está seguro de aprobar esta solicitud?' 
                : '¿Está seguro de rechazar esta solicitud?' }}
            </p>
            
            <div v-if="accionModal === 'rechazar'" class="mt-4">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Comentarios (opcional)
              </label>
              <textarea
                v-model="comentariosRechazo"
                rows="3"
                placeholder="Explique el motivo del rechazo..."
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-transparent resize-none"
              ></textarea>
            </div>
          </div>
          
          <div class="flex justify-end gap-3">
            <button
              @click="cerrarModal"
              class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
            >
              Cancelar
            </button>
            <button
              @click="confirmarAccion"
              class="px-4 py-2 text-white rounded-lg transition-colors flex items-center gap-2"
              :class="accionModal === 'aprobar' 
                ? 'bg-green-600 hover:bg-green-700' 
                : 'bg-red-600 hover:bg-red-700'"
            >
              {{ accionModal === 'aprobar' ? 'Aprobar' : 'Rechazar' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, reactive, onMounted } from 'vue'
import { useSolicitudesIngreso } from '~/composables/useSolicitudesIngreso'
// Composable
const {
  loading,
  error,
  obtenerSolicitudes,
  aprobarSolicitud,
  rechazarSolicitud,
  obtenerEstadisticas
} = useSolicitudesIngreso()

// Estado
const solicitudes = ref<any[]>([])
const estadisticas = ref({
  pendientes: 0,
  aprobadas: 0,
  rechazadas: 0
})

const filtros = reactive({
  estado: 'pendiente',
  tipo: '',
  fechaInicio: '',
  fechaFin: ''
})

const mostrarModal = ref(false)
const accionModal = ref<'aprobar' | 'rechazar'>('aprobar')
const solicitudSeleccionada = ref<any>(null)
const comentariosRechazo = ref('')

// Métodos

const cargarSolicitudes = async () => {
  try {
    const params: any = {}
    
    if (filtros.estado) params.estado = filtros.estado
    if (filtros.tipo) params.tipo = filtros.tipo
    if (filtros.fechaInicio) params.fecha_inicio = filtros.fechaInicio
    if (filtros.fechaFin) params.fecha_fin = filtros.fechaFin

    const response = await obtenerSolicitudes(params)
    solicitudes.value = response.data
    
    // Cargar estadísticas por separado
    await cargarEstadisticas()
  } catch (err) {
    console.error('Error al cargar solicitudes:', err)
  }
}

const cargarEstadisticas = async () => {
  try {
    const response = await obtenerEstadisticas()
    estadisticas.value = response.data
  } catch (err) {
    console.error('Error al cargar estadísticas:', err)
  }
}

const calcularEstadisticas = () => {
  estadisticas.value = {
    pendientes: solicitudes.value.filter(s => s.estado === 'pendiente').length,
    aprobadas: 12, // Simulado
    rechazadas: 3  // Simulado
  }
}

const limpiarFiltros = () => {
  Object.assign(filtros, {
    estado: 'pendiente',
    tipo: '',
    fechaInicio: '',
    fechaFin: ''
  })
  cargarSolicitudes()
}

const aprobarSolicitudHandler = (solicitud: any) => {
  solicitudSeleccionada.value = solicitud
  accionModal.value = 'aprobar'
  mostrarModal.value = true
}

const rechazarSolicitudHandler = (solicitud: any) => {
  solicitudSeleccionada.value = solicitud
  accionModal.value = 'rechazar'
  comentariosRechazo.value = ''
  mostrarModal.value = true
}

const confirmarAccion = async () => {
  try {
    if (accionModal.value === 'aprobar') {
      await aprobarSolicitud(solicitudSeleccionada.value.id, {
        comentarios: 'Solicitud aprobada'
      })
    } else {
      await rechazarSolicitud(solicitudSeleccionada.value.id, {
        comentarios: comentariosRechazo.value
      })
    }
    
    cerrarModal()
    await cargarSolicitudes()
    
    // Mostrar notificación de éxito
    alert(`Solicitud ${accionModal.value === 'aprobar' ? 'aprobada' : 'rechazada'} correctamente`)
    
  } catch (err) {
    console.error('Error al procesar solicitud:', err)
    alert('Error al procesar la solicitud')
  }
}

const cerrarModal = () => {
  mostrarModal.value = false
  solicitudSeleccionada.value = null
  comentariosRechazo.value = ''
}

// Helpers
const formatearMoneda = (valor: number) => {
  return new Intl.NumberFormat('es-PE', { style: 'currency', currency: 'PEN' }).format(valor || 0)
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return 'N/A'
  const date = new Date(fecha)
  return date.toLocaleDateString('es-PE', { 
    day: '2-digit', 
    month: '2-digit', 
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

// Hook de ciclo de vida
onMounted(() => {
  cargarSolicitudes()
})
</script>