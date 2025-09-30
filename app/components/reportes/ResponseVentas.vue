<template>
  <div class="bg-white rounded-lg shadow-sm border p-6">
    <h3 class="text-lg font-semibold text-gray-900 mb-4">📊 Reporte de Ventas</h3>
    
    <!-- Resumen de Ventas -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
      <div class="bg-purple-50 p-4 rounded-lg">
        <div class="text-2xl font-bold text-purple-600">{{ formatCurrency(resumen.totalVentas) }}</div>
        <div class="text-sm text-gray-600">Total Ventas</div>
      </div>
      <div class="bg-green-50 p-4 rounded-lg">
        <div class="text-2xl font-bold text-green-600">{{ resumen.cantidadVentas }}</div>
        <div class="text-sm text-gray-600">Cantidad</div>
      </div>
      <div class="bg-blue-50 p-4 rounded-lg">
        <div class="text-2xl font-bold text-blue-600">{{ formatCurrency(resumen.promedioVenta) }}</div>
        <div class="text-sm text-gray-600">Promedio</div>
      </div>
      <div class="bg-orange-50 p-4 rounded-lg">
        <div class="text-2xl font-bold text-orange-600">{{ resumen.clientesUnicos }}</div>
        <div class="text-sm text-gray-600">Clientes</div>
      </div>
    </div>

    <!-- Tabla de Ventas -->
    <div class="overflow-x-auto">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Fecha
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Cliente
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Tipo Doc.
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Monto
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Estado
            </th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="venta in ventas" :key="venta.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              {{ formatDate(venta.fecha) }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              {{ venta.cliente }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="[
                'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                venta.tipoDocumento === 'BOLETA' ? 'bg-purple-100 text-purple-800' : 'bg-green-100 text-green-800'
              ]">
                {{ venta.tipoDocumento }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
              {{ formatCurrency(venta.monto) }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="[
                'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                venta.estado === 'PAGADO' ? 'bg-green-100 text-green-800' : 'bg-yellow-100 text-yellow-800'
              ]">
                {{ venta.estado }}
              </span>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- Paginación -->
    <div v-if="totalPaginas > 1" class="mt-6 flex items-center justify-between">
      <div class="text-sm text-gray-700">
        Mostrando {{ (paginaActual - 1) * itemsPorPagina + 1 }} a {{ Math.min(paginaActual * itemsPorPagina, totalItems) }} de {{ totalItems }} resultados
      </div>
      <div class="flex space-x-2">
        <button
          @click="$emit('cambiar-pagina', paginaActual - 1)"
          :disabled="paginaActual === 1"
          class="px-3 py-2 text-sm font-medium text-gray-500 bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Anterior
        </button>
        <button
          v-for="pagina in paginasVisibles"
          :key="pagina"
          @click="$emit('cambiar-pagina', pagina)"
          :class="[
            'px-3 py-2 text-sm font-medium border rounded-md',
            pagina === paginaActual
              ? 'bg-purple-50 border-purple-500 text-purple-600'
              : 'text-gray-500 bg-white border-gray-300 hover:bg-gray-50'
          ]"
        >
          {{ pagina }}
        </button>
        <button
          @click="$emit('cambiar-pagina', paginaActual + 1)"
          :disabled="paginaActual === totalPaginas"
          class="px-3 py-2 text-sm font-medium text-gray-500 bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Siguiente
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Venta {
  id: number
  fecha: string
  cliente: string
  tipoDocumento: string
  monto: number
  estado: string
}

interface Resumen {
  totalVentas: number
  cantidadVentas: number
  promedioVenta: number
  clientesUnicos: number
}

interface Props {
  ventas: Venta[]
  resumen: Resumen
  paginaActual: number
  totalPaginas: number
  totalItems: number
  itemsPorPagina: number
}

defineProps<Props>()

defineEmits<{
  'cambiar-pagina': [pagina: number]
}>()

const formatCurrency = (amount: number) => {
  return new Intl.NumberFormat('es-PE', {
    style: 'currency',
    currency: 'PEN'
  }).format(amount)
}

const formatDate = (date: string) => {
  return new Date(date).toLocaleDateString('es-PE')
}

const paginasVisibles = computed(() => {
  const props = defineProps<Props>()
  const inicio = Math.max(1, props.paginaActual - 2)
  const fin = Math.min(props.totalPaginas, inicio + 4)
  return Array.from({ length: fin - inicio + 1 }, (_, i) => inicio + i)
})
</script>