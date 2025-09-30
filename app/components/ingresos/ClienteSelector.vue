<template>
  <div class="cliente-selector">
    <div class="flex flex-col space-y-4">
      <!-- Búsqueda de cliente existente -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Buscar Cliente Existente
        </label>
        <div class="relative">
          <input
            v-model="searchTerm"
            type="text"
            placeholder="Buscar por nombre o documento..."
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            @input="buscarClientes"
          />
          <div v-if="loading" class="absolute right-3 top-2">
            <div class="animate-spin rounded-full h-5 w-5 border-b-2 border-blue-500"></div>
          </div>
        </div>
        
        <!-- Lista de resultados -->
        <div v-if="clientes.length > 0" class="mt-2 max-h-60 overflow-y-auto border border-gray-200 rounded-md bg-white shadow-lg">
          <div
            v-for="cliente in clientes"
            :key="cliente.id"
            class="p-3 hover:bg-gray-50 cursor-pointer border-b border-gray-100 last:border-b-0"
            @click="seleccionarCliente(cliente)"
          >
            <div class="flex justify-between items-start">
              <div>
                <p class="font-medium text-gray-900">{{ cliente.nombre_razon_social }}</p>
                <p class="text-sm text-gray-600">{{ cliente.tipo_documento }}: {{ cliente.numero_documento }}</p>
                <p v-if="cliente.beneficiado_info" class="text-xs text-blue-600">
                  Beneficiado: {{ cliente.beneficiado_info.nombres }} {{ cliente.beneficiado_info.apellidos }}
                </p>
              </div>
              <span class="text-xs px-2 py-1 rounded-full" :class="{
                'bg-blue-100 text-blue-800': cliente.tipo_cliente === TipoCliente.NATURAL,
                'bg-green-100 text-green-800': cliente.tipo_cliente === TipoCliente.JURIDICO
              }">
                {{ cliente.tipo_cliente }}
              </span>
            </div>
          </div>
        </div>
        
        <!-- Mensaje cuando no hay resultados -->
        <div v-else-if="searchTerm && !loading" class="mt-2 p-3 text-sm text-gray-500 bg-gray-50 rounded-md">
          No se encontraron clientes. 
          <button 
            @click="mostrarFormularioNuevo = true"
            class="text-blue-600 hover:text-blue-800 underline ml-1"
          >
            Crear nuevo cliente
          </button>
        </div>
      </div>
      
      <!-- Botón para crear nuevo cliente -->
      <div class="flex justify-center">
        <button
          @click="mostrarFormularioNuevo = !mostrarFormularioNuevo"
          class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2"
        >
          {{ mostrarFormularioNuevo ? 'Cancelar' : 'Crear Nuevo Cliente' }}
        </button>
      </div>
      
      <!-- Formulario para nuevo cliente -->
      <div v-if="mostrarFormularioNuevo" class="border border-gray-200 rounded-lg p-4 bg-gray-50">
        <h3 class="text-lg font-medium text-gray-900 mb-4">Nuevo Cliente</h3>
        
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <!-- Tipo de cliente -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Cliente *</label>
            <select
              v-model="nuevoCliente.tipo_cliente"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              required
            >
              <option value="">Seleccionar...</option>
              <option :value="TipoCliente.NATURAL">Persona Natural</option>
              <option :value="TipoCliente.JURIDICO">Persona Jurídica</option>
            </select>
          </div>
          
          <!-- Tipo de documento -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Documento *</label>
            <select
              v-model="nuevoCliente.tipo_documento"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              required
            >
              <option value="">Seleccionar...</option>
              <option value="DNI">DNI</option>
              <option value="RUC">RUC</option>
              <option value="CE">Carné de Extranjería</option>
              <option value="PASAPORTE">Pasaporte</option>
            </select>
          </div>
          
          <!-- Número de documento -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Número de Documento *</label>
            <input
              v-model="nuevoCliente.numero_documento"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              :placeholder="getDocumentPlaceholder()"
              required
            />
          </div>
          
          <!-- Nombre/Razón Social -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              {{ nuevoCliente.tipo_cliente === TipoCliente.JURIDICO ? 'Razón Social' : 'Nombres y Apellidos' }} *
            </label>
            <input
              v-model="nuevoCliente.nombre_razon_social"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              required
            />
          </div>
          
          <!-- Nombre comercial (solo para jurídico) -->
          <div v-if="nuevoCliente.tipo_cliente === TipoCliente.JURIDICO">
            <label class="block text-sm font-medium text-gray-700 mb-1">Nombre Comercial</label>
            <input
              v-model="nuevoCliente.nombre_comercial"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            />
          </div>
          
          <!-- Dirección -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Dirección</label>
            <input
              v-model="nuevoCliente.direccion"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            />
          </div>
          
          <!-- Teléfono -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Teléfono</label>
            <input
              v-model="nuevoCliente.telefono"
              type="tel"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            />
          </div>
          
          <!-- Correo -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Correo Electrónico</label>
            <input
              v-model="nuevoCliente.correo"
              type="email"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            />
          </div>
        </div>
        
        <!-- Botones del formulario -->
        <div class="flex justify-end space-x-3 mt-6">
          <button
            @click="cancelarNuevoCliente"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-blue-500"
          >
            Cancelar
          </button>
          <button
            @click="crearCliente"
            :disabled="creandoCliente || !esFormularioValido"
            class="px-4 py-2 bg-green-600 text-white rounded-md hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-green-500 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            {{ creandoCliente ? 'Creando...' : 'Crear Cliente' }}
          </button>
        </div>
      </div>
      
      <!-- Cliente seleccionado -->
      <div v-if="clienteSeleccionado" class="border border-green-200 rounded-lg p-4 bg-green-50">
        <div class="flex justify-between items-start">
          <div>
            <h3 class="text-lg font-medium text-green-900">Cliente Seleccionado</h3>
            <p class="font-medium text-green-800">{{ clienteSeleccionado.nombre_razon_social }}</p>
            <p class="text-sm text-green-700">{{ clienteSeleccionado.tipo_documento }}: {{ clienteSeleccionado.numero_documento }}</p>
            <p v-if="clienteSeleccionado.beneficiado_info" class="text-sm text-green-600">
              Beneficiado: {{ clienteSeleccionado.beneficiado_info.nombres }} {{ clienteSeleccionado.beneficiado_info.apellidos }}
            </p>
          </div>
          <button
            @click="limpiarSeleccion"
            class="text-green-600 hover:text-green-800"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
            </svg>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import type { Cliente, CrearClienteRequest } from '~/shared/types/ingresos'
