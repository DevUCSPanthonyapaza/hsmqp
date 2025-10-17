<template>
  <div class="overflow-x-auto">
    <table class="w-full">
      <thead class="bg-gray-50">
        <tr>
          <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
            Documento
          </th>
          <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
            Proveedor
          </th>
          <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
            Fecha
          </th>
          <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
            Categoría
          </th>
          <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
            Total
          </th>
          <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
            Estado
          </th>
          <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
            Acciones
          </th>
        </tr>
      </thead>
      <tbody class="bg-white divide-y divide-gray-200">
        <tr 
          v-for="egreso in egresos" 
          :key="egreso.id"
          class="hover:bg-gray-50 transition-colors cursor-pointer"
          @click="$emit('ver-detalle', egreso.id)"
        >
          <td class="px-4 py-3 whitespace-nowrap text-sm font-medium text-gray-900">
            {{ egreso.documento }}
          </td>
          <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-700">
            {{ egreso.proveedor }}
          </td>
          <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-700">
            {{ egreso.fecha }}
          </td>
          <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-700">
            {{ egreso.categoria }}
          </td>
          <td class="px-4 py-3 whitespace-nowrap text-sm font-medium text-gray-900">
            {{ egreso.moneda }} {{ egreso.total.toLocaleString() }}
          </td>
          <td class="px-4 py-3 whitespace-nowrap">
            <span 
              :class="[
                'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                getEstadoClase(egreso.estado)
              ]"
            >
              {{ egreso.estado }}
            </span>
          </td>
          <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-500">
            <div class="flex items-center gap-2">
              <button
                @click.stop="$emit('ver-detalle', egreso.id)"
                class="text-gray-400 hover:text-purple-600 transition-colors"
                title="Ver detalle"
              >
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                </svg>
              </button>
              <button
                @click.stop="$emit('editar', egreso.id)"
                class="text-gray-400 hover:text-blue-600 transition-colors"
                title="Editar"
              >
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                </svg>
              </button>
            </div>
          </td>
        </tr>
      </tbody>
    </table>
  </div>
</template>

<script lang="ts" setup>
interface Egreso {
  id: number
  documento: string
  proveedor: string
  fecha: string
  categoria: string
  total: number
  moneda: string
  estado: string
}

interface Props {
  egresos: Egreso[]
}

defineProps<Props>()
defineEmits<{
  'ver-detalle': [id: number]
  'editar': [id: number]
}>()

const getEstadoClase = (estado: string) => {
  const clases = {
    'Pagado': 'bg-green-100 text-green-800',
    'Pendiente': 'bg-yellow-100 text-yellow-800',
    'Vencido': 'bg-red-100 text-red-800'
  }
  return clases[estado as keyof typeof clases] || 'bg-gray-100 text-gray-800'
}
</script>