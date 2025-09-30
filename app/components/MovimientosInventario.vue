<template>
  <div class="space-y-6">
    <!-- Header -->
    <div class="flex justify-between items-center">
      <h2 class="text-2xl font-bold text-gray-900">Movimientos de Inventario</h2>
      <button
        @click="abrirModalCrear"
        class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg flex items-center space-x-2"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
        </svg>
        <span>Nuevo Movimiento</span>
      </button>
    </div>

    <!-- Filtros -->
    <div class="bg-white p-6 rounded-lg shadow">
      <h3 class="text-lg font-medium text-gray-900 mb-4">Filtros</h3>
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        <!-- Inventario -->
        <div>
          <label for="inventario" class="block text-sm font-medium text-gray-700 mb-1">
            Inventario
          </label>
          <select
            id="inventario"
            v-model="filtros.inventario_id"
            @change="aplicarFiltros"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">Todos los inventarios</option>
            <option v-for="inventario in inventarios" :key="inventario.id" :value="inventario.id">
              {{ inventario.codigo }} - {{ inventario.nombre }}
            </option>
          </select>
        </div>

        <!-- Tipo de Movimiento -->
        <div>
          <label for="tipo_movimiento" class="block text-sm font-medium text-gray-700 mb-1">
            Tipo de Movimiento
          </label>
          <select
            id="tipo_movimiento"
            v-model="filtros.tipo_movimiento_id"
            @change="aplicarFiltros"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">Todos los tipos</option>
            <option v-for="tipo in tiposMovimiento" :key="tipo.id" :value="tipo.id">
              {{ tipo.nombre }}
            </option>
          </select>
        </div>

        <!-- Fecha Desde -->
        <div>
          <label for="fecha_desde" class="block text-sm font-medium text-gray-700 mb-1">
            Fecha Desde
          </label>
          <input
            id="fecha_desde"
            v-model="filtros.fecha_desde"
            type="date"
            @change="aplicarFiltros"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          />
        </div>

        <!-- Fecha Hasta -->
        <div>
          <label for="fecha_hasta" class="block text-sm font-medium text-gray-700 mb-1">
            Fecha Hasta
          </label>
          <input
            id="fecha_hasta"
            v-model="filtros.fecha_hasta"
            type="date"
            @change="aplicarFiltros"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          />
        </div>
      </div>

      <div class="flex justify-end mt-4">
        <button
          @click="limpiarFiltros"
          class="px-4 py-2 text-sm text-gray-600 hover:text-gray-800"
        >
          Limpiar filtros
        </button>
      </div>
    </div>

    <!-- Tabla de movimientos -->
    <div class="bg-white shadow rounded-lg overflow-hidden">
      <div class="overflow-x-auto">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Fecha
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Inventario
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Tipo
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Cantidad
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Stock Anterior
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Stock Nuevo
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Motivo
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Acciones
              </th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <!-- Loading state -->
            <tr v-if="cargando">
              <td colspan="8" class="px-6 py-4 text-center">
                <div class="flex justify-center items-center">
                  <svg class="animate-spin h-5 w-5 text-blue-500" fill="none" viewBox="0 0 24 24">
                    <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                    <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                  </svg>
                  <span class="ml-2">Cargando movimientos...</span>
                </div>
              </td>
            </tr>

            <!-- Empty state -->
            <tr v-else-if="movimientos.length === 0">
              <td colspan="8" class="px-6 py-4 text-center text-gray-500">
                No se encontraron movimientos
              </td>
            </tr>

            <!-- Data rows -->
            <tr v-else v-for="movimiento in movimientos" :key="movimiento.id" class="hover:bg-gray-50">
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ formatearFecha(movimiento.fecha_movimiento) }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="text-sm font-medium text-gray-900">
                  {{ movimiento.inventario?.codigo }}
                </div>
                <div class="text-sm text-gray-500">
                  {{ movimiento.inventario?.nombre }}
                </div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <span 
                  class="inline-flex px-2 py-1 text-xs font-semibold rounded-full"
                  :class="getColorTipoMovimiento(movimiento.tipo_movimiento?.afecta_stock)"
                >
                  {{ movimiento.tipo_movimiento?.nombre }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ formatearNumero(movimiento.cantidad) }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ formatearNumero(movimiento.stock_anterior) }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ formatearNumero(movimiento.stock_nuevo) }}
              </td>
              <td class="px-6 py-4 text-sm text-gray-900">
                <div class="max-w-xs truncate" :title="movimiento.motivo">
                  {{ movimiento.motivo || '-' }}
                </div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                <button
                  @click="verDetalles(movimiento)"
                  class="text-blue-600 hover:text-blue-900 mr-3"
                >
                  Ver
                </button>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Paginación -->
      <div class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200 sm:px-6">
        <div class="flex-1 flex justify-between sm:hidden">
          <button
            @click="paginaAnterior"
            :disabled="paginacion.pagina_actual <= 1"
            class="relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Anterior
          </button>
          <button
            @click="paginaSiguiente"
            :disabled="paginacion.pagina_actual >= paginacion.total_paginas"
            class="ml-3 relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Siguiente
          </button>
        </div>
        <div class="hidden sm:flex-1 sm:flex sm:items-center sm:justify-between">
          <div>
            <p class="text-sm text-gray-700">
              Mostrando
              <span class="font-medium">{{ (paginacion.pagina_actual - 1) * paginacion.por_pagina + 1 }}</span>
              a
              <span class="font-medium">{{ Math.min(paginacion.pagina_actual * paginacion.por_pagina, paginacion.total) }}</span>
              de
              <span class="font-medium">{{ paginacion.total }}</span>
              resultados
            </p>
          </div>
          <div>
            <nav class="relative z-0 inline-flex rounded-md shadow-sm -space-x-px">
              <button
                @click="paginaAnterior"
                :disabled="paginacion.pagina_actual <= 1"
                class="relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
                </svg>
              </button>
              <span class="relative inline-flex items-center px-4 py-2 border border-gray-300 bg-white text-sm font-medium text-gray-700">
                {{ paginacion.pagina_actual }} de {{ paginacion.total_paginas }}
              </span>
              <button
                @click="paginaSiguiente"
                :disabled="paginacion.pagina_actual >= paginacion.total_paginas"
                class="relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                </svg>
              </button>
            </nav>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal de formulario -->
    <MovimientoForm
      :mostrar="mostrarFormulario"
      :modo="modoFormulario"
      :movimiento="movimientoSeleccionado"
      @cerrar="cerrarFormulario"
      @guardado="onMovimientoGuardado"
    />

    <!-- Modal de detalles -->
    <MovimientoDetalles
      v-if="mostrarDetalles"
      :movimiento="movimientoSeleccionado"
      @cerrar="cerrarDetalles"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { useInventario } from '~/composables/useInventario'
