<template>
  <div class="p-6">
    <!-- Header -->
    <div class="mb-6">
      <div class="flex justify-between items-center">
        <div>
          <h1 class="text-2xl font-bold text-gray-900">Gestión de Ingresos</h1>
          <p class="text-gray-600">Administra las ventas, boletas y facturas del sistema</p>
        </div>
        <NuxtLink
          to="/ingresos/crear"
          class="bg-purple-600 hover:bg-purple-700 text-white px-4 py-2 rounded-md font-medium transition-colors"
        >
          Nueva Venta
        </NuxtLink>
      </div>
    </div>

    <!-- Filtros -->
    <div class="bg-white p-4 rounded-lg shadow mb-6">
      <h3 class="text-lg font-medium text-gray-900 mb-4">Filtros</h3>
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-4">
        <!-- Rango de fechas -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Fecha Inicio
          </label>
          <input
            v-model="filtros.fechaInicio"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Fecha Fin
          </label>
          <input
            v-model="filtros.fechaFin"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>
        
        <!-- Tipo de documento -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Tipo de Documento
          </label>
          <select
            v-model="filtros.tipoDocumento"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="">Todos</option>
            <option value="BOLETA">Boleta</option>
            <option value="FACTURA">Factura</option>
            <option value="NOTA_CREDITO">Nota de Crédito</option>
            <option value="NOTA_DEBITO">Nota de Débito</option>
          </select>
        </div>
        
        <!-- Estado de pago -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Estado de Pago
          </label>
          <select
            v-model="filtros.estadoPago"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="">Todos</option>
            <option value="PENDIENTE">Pendiente</option>
            <option value="PARCIAL">Parcial</option>
            <option value="PAGADO">Pagado</option>
          </select>
        </div>

        <div>
          <div class="flex space-x-2 mt-4">
            <button
              @click="limpiarFiltros"
              class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50"
            >
              Limpiar
            </button>
            <button
              @click="aplicarFiltros"
              class="px-4 py-2 text-sm font-medium text-white bg-purple-600 rounded-md hover:bg-purple-700"
            >
              Filtrar
            </button>
          </div>

        </div>
      </div>
      
      <!-- Botones de filtro -->
    </div>

    <!-- Tabla de ventas -->
    <div class="bg-white rounded-lg shadow overflow-hidden">
      <!-- Loading state -->
      <div v-if="loading" class="p-8 text-center">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-purple-600 mx-auto mb-2"></div>
        <p class="text-gray-600">Cargando ventas...</p>
      </div>

      <!-- Empty state -->
      <div v-else-if="ventas.length === 0" class="p-8 text-center">
        <svg class="w-12 h-12 mx-auto mb-4 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
        </svg>
        <h3 class="text-lg font-medium text-gray-900 mb-2">No hay ventas</h3>
        <p class="text-gray-600 mb-4">No se encontraron ventas con los filtros aplicados</p>
        <NuxtLink
          to="/ingresos/crear"
          class="inline-flex items-center px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700"
        >
          Crear Primera Venta
        </NuxtLink>
      </div>

      <!-- Tabla con datos -->
      <div v-else>
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Documento
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Cliente
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Fecha
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Total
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
              <tr v-for="venta in ventas" :key="venta.idventa" class="hover:bg-gray-50">
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="flex items-center">
                    <div class="flex-shrink-0">
                      <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium" :class="{
                        'bg-purple-100 text-purple-800': venta.txtID_TIPO_DOCUMENTO === 'BOLETA',
                        'bg-green-100 text-green-800': venta.txtID_TIPO_DOCUMENTO === 'FACTURA',
                        'bg-yellow-100 text-yellow-800': venta.txtID_TIPO_DOCUMENTO === 'NOTA_CREDITO',
                        'bg-red-100 text-red-800': venta.txtID_TIPO_DOCUMENTO === 'NOTA_DEBITO'
                      }">
                        {{ venta.txtID_TIPO_DOCUMENTO }}
                      </span>
                    </div>
                    <div class="ml-4">
                      <div class="text-sm font-medium text-gray-900">
                        {{ venta.txtSERIE }}-{{ venta.txtNUMERO }}
                      </div>
                    </div>
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="text-sm text-gray-900">{{ venta.cliente?.nombre_razon_social }}</div>
                  <div class="text-sm text-gray-500">{{ venta.cliente?.numero_documento }}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ formatearFecha(venta.txtFECHA_DOCUMENTO) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  S/ {{ venta.txtTOTAL?.toFixed(2) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium" :class="{
                    'bg-red-100 text-red-800': venta.estadopago === 'PENDIENTE',
                    'bg-yellow-100 text-yellow-800': venta.estadopago === 'PARCIAL',
                    'bg-green-100 text-green-800': venta.estadopago === 'PAGADO'
                  }">
                    {{ venta.estadopago }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                  <div class="flex justify-end space-x-2">
                    <NuxtLink
                      :to="`/ingresos/${venta.idventa}`"
                      class="text-purple-600 hover:text-purple-900"
                      title="Ver detalle"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
                      </svg>
                    </NuxtLink>
                    <NuxtLink
                      :to="`/ingresos/${venta.idventa}/editar`"
                      class="text-indigo-600 hover:text-indigo-900"
                      title="Editar"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                      </svg>
                    </NuxtLink>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>

        <!-- Paginación -->
        <div v-if="totalPaginas > 1" class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200 sm:px-6">
          <div class="flex-1 flex justify-between sm:hidden">
            <button
              @click="paginaAnterior"
              :disabled="paginaActual === 1"
              class="relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Anterior
            </button>
            <button
              @click="paginaSiguiente"
              :disabled="paginaActual === totalPaginas"
              class="ml-3 relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Siguiente
            </button>
          </div>
          <div class="hidden sm:flex-1 sm:flex sm:items-center sm:justify-between">
            <div>
              <p class="text-sm text-gray-700">
                Mostrando
                <span class="font-medium">{{ (paginaActual - 1) * limite + 1 }}</span>
                a
                <span class="font-medium">{{ Math.min(paginaActual * limite, total) }}</span>
                de
                <span class="font-medium">{{ total }}</span>
                resultados
              </p>
            </div>
            <div>
              <nav class="relative z-0 inline-flex rounded-md shadow-sm -space-x-px">
                <button
                  @click="paginaAnterior"
                  :disabled="paginaActual === 1"
                  class="relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
                  </svg>
                </button>
                
                <button
                  v-for="pagina in paginasVisibles"
                  :key="pagina"
                  @click="irAPagina(pagina)"
                  :class="{
                    'bg-purple-50 border-purple-500 text-purple-600': pagina === paginaActual,
                    'bg-white border-gray-300 text-gray-500 hover:bg-gray-50': pagina !== paginaActual
                  }"
                  class="relative inline-flex items-center px-4 py-2 border text-sm font-medium"
                >
                  {{ pagina }}
                </button>
                
                <button
                  @click="paginaSiguiente"
                  :disabled="paginaActual === totalPaginas"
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
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Estado reactivo
const loading = ref(false)
const ventas = ref<any[]>([])
const total = ref(0)
const paginaActual = ref(1)
const limite = ref(20)

const filtros = ref({
  fechaInicio: '',
  fechaFin: '',
  tipoDocumento: '',
  estadoPago: ''
})

// Computed
const totalPaginas = computed(() => Math.ceil(total.value / limite.value))

const paginasVisibles = computed(() => {
  const paginas = []
  const inicio = Math.max(1, paginaActual.value - 2)
  const fin = Math.min(totalPaginas.value, paginaActual.value + 2)
  
  for (let i = inicio; i <= fin; i++) {
    paginas.push(i)
  }
  
  return paginas
})

// Métodos
const cargarVentas = async () => {
  loading.value = true
  try {
    const query: any = {
      page: paginaActual.value,
      limit: limite.value
    }

    // Agregar filtros si están definidos
    if (filtros.value.fechaInicio) query.fechaInicio = filtros.value.fechaInicio
    if (filtros.value.fechaFin) query.fechaFin = filtros.value.fechaFin
    if (filtros.value.tipoDocumento) query.tipoDocumento = filtros.value.tipoDocumento
    if (filtros.value.estadoPago) query.estadoPago = filtros.value.estadoPago

    const response = await $fetch('/api/ventas', { query })
    
    if (response.success) {
      ventas.value = response.data || []
      total.value = response.total || 0
    } else {
      console.error('Error al cargar ventas:', response.message)
      ventas.value = []
      total.value = 0
    }
  } catch (error) {
    console.error('Error al cargar ventas:', error)
    ventas.value = []
    total.value = 0
  } finally {
    loading.value = false
  }
}

const aplicarFiltros = () => {
  paginaActual.value = 1
  cargarVentas()
}

const limpiarFiltros = () => {
  filtros.value = {
    fechaInicio: '',
    fechaFin: '',
    tipoDocumento: '',
    estadoPago: ''
  }
  paginaActual.value = 1
  cargarVentas()
}

const irAPagina = (pagina: number) => {
  paginaActual.value = pagina
  cargarVentas()
}

const paginaAnterior = () => {
  if (paginaActual.value > 1) {
    paginaActual.value--
    cargarVentas()
  }
}

const paginaSiguiente = () => {
  if (paginaActual.value < totalPaginas.value) {
    paginaActual.value++
    cargarVentas()
  }
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return ''
  return new Date(fecha).toLocaleDateString('es-PE', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  })
}

// Watchers
watch(paginaActual, () => {
  cargarVentas()
})

// Lifecycle
onMounted(() => {
  cargarVentas()
})
</script>