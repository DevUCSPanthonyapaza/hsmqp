<template>
  <div class="relative">
    <!-- Campo de búsqueda -->
    <div class="relative">
      <input
        v-model="searchTerm"
        type="text"
        placeholder="Buscar proveedor..."
        class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
        @focus="showDropdown = true"
        @input="buscarProveedores"
      />
      <div class="absolute inset-y-0 right-0 flex items-center pr-3">
        <svg class="w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
        </svg>
      </div>
    </div>

    <!-- Dropdown de resultados -->
    <div
      v-if="showDropdown && (proveedores.length > 0 || loading)"
      class="absolute z-10 w-full mt-1 bg-white border border-gray-300 rounded-lg shadow-lg max-h-60 overflow-y-auto"
    >
      <!-- Loading -->
      <div v-if="loading" class="px-4 py-2 text-gray-500 text-center">
        Buscando proveedores...
      </div>

      <!-- Lista de proveedores -->
      <div v-else>
        <button
          v-for="proveedor in proveedores"
          :key="proveedor.id"
          type="button"
          class="w-full px-4 py-2 text-left hover:bg-gray-50 focus:bg-gray-50 focus:outline-none"
          @click="seleccionarProveedor(proveedor)"
        >
          <div class="font-medium text-gray-900">{{ proveedor.razon_social }}</div>
          <div class="text-sm text-gray-500">{{ proveedor.numero_documento }} - {{ proveedor.correo }}</div>
        </button>

        <!-- Sin resultados -->
        <div v-if="proveedores.length === 0 && searchTerm" class="px-4 py-2 text-gray-500 text-center">
          No se encontraron proveedores
        </div>
      </div>
    </div>

    <!-- Proveedor seleccionado -->
    <div v-if="modelValue" class="mt-2 p-3 bg-blue-50 border border-blue-200 rounded-lg">
      <div class="flex items-center justify-between">
        <div>
          <div class="font-medium text-blue-900">{{ modelValue.razon_social }}</div>
          <div class="text-sm text-blue-700">{{ modelValue.numero_documento }} - {{ modelValue.correo }}</div>
        </div>
        <button
          type="button"
          class="text-blue-600 hover:text-blue-800"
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
import type { Proveedor } from '~/shared/types/egresos'

// Props
interface Props {
  modelValue?: Proveedor | null
}

const props = withDefaults(defineProps<Props>(), {
  modelValue: null
})

// Emits
const emit = defineEmits<{
  'update:modelValue': [value: Proveedor | null]
}>()

// Estado reactivo
const searchTerm = ref('')
const showDropdown = ref(false)
const proveedores = ref<Proveedor[]>([])
const loading = ref(false)

// Función para buscar proveedores
const buscarProveedores = async () => {
  if (!searchTerm.value || searchTerm.value.length < 2) {
    proveedores.value = []
    return
  }

  loading.value = true
  try {
    const response = await $fetch('/api/proveedores', {
      query: {
        razon_social: searchTerm.value,
        limit: 10
      }
    })
    
    if (response.success) {
      proveedores.value = (response.data as Proveedor[]) || []
    }
  } catch (error) {
    console.error('Error al buscar proveedores:', error)
    proveedores.value = []
  } finally {
    loading.value = false
  }
}

// Función para seleccionar un proveedor
const seleccionarProveedor = (proveedor: Proveedor) => {
  emit('update:modelValue', proveedor)
  searchTerm.value = proveedor.razon_social
  showDropdown.value = false
}

// Función para limpiar la selección
const limpiarSeleccion = () => {
  emit('update:modelValue', null)
  searchTerm.value = ''
  proveedores.value = []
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
    searchTerm.value = newValue.razon_social
  } else {
    searchTerm.value = ''
  }
}, { immediate: true })
</script>