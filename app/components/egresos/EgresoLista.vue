<template>
  <div class="egreso-lista">
    <!-- Filtros -->
    <div class="bg-white p-4 rounded-lg shadow mb-6">
      <h3 class="text-lg font-medium text-gray-900 mb-4">Filtros</h3>
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        <!-- Rango de fechas -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Fecha Inicio
          </label>
          <input
            v-model="filtros.fechaInicio"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Fecha Fin
          </label>
          <input
            v-model="filtros.fechaFin"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>

        <!-- Tipo de documento -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Tipo de Documento
          </label>
          <select
            v-model="filtros.tipo_documento"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Todos</option>
            <option v-for="tipo in tiposDocumento" :key="tipo.id" :value="tipo.codigo_egreso">
              {{ tipo.nombre_tipo }}
            </option>
          </select>
        </div>

        <!-- Estado -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Estado
          </label>
          <select
            v-model="filtros.estado"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Todos</option>
            <option value="PENDIENTE">Pendiente</option>
            <option value="PARCIAL">Parcial</option>
            <option value="PAGADO">Pagado</option>
            <option value="ANULADO">Anulado</option>
          </select>
        </div>

        <!-- Proveedor -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Proveedor
          </label>
          <input
            v-model="filtros.proveedor"
            type="text"
            placeholder="Buscar por proveedor..."
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>

        <!-- Serie -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Serie
          </label>
          <input
            v-model="filtros.serie"
            type="text"
            placeholder="Ej: F001"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>

        <!-- Número -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Número
          </label>
          <input
            v-model="filtros.numero"
            type="text"
            placeholder="Ej: 00001234"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>

        <!-- Moneda -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Moneda
          </label>
          <select
            v-model="filtros.moneda"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Todas</option>
            <option value="PEN">Soles (PEN)</option>
            <option value="USD">Dólares (USD)</option>
            <option value="EUR">Euros (EUR)</option>
          </select>
        </div>
      </div>
      
      <!-- Botones de filtro -->
      <div class="flex justify-end space-x-2 mt-4">
        <button
          @click="limpiarFiltros"
          class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50"
        >
          Limpiar
        </button>
        <button
          @click="aplicarFiltros"
          class="px-4 py-2 text-sm font-medium text-white bg-blue-600 rounded-md hover:bg-blue-700"
        >
          Aplicar Filtros
        </button>
      </div>
    </div>

    <!-- Tabla de egresos -->
    <div class="bg-white rounded-lg shadow overflow-hidden">
      <!-- Loading state -->
      <div v-if="loading" class="p-8 text-center">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600 mx-auto mb-2"></div>
        <p class="text-gray-600">Cargando egresos...</p>
      </div>

      <!-- Empty state -->
      <div v-else-if="egresos.length === 0" class="p-8 text-center">
        <svg class="w-12 h-12 mx-auto mb-4 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
        </svg>
        <h3 class="text-lg font-medium text-gray-900 mb-2">No hay egresos</h3>
        <p class="text-gray-600 mb-4">No se encontraron egresos con los filtros aplicados</p>
        <NuxtLink
          to="/egresos/crear"
          class="inline-flex items-center px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700"
        >
          Crear Primer Egreso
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
                  Proveedor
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
                <!--
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Saldo
                  </th>
                -->
                <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Acciones
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="egreso in egresos" :key="egreso.idegreso" class="hover:bg-gray-50">
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="text-sm font-medium text-gray-900">
                    {{ egreso.serie }}-{{ egreso.numero }}
                  </div>
                  <div class="text-sm text-gray-500">
                    {{ obtenerTipoDocumento(egreso.tipo_documento) }}
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="text-sm font-medium text-gray-900">
                    {{ egreso.proveedor?.razon_social }}
                  </div>
                  <div class="text-sm text-gray-500">
                    {{ egreso.proveedor?.numero_documento }}
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ formatearFecha(egreso.fecha) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ egreso.moneda === 'USD' ? '$' : egreso.moneda === 'EUR' ? '€' : 'S/' }} {{ egreso.total?.toFixed(2) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium" :class="{
                    'bg-yellow-100 text-yellow-800': egreso.estado === 'PENDIENTE',
                    'bg-blue-100 text-blue-800': egreso.estado === 'PARCIAL',
                    'bg-green-100 text-green-800': egreso.estado === 'PAGADO',
                    'bg-red-100 text-red-800': egreso.estado === 'ANULADO'
                  }">
                    {{ obtenerTextoEstadoEgreso(egreso.estado) }}
                  </span>
                </td>
                <!--
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ egreso.moneda === 'USD' ? '$' : egreso.moneda === 'EUR' ? '€' : 'S/' }} {{ egreso.saldo_pendiente?.toFixed(2) }}
                  </td>
                -->
                <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                  <div class="flex justify-end space-x-2">
                    <NuxtLink
                      :to="`/egresos/${egreso.idegreso}`"
                      class="text-blue-600 hover:text-blue-900"
                      title="Ver detalle"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                      </svg>
                    </NuxtLink>
                    <NuxtLink
                      :to="`/egresos/editar/${egreso.idegreso}`"
                      class="text-indigo-600 hover:text-indigo-900"
                      title="Editar"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                      </svg>
                    </NuxtLink>
                    <!-- Estado de egreso 
                    <button
                      v-if="egreso.estado !== 'PAGADO' && egreso.estado !== 'ANULADO'"
                      @click="$emit('pagar-egreso', egreso.idegreso)"
                      class="text-green-600 hover:text-green-900"
                      title="Registrar pago"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1" />
                      </svg>
                    </button>
                     -->
                  </div>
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
              :disabled="paginaActual <= 1"
              class="relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Anterior
            </button>
            <button
              @click="paginaSiguiente"
              :disabled="paginaActual >= totalPaginas"
              class="ml-3 relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Siguiente
            </button>
          </div>
          <div class="hidden sm:flex-1 sm:flex sm:items-center sm:justify-between">
            <div>
              <p class="text-sm text-gray-700">
                Mostrando
                <span class="font-medium">{{ (paginaActual - 1) * itemsPorPagina + 1 }}</span>
                a
                <span class="font-medium">{{ Math.min(paginaActual * itemsPorPagina, total) }}</span>
                de
                <span class="font-medium">{{ total }}</span>
                resultados
              </p>
            </div>
            <div>
              <nav class="relative z-0 inline-flex rounded-md shadow-sm -space-x-px" aria-label="Pagination">
                <button
                  @click="paginaAnterior"
                  :disabled="paginaActual <= 1"
                  class="relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  <span class="sr-only">Anterior</span>
                  <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
                  </svg>
                </button>
                
                <button
                  v-for="pagina in paginasVisibles"
                  :key="pagina"
                  @click="irAPagina(pagina)"
                  :class="{
                    'bg-blue-50 border-blue-500 text-blue-600': pagina === paginaActual,
                    'bg-white border-gray-300 text-gray-500 hover:bg-gray-50': pagina !== paginaActual
                  }"
                  class="relative inline-flex items-center px-4 py-2 border text-sm font-medium"
                >
                  {{ pagina }}
                </button>
                
                <button
                  @click="paginaSiguiente"
                  :disabled="paginaActual >= totalPaginas"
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
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import type { EgresoCompleto, FiltrosEgreso } from '~/shared/types/egresos'
import { EstadoEgreso } from '~/shared/types/egresos'
import { useTiposDocumentoEgreso } from '~/composables/useTiposDocumentoEgreso'

