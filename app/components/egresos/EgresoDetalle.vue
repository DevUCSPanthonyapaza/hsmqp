<template>
  <div class="egreso-detalle">
    <!-- Loading state -->
    <div v-if="cargando" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
      <span class="ml-2 text-gray-600">Cargando egreso...</span>
    </div>

    <!-- Error state -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-md p-4">
      <div class="flex">
        <div class="flex-shrink-0">
          <svg class="h-5 w-5 text-red-400" viewBox="0 0 20 20" fill="currentColor">
            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
          </svg>
        </div>
        <div class="ml-3">
          <h3 class="text-sm font-medium text-red-800">Error al cargar el egreso</h3>
          <p class="mt-1 text-sm text-red-700">{{ error }}</p>
        </div>
      </div>
    </div>

    <!-- Egreso content -->
    <div v-else-if="egreso" class="space-y-6">
      <!-- Header con acciones -->
      <div class="flex justify-between items-start">
        <div>
          <h1 class="text-2xl font-bold text-gray-900">
            {{ egreso.serie }}-{{ egreso.numero }}
          </h1>
          <!-- Comentado: created_at no existe en la BD -->
          <!-- <p class="text-sm text-gray-500 mt-1">
            Creado el {{ formatearFecha(egreso.created_at) }}
          </p> -->
        </div>
        <div class="flex space-x-3">
          <button
            @click="editarEgreso"
            class="inline-flex items-center px-3 py-2 border border-gray-300 shadow-sm text-sm leading-4 font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            <svg class="-ml-0.5 mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
            </svg>
            Editar
          </button>
          <button
            v-if="egreso.saldo_pendiente > 0"
            @click="registrarPago"
            class="inline-flex items-center px-3 py-2 border border-transparent text-sm leading-4 font-medium rounded-md text-white bg-green-600 hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500"
          >
            <svg class="-ml-0.5 mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6" />
            </svg>
            Registrar Pago
          </button>
        </div>
      </div>

      <!-- Estado del egreso -->
      <div class="bg-white shadow rounded-lg p-6">
        <div class="flex items-center justify-between">
          <div>
            <h3 class="text-lg font-medium text-gray-900">Estado del Egreso</h3>
            <div class="mt-2 flex items-center space-x-4">
              <!-- Comentado: estado no existe en la BD -->
              <!-- <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium" :class="{
                'bg-yellow-100 text-yellow-800': egreso.estado === 'PENDIENTE',
                'bg-green-100 text-green-800': egreso.estado === 'PAGADO',
                'bg-blue-100 text-blue-800': egreso.estado === 'PARCIAL'
              }">
                {{ egreso.estado }}
              </span> -->
              <!-- Comentado: fecha_vencimiento no existe en la BD -->
              <!-- <span class="text-sm text-gray-500">
                Vence el {{ formatearFecha(egreso.fecha_vencimiento) }}
              </span> -->
            </div>
          </div>
          <div class="text-right">
            <p class="text-sm text-gray-500">Saldo Pendiente</p>
            <p class="text-2xl font-bold" :class="{
              'text-red-600': egreso.saldo_pendiente > 0,
              'text-green-600': egreso.saldo_pendiente === 0
            }">
              {{ simboloMoneda }} {{ egreso.saldo_pendiente.toFixed(2) }}
            </p>
          </div>
        </div>
      </div>

      <!-- Información del documento -->
      <div class="bg-white shadow rounded-lg p-6">
        <h3 class="text-lg font-medium text-gray-900 mb-4">Información del Documento</h3>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          <div>
            <dt class="text-sm font-medium text-gray-500">Tipo de Documento</dt>
            <dd class="mt-1 text-sm text-gray-900">{{ egreso.tipo_documento }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500">Fecha de Emisión</dt>
            <dd class="mt-1 text-sm text-gray-900">{{ formatearFecha(egreso.fecha_emision) }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500">Fecha de Vencimiento</dt>
            <dd class="mt-1 text-sm text-gray-900">{{ formatearFecha(egreso.fecha_vencimiento) }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500">Moneda</dt>
            <dd class="mt-1 text-sm text-gray-900">{{ egreso.moneda }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500">Tipo de Cambio</dt>
            <dd class="mt-1 text-sm text-gray-900">{{ egreso.tipo_cambio || 'N/A' }}</dd>
          </div>
        </div>
      </div>

      <!-- Información del proveedor -->
      <div v-if="egreso.proveedor" class="bg-white shadow rounded-lg p-6">
        <h3 class="text-lg font-medium text-gray-900 mb-4">Información del Proveedor</h3>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div>
            <dt class="text-sm font-medium text-gray-500">Razón Social</dt>
            <dd class="mt-1 text-sm text-gray-900">{{ egreso.proveedor.razon_social }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500">Documento</dt>
            <dd class="mt-1 text-sm text-gray-900">
              {{ egreso.proveedor.tipo_documento }} - {{ egreso.proveedor.numero_documento }}
            </dd>
          </div>
          <div v-if="egreso.proveedor.nombre_comercial">
            <dt class="text-sm font-medium text-gray-500">Nombre Comercial</dt>
            <dd class="mt-1 text-sm text-gray-900">{{ egreso.proveedor.nombre_comercial }}</dd>
          </div>
          <div v-if="egreso.proveedor.correo">
            <dt class="text-sm font-medium text-gray-500">Correo</dt>
            <dd class="mt-1 text-sm text-gray-900">{{ egreso.proveedor.correo }}</dd>
          </div>
        </div>
      </div>

      <!-- Concepto del egreso -->
      <div v-if="egreso.concepto" class="bg-white shadow rounded-lg p-6">
        <h3 class="text-lg font-medium text-gray-900 mb-4">Concepto del Egreso</h3>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div>
            <dt class="text-sm font-medium text-gray-500">Concepto</dt>
            <dd class="mt-1 text-sm text-gray-900">{{ egreso.concepto.nombre }}</dd>
          </div>
          <div v-if="egreso.concepto.descripcion">
            <dt class="text-sm font-medium text-gray-500">Descripción</dt>
            <dd class="mt-1 text-sm text-gray-900">{{ egreso.concepto.descripcion }}</dd>
          </div>
        </div>
      </div>

      <!-- Totales -->
      <div class="bg-white shadow rounded-lg p-6">
        <h3 class="text-lg font-medium text-gray-900 mb-4">Totales</h3>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
          <div>
            <dt class="text-sm font-medium text-gray-500">Subtotal</dt>
            <dd class="mt-1 text-lg font-semibold text-gray-900">{{ simboloMoneda }} {{ egreso.subtotal.toFixed(2) }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500">IGV</dt>
            <dd class="mt-1 text-lg font-semibold text-gray-900">{{ simboloMoneda }} {{ egreso.igv.toFixed(2) }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500">Total</dt>
            <dd class="mt-1 text-xl font-bold text-gray-900">{{ simboloMoneda }} {{ egreso.total.toFixed(2) }}</dd>
          </div>
          <div>
            <dt class="text-sm font-medium text-gray-500">Total Pagado</dt>
            <dd class="mt-1 text-lg font-semibold text-green-600">{{ simboloMoneda }} {{ egreso.total_pagado.toFixed(2) }}</dd>
          </div>
        </div>
      </div>

      <!-- Observaciones -->
      <div v-if="egreso.observaciones" class="bg-white shadow rounded-lg p-6">
        <h3 class="text-lg font-medium text-gray-900 mb-4">Observaciones</h3>
        <p class="text-sm text-gray-700 whitespace-pre-wrap">{{ egreso.observaciones }}</p>
      </div>

      <!-- Historial de pagos -->
      <div v-if="egreso.pagos && egreso.pagos.length > 0" class="bg-white shadow rounded-lg p-6">
        <h3 class="text-lg font-medium text-gray-900 mb-4">Historial de Pagos</h3>
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Fecha</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Monto</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Método</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Referencia</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="pago in egreso.pagos" :key="pago.idpago">
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ formatearFecha(pago.fecha) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                  {{ simboloMoneda }} {{ pago.monto.toFixed(2) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ pago.metodo_pago }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ pago.referencia || '-' }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium" :class="{
                    'bg-green-100 text-green-800': pago.estado === 'CONFIRMADO',
                    'bg-yellow-100 text-yellow-800': pago.estado === 'PENDIENTE',
                    'bg-red-100 text-red-800': pago.estado === 'ANULADO'
                  }">
                    {{ pago.estado }}
                  </span>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Modal de pago -->
    <PagoEgresoForm
      :show="mostrarModalPago"
      :egreso="egreso"
      @close="mostrarModalPago = false"
      @pago-registrado="onPagoRegistrado"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import type { EgresoCompleto } from '~/shared/types/egresos'
import PagoEgresoForm from './PagoEgresoForm.vue'

// Props
interface Props {
  idegreso: number
}

const props = defineProps<Props>()

// Emits
const emit = defineEmits<{
  'editar': [idegreso: number]
}>()

// Estado reactivo
const cargando = ref(false)
const error = ref<string | null>(null)
const egreso = ref<EgresoCompleto | null>(null)
const mostrarModalPago = ref(false)

// Computed
const simboloMoneda = computed(() => {
  if (!egreso.value) return 'S/'
  switch (egreso.value.moneda) {
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return 'S/'
  }
})

// Métodos
const formatearFecha = (fecha: string | Date) => {
  const date = typeof fecha === 'string' ? new Date(fecha) : fecha
  return date.toLocaleDateString('es-PE', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const cargarEgreso = async () => {
  cargando.value = true
  error.value = null
  
  try {
    const response = await $fetch(`/api/egresos/${props.idegreso}`)
    
    if (response.success) {
      egreso.value = response.data
    } else {
      error.value = response.message || 'Error al cargar el egreso'
    }
  } catch (err) {
    console.error('Error al cargar egreso:', err)
    error.value = 'Error al cargar el egreso. Por favor, inténtelo de nuevo.'
  } finally {
    cargando.value = false
  }
}

const editarEgreso = () => {
  emit('editar', props.idegreso)
}

const registrarPago = () => {
  mostrarModalPago.value = true
}

const onPagoRegistrado = () => {
  // Recargar el egreso para actualizar los datos
  cargarEgreso()
}

// Lifecycle
onMounted(() => {
  cargarEgreso()
})
</script>

<style scoped>
.egreso-detalle {
  /* Estilos específicos del componente si es necesario */
}
</style>