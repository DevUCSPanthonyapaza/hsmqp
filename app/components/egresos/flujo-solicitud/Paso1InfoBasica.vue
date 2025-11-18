<!-- components/egresos/flujo-solicitud/Paso1InfoBasica.vue -->
<template>
  <div class="max-w-2xl mx-auto">
    <!-- Header del Paso -->
    <div class="text-center mb-8">
      <div class="w-16 h-16 bg-purple-100 rounded-full flex items-center justify-center mx-auto mb-4">
        <svg class="w-8 h-8 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/>
        </svg>
      </div>
      <h2 class="text-2xl font-bold text-gray-900 mb-2">Información Básica</h2>
      <p class="text-gray-600">Proporciona los datos principales del gasto</p>
    </div>

    <!-- Formulario -->
    <div class="space-y-6">
      <!-- Proveedor -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-3">
          Proveedor *
        </label>
        <div class="border border-gray-300 rounded-lg p-3 bg-white">
          <select 
            v-model="datosLocales.proveedor_id"
            class="w-full bg-transparent outline-none"
            :disabled="loadingProveedores"
            @change="seleccionarProveedor"
          >
            <option value="">
              {{ loadingProveedores ? 'Cargando proveedores...' : 'Seleccionar proveedor...' }}
            </option>
            <option v-for="proveedor in proveedores" :key="proveedor.id" :value="proveedor.id">
              {{ proveedor.razon_social }} - {{ proveedor.numero_documento }}
            </option>
          </select>
        </div>
        <p class="text-xs text-gray-500 mt-1">
          Selecciona el proveedor para esta solicitud de gasto
        </p>
      </div>

      <!-- Tipo de Gasto y Categoría -->
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Tipo de Gasto *
          </label>
          <select
            v-model="datosLocales.tipo_gasto"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
            @change="seleccionarTipoGasto"
          >
            <option value="">Seleccionar tipo</option>
            <option v-for="tipo in tiposGasto" :key="tipo.id" :value="tipo.id">
              {{ tipo.nombre }}
            </option>
          </select>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Categoría *
          </label>
          <select
            v-model="datosLocales.categoria"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
            :disabled="!datosLocales.tipo_gasto || loadingCategorias"
            @change="onDatosCambiados"
          >
            <option value="">
              {{ loadingCategorias ? 'Cargando categorías...' : 'Seleccionar categoría' }}
            </option>
            <option v-for="categoria in categorias" :key="categoria.id" :value="categoria.nombre">
              {{ categoria.nombre }}
            </option>
          </select>
        </div>
      </div>

      <!-- Descripción -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Descripción del Gasto *
        </label>
        <textarea
          v-model="datosLocales.descripcion"
          rows="3"
          placeholder="Describe detalladamente el propósito de este gasto..."
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors resize-none"
          @input="onDatosCambiados"
        ></textarea>
      </div>

      <!-- Monto y Moneda -->
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Moneda *
          </label>
          <select
            v-model="datosLocales.moneda"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white"
            @change="onDatosCambiados"
          >
            <option value="PEN">Soles (PEN)</option>
            <option value="USD">Dólares (USD)</option>
          </select>
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Monto Total *
          </label>
          <div class="relative">
            <span class="absolute left-3 top-1/2 -translate-y-1/2 text-gray-500">
              {{ getSimboloMoneda(datosLocales.moneda) }}
            </span>
            <input
              v-model="datosLocales.monto_total"
              type="number"
              step="0.01"
              min="0"
              class="w-full pl-10 pr-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white"
              @input="onDatosCambiados"
            >
          </div>
        </div>
      </div>

      <!-- Método de Pago -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Método de Pago Previsto *
        </label>
        <select
          v-model="datosLocales.metodo_pago"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white"
          @change="onDatosCambiados"
        >
          <option value="transferencia">Transferencia Bancaria</option>
          <option value="cheque">Cheque</option>
          <option value="efectivo">Efectivo</option>
        </select>
      </div>
    </div>

    <!-- Navegación -->
    <div class="flex justify-end pt-8 mt-8 border-t border-gray-200">
      <button
        @click="siguiente"
        :disabled="!formularioValido"
        :class="[
          'px-6 py-3 rounded-lg font-medium transition-all duration-200 flex items-center',
          formularioValido
            ? 'bg-purple-600 text-white hover:bg-purple-700 shadow-sm hover:shadow-md transform hover:-translate-y-0.5'
            : 'bg-gray-100 text-gray-400 cursor-not-allowed'
        ]"
      >
        Continuar
        <svg class="w-4 h-4 ml-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
        </svg>
      </button>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, computed, watch, onMounted, watchEffect } from 'vue' // AÑADIDO watchEffect
