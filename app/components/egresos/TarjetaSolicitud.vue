<template>
  <div class="flex grid grid-cols-1 lg:items-start lg:justify-between gap-4">
    <!-- Información Principal -->
    <div class="flex-1">
      <!-- Header de la Solicitud -->
      <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between mb-3 gap-2">
        <div class="flex items-center space-x-2">
          <span class="text-base font-bold text-gray-900 truncate max-w-[200px]">
            {{ solicitud.proveedor_nombre || 'Proveedor no especificado' }}
          </span>
        </div>
        <div class="flex items-center space-x-2">
          <span 
            :class="[
              'px-2 py-1 text-xs font-semibold rounded-full border',
              getEstadoClass(solicitud.estado)
            ]"
          >
            {{ getEstadoTexto(solicitud.estado) }}
          </span>
          <span class="text-xs text-gray-500 font-mono bg-gray-50 px-2 py-1 rounded hidden sm:block">
            {{ solicitud.codigo }}
          </span>
        </div>
      </div>
      
      <!-- Información Compacta -->
      <div class="grid grid-cols-2 gap-3 mb-3">
        <div class="space-y-1">
          <div class="text-xs font-medium text-gray-500 uppercase tracking-wide">Tipo</div>
          <div class="text-sm font-semibold text-gray-900 truncate">{{ getTipoGastoTexto(solicitud.tipo_gasto) }}</div>
        </div>
        <div class="space-y-1">
          <div class="text-xs font-medium text-gray-500 uppercase tracking-wide">Monto</div>
          <div class="font-bold text-purple-600">
            {{ getSimboloMoneda(solicitud.moneda) }} {{ formatMonto(solicitud.monto_total) }}
          </div>
        </div>
        <div class="space-y-1">
          <div class="text-xs font-medium text-gray-500 uppercase tracking-wide">Solicitante</div>
          <div class="text-sm font-semibold text-gray-900 truncate">{{ solicitud.solicitante_nombre }}</div>
        </div>
        <div class="space-y-1">
          <div class="text-xs font-medium text-gray-500 uppercase tracking-wide">Fecha</div>
          <div class="text-sm font-semibold text-gray-900">{{ formatFecha(solicitud.fecha_requerida || '') }}</div>
        </div>
      </div>
      
      <!-- Comentarios/Descripción -->
      <div v-if="solicitud.descripcion" class="p-2 bg-blue-50 rounded border border-blue-200 mb-2">
        <div class="text-xs text-blue-700 line-clamp-2">{{ solicitud.descripcion }}</div>
      </div>
      
      <!-- Badges -->
      <div class="flex flex-wrap gap-2">
        <span v-if="solicitud.urgencia" :class="['px-2 py-1 text-xs font-semibold rounded', getUrgenciaClass(solicitud.urgencia)]">
          {{ solicitud.urgencia.charAt(0).toUpperCase() + solicitud.urgencia.slice(1) }}
        </span>
        <span v-if="solicitud.fecha_requerida" class="text-xs" :class="getDiasRestantesClass(solicitud.fecha_requerida)">
          {{ getDiasRestantes(solicitud.fecha_requerida) }}
        </span>
      </div>
    </div>
    
    <!-- Acciones -->
    <div class="flex flex-row lg:flex-col space-x-2 lg:space-x-0 lg:space-y-2 min-w-[140px]">
      <button
        v-if="esMayordomo && (solicitud.estado === 'pendiente' || solicitud.estado === 'en_revision')"
        @click="$emit('aprobar', solicitud.id)"
        :disabled="loading"
        class="flex-1 lg:flex-none px-3 py-2 bg-green-500 text-white rounded-lg text-xs font-semibold hover:bg-green-600 transition-colors flex items-center justify-center shadow-sm hover:shadow-md disabled:opacity-50 disabled:cursor-not-allowed"
        data-tooltip="Aprobar esta solicitud"
      >
        <svg class="w-3 h-3 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
        </svg>
        Aprobar
      </button>
      
      <button
        v-if="esMayordomo && (solicitud.estado === 'pendiente' || solicitud.estado === 'en_revision')"
        @click="$emit('rechazar', solicitud.id)"
        :disabled="loading"
        class="flex-1 lg:flex-none px-3 py-2 bg-red-500 text-white rounded-lg text-xs font-semibold hover:bg-red-600 transition-colors flex items-center justify-center shadow-sm hover:shadow-md disabled:opacity-50 disabled:cursor-not-allowed"
        data-tooltip="Rechazar esta solicitud"
      >
        <svg class="w-3 h-3 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
        </svg>
        Rechazar
      </button>
      
      <NuxtLink
        :to="`/egresos/solicitudes/${solicitud.id}`"
        class="flex-1 lg:flex-none px-3 py-2 border border-purple-600 text-purple-600 rounded-lg text-xs font-semibold hover:bg-purple-600 hover:text-white transition-colors flex items-center justify-center group"
        data-tooltip="Ver detalles completos"
      >
        <svg class="w-3 h-3 mr-1 group-hover:text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
        </svg>
        Detalle
      </NuxtLink>
    </div>
  </div>
