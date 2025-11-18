<template>
  <div class="max-w-2xl mx-auto">
    <!-- Header del Paso Responsive -->
    <div class="text-center mb-6 sm:mb-8">
      <div class="w-12 h-12 sm:w-16 sm:h-16 bg-purple-50 rounded-full flex items-center justify-center mx-auto mb-3 sm:mb-4">
        <svg class="w-6 h-6 sm:w-8 sm:h-8 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/>
        </svg>
      </div>
      <h2 class="text-xl sm:text-2xl font-bold text-gray-800 mb-2">Proveedor y Tipo de Gasto</h2>
      <p class="text-sm text-gray-600">Selecciona el proveedor y clasifica el gasto</p>
    </div>

    <!-- Formulario Responsive -->
    <div class="space-y-4 sm:space-y-6">
      <!-- Proveedor -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2 sm:mb-3">
          Proveedor *
        </label>
        <div class="border border-gray-300 rounded-lg p-3 bg-white focus-within:border-purple-500 focus-within:ring-1 focus-within:ring-purple-500 transition-colors">
          <select 
            v-model="datosLocales.proveedor_id"
            class="w-full bg-transparent focus:outline-none text-sm sm:text-base"
            @change="seleccionarProveedor"
            :disabled="loadingProveedores"
          >
            <option value="">
              {{ loadingProveedores ? 'Cargando proveedores...' : 'Seleccionar proveedor...' }}
            </option>
            <option 
              v-for="proveedor in proveedores" 
              :key="proveedor.id" 
              :value="proveedor.id"
            >
              {{ proveedor.razon_social || proveedor.nombre_comercial }} - {{ proveedor.numero_documento }}
            </option>
          </select>
        </div>
      </div>

      <!-- Tipo de Gasto Responsive -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2 sm:mb-3">
          Tipo de Gasto *
        </label>
        <div class="grid grid-cols-1 sm:grid-cols-2 gap-3 sm:gap-4">
          <button
            v-for="tipo in tiposGasto"
            :key="tipo.id"
            @click="seleccionarTipoGasto(tipo.id)"
            :class="[
              'p-3 sm:p-4 border-2 rounded-lg sm:rounded-xl text-left transition-all duration-200 group',
              datosLocales.tipoGasto === tipo.id
                ? 'border-purple-500 bg-purple-50 ring-2 ring-purple-200'
                : 'border-gray-300 hover:border-purple-300 hover:bg-purple-25'
            ]"
          >
            <div class="flex items-start space-x-2 sm:space-x-3">
              <div 
                class="flex-shrink-0 w-8 h-8 sm:w-10 sm:h-10 rounded-lg flex items-center justify-center transition-colors"
                :class="tipo.color"
              >
                <span class="text-base sm:text-lg">{{ tipo.icono }}</span>
              </div>
              <div class="flex-1 min-w-0">
                <div class="font-semibold text-gray-800 group-hover:text-purple-700 transition-colors text-sm sm:text-base truncate">
                  {{ tipo.nombre }}
                </div>
                <div class="text-xs sm:text-sm text-gray-600 mt-1 line-clamp-2">
                  {{ tipo.descripcion }}
                </div>
              </div>
            </div>
          </button>
        </div>
      </div>

      <!-- Categoría -->
      <div v-if="datosLocales.tipoGasto">
        <label class="block text-sm font-medium text-gray-700 mb-2 sm:mb-3">
          Categoría Específica *
        </label>
        <div class="border border-gray-300 rounded-lg p-3 bg-white focus-within:border-purple-500 focus-within:ring-1 focus-within:ring-purple-500 transition-colors">
          <select 
            v-model="datosLocales.categoria"
            class="w-full bg-transparent focus:outline-none text-sm sm:text-base"
            @change="onDatosCambiadosCategoria"
            :disabled="loadingCategorias"
          >
            <option value="">
              {{ loadingCategorias ? 'Cargando categorías...' : 'Seleccionar categoría...' }}
            </option>
            <option v-for="cat in categoriasFiltradas" :key="cat.id" :value="cat.nombre">
              {{ cat.codigo }} - {{ cat.nombre }}
            </option>
          </select>
        </div>
      </div>

      <!-- Información de Presupuesto Responsive -->
      <div 
        v-if="datosLocales.tipoGasto"
        class="bg-purple-50 border border-purple-200 rounded-lg sm:rounded-xl p-3 sm:p-4"
      >
        <div class="flex flex-col sm:flex-row items-start sm:items-center justify-between space-y-3 sm:space-y-0">
          <div class="flex-1">
            <div class="flex items-center space-x-2">
              <svg class="w-4 h-4 sm:w-5 sm:h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
              </svg>
              <span class="font-medium text-purple-800 text-sm sm:text-base">Presupuesto Disponible</span>
            </div>
            <p class="text-purple-700 text-xs sm:text-sm mt-1">
              {{ obtenerInfoPresupuesto(datosLocales.tipoGasto) }}
            </p>
          </div>
          <div class="text-right">
            <div class="text-xl sm:text-2xl font-bold text-purple-800">
              S/ {{ obtenerMontoPresupuesto(datosLocales.tipoGasto).toLocaleString() }}
            </div>
            <div class="text-xs sm:text-sm text-purple-700">
              Restante este mes
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Navegación Responsive -->
    <div class="flex justify-end pt-6 sm:pt-8 mt-6 sm:mt-8 border-t border-gray-200">
      <button
        @click="siguiente"
        :disabled="!formularioValido"
        :class="[
          'px-4 sm:px-6 py-2 sm:py-3 rounded-lg font-medium transition-all duration-200 flex items-center group w-full sm:w-auto justify-center',
          formularioValido
            ? 'bg-purple-600 text-white hover:bg-purple-700 shadow-sm hover:shadow-md'
            : 'bg-gray-100 text-gray-400 cursor-not-allowed'
        ]"
      >
        <span class="hidden sm:inline">Continuar</span>
        <span class="sm:hidden">Siguiente</span>
        <svg class="w-4 h-4 ml-2 inline group-hover:translate-x-1 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
        </svg>
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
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
  proveedor: null,
  proveedor_id: '',
  proveedor_nombre: '',
  tipoGasto: '',
  categoria_id: '',
  categoria: ''
})