import type { MovimientoInventario, Inventario } from '~/composables/useInventario'
import MovimientoDetalles from './MovimientoDetalles.vue'

// Composables
const { 
  obtenerTodosMovimientos,
  obtenerInventarios,
  obtenerTiposMovimiento
} = useInventario()

// Estado reactivo
const cargando = ref(false)
const movimientos = ref<MovimientoInventario[]>([])
const inventarios = ref<Inventario[]>([])
const tiposMovimiento = ref<any[]>([])
const mostrarFormulario = ref(false)
const mostrarDetalles = ref(false)
const movimientoSeleccionado = ref<MovimientoInventario | null>(null)
const modoFormulario = ref<'crear' | 'editar'>('crear')

// Filtros
const filtros = reactive({
  inventario_id: '',
  tipo_movimiento_id: '',
  fecha_desde: '',
  fecha_hasta: ''
})

// Paginación
const paginacion = reactive({
  pagina_actual: 1,
  por_pagina: 10,
  total: 0,
  total_paginas: 0
})

// Métodos
const cargarMovimientos = async () => {
  try {
    cargando.value = true
    const response = await obtenerTodosMovimientos({
      page: paginacion.pagina_actual,
      limit: paginacion.por_pagina,
      ...filtros
    })
    
    movimientos.value = response.data
    paginacion.total = response.pagination.totalRegistros
    paginacion.total_paginas = response.pagination.totalPaginas
  } catch (error) {
    console.error('Error al cargar movimientos:', error)
  } finally {
    cargando.value = false
  }
}

const cargarInventarios = async () => {
  try {
    const response = await obtenerInventarios({ limit: 1000 })
    inventarios.value = response.data
  } catch (error) {
    console.error('Error al cargar inventarios:', error)
  }
}

const cargarTiposMovimiento = async () => {
  try {
    tiposMovimiento.value = await obtenerTiposMovimiento()
  } catch (error) {
    console.error('Error al cargar tipos de movimiento:', error)
  }
}

const aplicarFiltros = () => {
  paginacion.pagina_actual = 1
  cargarMovimientos()
}

const limpiarFiltros = () => {
  Object.assign(filtros, {
    inventario_id: '',
    tipo_movimiento_id: '',
    fecha_desde: '',
    fecha_hasta: ''
  })
  aplicarFiltros()
}

const paginaAnterior = () => {
  if (paginacion.pagina_actual > 1) {
    paginacion.pagina_actual--
    cargarMovimientos()
  }
}

const paginaSiguiente = () => {
  if (paginacion.pagina_actual < paginacion.total_paginas) {
    paginacion.pagina_actual++
    cargarMovimientos()
  }
}

const abrirModalCrear = () => {
  movimientoSeleccionado.value = null
  modoFormulario.value = 'crear'
  mostrarFormulario.value = true
}

const verDetalles = (movimiento: MovimientoInventario) => {
  movimientoSeleccionado.value = movimiento
  mostrarDetalles.value = true
}

const cerrarFormulario = () => {
  mostrarFormulario.value = false
  movimientoSeleccionado.value = null
}

const cerrarDetalles = () => {
  mostrarDetalles.value = false
  movimientoSeleccionado.value = null
}

const onMovimientoGuardado = () => {
  cerrarFormulario()
  cargarMovimientos()
}

// Utilidades
const formatearFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-PE', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit',
    hour: '2-digit',
    minute: '2-digit'
  })
}

const formatearNumero = (numero: number) => {
  return new Intl.NumberFormat('es-PE', {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2
  }).format(numero)
}

const getColorTipoMovimiento = (afectaStock: string | undefined) => {
  switch (afectaStock) {
    case 'ENTRADA':
      return 'bg-green-100 text-green-800'
    case 'SALIDA':
      return 'bg-red-100 text-red-800'
    case 'NEUTRO':
      return 'bg-gray-100 text-gray-800'
    default:
      return 'bg-gray-100 text-gray-800'
  }
}

// Lifecycle
onMounted(() => {
  cargarMovimientos()
  cargarInventarios()
  cargarTiposMovimiento()
})
</script>