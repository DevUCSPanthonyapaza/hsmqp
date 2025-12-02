<template>
  <div v-if="visible" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
    <div class="bg-white rounded-2xl max-w-6xl w-full max-h-[95vh] overflow-hidden flex flex-col">
      <!-- Header -->
      <div class="flex justify-between items-center p-6 border-b border-gray-200 bg-gradient-to-r from-purple-50 to-orange-50">
        <div>
          <h2 class="text-2xl font-bold text-gray-900">Vista Previa del Reporte Documental</h2>
          <p class="text-gray-600 mt-1">Resumen completo del proceso documentario</p>
        </div>
        <button 
          @click="$emit('close')"
          class="text-gray-400 hover:text-gray-600 transition-colors p-2 hover:bg-white rounded-lg"
        >
          <XMarkIcon class="w-6 h-6" />
        </button>
      </div>
      
      <!-- Content -->
      <div class="flex-1 overflow-y-auto p-6">
        <div id="reporte-content" class="bg-white p-8 max-w-4xl mx-auto border border-gray-200 rounded-lg">
          <!-- Encabezado -->
          <div class="text-center mb-8 border-b-2 border-purple-600 pb-6">
            <div class="flex justify-between items-center mb-4">
              <div class="text-left">
                <h1 class="text-3xl font-bold text-purple-600 mb-2">REPORTE DOCUMENTAL</h1>
                <h2 class="text-2xl font-semibold text-gray-800">{{ documento.titulo }}</h2>
                <p class="text-gray-600 mt-2">Sistema de Gestión Documental - {{ formatFecha(new Date().toISOString()) }}</p>
              </div>
              <div class="text-right">
                <div class="text-4xl font-bold text-purple-600">{{ documento.progreso_porcentaje || 0 }}%</div>
                <div class="text-sm text-gray-600">Progreso Total</div>
              </div>
            </div>
          </div>
          
          <!-- Información General -->
          <div class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              📋 Información General del Documento
            </h3>
            <div class="grid grid-cols-2 gap-6">
              <div class="space-y-3">
                <div>
                  <strong class="text-gray-700">Folio:</strong> {{ documento.folio || 'Sin folio' }}
                </div>
                <div>
                  <strong class="text-gray-700">Tipo de Documento:</strong> {{ documento.tipo_documento?.nombre || 'No especificado' }}
                </div>
                <div>
                  <strong class="text-gray-700">Solicitante:</strong> {{ documento.solicitante?.nombre || 'No especificado' }}
                </div>
                <div>
                  <strong class="text-gray-700">Prioridad:</strong>
                  <span :class="['ml-2 px-2 py-1 rounded text-xs font-medium capitalize', getPrioridadBadgeClass(documento.prioridad)]">
                    {{ documento.prioridad }}
                  </span>
                </div>
              </div>
              <div class="space-y-3">
                <div>
                  <strong class="text-gray-700">Estado:</strong>
                  <span :class="['ml-2 px-2 py-1 rounded text-xs font-medium', getEstadoBadgeClass(documento.estado)]">
                    {{ getEstadoLabel(documento.estado) }}
                  </span>
                </div>
                <div>
                  <strong class="text-gray-700">Fecha de Creación:</strong> {{ formatFecha(documento.created_at) }}
                </div>
                <div>
                  <strong class="text-gray-700">Última Actualización:</strong> {{ formatFecha(documento.updated_at) }}
                </div>
                <div>
                  <strong class="text-gray-700">Responsable Actual:</strong> {{ documento.usuario_asignado?.nombre || 'No asignado' }}
                </div>
              </div>
            </div>
          </div>

          <!-- Barra de Progreso -->
          <div class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              📊 Progreso del Proceso
            </h3>
            <div class="space-y-4">
              <div>
                <div class="flex justify-between text-sm text-gray-600 mb-2">
                  <span>Progreso General</span>
                  <span>{{ getDiasTranscurridos() }} días transcurridos</span>
                </div>
                <div class="w-full bg-gray-200 rounded-full h-4">
                  <div 
                    class="h-4 rounded-full transition-all duration-500 bg-gradient-to-r from-purple-600 to-orange-500"
                    :style="{ width: `${documento.progreso_porcentaje || 0}%` }"
                  ></div>
                </div>
              </div>
            </div>
          </div>

          <!-- Gestión por Pasos -->
          <div class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              🚀 Gestión por Pasos
            </h3>
            <div class="space-y-4">
              <div 
                v-for="(paso, index) in pasosConAnexos" 
                :key="paso.id"
                class="border border-gray-200 rounded-lg p-4"
                :class="getClaseEstadoPaso(paso.estado)"
              >
                <div class="flex justify-between items-start mb-3">
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 rounded-full flex items-center justify-center text-white font-bold text-sm"
                         :class="getClaseNumeroPaso(paso.estado)">
                      {{ index + 1 }}
                    </div>
                    <div>
                      <h4 class="font-semibold text-gray-900">{{ paso.nombre }}</h4>
                      <p class="text-gray-600 text-sm mt-1">{{ paso.descripcion }}</p>
                    </div>
                  </div>
                  <span class="px-3 py-1 rounded-full text-xs font-medium"
                        :class="getClaseEstadoPasoLabel(paso.estado)">
                    {{ getEstadoPasoLabel(paso.estado) }}
                  </span>
                </div>
                
                <!-- Información del Paso -->
                <div class="grid grid-cols-3 gap-4 text-sm text-gray-600 mt-3">
                  <div>
                    <strong>Responsable:</strong> {{ paso.responsable }}
                  </div>
                  <div v-if="paso.fechaInicio">
                    <strong>Iniciado:</strong> {{ formatFecha(paso.fechaInicio) }}
                  </div>
                  <div v-if="paso.fechaCompletado">
                    <strong>Completado:</strong> {{ formatFecha(paso.fechaCompletado) }}
                  </div>
                </div>

                <!-- Documentos del Paso -->
                <div v-if="paso.documentos && paso.documentos.length > 0" class="mt-4">
                  <h5 class="font-semibold text-gray-700 mb-2">Documentos Adjuntos:</h5>
                  <div class="space-y-2">
                    <div 
                      v-for="doc in paso.documentos" 
                      :key="doc.id"
                      class="flex justify-between items-center p-2 bg-gray-50 rounded text-xs"
                    >
                      <span class="font-medium">{{ doc.nombre }}</span>
                      <span :class="['px-2 py-1 rounded text-xs', getClaseEstadoDocumentoLabel(doc.estado)]">
                        {{ getEstadoDocumentoLabel(doc.estado) }}
                      </span>
                    </div>
                  </div>
                </div>

                <!-- Comentarios del Paso -->
                <div v-if="paso.comentarios && paso.comentarios.length > 0" class="mt-4">
                  <h5 class="font-semibold text-gray-700 mb-2">Comentarios ({{ paso.comentarios.length }}):</h5>
                  <div class="space-y-2 max-h-32 overflow-y-auto">
                    <div 
                      v-for="comentario in paso.comentarios.slice(0, 3)" 
                      :key="comentario.id"
                      class="text-xs p-2 bg-white border border-gray-200 rounded"
                    >
                      <div class="flex justify-between">
                        <strong>{{ comentario.usuario }}</strong>
                        <span class="text-gray-500">{{ formatFechaRelativa(comentario.fecha) }}</span>
                      </div>
                      <p class="mt-1 text-gray-600">{{ comentario.texto }}</p>
                    </div>
                    <div v-if="paso.comentarios.length > 3" class="text-center text-xs text-gray-500">
                      + {{ paso.comentarios.length - 3 }} comentarios más...
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Resumen Estadístico -->
          <div class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              📈 Resumen Estadístico
            </h3>
            <div class="grid grid-cols-4 gap-4 text-center">
              <div class="bg-purple-50 p-4 rounded-lg border border-purple-200">
                <div class="text-2xl font-bold text-purple-600">{{ pasosConAnexos.length }}</div>
                <div class="text-sm text-purple-700">Total de Pasos</div>
              </div>
              <div class="bg-green-50 p-4 rounded-lg border border-green-200">
                <div class="text-2xl font-bold text-green-600">{{ pasosCompletados }}</div>
                <div class="text-sm text-green-700">Pasos Completados</div>
              </div>
              <div class="bg-blue-50 p-4 rounded-lg border border-blue-200">
                <div class="text-2xl font-bold text-blue-600">{{ totalDocumentos }}</div>
                <div class="text-sm text-blue-700">Documentos Adjuntos</div>
              </div>
              <div class="bg-orange-50 p-4 rounded-lg border border-orange-200">
                <div class="text-2xl font-bold text-orange-600">{{ totalComentarios }}</div>
                <div class="text-sm text-orange-700">Comentarios</div>
              </div>
            </div>
          </div>

          <!-- Información Adicional -->
          <div v-if="documento.campos && Object.keys(documento.campos).length > 0" class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              📝 Información Adicional
            </h3>
            <div class="grid grid-cols-2 gap-4">
              <div 
                v-for="(campo, clave) in documento.campos" 
                :key="clave"
                class="border border-gray-200 rounded p-3"
              >
                <strong class="text-gray-700 block mb-1">{{ campo.label || clave }}</strong>
                <span class="text-gray-600">{{ campo.valor || 'No especificado' }}</span>
              </div>
            </div>
          </div>

          <!-- Historial Reciente -->
          <div v-if="documento.historial && documento.historial.length > 0" class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              📋 Historial Reciente
            </h3>
            <div class="space-y-3">
              <div 
                v-for="actividad in documento.historial.slice(0, 5)" 
                :key="actividad.id"
                class="flex gap-3 text-sm"
              >
                <div class="w-2 h-2 bg-purple-500 rounded-full mt-2 flex-shrink-0"></div>
                <div class="flex-1">
                  <div class="flex justify-between">
                    <strong class="text-gray-700">{{ actividad.accion }}</strong>
                    <span class="text-gray-500">{{ formatFechaRelativa(actividad.fecha) }}</span>
                  </div>
                  <p class="text-gray-600 mt-1">{{ actividad.comentarios || 'Sin comentarios' }}</p>
                  <div class="text-xs text-gray-500 mt-1">
                    Por: {{ actividad.usuario?.nombre || 'Usuario desconocido' }}
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Pie de Página -->
          <div class="border-t border-gray-300 pt-6 mt-8 text-center text-gray-500 text-sm">
            <p>Reporte generado el {{ formatFecha(new Date().toISOString()) }}</p>
            <p>Por: {{ usuario.nombre }} ({{ usuario.rol?.nombre || 'Sistema' }})</p>
            <p class="mt-2">Sistema de Gestión Documental - Hermandad del Señor de los Milagros</p>
            <p class="text-xs mt-1">Todos los derechos reservados</p>
          </div>
        </div>
      </div>
      
      <!-- Footer -->
      <div class="flex justify-end gap-3 p-6 border-t border-gray-200 bg-gray-50">
        <button 
          @click="$emit('close')"
          class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
        >
          Cancelar
        </button>
        <button 
          @click="$emit('download-pdf')"
          :disabled="generandoPDF"
          class="px-4 py-2 bg-gradient-to-r from-purple-600 to-orange-500 text-white rounded-lg hover:from-purple-700 hover:to-orange-600 transition-colors font-medium flex items-center gap-2"
        >
          <ArrowDownTrayIcon v-if="!generandoPDF" class="w-4 h-4" />
          <div v-else class="animate-spin rounded-full h-4 w-4 border-b-2 border-white"></div>
          {{ generandoPDF ? 'Generando PDF...' : 'Descargar PDF' }}
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { XMarkIcon, ArrowDownTrayIcon } from '@heroicons/vue/24/outline'
import { computed } from 'vue'

