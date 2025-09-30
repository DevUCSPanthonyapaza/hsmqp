<template>
  <div class="pago-egreso-form">
    <!-- Modal overlay -->
    <div v-if="show" class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50" @click="cerrarModal">
      <div class="relative top-20 mx-auto p-5 border w-11/12 md:w-3/4 lg:w-1/2 shadow-lg rounded-md bg-white" @click.stop>
        <!-- Header -->
        <div class="flex items-center justify-between pb-4 border-b border-gray-200">
          <h3 class="text-lg font-medium text-gray-900">
            Registrar Pago - {{ egreso?.serie }}-{{ egreso?.numero }}
          </h3>
          <button
            @click="cerrarModal"
            class="text-gray-400 hover:text-gray-600"
          >
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>

        <!-- Información del egreso -->
        <div v-if="egreso" class="mt-4 p-4 bg-gray-50 rounded-lg">
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4 text-sm">
            <div>
              <span class="font-medium text-gray-700">Proveedor:</span>
              <p class="text-gray-900">{{ egreso.proveedor?.razon_social }}</p>
            </div>
            <div>
              <span class="font-medium text-gray-700">Total:</span>
              <p class="text-gray-900">{{ simboloMoneda }} {{ egreso.total?.toFixed(2) }}</p>
            </div>
            <div>
              <span class="font-medium text-gray-700">Saldo Pendiente:</span>
              <p class="text-red-600 font-medium">{{ simboloMoneda }} {{ egreso.saldo_pendiente?.toFixed(2) }}</p>
            </div>
          </div>
        </div>

        <!-- Formulario de pago -->
        <form @submit.prevent="guardarPago" class="mt-6 space-y-6">
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Fecha de pago -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Fecha de Pago *
              </label>
              <input
                v-model="pago.fecha"
                type="date"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              />
            </div>

            <!-- Monto -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Monto *
              </label>
              <div class="relative">
                <span class="absolute left-3 top-2 text-gray-500">{{ simboloMoneda }}</span>
                <input
                  v-model.number="pago.monto"
                  type="number"
                  step="0.01"
                  min="0.01"
                  :max="egreso?.saldo_pendiente"
                  required
                  class="w-full pl-8 pr-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
                  placeholder="0.00"
                />
              </div>
              <p v-if="pago.monto > (egreso?.saldo_pendiente || 0)" class="mt-1 text-sm text-red-600">
                El monto no puede ser mayor al saldo pendiente
              </p>
            </div>

            <!-- Moneda -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Moneda *
              </label>
              <select
                v-model="pago.moneda"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="PEN">Soles (PEN)</option>
                <option value="USD">Dólares (USD)</option>
                <option value="EUR">Euros (EUR)</option>
              </select>
            </div>

            <!-- Método de pago -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Método de Pago *
              </label>
              <select
                v-model="pago.metodo_pago"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="EFECTIVO">Efectivo</option>
                <option value="TRANSFERENCIA">Transferencia</option>
                <option value="TARJETA">Tarjeta</option>
                <option value="CHEQUE">Cheque</option>
                <option value="DEPOSITO">Depósito</option>
              </select>
            </div>
          </div>

          <!-- Referencia -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Referencia
            </label>
            <input
              v-model="pago.referencia"
              type="text"
              placeholder="Número de operación, cheque, etc."
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>

          <!-- Observaciones -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Observaciones
            </label>
            <textarea
              v-model="pago.observaciones"
              rows="3"
              placeholder="Observaciones adicionales sobre el pago..."
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            ></textarea>
          </div>

          <!-- Botones -->
          <div class="flex justify-end space-x-3 pt-4 border-t border-gray-200">
            <button
              type="button"
              @click="cerrarModal"
              class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              Cancelar
            </button>
            <button
              type="submit"
              :disabled="!puedeGuardar || guardando"
              class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <span v-if="guardando" class="flex items-center">
                <svg class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                Guardando...
              </span>
              <span v-else>Registrar Pago</span>
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import type { EgresoCompleto, CrearPagoEgresoRequest, TipoMoneda, MetodoPago } from '~/shared/types/egresos'

// Props
interface Props {
  show: boolean
  egreso?: EgresoCompleto | null
}

const props = withDefaults(defineProps<Props>(), {
  show: false,
  egreso: null
})

// Emits
const emit = defineEmits<{
  'close': []
  'pago-registrado': []
}>()

// Estado reactivo
const guardando = ref(false)
const pago = ref<CrearPagoEgresoRequest>({
  fecha: new Date().toISOString().split('T')[0],
  monto: 0,
  moneda: 'PEN' as TipoMoneda,
  metodo_pago: 'EFECTIVO' as MetodoPago,
  referencia: '',
  observaciones: ''
})

// Computed
const simboloMoneda = computed(() => {
  switch (pago.value.moneda) {
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return 'S/'
  }
})

const puedeGuardar = computed(() => {
  return pago.value.fecha &&
         pago.value.monto > 0 &&
         pago.value.monto <= (props.egreso?.saldo_pendiente || 0) &&
         pago.value.moneda &&
         pago.value.metodo_pago
})

// Métodos
const cerrarModal = () => {
  emit('close')
}

const limpiarFormulario = () => {
  pago.value = {
    fecha: new Date().toISOString().split('T')[0],
    monto: 0,
    moneda: 'PEN' as TipoMoneda,
    metodo_pago: 'EFECTIVO' as MetodoPago,
    referencia: '',
    observaciones: ''
  }
}

const guardarPago = async () => {
  if (!puedeGuardar.value || !props.egreso) return

  guardando.value = true
  try {
    const response = await $fetch('/api/pagos-egresos', {
      method: 'POST',
      body: {
        idegreso: props.egreso.idegreso,
        ...pago.value
      }
    })

    if (response.success) {
      // Mostrar mensaje de éxito
      console.log('Pago registrado exitosamente')
      
      // Limpiar formulario
      limpiarFormulario()
      
      // Emitir evento de pago registrado
      emit('pago-registrado')
      
      // Cerrar modal
      emit('close')
    } else {
      console.error('Error al registrar pago:', response.message)
      alert('Error al registrar el pago: ' + response.message)
    }
  } catch (error) {
    console.error('Error al registrar pago:', error)
    alert('Error al registrar el pago. Por favor, inténtelo de nuevo.')
  } finally {
    guardando.value = false
  }
}

// Watchers
watch(() => props.show, (newValue) => {
  if (newValue && props.egreso) {
    // Inicializar con la moneda del egreso
    pago.value.moneda = props.egreso.moneda
    
    // Si el saldo pendiente es menor que el monto actual, ajustar
    if (pago.value.monto > props.egreso.saldo_pendiente) {
      pago.value.monto = props.egreso.saldo_pendiente
    }
  }
})

watch(() => props.egreso, (newValue) => {
  if (newValue) {
    // Inicializar con la moneda del egreso
    pago.value.moneda = newValue.moneda
  }
})
</script>

<style scoped>
.pago-egreso-form {
  /* Estilos específicos del componente si es necesario */
}
</style>