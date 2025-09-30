<template>
  <div class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50">
    <div class="relative top-20 mx-auto p-5 border w-11/12 max-w-4xl shadow-lg rounded-md bg-white">
      <!-- Header -->
      <div class="flex items-center justify-between pb-4 border-b border-gray-200">
        <h3 class="text-lg font-medium text-gray-900">
          Detalles del Movimiento
        </h3>
        <button
          @click="$emit('cerrar')"
          class="text-gray-400 hover:text-gray-600 focus:outline-none"
        >
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>

      <!-- Contenido -->
      <div class="mt-6">
        <!-- Información básica -->
        <div class="bg-gray-50 p-6 rounded-lg mb-6">
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <h4 class="text-lg font-medium text-gray-900 mb-4">Información del Movimiento</h4>
              
              <div class="space-y-3">
                <div>
                  <label class="block text-sm font-medium text-gray-700">ID</label>
                  <p class="mt-1 text-sm text-gray-900 font-mono">{{ movimiento?.id }}</p>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700">Fecha del Movimiento</label>
                  <p class="mt-1 text-sm text-gray-900">{{ formatearFecha(movimiento?.fecha_movimiento) }}</p>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700">Tipo de Movimiento</label>
                  <div class="mt-1">
                    <span 
                      class="inline-flex px-2 py-1 text-xs font-semibold rounded-full"
                      :class="getColorTipoMovimiento(movimiento?.tipo_movimiento?.afecta_stock)"
                    >
                      {{ movimiento?.tipo_movimiento?.nombre || 'Sin tipo' }}
                    </span>
                  </div>
                </div>
                
                <div v-if="movimiento?.documento_referencia">
                  <label class="block text-sm font-medium text-gray-700">Documento de Referencia</label>
                  <p class="mt-1 text-sm text-gray-900">{{ movimiento.documento_referencia }}</p>
                </div>
              </div>
            </div>

            <div>
              <h4 class="text-lg font-medium text-gray-900 mb-4">Inventario Afectado</h4>
              
              <div class="space-y-3">
                <div>
                  <label class="block text-sm font-medium text-gray-700">Código</label>
                  <p class="mt-1 text-sm text-gray-900">{{ movimiento?.inventario?.codigo || 'N/A' }}</p>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700">Nombre</label>
                  <p class="mt-1 text-sm text-gray-900">{{ movimiento?.inventario?.nombre || 'N/A' }}</p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Información de cantidades y precios -->
        <div class="bg-white border border-gray-200 p-6 rounded-lg mb-6">
          <h4 class="text-lg font-medium text-gray-900 mb-4">Cantidades y Precios</h4>
          
          <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700">Cantidad</label>
              <p class="mt-1 text-lg font-semibold text-gray-900">{{ formatearNumero(movimiento?.cantidad) }}</p>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700">Precio Unitario</label>
              <p class="mt-1 text-lg font-semibold text-gray-900">S/ {{ formatearNumero(movimiento?.precio_unitario) }}</p>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700">Total</label>
              <p class="mt-1 text-lg font-semibold text-blue-600">S/ {{ formatearNumero(movimiento?.total) }}</p>
            </div>
          </div>
        </div>

        <!-- Información de stock -->
        <div class="bg-blue-50 p-6 rounded-lg mb-6">
          <h4 class="text-lg font-medium text-gray-900 mb-4">Impacto en Stock</h4>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700">Stock Anterior</label>
              <p class="mt-1 text-lg font-semibold text-gray-900">{{ formatearNumero(movimiento?.stock_anterior) }}</p>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700">Stock Nuevo</label>
              <p class="mt-1 text-lg font-semibold text-green-600">{{ formatearNumero(movimiento?.stock_nuevo) }}</p>
            </div>
          </div>
          
          <div class="mt-4 p-3 bg-white rounded border">
            <div class="flex items-center justify-between">
              <span class="text-sm font-medium text-gray-700">Diferencia:</span>
              <span 
                class="text-lg font-bold"
                :class="getDiferenciaColor(movimiento?.stock_nuevo, movimiento?.stock_anterior)"
              >
                {{ formatearDiferencia(movimiento?.stock_nuevo, movimiento?.stock_anterior) }}
              </span>
            </div>
          </div>
        </div>

        <!-- Motivo -->
        <div v-if="movimiento?.motivo" class="bg-yellow-50 p-6 rounded-lg mb-6">
          <h4 class="text-lg font-medium text-gray-900 mb-2">Motivo</h4>
          <p class="text-sm text-gray-700">{{ movimiento.motivo }}</p>
        </div>

        <!-- Información de auditoría -->
        <div class="bg-gray-50 p-6 rounded-lg">
          <h4 class="text-lg font-medium text-gray-900 mb-4">Información de Auditoría</h4>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700">Fecha de Creación</label>
              <p class="mt-1 text-sm text-gray-900">{{ formatearFecha(movimiento?.created_at) }}</p>
            </div>
            
            <div v-if="movimiento?.usuario_id">
              <label class="block text-sm font-medium text-gray-700">Usuario</label>
              <p class="mt-1 text-sm text-gray-900">{{ movimiento.usuario_id }}</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Footer -->
      <div class="flex justify-end mt-6 pt-4 border-t border-gray-200">
        <button
          @click="$emit('cerrar')"
          class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
        >
          Cerrar
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { MovimientoInventario } from '~/composables/useInventario'

// Props
interface Props {
  movimiento: MovimientoInventario | null
}

defineProps<Props>()

// Emits
defineEmits<{
  cerrar: []
}>()

// Métodos
const formatearFecha = (fecha: string | undefined): string => {
  if (!fecha) return 'No disponible'
  
  try {
    return new Date(fecha).toLocaleString('es-PE', {
      year: 'numeric',
      month: 'long',
      day: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    })
  } catch (error) {
    return 'Fecha inválida'
  }
}

const formatearNumero = (numero: number | undefined): string => {
  if (numero === undefined || numero === null) return '0.00'
  
  return new Intl.NumberFormat('es-PE', {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2
  }).format(numero)
}

const formatearDiferencia = (stockNuevo: number | undefined, stockAnterior: number | undefined): string => {
  if (stockNuevo === undefined || stockAnterior === undefined) return '0.00'
  
  const diferencia = stockNuevo - stockAnterior
  const signo = diferencia > 0 ? '+' : ''
  
  return `${signo}${formatearNumero(Math.abs(diferencia))}`
}

const getColorTipoMovimiento = (afectaStock: string | undefined): string => {
  switch (afectaStock) {
    case 'ENTRADA':
      return 'bg-green-100 text-green-800'
    case 'SALIDA':
      return 'bg-red-100 text-red-800'
    case 'NEUTRO':
      return 'bg-gray-100 text-gray-800'
    default:
      return 'bg-gray-100 text-gray-800'
  }
}

const getDiferenciaColor = (stockNuevo: number | undefined, stockAnterior: number | undefined): string => {
  if (stockNuevo === undefined || stockAnterior === undefined) return 'text-gray-600'
  
  const diferencia = stockNuevo - stockAnterior
  
  if (diferencia > 0) return 'text-green-600'
  if (diferencia < 0) return 'text-red-600'
  return 'text-gray-600'
}
</script>