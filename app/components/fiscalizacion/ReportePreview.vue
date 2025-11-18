<template>
  <div v-if="visible" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
    <div class="bg-white rounded-2xl max-w-4xl w-full max-h-[90vh] overflow-hidden flex flex-col">
      <!-- Header -->
      <div class="flex justify-between items-center p-6 border-b border-gray-200">
        <h2 class="text-2xl font-bold text-gray-900">Vista Previa del Reporte</h2>
        <button 
          @click="$emit('close')"
          class="text-gray-400 hover:text-gray-600 transition-colors"
        >
          <XMarkIcon class="w-6 h-6" />
        </button>
      </div>
      
      <!-- Content -->
      <div class="flex-1 overflow-y-auto p-6">
        <div id="reporte-content" class="bg-white p-8 max-w-4xl mx-auto">
          <!-- Encabezado -->
          <div class="text-center mb-8 border-b-2 border-red-600 pb-6">
            <h1 class="text-3xl font-bold text-red-600 mb-2">REPORTE DE CASO</h1>
            <h2 class="text-2xl font-semibold text-gray-800">{{ caso.titulo }}</h2>
            <p class="text-gray-600 mt-2">Sistema de Fiscalización - {{ formatFecha(new Date().toISOString()) }}</p>
          </div>
          
          <!-- Información del Caso -->
          <div class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              Información del Caso
            </h3>
            <div class="grid grid-cols-2 gap-4 text-sm">
              <div>
                <strong class="text-gray-700">Hermano:</strong> {{ caso.hermano_nombre }}
              </div>
              <div>
                <strong class="text-gray-700">Cuadrilla:</strong> {{ caso.hermano_cuadrilla }}
              </div>
              <div>
                <strong class="text-gray-700">Estado:</strong> 
                <span :class="['ml-2 px-2 py-1 rounded text-xs font-medium', getEstadoBadgeClass(caso.estado)]">
                  {{ getEstadoLabel(caso.estado) }}
                </span>
              </div>
              <div>
                <strong class="text-gray-700">Gravedad:</strong>
                <span :class="['ml-2 px-2 py-1 rounded text-xs font-medium', getGravedadBadgeClass(caso.gravedad)]">
                  {{ caso.gravedad?.toUpperCase() }}
                </span>
              </div>
              <div>
                <strong class="text-gray-700">Fecha Reporte:</strong> {{ formatFecha(caso.fecha_reporte) }}
              </div>
              <div>
                <strong class="text-gray-700">Reportado por:</strong> {{ caso.mayordomo_nombre }}
              </div>
            </div>
          </div>
          
          <!-- Descripción -->
          <div class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              Descripción del Caso
            </h3>
            <p class="text-gray-700 leading-relaxed whitespace-pre-line">{{ caso.descripcion }}</p>
          </div>
          
          <!-- Evidencias -->
          <div v-if="caso.evidencias?.length" class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              Evidencias ({{ caso.evidencias.length }})
            </h3>
            <div class="space-y-3">
              <div 
                v-for="(evidencia, index) in caso.evidencias" 
                :key="evidencia.id"
                class="border border-gray-200 rounded-lg p-4"
              >
                <div class="flex justify-between items-start">
                  <div>
                    <h4 class="font-semibold text-gray-900">{{ index + 1 }}. {{ evidencia.nombre_original }}</h4>
                    <p class="text-gray-600 text-sm mt-1">{{ evidencia.descripcion }}</p>
                    <div class="flex items-center gap-4 mt-2 text-xs text-gray-500">
                      <span>Subido por: {{ evidencia.subido_por }}</span>
                      <span>Fecha: {{ formatFecha(evidencia.fecha_subida) }}</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
          
          <!-- Sanciones -->
          <div v-if="caso.sanciones?.length" class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              Sanciones Aplicadas ({{ caso.sanciones.length }})
            </h3>
            <div class="space-y-4">
              <div 
                v-for="(sancion, index) in caso.sanciones" 
                :key="sancion.id"
                class="border-l-4 border-yellow-500 bg-yellow-50 p-4 rounded-r-lg"
              >
                <h4 class="font-semibold text-gray-900">{{ index + 1 }}. {{ sancion.tipo_sancion }}</h4>
                <p class="text-gray-600 text-sm mt-1">{{ sancion.descripcion }}</p>
                <div class="grid grid-cols-2 gap-4 mt-3 text-xs">
                  <div><strong>Estado:</strong> {{ sancion.estado }}</div>
                  <div><strong>Duración:</strong> {{ sancion.duracion_dias }} días</div>
                  <div><strong>Inicio:</strong> {{ formatFecha(sancion.fecha_inicio) }}</div>
                  <div><strong>Fin:</strong> {{ formatFecha(sancion.fecha_fin) }}</div>
                  <div><strong>Aplicada por:</strong> {{ sancion.aplicada_por }}</div>
                </div>
              </div>
            </div>
          </div>
          
          <!-- Seguimientos -->
          <div v-if="caso.seguimientos?.length" class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              Historial de Seguimiento ({{ caso.seguimientos.length }})
            </h3>
            <div class="space-y-4">
              <div 
                v-for="(seguimiento, index) in caso.seguimientos" 
                :key="seguimiento.id"
                class="border border-gray-200 rounded-lg p-4"
              >
                <div class="flex justify-between items-start mb-2">
                  <h4 class="font-semibold text-gray-900">{{ index + 1 }}. {{ seguimiento.accion }}</h4>
                  <span class="text-sm text-gray-500">{{ formatFecha(seguimiento.fecha) }}</span>
                </div>
                <p class="text-gray-600 text-sm">{{ seguimiento.descripcion }}</p>
                <div class="text-xs text-gray-500 mt-2">
                  Registrado por: {{ seguimiento.usuario_nombre }}
                </div>
              </div>
            </div>
          </div>
          
          <!-- Información de Contacto -->
          <div class="mb-8">
            <h3 class="text-xl font-bold text-gray-900 mb-4 border-b border-gray-300 pb-2">
              Información de Contacto
            </h3>
            <div class="grid grid-cols-2 gap-6">
              <div>
                <h4 class="font-semibold text-gray-900 mb-2">Hermano Involucrado</h4>
                <p class="text-gray-700">{{ caso.hermano_nombre }}</p>
                <p class="text-gray-600 text-sm">Cuadrilla: {{ caso.hermano_cuadrilla }}</p>
                <p class="text-gray-600 text-sm">Estado: {{ caso.hermano_estado }}</p>
              </div>
              <div>
                <h4 class="font-semibold text-gray-900 mb-2">Mayordomo Solicitante</h4>
                <p class="text-gray-700">{{ caso.mayordomo_nombre }}</p>
              </div>
            </div>
          </div>
          
          <!-- Pie de Página -->
          <div class="border-t border-gray-300 pt-6 mt-8 text-center text-gray-500 text-sm">
            <p>Reporte generado el {{ formatFecha(new Date().toISOString()) }}</p>
            <p>Por: {{ usuario.nombre }} ({{ usuario.rol.nombre }})</p>
            <p class="mt-2">Sistema de Fiscalización - Todos los derechos reservados</p>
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
          class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors font-medium flex items-center gap-2"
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

