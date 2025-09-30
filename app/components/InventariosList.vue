<template>
  <div class="space-y-6">
    <!-- Header con botón de crear -->
    <div class="flex justify-between items-center">
      <div>
        <h2 class="text-lg font-medium text-gray-900">Inventarios</h2>
        <p class="mt-1 text-sm text-gray-500">
          Gestiona todos los productos de tu inventario
        </p>
      </div>
      <NuxtLink
        to="/inventarios/crear"
        class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
      >
        <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
        </svg>
        Nuevo Inventario
      </NuxtLink>
    </div>

    <!-- Filtros -->
    <div class="bg-white p-6 rounded-lg shadow-sm border border-gray-200">
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        <!-- Búsqueda por nombre/código -->
        <div>
          <label for="busqueda" class="block text-sm font-medium text-gray-700 mb-1">
            Buscar
          </label>
          <input
            id="busqueda"
            v-model="filtros.busqueda"
            type="text"
            placeholder="Nombre o código..."
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          />
        </div>

        <!-- Filtro por tipo -->
        <div>
          <label for="tipo" class="block text-sm font-medium text-gray-700 mb-1">
            Tipo
          </label>
          <select
            id="tipo"
            v-model="filtros.tipo_id"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">Todos los tipos</option>
            <option v-for="tipo in tipos" :key="tipo.id" :value="tipo.id">
              {{ tipo.nombre }}
            </option>
          </select>
        </div>

        <!-- Filtro por categoría -->
        <div>
          <label for="categoria" class="block text-sm font-medium text-gray-700 mb-1">
            Categoría
          </label>
          <select
            id="categoria"
            v-model="filtros.categoria_id"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">Todas las categorías</option>
            <option v-for="categoria in categorias" :key="categoria.id" :value="categoria.id">
              {{ categoria.nombre }}
            </option>
          </select>
        </div>

        <!-- Filtro por estado -->
        <div>
          <label for="estado" class="block text-sm font-medium text-gray-700 mb-1">
            Estado
          </label>
          <select
            id="estado"
            v-model="filtros.estado"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">Todos</option>
            <option value="ACTIVO">Activos</option>
            <option value="INACTIVO">Inactivos</option>
          </select>
        </div>
      </div>

      <!-- Botones de filtro -->
      <div class="flex justify-end space-x-3 mt-4">
        <button
          @click="limpiarFiltros"
          class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
        >
          Limpiar
        </button>
        <button
          @click="aplicarFiltros"
          class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
        >
          Aplicar Filtros
        </button>
      </div>
    </div>

    <!-- Tabla de inventarios -->
    <div class="bg-white shadow-sm rounded-lg border border-gray-200 overflow-hidden">
      <!-- Loading state -->
      <div v-if="cargando" class="p-8 text-center">
        <div class="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        <p class="mt-2 text-sm text-gray-500">Cargando inventarios...</p>
      </div>

      <!-- Tabla -->
      <div v-else-if="inventarios.length > 0" class="overflow-x-auto">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Producto
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Tipo/Categoría
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Stock
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Precio
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Estado
              </th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                Acciones
              </th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr v-for="inventario in inventarios" :key="inventario.id" class="hover:bg-gray-50">
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="flex items-center">
                  <div>
                    <div class="text-sm font-medium text-gray-900">
                      {{ inventario.nombre }}
                    </div>
                    <div class="text-sm text-gray-500">
                      Código: {{ inventario.codigo }}
                    </div>
                  </div>
                </div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="text-sm text-gray-900">{{ inventario.tipo_inventario?.nombre || 'Sin tipo' }}</div>
                <div class="text-sm text-gray-500">{{ inventario.categoria_inventario?.nombre || 'Sin categoría' }}</div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="text-sm text-gray-900">
                  {{ inventario.stock_actual }} {{ inventario.unidad_medida?.nombre || 'unidad' }}
                </div>
                <div class="text-xs text-gray-500">
                  Min: {{ inventario.stock_minimo }} | Max: {{ inventario.stock_maximo }}
                </div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="text-sm text-gray-900">
                  S/ {{ Number(inventario.precio_unitario).toFixed(2) }}
                </div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <span
                  :class="[
                    inventario.estado === 'ACTIVO'
                      ? 'bg-green-100 text-green-800'
                      : 'bg-red-100 text-red-800',
                    'inline-flex px-2 py-1 text-xs font-semibold rounded-full'
                  ]"
                >
                  {{ inventario.estado === 'ACTIVO' ? 'Activo' : 'Inactivo' }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                <div class="flex justify-end space-x-2">
                  <button
                    @click="verDetalles(inventario)"
                    class="text-blue-600 hover:text-blue-900"
                    title="Ver detalles"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                    </svg>
                  </button>
                  <button
                    @click="editarInventario(inventario)"
                    class="text-indigo-600 hover:text-indigo-900"
                    title="Editar"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                    </svg>
                  </button>
                  <button
                    @click="eliminarInventario(inventario)"
                    class="text-red-600 hover:text-red-900"
                    title="Eliminar"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                    </svg>
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Estado vacío -->
      <div v-else class="p-8 text-center">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4" />
        </svg>
        <h3 class="mt-2 text-sm font-medium text-gray-900">No hay inventarios</h3>
        <p class="mt-1 text-sm text-gray-500">
          Comienza creando tu primer producto en el inventario.
        </p>
        <div class="mt-6">
          <NuxtLink
          to="/inventarios/crear"
          class="inline-flex items-center px-4 py-2 border border-transparent shadow-sm text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
        >
          <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
          </svg>
          Nuevo Inventario
        </NuxtLink>
        </div>
      </div>
    </div>

    <!-- Paginación -->
    <div v-if="paginacion.total > 0" class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200 sm:px-6 rounded-lg shadow-sm border border-gray-200">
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
          <nav class="relative z-0 inline-flex rounded-md shadow-sm -space-x-px" aria-label="Pagination">
            <button
              @click="paginaAnterior"
              :disabled="paginacion.pagina_actual <= 1"
              class="relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <span class="sr-only">Anterior</span>
              <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
              </svg>
            </button>
            <button
              @click="paginaSiguiente"
              :disabled="paginacion.pagina_actual >= paginacion.total_paginas"
              class="relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <span class="sr-only">Siguiente</span>
              <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
              </svg>
            </button>
          </nav>
        </div>
      </div>
    </div>

    <!-- Modal de detalles -->
    <InventarioDetalles
      v-if="mostrarDetalles"
      :inventario="inventarioSeleccionado"
      @cerrar="cerrarDetalles"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted, watch } from 'vue'