import { useProveedores } from '~/composables/useProveedores'

interface Props {
  datos: any
}

interface Emits {
  (e: 'actualizar-datos', datos: any): void
  (e: 'siguiente'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Composables
const { proveedores, loading: loadingProveedores, cargarProveedores } = useProveedores()

// Datos locales del paso
const datosLocales = ref({
  proveedor_id: null as string | null,
  proveedor_nombre: '',
  tipo_gasto: '',
  categoria: '',
  descripcion: '',
  monto_total: 0,
  moneda: 'PEN',
  tipo_cambio: 1,
  metodo_pago: 'transferencia'
})

// Estado
const loadingCategorias = ref(false)
const categorias = ref<Array<{ id: string, nombre: string }>>([])

// Tipos de gasto
const tiposGasto = [
  { id: 'Corriente', nombre: 'Gasto Corriente' },
  { id: 'Capital', nombre: 'Gasto de Capital' },
  { id: 'Extraordinario', nombre: 'Gasto Extraordinario' },
  { id: 'Formacion', nombre: 'Formación y Capacitación' },
  { id: 'Festividades', nombre: 'Gastos por Festividades' },
  { id: 'Comunicacion', nombre: 'Comunicación y Difusión' }
]

// Computed
const formularioValido = computed(() => {
  return datosLocales.value.tipo_gasto && 
         datosLocales.value.categoria &&
         datosLocales.value.descripcion &&
         datosLocales.value.monto_total > 0 &&
         datosLocales.value.metodo_pago
})

// Métodos
const getSimboloMoneda = (moneda: string) => {
  switch (moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    default: return moneda
  }
}

const seleccionarProveedor = () => {
  const proveedor = proveedores.value.find(p => p.id === datosLocales.value.proveedor_id)
  if (proveedor) {
    datosLocales.value.proveedor_nombre = proveedor.razon_social
  }
  onDatosCambiados()
}

const seleccionarTipoGasto = async () => {
  // Resetear categoría al cambiar tipo de gasto
  datosLocales.value.categoria = ''
  categorias.value = [] // LIMPIAR CATEGORÍAS INMEDIATAMENTE
  
  if (!datosLocales.value.tipo_gasto) {
    onDatosCambiados()
    return
  }

  // Cargar categorías por tipo de gasto
  await cargarCategoriasPorTipo(datosLocales.value.tipo_gasto)
  onDatosCambiados()
}

const cargarCategoriasPorTipo = async (tipoGasto: string) => {
  loadingCategorias.value = true
  
  try {
    const response = await $fetch<any>('/api/egresos/categorias', {
      query: { tipo_gasto: tipoGasto }
    })

    if (response.success) {
      categorias.value = response.data || []
    } else {
      categorias.value = []
    }
  } catch (error: any) {
    console.error('Error al cargar categorías:', error)
    categorias.value = []
  } finally {
    loadingCategorias.value = false
  }
}

const onDatosCambiados = () => {
  emit('actualizar-datos', datosLocales.value)
}

const siguiente = () => {
  if (formularioValido.value) {
    emit('siguiente')
  }
}

// CORREGIDO: Usar watch en lugar de watchEffect para mejor control
watch(
  () => props.datos,
  (nuevosDatos) => {
    if (nuevosDatos) {
      datosLocales.value = { ...datosLocales.value, ...nuevosDatos }
      
      // Si hay tipo_gasto y es diferente al actual, cargar sus categorías
      if (nuevosDatos.tipo_gasto && nuevosDatos.tipo_gasto !== datosLocales.value.tipo_gasto) {
        cargarCategoriasPorTipo(nuevosDatos.tipo_gasto)
      }
    }
  },
  { immediate: true, deep: true }
)

// NUEVO: Watch para limpiar categorías cuando tipo_gasto se vacíe
watch(
  () => datosLocales.value.tipo_gasto,
  (nuevoTipoGasto) => {
    if (!nuevoTipoGasto) {
      categorias.value = []
      datosLocales.value.categoria = ''
    }
  }
)

// Lifecycle
onMounted(() => {
  cargarProveedores()
  
  // Cargar categorías si ya hay un tipo_gasto seleccionado
  if (datosLocales.value.tipo_gasto) {
    cargarCategoriasPorTipo(datosLocales.value.tipo_gasto)
  }
})
</script>