<template>
  <div class="bg-white rounded-lg shadow-sm border p-6 mb-6">
    <h2 class="text-lg font-semibold text-gray-900 mb-4">Filtros de Reportes</h2>
    
    <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
      <!-- Fecha Inicio -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">
          Fecha Inicio
        </label>
        <input
          :value="filtros.fechaInicio"
          @input="$emit('actualizar-filtro', 'fechaInicio', ($event.target as HTMLInputElement)?.value || '')"
          type="date"
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
        />
      </div>

      <!-- Fecha Fin -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">
          Fecha Fin
        </label>
        <input
          :value="filtros.fechaFin"
          @input="$emit('actualizar-filtro', 'fechaFin', ($event.target as HTMLInputElement)?.value || '')"
          type="date"
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
        />
      </div>

      <!-- Tipo de Reporte -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">
          Tipo de Reporte
        </label>
        <select
          :value="filtros.tipoReporte"
          @change="$emit('actualizar-filtro', 'tipoReporte', ($event.target as HTMLSelectElement)?.value || '')"
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
        >
          <option value="">Todos</option>
          <option value="financiero">Financiero</option>
          <option value="empresarial">Empresarial</option>
          <option value="administrativo">Administrativo</option>
        </select>
      </div>

      <!-- Botones de Acción -->
      <div class="flex items-end space-x-2">
        <button
          @click="$emit('limpiar-filtros')"
          class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50"
        >
          Limpiar
        </button>
        <button
          :disabled="!filtrosValidos || loading"
          class="px-4 py-2 text-sm font-medium text-white bg-purple-600 rounded-md hover:bg-purple-700 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          <span v-if="loading">Cargando...</span>
          <span v-else>Aplicar</span>
        </button>
      </div>
    </div>

    <!-- Períodos Rápidos -->
    <div class="mt-4 pt-4 border-t border-gray-200">
      <p class="text-sm font-medium text-gray-700 mb-2">Períodos Rápidos:</p>
      <div class="flex flex-wrap gap-2">
        <button
          @click="$emit('establecer-periodo', 'hoy')"
          class="px-3 py-1 text-xs font-medium text-purple-600 bg-purple-50 rounded-full hover:bg-purple-100"
        >
          Hoy
        </button>
        <button
          @click="$emit('establecer-periodo', 'semana')"
          class="px-3 py-1 text-xs font-medium text-purple-600 bg-purple-50 rounded-full hover:bg-purple-100"
        >
          Esta Semana
        </button>
        <button
          @click="$emit('establecer-periodo', 'mes')"
          class="px-3 py-1 text-xs font-medium text-purple-600 bg-purple-50 rounded-full hover:bg-purple-100"
        >
          Este Mes
        </button>
        <button
          @click="$emit('establecer-periodo', 'trimestre')"
          class="px-3 py-1 text-xs font-medium text-purple-600 bg-purple-50 rounded-full hover:bg-purple-100"
        >
          Este Trimestre
        </button>
        <button
          @click="$emit('establecer-periodo', 'año')"
          class="px-3 py-1 text-xs font-medium text-purple-600 bg-purple-50 rounded-full hover:bg-purple-100"
        >
          Este Año
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Props {
  filtros: {
    fechaInicio: string
    fechaFin: string
    tipoReporte: string
  }
  filtrosValidos: boolean
  loading: boolean
}

defineProps<Props>()

defineEmits<{
  'actualizar-filtro': [campo: string, valor: string]
  'establecer-periodo': [periodo: string]
  'limpiar-filtros': []
}>()
</script>