import { useInventario } from '~/composables/useInventario'
import type { Inventario, FiltrosInventario } from '~/composables/useInventario'

// Composables
const { 
  obtenerInventarios, 
  eliminarInventario: eliminarInventarioAPI,
  obtenerOpcionesSelect 
} = useInventario()

// Estado reactivo
const cargando = ref(false)
const inventarios = ref<Inventario[]>([])
const tipos = ref<any[]>([])
const categorias = ref<any[]>([])
const mostrarDetalles = ref(false)
const inventarioSeleccionado = ref<Inventario | null>(null)

// Filtros
const filtros = reactive<FiltrosInventario>({
  busqueda: '',
  tipo_id: '',
  categoria_id: '',
  estado: ''
})

// Paginación
const paginacion = reactive({
  pagina_actual: 1,
  por_pagina: 10,
  total: 0,
  total_paginas: 0
})

// Métodos
const cargarInventarios = async () => {
  try {
    cargando.value = true
    const response = await obtenerInventarios({
      page: paginacion.pagina_actual,
      limit: paginacion.por_pagina,
      ...filtros
    })
    
    inventarios.value = response.data
    paginacion.total = response.total
    paginacion.total_paginas = response.total_paginas
  } catch (error) {
    console.error('Error al cargar inventarios:', error)
  } finally {
    cargando.value = false
  }
}

const cargarOpciones = async () => {
  try {
    const opciones = await obtenerOpcionesSelect()
    tipos.value = opciones.tipos
    categorias.value = opciones.categorias
  } catch (error) {
    console.error('Error al cargar opciones:', error)
  }
}

const aplicarFiltros = () => {
  paginacion.pagina_actual = 1
  cargarInventarios()
}

const limpiarFiltros = () => {
  Object.assign(filtros, {
    busqueda: '',
    tipo_id: '',
    categoria_id: '',
    estado: ''
  })
  aplicarFiltros()
}

const paginaAnterior = () => {
  if (paginacion.pagina_actual > 1) {
    paginacion.pagina_actual--
    cargarInventarios()
  }
}

const paginaSiguiente = () => {
  if (paginacion.pagina_actual < paginacion.total_paginas) {
    paginacion.pagina_actual++
    cargarInventarios()
  }
}

const editarInventario = (inventario: Inventario) => {
  // Navegar a la página de edición
  navigateTo(`/inventarios/editar/${inventario.id}`)
}

const verDetalles = (inventario: Inventario) => {
  inventarioSeleccionado.value = inventario
  mostrarDetalles.value = true
}

const eliminarInventario = async (inventario: Inventario) => {
  if (confirm(`¿Estás seguro de que deseas eliminar el inventario "${inventario.nombre}"?`)) {
    try {
      await eliminarInventarioAPI(inventario.id)
      await cargarInventarios()
    } catch (error) {
      console.error('Error al eliminar inventario:', error)
      alert('Error al eliminar el inventario')
    }
  }
}

const cerrarDetalles = () => {
  mostrarDetalles.value = false
  inventarioSeleccionado.value = null
}

// Watchers
watch(() => filtros.busqueda, () => {
  if (filtros.busqueda && (filtros.busqueda.length === 0 || filtros.busqueda.length >= 3)) {
    aplicarFiltros()
  }
}, { immediate: false })

// Lifecycle
onMounted(() => {
  cargarInventarios()
  cargarOpciones()
})
</script>