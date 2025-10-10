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

    <!-- Formulario de creación fuera de los resultados, justo debajo del input -->
    <div class="mt-2">
      <!-- 
        <div v-if="!mostrarInlineCrear">
          <button
            type="button"
            class="px-3 py-1.5 text-sm font-medium text-blue-600 hover:text-blue-800 hover:bg-blue-50 rounded"
            @click="toggleInlineCrear"
          >
            Agregar concepto
          </button>
        </div>
      -->
      <div v-if="mostrarInlineCrear" class="p-4 border border-gray-300 rounded-lg bg-white shadow-sm">
        <div class="text-sm font-medium text-gray-700 mb-2">Crear nuevo concepto</div>
        <div class="grid grid-cols-2 gap-3">
          <div>
            <label class="block text-xs text-gray-600 mb-1">Código *</label>
            <input
              v-model="nuevoConcepto.codigo"
              type="text"
              required
              placeholder="Código contable"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
          </div>
          <div>
            <label class="block text-xs text-gray-600 mb-1">Descripción *</label>
            <input
              v-model="nuevoConcepto.descripcion"
              type="text"
              required
              placeholder="Descripción del concepto"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
          </div>
          <p class="text-xs text-gray-500">
            Tipo se establecerá como "Otros" y el estado como activo. Podrá editarlo luego en Configuración.
          </p>
          <div class="flex justify-end gap-2">
            <button
              type="button"
              class="px-3 py-2 border border-gray-300 text-gray-700 rounded-md hover:bg-gray-50 focus:outline-none"
              @click="resetInlineForm"
              :disabled="creando"
            >
              Limpiar
            </button>
            <button
              type="button"
              class="px-3 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none disabled:opacity-50"
              @click="crearConcepto"
              :disabled="creando || !nuevoConcepto.codigo.trim() || !nuevoConcepto.descripcion.trim()"
            >
              {{ creando ? 'Creando...' : 'Crear' }}
            </button>
          </div>
          <div v-if="crearError" class="text-xs text-red-600">{{ crearError }}</div>
        </div>
      </div>
    </div>

    <!-- Dropdown solo de resultados -->
    <div
      v-if="showDropdown"
      class="absolute z-10 w-full mt-1 bg-white border border-gray-300 rounded-lg shadow-lg max-h-96 overflow-y-auto"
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
          <div>No se encontraron conceptos</div>
          <div class="text-sm text-blue-600 cursor-pointer" @click="toggleInlineCrear">Crear nuevo concepto</div>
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
import { TipoConceptoEgreso } from '~/shared/types/egresos'
import type { ConceptoEgreso, ConceptoEgresoResponse } from '~/shared/types/egresos'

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
const mostrarInlineCrear = ref(false)
const creando = ref(false)
const crearError = ref<string | null>(null)
const nuevoConcepto = ref<{ codigo: string; descripcion: string }>({ codigo: '', descripcion: '' })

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

// Inicializar formulario inline con sugerencias desde el término de búsqueda
const initInlineForm = () => {
  crearError.value = null
  nuevoConcepto.value.descripcion = (searchTerm.value || '').trim()
  nuevoConcepto.value.codigo = (searchTerm.value || '')
    .trim()
    .toUpperCase()
    .replace(/\s+/g, '_')
    .replace(/[^A-Z0-9_\-]/g, '')
}

const toggleInlineCrear = () => {
  if (!mostrarInlineCrear.value) {
    initInlineForm()
    // Ocultar dropdown de resultados al abrir el formulario de creación
    showDropdown.value = false
  }
  mostrarInlineCrear.value = !mostrarInlineCrear.value
}

const resetInlineForm = () => {
  nuevoConcepto.value = { codigo: '', descripcion: '' }
  crearError.value = null
  mostrarInlineCrear.value = false
}

// Crear concepto vía API y seleccionar automáticamente
const crearConcepto = async () => {
  if (creando.value) return
  const codigo = nuevoConcepto.value.codigo.trim()
  const descripcion = nuevoConcepto.value.descripcion.trim()
  if (!codigo || !descripcion) {
    crearError.value = 'Código y descripción son requeridos'
    return
  }

  creando.value = true
  crearError.value = null
  try {
    const response = await $fetch<ConceptoEgresoResponse>('/api/conceptos-egresos', {
      method: 'POST',
      body: {
        codigo,
        descripcion,
        tipo: TipoConceptoEgreso.OTROS,
        estado: true
      }
    })

    if (response.success && response.data) {
      const creado = response.data as ConceptoEgreso
      // Autoseleccionar y cerrar UI
      seleccionarConcepto(creado)
      // Guardar el único resultado mostrado
      conceptos.value = [creado]
      // Limpiar formulario
      resetInlineForm()
      mostrarInlineCrear.value = false
    } else {
      crearError.value = response.message || 'No se pudo crear el concepto'
    }
  } catch (error: any) {
    crearError.value = error?.message || 'Error al crear el concepto'
  } finally {
    creando.value = false
  }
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