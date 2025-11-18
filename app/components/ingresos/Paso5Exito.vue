<template>
  <div class="text-center py-8">
    <!-- Icono de éxito -->
    <div class="mb-6">
      <div class="mx-auto w-20 h-20 bg-green-100 rounded-full flex items-center justify-center">
        <svg class="w-12 h-12 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
        </svg>
      </div>
    </div>

    <!-- Mensaje de éxito -->
    <h2 class="text-2xl font-bold text-gray-900 mb-2">¡Ingreso Registrado Exitosamente!</h2>
    <p class="text-gray-600 mb-6">
      El documento ha sido generado y guardado en el sistema
    </p>

    <!-- Información del documento -->
    <div class="max-w-md mx-auto bg-white border border-gray-200 rounded-lg p-6 mb-6">
      <div class="space-y-3 text-sm">
        <div class="flex justify-between">
          <span class="text-gray-600">Tipo de Documento:</span>
          <span class="font-medium">{{ tipoDocumento }}</span>
        </div>
        <div class="flex justify-between">
          <span class="text-gray-600">Número:</span>
          <span class="font-medium text-purple-600">{{ serie }} - {{ numero }}</span>
        </div>
        <div class="flex justify-between">
          <span class="text-gray-600">Fecha:</span>
          <span class="font-medium">{{ formatearFecha(fechaEmision) }}</span>
        </div>
        <div class="flex justify-between">
          <span class="text-gray-600">Receptor:</span>
          <span class="font-medium text-right">{{ nombre }}</span>
        </div>
        <div class="flex justify-between text-lg font-bold pt-3 border-t border-gray-200">
          <span class="text-gray-900">Total:</span>
          <span class="text-purple-600">{{ formatearMoneda(total) }}</span>
        </div>
      </div>
    </div>

    <!-- Acciones rápidas -->
    <div class="max-w-md mx-auto space-y-3 mb-8">
      <button
        type="button"
        @click="verDocumento"
        class="w-full px-6 py-3 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors flex items-center justify-center space-x-2"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
        </svg>
        <span>Ver Detalle del Ingreso</span>
      </button>
      
      <button
        type="button"
        @click="imprimirComprobante"
        class="w-full px-6 py-3 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors flex items-center justify-center space-x-2"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"></path>
        </svg>
        <span>Imprimir Comprobante</span>
      </button>
    </div>

    <!-- Mensaje adicional para pagos grupales -->
    <div v-if="hermanosActualizados > 0" class="max-w-md mx-auto bg-green-50 border border-green-200 rounded-lg p-4 mb-6">
      <div class="flex items-start space-x-3">
        <svg class="w-5 h-5 text-green-600 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
        </svg>
        <div class="text-left">
          <p class="text-sm font-medium text-green-900">Estados Actualizados</p>
          <p class="text-xs text-green-700 mt-1">
            Se actualizó el estado de pago de {{ hermanosActualizados }} hermano(s)
          </p>
        </div>
      </div>
    </div>

    <!-- Botones de navegación -->
    <div class="flex justify-center space-x-3 pt-6 border-t border-gray-200">
      <button
        type="button"
        @click="nuevaVenta"
        class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors"
      >
        Nueva Venta
      </button>
      <button
        type="button"
        @click="irAIngresos"
        class="px-6 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
      >
        Ver Todos los Ingresos
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { useRouter } from 'vue-router'

const router = useRouter()

const emit = defineEmits(['nueva-venta', 'ir-ingresos'])

const props = defineProps({
  ingresoId: {
    type: String,
    required: true
  },
  tipoDocumento: String,
  serie: String,
  numero: String,
  fechaEmision: String,
  total: Number,
  moneda: {
    type: String,
    default: 'PEN'
  },
  hermanosActualizados: {
    type: Number,
    default: 0
  },
  codigo: {
    type: String,
    default: ''
  },
  dni: {
    type: String,
    default: ''
  },
  nombre: {
    type: String,
    default: ''
  },
  direccion: {
    type: String,
    default: ''
  }
})

const formatearFecha = (fecha: string | undefined) => {
  if (!fecha) return ''
  const [año, mes, dia] = fecha.split('-')
  return `${dia}/${mes}/${año}`
}

const formatearMoneda = (valor: number | undefined) => {
  const simbolos: { [key: string]: string } = {
    'PEN': 'S/',
    'USD': '$',
    'EUR': '€'
  }
  return `${simbolos[props.moneda] || 'S/'} ${valor?.toFixed(2) || '0.00'}`
}

const verDocumento = () => {
  router.push(`/ingresos/${props.ingresoId}`)
}

const imprimirComprobante = () => {
  window.open(`/ingresos/${props.ingresoId}/imprimir`, '_blank')
}

const nuevaVenta = () => {
  emit('nueva-venta')
}

const irAIngresos = () => {
  emit('ir-ingresos')
}
</script>