// Cargar proveedores al montar
onMounted(async () => {
  await cargarProveedores()
})

// Cargar categorías desde el backend
const categorias = ref<any[]>([])
const loadingCategorias = ref(false)

const cargarCategoriasPorTipo = async (tipoGasto: string) => {
  try {
    loadingCategorias.value = true
    const response: any = await $fetch('/api/egresos/categorias', {
      method: 'GET'
    })

    if (response.success && response.data) {
      // Filtrar categorías por tipo de gasto
      console.log('🔍 Filtrando categorías para tipo de gasto:', tipoGasto)
      categorias.value = response.data.filter((cat: any) => 
        cat.tipo_gasto === tipoGasto && cat.activo
      )
      console.log('✅ Categorías cargadas:', categorias.value)
    }
  } catch (error) {
    console.error('Error cargando categorías:', error)
  } finally {
    loadingCategorias.value = false
  }
}

// Tipos de gasto según el contrato
const tiposGasto = [
  {
    id: 'Corriente',
    nombre: 'Gasto Corriente',
    descripcion: 'Gastos operativos del día a día',
    icono: '⚡',
    color: 'bg-purple-100 text-purple-600'
  },
  {
    id: 'Capital',
    nombre: 'Gasto de Capital',
    descripcion: 'Inversiones en infraestructura y equipos',
    icono: '🏗️',
    color: 'bg-blue-100 text-blue-600'
  },
  {
    id: 'Extraordinario',
    nombre: 'Gasto Extraordinario',
    descripcion: 'Situaciones imprevistas y emergencias',
    icono: '🚨',
    color: 'bg-orange-100 text-orange-600'
  },
  {
    id: 'Formacion',
    nombre: 'Formación y Capacitación',
    descripcion: 'Cursos, talleres y desarrollo espiritual',
    icono: '📚',
    color: 'bg-green-100 text-green-600'
  },
  {
    id: 'Comunicacion',
    nombre: 'Comunicación',
    descripcion: 'Gastos de publicidad y comunicación',
    icono: '📢',
    color: 'bg-pink-100 text-pink-600'
  },
  {
    id: 'Festividades',
    nombre: 'Festividades',
    descripcion: 'Gastos relacionados con festividades y celebraciones',
    icono: '🎉',
    color: 'bg-yellow-100 text-yellow-600'
  }
]