// Emits
const emit = defineEmits<{
  'ver-egreso': [id: string]
  'editar-egreso': [id: string]
  'pagar-egreso': [id: string]
  'crear-egreso': []
}>()

// Estado reactivo
const egresos = ref<EgresoCompleto[]>([])
const loading = ref(false)
const total = ref(0)
const paginaActual = ref(1)
const itemsPorPagina = ref(10)

// Filtros
const filtros = ref<FiltrosEgreso>({
  fechaInicio: '',
  fechaFin: '',
  tipo_documento: '',
  estado: '',
  proveedor: '',
  serie: '',
  numero: '',
  moneda: ''
})

// Computed
const totalPaginas = computed(() => {
  return Math.ceil(total.value / itemsPorPagina.value)
})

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
const cargarEgresos = async () => {
  loading.value = true
  try {
    const query: any = {
      page: paginaActual.value,
      limit: itemsPorPagina.value
    }

    // Aplicar filtros
    if (filtros.value.fechaInicio) query.fechaInicio = filtros.value.fechaInicio
    if (filtros.value.fechaFin) query.fechaFin = filtros.value.fechaFin
    if (filtros.value.tipo_documento) query.tipo_documento = filtros.value.tipo_documento
    if (filtros.value.estado) query.estado = filtros.value.estado
    if (filtros.value.serie) query.serie = filtros.value.serie
    if (filtros.value.numero) query.numero = filtros.value.numero
    if (filtros.value.moneda) query.moneda = filtros.value.moneda
    if (filtros.value.proveedor) query.proveedor = filtros.value.proveedor

    const response = await $fetch('/api/egresos', { query })
    
    if (response.success) {
      egresos.value = (response.data as EgresoCompleto[]) || []
      total.value = response.total || 0
    } else {
      console.error('Error al cargar egresos:', response.message)
      egresos.value = []
      total.value = 0
    }
  } catch (error) {
    console.error('Error al cargar egresos:', error)
    egresos.value = []
    total.value = 0
  } finally {
    loading.value = false
  }
}