interface Props {
  visible: boolean
  documento: any
  usuario: any
  generandoPDF: boolean
}

const props = defineProps<Props>()
const emit = defineEmits<{
  close: []
  'download-pdf': []
}>()

// Computed properties
const pasosConAnexos = computed(() => {
  if (!props.documento?.pasos_documento) return []
  
  return props.documento.pasos_documento.map((paso: any) => {
    return {
      ...paso,
      documentos: paso.documentos || [],
      comentarios: paso.comentarios || []
    }
  })
})

const pasosCompletados = computed(() => {
  return pasosConAnexos.value.filter((paso: any) => 
    paso.estado === 'completado' || paso.estado === 'aprobado'
  ).length
})

const totalDocumentos = computed(() => {
  return pasosConAnexos.value.reduce((total: number, paso: any) => {
    return total + (paso.documentos?.length || 0)
  }, 0)
})

const totalComentarios = computed(() => {
  return pasosConAnexos.value.reduce((total: number, paso: any) => {
    return total + (paso.comentarios?.length || 0)
  }, 0)
})

// Métodos de utilidad
const formatFecha = (fecha: string) => {
  if (!fecha) return 'No disponible'
  return new Date(fecha).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const formatFechaRelativa = (fecha: string) => {
  if (!fecha) return 'No disponible'
  const ahora = new Date()
  const fechaObj = new Date(fecha)
  const diffMs = ahora.getTime() - fechaObj.getTime()
  const diffMinutos = Math.floor(diffMs / (1000 * 60))
  const diffHoras = Math.floor(diffMs / (1000 * 60 * 60))
  const diffDias = Math.floor(diffMs / (1000 * 60 * 60 * 24))

  if (diffMinutos < 1) return 'Ahora mismo'
  if (diffMinutos < 60) return `Hace ${diffMinutos} minuto${diffMinutos !== 1 ? 's' : ''}`
  if (diffHoras < 24) return `Hace ${diffHoras} hora${diffHoras !== 1 ? 's' : ''}`
  if (diffDias < 7) return `Hace ${diffDias} día${diffDias !== 1 ? 's' : ''}`
  
  return formatFecha(fecha)
}

const getDiasTranscurridos = () => {
  if (!props.documento?.fecha_solicitud) return 0
  const fechaInicio = new Date(props.documento.fecha_solicitud)
  const hoy = new Date()
  const diffTime = Math.abs(hoy.getTime() - fechaInicio.getTime())
  return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
}

const getEstadoLabel = (estado: string) => {
  const estados: Record<string, string> = {
    borrador: 'Borrador',
    en_proceso: 'En Proceso',
    en_revision: 'En Revisión',
    aprobado: 'Aprobado',
    rechazado: 'Rechazado',
    completado: 'Completado',
    cancelado: 'Cancelado',
    archivado: 'Archivado'
  }
  return estados[estado] || estado
}

const getEstadoPasoLabel = (estado: string) => {
  const estados: Record<string, string> = {
    completado: 'Completado',
    en_progreso: 'En Progreso',
    pendiente: 'Pendiente',
    rechazado: 'Rechazado',
    observado: 'Observado',
    aprobado: 'Aprobado',
    en_revision: 'En Revisión',
    corregido: 'Corregido'
  }
  return estados[estado] || estado
}

const getEstadoDocumentoLabel = (estado: string) => {
  const estados: Record<string, string> = {
    pendiente: 'Pendiente',
    subido: 'Subido',
    revisado: 'Revisado',
    aprobado: 'Aprobado',
    rechazado: 'Rechazado'
  }
  return estados[estado] || estado
}

const getEstadoBadgeClass = (estado: string) => {
  const clases: Record<string, string> = {
    aprobado: 'bg-green-100 text-green-800',
    en_proceso: 'bg-blue-100 text-blue-800',
    en_revision: 'bg-yellow-100 text-yellow-800',
    rechazado: 'bg-red-100 text-red-800',
    archivado: 'bg-purple-100 text-purple-800',
    cancelado: 'bg-red-100 text-red-800',
    borrador: 'bg-gray-100 text-gray-800'
  }
  return clases[estado] || 'bg-gray-100 text-gray-800'
}

const getPrioridadBadgeClass = (prioridad: string) => {
  const clases: Record<string, string> = {
    baja: 'bg-green-100 text-green-800',
    media: 'bg-yellow-100 text-yellow-800',
    alta: 'bg-orange-100 text-orange-800',
    urgente: 'bg-red-100 text-red-800'
  }
  return clases[prioridad] || 'bg-gray-100 text-gray-800'
}

const getClaseEstadoPaso = (estado: string) => {
  const clases: Record<string, string> = {
    completado: 'border-green-200 bg-green-50',
    en_progreso: 'border-blue-200 bg-blue-50',
    pendiente: 'border-gray-200 bg-white',
    rechazado: 'border-red-200 bg-red-50',
    observado: 'border-yellow-200 bg-yellow-50',
    aprobado: 'border-green-200 bg-green-50',
    en_revision: 'border-blue-200 bg-blue-100',
    corregido: 'border-purple-200 bg-purple-50'
  }
  return clases[estado] || 'border-gray-200 bg-white'
}

const getClaseNumeroPaso = (estado: string) => {
  const clases: Record<string, string> = {
    completado: 'bg-green-500',
    en_progreso: 'bg-blue-500',
    pendiente: 'bg-gray-400',
    rechazado: 'bg-red-500',
    observado: 'bg-yellow-500',
    aprobado: 'bg-green-500',
    en_revision: 'bg-blue-500',
    corregido: 'bg-purple-500'
  }
  return clases[estado] || 'bg-gray-400'
}

const getClaseEstadoPasoLabel = (estado: string) => {
  const clases: Record<string, string> = {
    completado: 'bg-green-100 text-green-800',
    en_progreso: 'bg-blue-100 text-blue-800',
    pendiente: 'bg-gray-100 text-gray-800',
    rechazado: 'bg-red-100 text-red-800',
    observado: 'bg-yellow-100 text-yellow-800',
    aprobado: 'bg-green-100 text-green-800',
    en_revision: 'bg-blue-100 text-blue-800',
    corregido: 'bg-purple-100 text-purple-800'
  }
  return clases[estado] || 'bg-gray-100 text-gray-800'
}

const getClaseEstadoDocumentoLabel = (estado: string) => {
  const clases: Record<string, string> = {
    aprobado: 'bg-green-100 text-green-800',
    subido: 'bg-blue-100 text-blue-800',
    revisado: 'bg-yellow-100 text-yellow-800',
    pendiente: 'bg-gray-100 text-gray-600',
    rechazado: 'bg-red-100 text-red-800'
  }
  return clases[estado] || 'bg-gray-100 text-gray-600'
}
</script>

<style scoped>
#reporte-content {
  font-family: 'Helvetica', 'Arial', sans-serif;
  line-height: 1.6;
}

@media print {
  #reporte-content {
    margin: 0;
    padding: 0;
  }
}
</style>