</template>

<script lang="ts" setup>
interface Props {
  solicitud: any
  esMayordomo: boolean
  loading?: boolean
}

defineProps<Props>()
defineEmits<{
  aprobar: [id: string]
  rechazar: [id: string]
}>()

// Métodos de utilidad
const getSimboloMoneda = (moneda: string) => {
  switch (moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return moneda
  }
}

const formatFecha = (fecha: string) => {
  if (!fecha) return 'No especificada'
  try {
    return new Date(fecha).toLocaleDateString('es-ES', {
      day: '2-digit',
      month: '2-digit',
      year: 'numeric'
    })
  } catch {
    return 'Fecha inválida'
  }
}

const formatMonto = (monto: any) => {
  if (monto === null || monto === undefined) return '0.00'
  const numero = Number(monto)
  return isNaN(numero) ? '0.00' : numero.toFixed(2)
}

const getTipoGastoTexto = (tipo: string) => {
  const tipos: { [key: string]: string } = {
    corriente: 'Gasto Corriente',
    capital: 'Gasto de Capital',
    extraordinario: 'Gasto Extraordinario',
    formacion: 'Formación y Capacitación',
    comunicacion: 'Comunicación y Difusión',
    Festividades: 'Festividades y Liturgias'
  }
  return tipos[tipo] || tipo
}

const getEstadoClass = (estado: string) => {
  switch (estado) {
    case 'borrador': return 'bg-gray-50 text-gray-700 border-gray-200'
    case 'pendiente': return 'bg-yellow-50 text-yellow-700 border-yellow-200'
    case 'en_revision': return 'bg-blue-50 text-blue-700 border-blue-200'
    case 'aprobado': return 'bg-green-50 text-green-700 border-green-200'
    case 'rechazado': return 'bg-red-50 text-red-700 border-red-200'
    case 'convertido': return 'bg-purple-50 text-purple-700 border-purple-200'
    default: return 'bg-gray-50 text-gray-700 border-gray-200'
  }
}

const getEstadoTexto = (estado: string) => {
  const textos: { [key: string]: string } = {
    borrador: 'Borrador',
    pendiente: 'Pendiente',
    en_revision: 'En Revisión',
    aprobado: 'Aprobado',
    rechazado: 'Rechazado',
    convertido: 'Convertido'
  }
  return textos[estado] || estado
}

const getUrgenciaClass = (urgencia: string) => {
  switch (urgencia) {
    case 'alta': return 'bg-red-100 text-red-700'
    case 'media': return 'bg-orange-100 text-orange-700'
    case 'normal': return 'bg-green-100 text-green-700'
    default: return 'bg-gray-100 text-gray-700'
  }
}

const getDiasRestantes = (fechaRequerida: string) => {
  const hoy = new Date()
  const fecha = new Date(fechaRequerida)
  const diferencia = fecha.getTime() - hoy.getTime()
  const dias = Math.ceil(diferencia / (1000 * 3600 * 24))
  
  if (dias === 0) return 'Hoy'
  if (dias === 1) return '1 día'
  if (dias > 1) return `${dias} días`
  if (dias === -1) return 'Ayer'
  return `Hace ${Math.abs(dias)} días`
}

const getDiasRestantesClass = (fechaRequerida: string) => {
  const hoy = new Date()
  const fecha = new Date(fechaRequerida)
  const diferencia = fecha.getTime() - hoy.getTime()
  const dias = Math.ceil(diferencia / (1000 * 3600 * 24))
  
  if (dias < 0) return 'text-red-600 font-medium'
  if (dias <= 3) return 'text-orange-600 font-medium'
  if (dias <= 7) return 'text-yellow-600'
  return 'text-green-600'
}
</script>

<style scoped>
.line-clamp-2 {
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}
</style>