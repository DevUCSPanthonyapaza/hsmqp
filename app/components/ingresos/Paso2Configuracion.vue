<template>
  <div class="space-y-6">
    <h3 class="text-lg font-semibold text-gray-900">Configuración de la Venta</h3>
    
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
      <!-- Fecha de Emisión -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Fecha de Emisión <span class="text-red-500">*</span>
        </label>
        <input
          v-model="formData.fecha_emision"
          type="date"
          :max="fechaMaxima"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          required
        />
        <p class="mt-1 text-xs text-gray-500">La fecha no puede ser futura</p>
      </div>

      <!-- Método de Pago -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Método de Pago <span class="text-red-500">*</span>
        </label>
        <select
          v-model="formData.metodo_pago_id"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          required
        >
          <option value="">Seleccionar...</option>
          <option 
            v-for="metodo in metodosPago" 
            :key="metodo.id" 
            :value="metodo.id"
          >
            {{ metodo.nombre }}
          </option>
        </select>
      </div>

      <!-- Tipo de Pago -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Tipo de Pago <span class="text-red-500">*</span>
        </label>
        <select
          v-model="formData.tipo_pago"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          required
        >
          <option value="">Seleccionar...</option>
          <option value="CONTADO">Contado</option>
          <option value="CREDITO">Crédito</option>
        </select>
      </div>

      <!-- Tipo de Operación -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Tipo de Operación <span class="text-red-500">*</span>
        </label>
        <select
          v-model="formData.tipo_operacion"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          required
        >
          <option value="">Seleccionar...</option>
          <option value="VENTA">Venta</option>
          <option value="DONACION">Donación</option>
          <option value="CUOTA">Cuota</option>
          <option value="APORTE">Aporte</option>
        </select>
      </div>
    </div>

    <!-- Moneda -->
    <div>
      <label class="block text-sm font-medium text-gray-700 mb-2">
        Moneda <span class="text-red-500">*</span>
      </label>
      <div class="grid grid-cols-3 gap-3">
        <button
          type="button"
          @click="formData.moneda = 'PEN'"
          class="px-4 py-3 rounded-lg border-2 transition-all"
          :class="formData.moneda === 'PEN' 
            ? 'border-purple-500 bg-purple-50 text-purple-700' 
            : 'border-gray-300 hover:border-gray-400'"
        >
          <div class="text-center">
            <div class="text-2xl font-bold">S/</div>
            <div class="text-xs mt-1">Soles</div>
          </div>
        </button>

        <button
          type="button"
          @click="formData.moneda = 'USD'"
          class="px-4 py-3 rounded-lg border-2 transition-all"
          :class="formData.moneda === 'USD' 
            ? 'border-purple-500 bg-purple-50 text-purple-700' 
            : 'border-gray-300 hover:border-gray-400'"
        >
          <div class="text-center">
            <div class="text-2xl font-bold">$</div>
            <div class="text-xs mt-1">Dólares</div>
          </div>
        </button>

        <button
          type="button"
          @click="formData.moneda = 'EUR'"
          class="px-4 py-3 rounded-lg border-2 transition-all"
          :class="formData.moneda === 'EUR' 
            ? 'border-purple-500 bg-purple-50 text-purple-700' 
            : 'border-gray-300 hover:border-gray-400'"
        >
          <div class="text-center">
            <div class="text-2xl font-bold">€</div>
            <div class="text-xs mt-1">Euros</div>
          </div>
        </button>
      </div>
    </div>

    <!-- Tipo de Cambio (solo si no es PEN) -->
    <div v-if="formData.moneda !== 'PEN'" class="bg-blue-50 border border-blue-200 rounded-lg p-4">
      <div class="flex items-start space-x-3">
        <svg class="w-5 h-5 text-blue-600 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
        </svg>
        <div class="flex-1">
          <h4 class="text-sm font-medium text-blue-900 mb-2">Tipo de Cambio</h4>
          <div class="grid grid-cols-2 gap-4">
            <div>
              <label class="block text-xs text-blue-700 mb-1">
                Compra (S/)
              </label>
              <input
                v-model.number="formData.tipo_cambio_compra"
                type="number"
                step="0.001"
                min="0"
                placeholder="3.750"
                class="w-full px-3 py-2 border border-blue-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              />
            </div>
            <div>
              <label class="block text-xs text-blue-700 mb-1">
                Venta (S/)
              </label>
              <input
                v-model.number="formData.tipo_cambio_venta"
                type="number"
                step="0.001"
                min="0"
                placeholder="3.780"
                class="w-full px-3 py-2 border border-blue-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              />
            </div>
          </div>
          <p class="text-xs text-blue-600 mt-2">
            El documento se emitirá en {{ nombreMoneda }}, pero también se mostrará el equivalente en Soles
          </p>
        </div>
      </div>
    </div>

    <!-- Observaciones -->
    <div>
      <label class="block text-sm font-medium text-gray-700 mb-2">
        Observaciones (Opcional)
      </label>
      <textarea
        v-model="formData.observaciones"
        rows="3"
        placeholder="Ingrese observaciones adicionales..."
        class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent resize-none"
      ></textarea>
    </div>

    <!-- Botones de navegación -->
    <div class="flex justify-between pt-4 border-t border-gray-200">
      <button
        type="button"
        @click="$emit('anterior')"
        class="px-6 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
      >
        Anterior
      </button>
      <button
        type="button"
        @click="siguiente"
        :disabled="!formularioValido"
        class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors"
      >
        Siguiente
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'

