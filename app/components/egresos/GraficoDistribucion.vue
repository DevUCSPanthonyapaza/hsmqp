<template>
  <div class="w-full">
    <!-- Leyenda -->
    <div class="flex flex-wrap gap-4 mb-6 justify-center">
      <div 
        v-for="(item, index) in datos" 
        :key="index"
        class="flex items-center"
      >
        <div 
          class="w-3 h-3 rounded-full mr-2"
          :style="{ backgroundColor: colores[index] }"
        ></div>
        <span class="text-sm text-text-light dark:text-text-dark">
          {{ item.categoria }} ({{ item.porcentaje }}%)
        </span>
        <span class="text-sm text-subtext-light dark:text-subtext-dark ml-1">
          - S/ {{ item.monto.toLocaleString() }}
        </span>
      </div>
    </div>

    <!-- Gráfico de Barras -->
    <div class="space-y-3">
      <div 
        v-for="(item, index) in datos" 
        :key="index"
        class="flex items-center"
      >
        <span class="text-sm font-medium text-text-light dark:text-text-dark w-32 truncate">
          {{ item.categoria }}
        </span>
        <div class="flex-1 ml-4">
          <div class="flex items-center justify-between mb-1">
            <span class="text-xs text-subtext-light dark:text-subtext-dark">
              {{ item.porcentaje }}%
            </span>
            <span class="text-xs font-medium text-text-light dark:text-text-dark">
              S/ {{ item.monto.toLocaleString() }}
            </span>
          </div>
          <div class="w-full bg-gray-200 dark:bg-gray-700 rounded-full h-3">
            <div 
              class="h-3 rounded-full transition-all duration-500 ease-out"
              :style="{
                width: `${item.porcentaje}%`,
                backgroundColor: colores[index]
              }"
            ></div>
          </div>
        </div>
      </div>
    </div>

    <!-- Total -->
    <div class="mt-6 pt-4 border-t border-gray-200 dark:border-gray-700 text-center">
      <span class="text-sm text-subtext-light dark:text-subtext-dark">
        Total Mensual: 
      </span>
      <span class="text-lg font-bold text-text-light dark:text-text-dark ml-2">
        S/ {{ totalMensual.toLocaleString() }}
      </span>
    </div>
  </div>
</template>

<script lang="ts" setup>
interface DatoGrafico {
  categoria: string
  porcentaje: number
  monto: number
}

interface Props {
  datos: DatoGrafico[]
}

const props = defineProps<Props>()

// Colores para las categorías
const colores = [
  '#3B82F6', // Azul - Corriente
  '#10B981', // Verde - Capital
  '#F59E0B', // Amarillo - Extraordinario
  '#8B5CF6', // Púrpura - Formación
  '#EF4444', // Rojo - Comunicación
  '#F97316', // Naranja - Festividades
  '#06B6D4', // Cian - Marketing
  '#84CC16'  // Lima - Otros
]

// Total mensual calculado
const totalMensual = computed(() => {
  return props.datos.reduce((total, item) => total + item.monto, 0)
})
</script>