const aplicarFiltros = () => {
  paginaActual.value = 1
  cargarEgresos()
}

const limpiarFiltros = () => {
  filtros.value = {
    fechaInicio: '',
    fechaFin: '',
    tipo_documento: '',
    estado: '',
    proveedor: '',
    serie: '',
    numero: '',
    moneda: ''
  }
  paginaActual.value = 1
  cargarEgresos()
}

const irAPagina = (pagina: number) => {
  paginaActual.value = pagina
  cargarEgresos()
}

const paginaAnterior = () => {
  if (paginaActual.value > 1) {
    paginaActual.value--
    cargarEgresos()
  }
}

const paginaSiguiente = () => {
  if (paginaActual.value < totalPaginas.value) {
    paginaActual.value++
    cargarEgresos()
  }
}

const formatearFecha = (fecha: Date | string) => {
  if (!fecha) return ''
  const fechaObj = typeof fecha === 'string' ? new Date(fecha) : fecha
  return fechaObj.toLocaleDateString('es-PE', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  })
}

const { tiposDocumento, obtenerTiposDocumento } = useTiposDocumentoEgreso()
const obtenerTipoDocumento = (tipo: string) => {
  const tipoDoc = tiposDocumento.value.find(t => t.codigo_egreso === tipo)
  return tipoDoc ? tipoDoc.nombre_tipo : tipo
}

const obtenerTextoEstadoEgreso = (estado: EstadoEgreso) => {
  const textos = {
    [EstadoEgreso.PENDIENTE]: 'Pendiente',
    [EstadoEgreso.PAGADO]: 'Pagado',
    [EstadoEgreso.PARCIAL]: 'Pago Parcial',
    [EstadoEgreso.ANULADO]: 'Anulado'
  }
  return textos[estado] || 'Desconocido'
}

// Watchers
watch(paginaActual, () => {
  cargarEgresos()
})

// Lifecycle
onMounted(() => {
  obtenerTiposDocumento({ estado: 1 })
  cargarEgresos()
})
</script>

<style scoped>
.egreso-lista {
  /* Estilos específicos del componente si es necesario */
}
</style>