interface Props {
  visible: boolean
  caso: any
  usuario: any
  generandoPDF: boolean
}

defineProps<Props>()
const emit = defineEmits<{
  close: []
  'download-pdf': []
}>()

const formatFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const getEstadoBadgeClass = (estado: string) => {
  const classes = {
    'reportado': 'bg-blue-100 text-blue-800',
    'investigacion': 'bg-yellow-100 text-yellow-800',
    'resuelto': 'bg-green-100 text-green-800',
    'archivado': 'bg-gray-100 text-gray-800'
  }
  return classes[estado as keyof typeof classes] || 'bg-gray-100 text-gray-800'
}

const getGravedadBadgeClass = (gravedad: string) => {
  const classes = {
    'baja': 'bg-green-100 text-green-800',
    'media': 'bg-yellow-100 text-yellow-800',
    'alta': 'bg-orange-100 text-orange-800',
    'critica': 'bg-red-100 text-red-800'
  }
  return classes[gravedad as keyof typeof classes] || 'bg-gray-100 text-gray-800'
}

const getEstadoLabel = (estado: string) => {
  const labels = {
    'reportado': 'Reportado',
    'investigacion': 'En Investigación',
    'resuelto': 'Resuelto',
    'archivado': 'Archivado'
  }
  return labels[estado as keyof typeof labels] || estado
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