const emit = defineEmits(['siguiente', 'anterior', 'actualizar-datos'])

const props = defineProps({
  datosIniciales: {
    type: Object,
    default: () => ({})
  }
})

// Estado reactivo
const formData = ref({
  fecha_emision: new Date().toISOString().split('T')[0],
  metodo_pago_id: '',
  tipo_pago: 'CONTADO',
  tipo_operacion: 'CUOTA',
  moneda: 'PEN',
  tipo_cambio_compra: 0,
  tipo_cambio_venta: 0,
  observaciones: ''
})

const metodosPago = ref<any[]>([])

// Computed
const fechaMaxima = computed(() => {
  return new Date().toISOString().split('T')[0]
})

const nombreMoneda = computed(() => {
  const monedas: { [key: string]: string } = {
    'PEN': 'Soles',
    'USD': 'Dólares',
    'EUR': 'Euros'
  }
  return monedas[formData.value.moneda] || 'Soles'
})

const formularioValido = computed(() => {
  if (!formData.value.fecha_emision) return false
  if (!formData.value.metodo_pago_id) return false
  if (!formData.value.tipo_pago) return false
  if (!formData.value.tipo_operacion) return false
  if (!formData.value.moneda) return false
  
  // Si es moneda extranjera, validar tipo de cambio
  if (formData.value.moneda !== 'PEN') {
    if (!formData.value.tipo_cambio_compra || formData.value.tipo_cambio_compra <= 0) return false
    if (!formData.value.tipo_cambio_venta || formData.value.tipo_cambio_venta <= 0) return false
  }
  
  return true
})

// Métodos
const cargarMetodosPago = async () => {
  try {
    const response: any = await $fetch('/api/metodos-pago', {
      query: { activo: 1 }
    })
    if (response.success && response.data) {
      metodosPago.value = response.data
      
      // Seleccionar "Efectivo" por defecto si existe
      const efectivo = metodosPago.value.find(m => 
        m.nombre.toLowerCase().includes('efectivo')
      )
      if (efectivo && !formData.value.metodo_pago_id) {
        formData.value.metodo_pago_id = efectivo.id
      }
    }
  } catch (error) {
    console.error('Error al cargar métodos de pago:', error)
  }
}

const siguiente = () => {
  emit('actualizar-datos', formData.value)
  emit('siguiente')
}

// Watch
watch(() => formData.value.moneda, (nuevaMoneda) => {
  if (nuevaMoneda === 'PEN') {
    formData.value.tipo_cambio_compra = 0
    formData.value.tipo_cambio_venta = 0
  }
})

// Lifecycle
onMounted(() => {
  cargarMetodosPago()
  
  // Cargar datos iniciales si existen
  if (props.datosIniciales) {
    Object.assign(formData.value, props.datosIniciales)
  }
})
</script>
