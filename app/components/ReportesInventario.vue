<template>
  <div class="space-y-6">
    <!-- Header -->
    <div class="flex justify-between items-center">
      <div>
        <h2 class="text-lg font-medium text-gray-900">Reportes de Inventario</h2>
        <p class="mt-1 text-sm text-gray-500">
          Genera reportes detallados sobre el estado de tu inventario
        </p>
      </div>
    </div>

    <!-- Filtros de Reporte -->
    <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-200">
      <h3 class="text-md font-medium text-gray-900 mb-4">Filtros de Reporte</h3>
      
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        <!-- Rango de fechas -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Fecha Inicio
          </label>
          <input
            v-model="filtros.fechaInicio"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Fecha Fin
          </label>
          <input
            v-model="filtros.fechaFin"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          />
        </div>

        <!-- Tipo de inventario -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Tipo de Inventario
          </label>
          <select
            v-model="filtros.tipoInventario"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">Todos los tipos</option>
            <option
              v-for="tipo in opciones.tipos"
              :key="tipo.id"
              :value="tipo.id"
            >
              {{ tipo.nombre }}
            </option>
          </select>
        </div>

        <!-- Categoría -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Categoría
          </label>
          <select
            v-model="filtros.categoria"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">Todas las categorías</option>
            <option
              v-for="categoria in opciones.categorias"
              :key="categoria.id"
              :value="categoria.id"
            >
              {{ categoria.nombre }}
            </option>
          </select>
        </div>
      </div>

      <div class="flex justify-end space-x-3 mt-4">
        <button
          @click="limpiarFiltros"
          class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50"
        >
          Limpiar
        </button>
        <button
          @click="generarReporte"
          :disabled="generando"
          class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700 disabled:opacity-50"
        >
          {{ generando ? 'Generando...' : 'Generar Reporte' }}
        </button>
      </div>
    </div>

    <!-- Tipos de Reporte -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
      <!-- Reporte de Stock -->
      <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-200">
        <div class="flex items-center mb-4">
          <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
            <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4" />
            </svg>
          </div>
          <div class="ml-3">
            <h3 class="text-lg font-medium text-gray-900">Reporte de Stock</h3>
            <p class="text-sm text-gray-500">Estado actual del inventario</p>
          </div>
        </div>
        <button
          @click="tipoReporte = 'stock'; generarReporte()"
          :disabled="generando"
          class="w-full px-4 py-2 text-sm font-medium text-blue-600 bg-blue-50 border border-blue-200 rounded-md hover:bg-blue-100 disabled:opacity-50"
        >
          Generar
        </button>
      </div>

      <!-- Reporte de Movimientos -->
      <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-200">
        <div class="flex items-center mb-4">
          <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
            <svg class="w-6 h-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7h12m0 0l-4-4m4 4l-4 4m0 6H4m0 0l4 4m-4-4l4-4" />
            </svg>
          </div>
          <div class="ml-3">
            <h3 class="text-lg font-medium text-gray-900">Movimientos</h3>
            <p class="text-sm text-gray-500">Entradas y salidas por período</p>
          </div>
        </div>
        <button
          @click="tipoReporte = 'movimientos'; generarReporte()"
          :disabled="generando"
          class="w-full px-4 py-2 text-sm font-medium text-green-600 bg-green-50 border border-green-200 rounded-md hover:bg-green-100 disabled:opacity-50"
        >
          Generar
        </button>
      </div>

      <!-- Reporte de Stock Bajo -->
      <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-200">
        <div class="flex items-center mb-4">
          <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
            <svg class="w-6 h-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L3.732 16.5c-.77.833.192 2.5 1.732 2.5z" />
            </svg>
          </div>
          <div class="ml-3">
            <h3 class="text-lg font-medium text-gray-900">Stock Bajo</h3>
            <p class="text-sm text-gray-500">Productos con stock mínimo</p>
          </div>
        </div>
        <button
          @click="tipoReporte = 'stock_bajo'; generarReporte()"
          :disabled="generando"
          class="w-full px-4 py-2 text-sm font-medium text-red-600 bg-red-50 border border-red-200 rounded-md hover:bg-red-100 disabled:opacity-50"
        >
          Generar
        </button>
      </div>
    </div>

    <!-- Resultados del Reporte -->
    <div v-if="datosReporte" class="bg-white rounded-lg shadow-sm border border-gray-200">
      <div class="p-6 border-b border-gray-200">
        <div class="flex justify-between items-center">
          <h3 class="text-lg font-medium text-gray-900">
            {{ obtenerTituloReporte() }}
          </h3>
          <div class="flex space-x-2">
            <button
              @click="exportarReporte('excel')"
              class="px-3 py-1 text-sm text-green-600 bg-green-50 border border-green-200 rounded hover:bg-green-100"
            >
              Excel
            </button>
            <button
              @click="exportarReporte('pdf')"
              class="px-3 py-1 text-sm text-red-600 bg-red-50 border border-red-200 rounded hover:bg-red-100"
            >
              PDF
            </button>
            <button
              @click="datosReporte = null"
              class="text-gray-400 hover:text-gray-600"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>
        </div>
      </div>

      <div class="p-6">
        <!-- Reporte de Stock -->
        <div v-if="tipoReporte === 'stock'" class="space-y-4">
          <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
            <div class="bg-blue-50 p-4 rounded-lg">
              <div class="text-2xl font-bold text-blue-600">{{ datosReporte.resumen?.total || 0 }}</div>
              <div class="text-sm text-blue-600">Total Productos</div>
            </div>
            <div class="bg-green-50 p-4 rounded-lg">
              <div class="text-2xl font-bold text-green-600">{{ datosReporte.resumen?.activos || 0 }}</div>
              <div class="text-sm text-green-600">Productos Activos</div>
            </div>
            <div class="bg-red-50 p-4 rounded-lg">
              <div class="text-2xl font-bold text-red-600">{{ datosReporte.resumen?.stockBajo || 0 }}</div>
              <div class="text-sm text-red-600">Stock Bajo</div>
            </div>
            <div class="bg-purple-50 p-4 rounded-lg">
              <div class="text-2xl font-bold text-purple-600">S/. {{ (datosReporte.resumen?.valorTotal || 0).toFixed(2) }}</div>
              <div class="text-sm text-purple-600">Valor Total</div>
            </div>
          </div>

          <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Código</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Producto</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Stock Actual</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Stock Mín/Máx</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Precio Unit.</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Valor Total</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Estado</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="item in datosReporte.datos" :key="item.id" class="hover:bg-gray-50">
                  <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                    {{ item.codigo }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ item.nombre }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ item.stock_actual }}
                    <span v-if="item.unidad_medida" class="text-gray-500">{{ item.unidad_medida.abreviatura }}</span>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                    {{ item.stock_minimo }} / {{ item.stock_maximo }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    S/. {{ item.precio_unitario.toFixed(2) }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    S/. {{ (item.stock_actual * item.precio_unitario).toFixed(2) }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap">
                    <span :class="{
                      'bg-red-100 text-red-800': item.stock_actual <= item.stock_minimo,
                      'bg-yellow-100 text-yellow-800': item.stock_actual <= item.stock_maximo * 0.2 && item.stock_actual > item.stock_minimo,
                      'bg-green-100 text-green-800': item.stock_actual > item.stock_maximo * 0.2
                    }" class="inline-flex px-2 py-1 text-xs font-semibold rounded-full">
                      {{ item.stock_actual <= item.stock_minimo ? 'Stock Bajo' : 
                         item.stock_actual <= item.stock_maximo * 0.2 ? 'Stock Medio' : 'Stock Normal' }}
                    </span>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>

        <!-- Otros tipos de reporte -->
        <div v-else class="text-center py-8">
          <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
          </svg>
          <h3 class="mt-2 text-sm font-medium text-gray-900">Reporte generado</h3>
          <p class="mt-1 text-sm text-gray-500">Los datos del reporte se mostrarán aquí.</p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { useInventario } from '~/composables/useInventario'

// Composables
const { obtenerInventarios, obtenerOpcionesInventario } = useInventario()

// Estado reactivo
const generando = ref(false)
const tipoReporte = ref<'stock' | 'movimientos' | 'stock_bajo'>('stock')
const datosReporte = ref<any>(null)

// Opciones para filtros
const opciones = ref({
  tipos: [],
  categorias: [],
  ubicaciones: [],
  unidades: []
})

// Filtros
const filtros = reactive({
  fechaInicio: '',
  fechaFin: '',
  tipoInventario: '',
  categoria: ''
})

// Métodos
const cargarOpciones = async () => {
  try {
    opciones.value = await obtenerOpcionesInventario()
  } catch (error) {
    console.error('Error al cargar opciones:', error)
  }
}

const limpiarFiltros = () => {
  Object.assign(filtros, {
    fechaInicio: '',
    fechaFin: '',
    tipoInventario: '',
    categoria: ''
  })
}

const generarReporte = async () => {
  try {
    generando.value = true
    
    const params: any = {
      limit: 1000 // Para obtener todos los registros
    }
    
    // Aplicar filtros
    if (filtros.tipoInventario) params.tipo_inventario_id = filtros.tipoInventario
    if (filtros.categoria) params.categoria_inventario_id = filtros.categoria
    
    // Para stock bajo
    if (tipoReporte.value === 'stock_bajo') {
      params.stock_bajo = true
    }
    
    const response = await obtenerInventarios(params)
    
    if (response.success) {
      // Calcular resumen
      const resumen = {
        total: response.data.length,
        activos: response.data.filter(item => item.estado === 'ACTIVO').length,
        stockBajo: response.data.filter(item => item.stock_actual <= item.stock_minimo).length,
        valorTotal: response.data.reduce((total, item) => total + (item.stock_actual * item.precio_unitario), 0)
      }
      
      datosReporte.value = {
        datos: response.data,
        resumen
      }
    }
  } catch (error) {
    console.error('Error al generar reporte:', error)
  } finally {
    generando.value = false
  }
}

const obtenerTituloReporte = () => {
  switch (tipoReporte.value) {
    case 'stock':
      return 'Reporte de Stock Actual'
    case 'movimientos':
      return 'Reporte de Movimientos'
    case 'stock_bajo':
      return 'Reporte de Stock Bajo'
    default:
      return 'Reporte de Inventario'
  }
}

const exportarReporte = (formato: 'excel' | 'pdf') => {
  // Implementar exportación
  console.log(`Exportando reporte en formato ${formato}`)
  // Aquí se implementaría la lógica de exportación
}

// Lifecycle
onMounted(() => {
  cargarOpciones()
})
</script>