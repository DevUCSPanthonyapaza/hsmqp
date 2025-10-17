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

    <!-- Formulario de creación fuera de resultados, debajo del input -->
    <div class="mt-2">
      <!-- Botón para mostrar el formulario inline 
      <div v-if="!mostrarInlineCrear">
        <button
          type="button"
          class="px-3 py-1.5 text-sm font-medium text-blue-600 hover:text-blue-800 hover:bg-blue-50 rounded"
          @click="toggleInlineCrear"
        >
          Agregar proveedor
        </button>
      </div>
       -->
      <div v-if="mostrarInlineCrear" class="p-4 border border-gray-300 rounded-lg bg-white shadow-sm">
        <div class="text-sm font-medium text-gray-700 mb-2">Crear nuevo proveedor</div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
          <div>
            <label class="block text-xs text-gray-600 mb-1">Tipo de documento *</label>
            <select
              v-model="nuevoProveedor.tipo_documento"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            >
              <option value="RUC">RUC</option>
              <option value="DNI">DNI</option>
            </select>
          </div>
          <div>
            <label class="block text-xs text-gray-600 mb-1">Número de documento *</label>
            <input
              v-model="nuevoProveedor.numero_documento"
              type="text"
              required
              placeholder="RUC (11) o DNI (8)"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
          </div>
          <div>
            <label class="block text-xs text-gray-600 mb-1">Razón social *</label>
            <input
              v-model="nuevoProveedor.razon_social"
              type="text"
              required
              placeholder="Nombre o razón social"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
          </div>
          <div class="md:col-span-3 text-xs text-gray-500">
            Se validará el largo: DNI 8 dígitos, RUC 11 dígitos.
          </div>
          <div class="md:col-span-3 flex justify-end gap-2">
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
              @click="crearProveedor"
              :disabled="creando || !puedeCrearProveedor"
            >
              {{ creando ? 'Creando...' : 'Crear proveedor' }}
            </button>
          </div>
          <div v-if="crearError" class="md:col-span-3 text-xs text-red-600">{{ crearError }}</div>
        </div>
      </div>
    </div>

    <!-- Dropdown de resultados -->
    <div
      v-if="showDropdown"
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
          <div>No se encontraron proveedores</div>
          <div class="text-sm text-blue-600 cursor-pointer" @click="toggleInlineCrear">Crear nuevo proveedor</div>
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
import { ref, watch, computed } from 'vue'
import type { Proveedor, ProveedorResponse, CrearProveedorRequest } from '~/shared/types/egresos'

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
const mostrarInlineCrear = ref(false)
const creando = ref(false)
const crearError = ref<string | null>(null)
const nuevoProveedor = ref<CrearProveedorRequest>({ tipo_documento: 'RUC', numero_documento: '', razon_social: '' })

const puedeCrearProveedor = computed(() => {
  const tipo = nuevoProveedor.value.tipo_documento
  const doc = (nuevoProveedor.value.numero_documento || '').trim()
  const razon = (nuevoProveedor.value.razon_social || '').trim()
  const lenOk = tipo === 'RUC' ? doc.length === 11 : tipo === 'DNI' ? doc.length === 8 : false
  return lenOk && razon.length > 1
})

// Función para buscar proveedores
const buscarProveedores = async () => {
  const term = (searchTerm.value || '').trim()
  if (!term || term.length < 2) {
    proveedores.value = []
    return
  }

  loading.value = true
  try {
    // Detectar si es documento (solo dígitos) o razón social
    const esDocumento = /^\d+$/.test(term)
    const query: any = { limit: 5 }
    if (esDocumento) {
      query.numero_documento = term
    } else {
      query.busqueda = term
    }

    const response = await $fetch('/api/proveedores', { query })

    if (response.success) {
      proveedores.value = (response.data?.proveedores as Proveedor[]) || []
    } else {
      proveedores.value = []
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

// Inicializar formulario con sugerencias del término de búsqueda
const initInlineForm = () => {
  crearError.value = null
  const term = (searchTerm.value || '').trim()
  if (/^\d+$/.test(term)) {
    nuevoProveedor.value.numero_documento = term
    nuevoProveedor.value.tipo_documento = term.length === 8 ? 'DNI' : 'RUC'
  } else {
    nuevoProveedor.value.razon_social = term
  }
}

const toggleInlineCrear = () => {
  if (!mostrarInlineCrear.value) {
    initInlineForm()
    // Ocultar dropdown al abrir el formulario
    showDropdown.value = false
  }
  mostrarInlineCrear.value = !mostrarInlineCrear.value
}

const resetInlineForm = () => {
  nuevoProveedor.value = { tipo_documento: 'RUC', numero_documento: '', razon_social: '' }
  crearError.value = null
  mostrarInlineCrear.value = false

}

// Crear proveedor vía API y seleccionar automáticamente
const crearProveedor = async () => {
  if (creando.value) return
  crearError.value = null

  const tipo = nuevoProveedor.value.tipo_documento
  const doc = (nuevoProveedor.value.numero_documento || '').trim()
  const razon = (nuevoProveedor.value.razon_social || '').trim()
  if (!tipo || !doc || !razon) {
    crearError.value = 'Tipo de documento, número y razón social son requeridos'
    return
  }

  creando.value = true
  try {
    const response = await $fetch<ProveedorResponse>('/api/proveedores', {
      method: 'POST',
      body: {
        tipo_documento: tipo,
        numero_documento: doc,
        razon_social: razon
      } as CrearProveedorRequest
    })

    if (response.success && response.data) {
      const creado = response.data as Proveedor
      // Autoseleccionar y limpiar
      seleccionarProveedor(creado)
      proveedores.value = [creado]
      resetInlineForm()
      mostrarInlineCrear.value = false
    } else {
      crearError.value = response.message || 'No se pudo crear el proveedor'
    }
  } catch (error: any) {
    crearError.value = error?.message || 'Error al crear el proveedor'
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
    searchTerm.value = newValue.razon_social
  } else {
    searchTerm.value = ''
  }
}, { immediate: true })
</script>