// Computed
const formularioValido = computed(() => {
  return datosLocales.value.proveedor_id && 
         datosLocales.value.tipoGasto && 
         datosLocales.value.categoria
})

const categoriasFiltradas = computed(() => {
  return categorias.value
})

// Métodos
const seleccionarProveedor = (event: Event) => {
  const select = event.target as HTMLSelectElement
  const proveedorId = select.value
  
  console.log('🔍 ID seleccionado:', proveedorId)
  console.log('📦 Array de proveedores:', proveedores.value)
  
  if (proveedorId) {
    const proveedor = proveedores.value.find((p: any) => {
      console.log(`Comparando: "${p.id}" con "${proveedorId}" -> ${p.id === proveedorId}`)
      return p.id.toString() === proveedorId.toString()
    })
    
    console.log('✅ Proveedor encontrado:', proveedor)
    
    if (proveedor) {
      datosLocales.value.proveedor = proveedor
      datosLocales.value.proveedor_id = proveedorId
      datosLocales.value.proveedor_nombre = proveedor.razon_social || proveedor.nombre_comercial || ''
    } else {
      console.warn('❌ No se encontró proveedor con ID:', proveedorId)
    }
  } else {
    datosLocales.value.proveedor = null
    datosLocales.value.proveedor_id = ''
    datosLocales.value.proveedor_nombre = ''
  }
  
  onDatosCambiados()
}

const seleccionarTipoGasto = (tipoId: string) => {
  datosLocales.value.tipoGasto = tipoId
  datosLocales.value.categoria = '' // Resetear categoría al cambiar tipo
  cargarCategoriasPorTipo(tipoId) // Cargar categorías del backend
  onDatosCambiados()
}
const onDatosCambiadosCategoria = (categoriaId: string) => {
  datosLocales.value.categoria_id = categoriaId
  onDatosCambiados()
}

const onDatosCambiados = () => {
  emit('actualizar-datos', datosLocales.value)
}

const siguiente = () => {
  if (formularioValido.value) {
    datosLocales.value.categoria_id = categorias.value.find(cat => cat.nombre === datosLocales.value.categoria)?.id || ''
    emit('actualizar-datos', datosLocales.value)
    emit('siguiente')
  }
}

const obtenerInfoPresupuesto = (tipoGasto: string) => {
  const info: { [key: string]: string } = {
    corriente: 'Presupuesto para gastos operativos mensuales',
    capital: 'Fondo para inversiones y mejoras',
    extraordinario: 'Reserva para situaciones de emergencia',
    festividades: 'Gastos para celebraciones y eventos especiales',
    formacion: 'Recursos para desarrollo espiritual y educativo'
  }
  return info[tipoGasto] || 'Presupuesto disponible para este tipo de gasto'
}

const obtenerMontoPresupuesto = (tipoGasto: string) => {
  const montos: { [key: string]: number } = {
    corriente: 15000,
    capital: 50000,
    extraordinario: 20000,
    festividades: 10000,
    formacion: 8000
  }
  return montos[tipoGasto] || 0
}

// Inicializar con datos existentes
watchEffect(() => {
  if (props.datos) {
    datosLocales.value = { ...datosLocales.value, ...props.datos }
  }
})
</script>

<style scoped>
.line-clamp-2 {
  display: -webkit-box;
  -webkit-line-clamp: 2;
  line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.bg-purple-25 {
  background-color: #faf5ff;
}
</style>