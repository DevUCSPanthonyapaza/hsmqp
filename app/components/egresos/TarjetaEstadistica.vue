<template>
  <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4">
    <div class="flex items-center justify-between mb-2">
      <h3 class="text-sm font-medium text-gray-600">{{ titulo }}</h3>
      <div v-if="tendencia !== undefined" class="flex items-center gap-1">
        <svg 
          v-if="tipoTendencia === 'asc'" 
          class="w-4 h-4 text-green-500" 
          fill="none" 
          stroke="currentColor" 
          viewBox="0 0 24 24"
        >
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 10l7-7m0 0l7 7m-7-7v18" />
        </svg>
        <svg 
          v-else 
          class="w-4 h-4 text-red-500" 
          fill="none" 
          stroke="currentColor" 
          viewBox="0 0 24 24"
        >
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 14l-7 7m0 0l-7-7m7 7V3" />
        </svg>
        <span 
          :class="[
            'text-xs font-medium',
            tipoTendencia === 'asc' ? 'text-green-600' : 'text-red-600'
          ]"
        >
          {{ tipoTendencia === 'asc' ? '▲' : '▼' }} {{ tendencia }}%
        </span>
      </div>
    </div>
    
    <div class="mb-1">
      <span class="text-2xl font-bold text-gray-900">
        {{ moneda }} {{ monto.toLocaleString() }}
      </span>
    </div>
    
    <div v-if="detalles" class="text-xs text-gray-500">
      {{ detalles }}
    </div>
  </div>
</template>

<script lang="ts" setup>
interface Props {
  titulo: string
  monto: number
  moneda: string
  tendencia?: number
  tipoTendencia?: 'asc' | 'desc'
  detalles?: string
}

defineProps<Props>()
</script>