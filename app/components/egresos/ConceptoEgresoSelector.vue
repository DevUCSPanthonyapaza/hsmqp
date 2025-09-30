<template>
  <div class="relative">
    <!-- Campo de búsqueda -->
    <div class="relative">
      <input
        v-model="searchTerm"
        type="text"
        placeholder="Buscar concepto de egreso..."
        class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
        @focus="showDropdown = true"
        @input="buscarConceptos"
      />
      <div class="absolute inset-y-0 right-0 flex items-center pr-3">
        <svg class="w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
        </svg>
      </div>
    </div>

    <!-- Dropdown de resultados -->
    <div
      v-if="showDropdown && (conceptos.length > 0 || loading)"
      class="absolute z-10 w-full mt-1 bg-white border border-gray-300 rounded-lg shadow-lg max-h-60 overflow-y-auto"
    >
      <!-- Loading -->
      <div v-if="loading" class="px-4 py-2 text-gray-500 text-center">
        Buscando conceptos...
      </div>

      <!-- Lista de conceptos -->
      <div v-else>
        <button
          v-for="concepto in conceptos"
          :key="concepto.id"
          type="button"
          class="w-full px-4 py-2 text-left hover:bg-gray-50 focus:bg-gray-50 focus:outline-none"
          @click="seleccionarConcepto(concepto)"
        >
          <div class="font-medium text-gray-900">{{ concepto.descripcion }}</div>
          <div class="text-sm text-gray-500">{{ concepto.codigo }} - {{ concepto.tipo }}</div>
        </button>

        <!-- Sin resultados -->
        <div v-if="conceptos.length === 0 && searchTerm" class="px-4 py-2 text-gray-500 text-center">
          No se encontraron conceptos
        </div>
      </div>
    </div>

    <!-- Concepto seleccionado -->
    <div v-if="modelValue" class="mt-2 p-3 bg-green-50 border border-green-200 rounded-lg">
      <div class="flex items-center justify-between">
        <div>
          <div class="font-medium text-green-900">{{ modelValue.descripcion }}</div>
          <div class="text-sm text-green-700">{{ modelValue.codigo }} - {{ modelValue.tipo }}</div>
        </div>
        <button
          type="button"
          class="text-green-600 hover:text-green-800"
          @click="limpiarSeleccion"
        >
          <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, watch } from 'vue'
import type { ConceptoEgreso } from '~/shared/types/egresos'

// Props
interface Props {
  modelValue?: ConceptoEgreso | null
}

const props = withDefaults(defineProps<Props>(), {
  modelValue: null
})

// Emits
const emit = defineEmits<{
  'update:modelValue': [value: ConceptoEgreso | null]
}>()

// Estado reactivo
const searchTerm = ref('')
const showDropdown = ref(false)
const conceptos = ref<ConceptoEgreso[]>([])
const loading = ref(false)

// Función para buscar conceptos
const buscarConceptos = async () => {
  if (!searchTerm.value || searchTerm.value.length < 2) {
    conceptos.value = []
    return
  }

  loading.value = true
  try {
    const response = await $fetch('/api/conceptos-egresos', {
      query: {
        descripcion: searchTerm.value,
        estado: true,
        limit: 10
      }
    })
    
    if (response.success) {
      conceptos.value = (response.data as ConceptoEgreso[]) || []
    }
  } catch (error) {
    console.error('Error al buscar conceptos:', error)
    conceptos.value = []
  } finally {
    loading.value = false
  }
}

// Función para seleccionar un concepto
const seleccionarConcepto = (concepto: ConceptoEgreso) => {
  emit('update:modelValue', concepto)
  searchTerm.value = concepto.descripcion
  showDropdown.value = false
}

// Función para limpiar la selección
const limpiarSeleccion = () => {
  emit('update:modelValue', null)
  searchTerm.value = ''
  conceptos.value = []
}

// Watcher para cerrar dropdown al hacer clic fuera
watch(showDropdown, (newValue) => {
  if (newValue) {
    // Cerrar dropdown al hacer clic fuera
    const handleClickOutside = (event: Event) => {
      const target = event.target as HTMLElement
      if (!target.closest('.relative')) {
        showDropdown.value = false
        document.removeEventListener('click', handleClickOutside)
      }
    }
    
    setTimeout(() => {
      document.addEventListener('click', handleClickOutside)
    }, 100)
  }
})

// Inicializar con el valor del modelo si existe
watch(() => props.modelValue, (newValue) => {
  if (newValue) {
    searchTerm.value = newValue.descripcion
  } else {
    searchTerm.value = ''
  }
}, { immediate: true })
</script>