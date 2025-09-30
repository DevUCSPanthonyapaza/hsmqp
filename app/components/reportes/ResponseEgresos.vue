<template>
  <div class="bg-white rounded-lg shadow-sm border p-6">
    <h3 class="text-lg font-semibold text-gray-900 mb-4">💸 Reporte de Egresos</h3>
    
    <!-- Resumen de Egresos -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
      <div class="bg-red-50 p-4 rounded-lg">
        <div class="text-2xl font-bold text-red-600">{{ formatCurrency(resumen.totalEgresos) }}</div>
        <div class="text-sm text-gray-600">Total Egresos</div>
      </div>
      <div class="bg-orange-50 p-4 rounded-lg">
        <div class="text-2xl font-bold text-orange-600">{{ resumen.cantidadEgresos }}</div>
        <div class="text-sm text-gray-600">Cantidad</div>
      </div>
      <div class="bg-yellow-50 p-4 rounded-lg">
        <div class="text-2xl font-bold text-yellow-600">{{ formatCurrency(resumen.promedioEgreso) }}</div>
        <div class="text-sm text-gray-600">Promedio</div>
      </div>
      <div class="bg-purple-50 p-4 rounded-lg">
        <div class="text-2xl font-bold text-purple-600">{{ resumen.proveedoresUnicos }}</div>
        <div class="text-sm text-gray-600">Proveedores</div>
      </div>
    </div>

    <!-- Gráfico por Categorías -->
    <div class="mb-6 p-4 bg-gray-50 rounded-lg">
      <h4 class="text-md font-medium text-gray-900 mb-3">Egresos por Categoría</h4>
      <div class="space-y-2">
        <div v-for="categoria in categorias" :key="categoria.nombre" class="flex items-center justify-between">
          <div class="flex items-center space-x-3">
            <div class="w-4 h-4 rounded" :style="{ backgroundColor: categoria.color }"></div>
            <span class="text-sm font-medium text-gray-700">{{ categoria.nombre }}</span>
          </div>
          <div class="text-sm text-gray-900">{{ formatCurrency(categoria.monto) }}</div>
        </div>
      </div>
    </div>

    <!-- Tabla de Egresos -->
    <div class="overflow-x-auto">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Fecha
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Proveedor
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Concepto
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
          <tr v-for="egreso in egresos" :key="egreso.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              {{ formatDate(egreso.fecha) }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              {{ egreso.proveedor }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              {{ egreso.concepto }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
              {{ formatCurrency(egreso.monto) }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span :class="[
                'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                egreso.estado === 'PAGADO' ? 'bg-green-100 text-green-800' : 
                egreso.estado === 'PENDIENTE' ? 'bg-yellow-100 text-yellow-800' :
                'bg-red-100 text-red-800'
              ]">
                {{ egreso.estado }}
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
interface Egreso {
  id: number
  fecha: string
  proveedor: string
  concepto: string
  monto: number
  estado: string
}

interface Categoria {
  nombre: string
  monto: number
  color: string
}

interface Resumen {
  totalEgresos: number
  cantidadEgresos: number
  promedioEgreso: number
  proveedoresUnicos: number
}

interface Props {
  egresos: Egreso[]
  categorias: Categoria[]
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