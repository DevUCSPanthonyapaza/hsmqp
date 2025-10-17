<template>
  <div class="w-full">
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
      <!-- Leyenda -->
      <div class="space-y-3">
        <div 
          v-for="categoria in categorias" 
          :key="categoria.nombre"
          class="flex items-center gap-3"
        >
          <div 
            class="w-4 h-4 rounded"
            :class="categoria.clase"
          ></div>
          <span class="text-sm text-gray-700 flex-1">{{ categoria.nombre }}</span>
          <span class="text-sm font-medium text-gray-900">{{ categoria.porcentaje }}%</span>
        </div>
      </div>
      
      <!-- Gráfico de barras simple -->
      <div class="flex items-end gap-2 h-32">
        <div 
          v-for="categoria in categorias" 
          :key="categoria.nombre"
          class="flex-1 flex flex-col items-center"
        >
          <div
            class="w-full rounded-t transition-all duration-500"
            :class="categoria.clase"
            :style="{ height: `${categoria.porcentaje}%` }"
          ></div>
          <span class="text-xs text-gray-500 mt-1">{{ categoria.porcentaje }}%</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref } from 'vue'

const categorias = ref([
  { nombre: 'Corriente', porcentaje: 45, clase: 'bg-purple-600' },
  { nombre: 'Capital', porcentaje: 25, clase: 'bg-purple-400' },
  { nombre: 'Extraordinario', porcentaje: 15, clase: 'bg-purple-300' },
  { nombre: 'Formación', porcentaje: 10, clase: 'bg-purple-200' },
  { nombre: 'Comunicación', porcentaje: 5, clase: 'bg-purple-100' }
])
</script>