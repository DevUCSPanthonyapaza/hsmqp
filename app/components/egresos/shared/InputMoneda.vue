<template>
  <div class="space-y-2">
    <!-- Selector de Moneda -->
    <select
      :value="moneda"
      @change="onMonedaChange"
      class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700 transition-colors"
    >
      <option value="PEN">Soles Peruanos (PEN)</option>
      <option value="USD">Dólares Americanos (USD)</option>
      <option value="EUR">Euros (EUR)</option>
    </select>

    <!-- Tipo de Cambio (solo para monedas extranjeras) -->
    <div v-if="moneda !== 'PEN'" class="flex items-center space-x-2">
      <span class="text-sm text-gray-600 dark:text-gray-400 flex-shrink-0">Tipo de cambio:</span>
      <input
        :value="tipoCambio"
        @input="onTipoCambioChange"
        type="number"
        step="0.0001"
        min="0"
        class="flex-1 px-2 py-1 border border-gray-300 dark:border-gray-600 rounded focus:ring-1 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700 text-sm"
        placeholder="3.85"
      >
      <span class="text-sm text-gray-500 dark:text-gray-400">1 {{ moneda }} = S/ {{ tipoCambio }}</span>
    </div>
  </div>
</template>

<script lang="ts" setup>
interface Props {
  moneda: string
  tipoCambio: number
}

interface Emits {
  (e: 'update:moneda', value: string): void
  (e: 'update:tipoCambio', value: number): void
  (e: 'cambio'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Tipos de cambio por defecto
const tiposCambioDefecto = {
  USD: 3.85,
  EUR: 4.20,
  PEN: 1
}

// Métodos
const onMonedaChange = (event: Event) => {
  const target = event.target as HTMLSelectElement
  const nuevaMoneda = target.value
  
  // Establecer tipo de cambio por defecto al cambiar moneda
  const nuevoTipoCambio = tiposCambioDefecto[nuevaMoneda as keyof typeof tiposCambioDefecto] || 1
  
  emit('update:moneda', nuevaMoneda)
  emit('update:tipoCambio', nuevoTipoCambio)
  emit('cambio')
}

const onTipoCambioChange = (event: Event) => {
  const target = event.target as HTMLInputElement
  const value = parseFloat(target.value) || 1
  emit('update:tipoCambio', value)
  emit('cambio')
}
</script>