import { TipoCliente } from '~/shared/types/ingresos'

// Props
interface Props {
  modelValue?: Cliente | null
}

const props = withDefaults(defineProps<Props>(), {
  modelValue: null
})

// Emits
const emit = defineEmits<{
  'update:modelValue': [cliente: Cliente | null]
}>()

// Estado reactivo
const searchTerm = ref('')
const clientes = ref<any[]>([])
const loading = ref(false)
const mostrarFormularioNuevo = ref(false)
const creandoCliente = ref(false)
const clienteSeleccionado = ref<any>(props.modelValue)

// Formulario de nuevo cliente
const nuevoCliente = ref<CrearClienteRequest>({
  tipo_cliente: TipoCliente.NATURAL,
  tipo_documento: '',
  numero_documento: '',
  nombre_razon_social: '',
  nombre_comercial: '',
  direccion: '',
  telefono: '',
  correo: ''
})

// Computed
const esFormularioValido = computed(() => {
  return nuevoCliente.value.tipo_cliente &&
         nuevoCliente.value.tipo_documento &&
         nuevoCliente.value.numero_documento &&
         nuevoCliente.value.nombre_razon_social
})

// Watchers
watch(() => props.modelValue, (newValue) => {
  clienteSeleccionado.value = newValue
})

watch(clienteSeleccionado, (newValue) => {
  emit('update:modelValue', newValue)
})

// Métodos
const buscarClientes = async () => {
  if (searchTerm.value.length < 2) {
    clientes.value = []
    return
  }
  
  loading.value = true
  try {
    const { data } = await $fetch('/api/clientes', {
      query: {
        nombre_razon_social: searchTerm.value,
        numero_documento: searchTerm.value,
        limit: 10
      }
    })
    
    clientes.value = (data || []) as any[]
  } catch (error) {
    console.error('Error al buscar clientes:', error)
    clientes.value = []
  } finally {
    loading.value = false
  }
}

const seleccionarCliente = (cliente: Cliente) => {
  clienteSeleccionado.value = cliente
  searchTerm.value = ''
  clientes.value = []
}

const limpiarSeleccion = () => {
  clienteSeleccionado.value = null
  searchTerm.value = ''
  clientes.value = []
}

const getDocumentPlaceholder = () => {
  switch (nuevoCliente.value.tipo_documento) {
    case 'DNI': return '12345678'
    case 'RUC': return '12345678901'
    case 'CE': return '123456789'
    case 'PASAPORTE': return 'ABC123456'
    default: return 'Número de documento'
  }
}

const crearCliente = async () => {
  if (!esFormularioValido.value) return
  
  creandoCliente.value = true
  try {
    const response = await $fetch('/api/clientes', {
      method: 'POST',
      body: nuevoCliente.value
    })
    
    if (response.success && response.data) {
      clienteSeleccionado.value = response.data as any
      cancelarNuevoCliente()
      // Mostrar mensaje de éxito
      console.log('Cliente creado exitosamente')
    } else {
      throw new Error(response.message || 'Error al crear cliente')
    }
  } catch (error) {
    console.error('Error al crear cliente:', error)
    // Mostrar mensaje de error
  } finally {
    creandoCliente.value = false
  }
}

const cancelarNuevoCliente = () => {
  mostrarFormularioNuevo.value = false
  nuevoCliente.value = {
    tipo_cliente: TipoCliente.NATURAL,
    tipo_documento: '',
    numero_documento: '',
    nombre_razon_social: '',
    nombre_comercial: '',
    direccion: '',
    telefono: '',
    correo: ''
  }
}
</script>

<style scoped>
.cliente-selector {
  @apply w-full;
}
</style>