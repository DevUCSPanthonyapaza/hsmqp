<template>
  <div class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
    <div class="bg-white rounded-lg shadow-xl max-w-md w-full">
      <div class="flex items-center justify-between p-6 border-b border-gray-200">
        <h3 class="text-lg font-semibold text-gray-900">Todas las Categorías</h3>
        <button
          @click="$emit('cerrar')"
          class="text-gray-400 hover:text-gray-600 transition-colors"
        >
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>
      
      <div class="p-6 max-h-96 overflow-y-auto">
        <div class="space-y-2">
          <div
            v-for="categoria in todasLasCategorias"
            :key="categoria"
            class="flex items-center gap-3 p-2 hover:bg-gray-50 rounded-md"
          >
            <input
              type="checkbox"
              :id="categoria"
              :value="categoria"
              v-model="categoriasSeleccionadas"
              class="w-4 h-4 text-purple-600 border-gray-300 rounded focus:ring-purple-500"
            />
            <label :for="categoria" class="text-sm text-gray-700 cursor-pointer">
              {{ categoria }}
            </label>
          </div>
        </div>
      </div>
      
      <div class="flex justify-end gap-3 p-6 border-t border-gray-200">
        <button
          @click="$emit('cerrar')"
          class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 transition-colors"
        >
          Cancelar
        </button>
        <button
          @click="aplicarCategorias"
          class="px-4 py-2 text-sm font-medium text-white bg-purple-600 border border-transparent rounded-md hover:bg-purple-700 transition-colors"
        >
          Aplicar
        </button>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref } from 'vue'

interface Emits {
  (e: 'cerrar'): void
  (e: 'categorias-seleccionadas', categorias: string[]): void
}

const emit = defineEmits<Emits>()

const todasLasCategorias = [
  'CORRIENTE', 'CAPITAL', 'EXTRAORDINARIO', 'FORMACIÓN', 'COMUNICACIÓN',
  'MARKETING', 'FESTIVIDADES', 'MANTENIMIENTO', 'ADMINISTRATIVO', 'LOGÍSTICA'
]

const categoriasSeleccionadas = ref<string[]>([])

const aplicarCategorias = () => {
  emit('categorias-seleccionadas', categoriasSeleccionadas.value)
}
</script>