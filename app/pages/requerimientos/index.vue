<template>
  <div class="min-h-screen bg-gray-50">
    <div class="bg-white shadow">
      <div class="max-w-7xl mx-auto px4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <h1 class="text-2xl font-bold text-gray-900 mb-2">Requerimientos</h1>
            <p class="text-gray-600">Gestión de requerimientos del sistema</p>
          </div>
          <div class="flex space-x-3">
            <!-- Botón para crear nuevo requerimiento -->
            <div >
              <NuxtLink 
                to="/requerimientos/crear" 
                class="inline-flex items-center px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 transition-colors"
              >
                <Icon name="heroicons:plus" class="w-5 h-5 mr-2" />
                Nuevo Requerimiento
              </NuxtLink>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Estadísticas -->
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
        <div class="bg-white p-4 rounded-lg shadow">
          <div class="flex items-center">
            <div class="p-2 bg-yellow-100 rounded-lg">
              <Icon name="heroicons:clock" class="w-6 h-6 text-yellow-600" />
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-gray-600">Pendientes</p>
              <p class="text-2xl font-bold text-gray-900">{{ requerimientosPendientes.length }}</p>
            </div>
          </div>
        </div>
  
        <div class="bg-white p-4 rounded-lg shadow">
          <div class="flex items-center">
            <div class="p-2 bg-blue-100 rounded-lg">
              <Icon name="heroicons:cog-6-tooth" class="w-6 h-6 text-blue-600" />
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-gray-600">En Proceso</p>
              <p class="text-2xl font-bold text-gray-900">{{ requerimientosEnProceso.length }}</p>
            </div>
          </div>
        </div>
  
        <div class="bg-white p-4 rounded-lg shadow">
          <div class="flex items-center">
            <div class="p-2 bg-green-100 rounded-lg">
              <Icon name="heroicons:check-circle" class="w-6 h-6 text-green-600" />
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-gray-600">Aprobados</p>
              <p class="text-2xl font-bold text-gray-900">{{ requerimientosAprobados.length }}</p>
            </div>
          </div>
        </div>
  
        <div class="bg-white p-4 rounded-lg shadow">
          <div class="flex items-center">
            <div class="p-2 bg-red-100 rounded-lg">
              <Icon name="heroicons:x-circle" class="w-6 h-6 text-red-600" />
            </div>
            <div class="ml-4">
              <p class="text-sm font-medium text-gray-600">Rechazados</p>
              <p class="text-2xl font-bold text-gray-900">{{ requerimientosRechazados.length }}</p>
            </div>
          </div>
        </div>
      </div>
  
      <!-- Filtros -->
      <div class="bg-white rounded-lg shadow-md p-6 mb-6">
        <h3 class="text-lg font-semibold mb-4">Filtros</h3>
        
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Solicitante</label>
            <input
              v-model="filtros.solicitante"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              placeholder="Buscar por solicitante"
            />
          </div>
  
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Tipo</label>
            <select
              v-model="filtros.tipo_codigo"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            >
              <option value="">Todos los tipos</option>
              <option
                v-for="tipo in tiposRequerimientos"
                :key="tipo.codigo"
                :value="tipo.codigo"
              >
                {{ tipo.nombre }}
              </option>
            </select>
          </div>
  
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
            <select
              v-model="filtros.estado"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            >
              <option value="">Todos los estados</option>
              <option value="Pendiente">Pendiente</option>
              <option value="En Proceso">En Proceso</option>
              <option value="Aprobado">Aprobado</option>
              <option value="Rechazado">Rechazado</option>
            </select>
          </div>
  
          <div class="flex items-end">
            <button
              @click="aplicarFiltros"
              class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 mr-2"
            >
              Filtrar
            </button>
            <button
              @click="limpiarFiltros"
              class="px-4 py-2 bg-gray-500 text-white rounded-md hover:bg-gray-600"
            >
              Limpiar
            </button>
          </div>
        </div>
      </div>
  
      <!-- Lista de requerimientos -->
      <div class="bg-white rounded-lg shadow-md">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold">Lista de Requerimientos</h3>
        </div>
  
        <div v-if="loading" class="p-6 text-center">
          <Icon name="heroicons:arrow-path" class="w-8 h-8 animate-spin mx-auto text-blue-600" />
          <p class="mt-2 text-gray-600">Cargando requerimientos...</p>
        </div>
  
        <div v-else-if="!hayRequerimientos" class="p-6 text-center text-gray-500">
          No hay requerimientos registrados
        </div>
  
        <div v-else class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Solicitante
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Tipo
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Descripción
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Fecha
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Estado
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Acciones
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="requerimiento in requerimientos" :key="requerimiento.id">
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ requerimiento.solicitante }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ requerimiento.tipo_nombre }}
                </td>
                <td class="px-6 py-4 text-sm text-gray-900">
                  <div class="max-w-xs truncate" :title="requerimiento.descripcion">
                    {{ requerimiento.descripcion }}
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ formatearFecha(requerimiento.fecha_solicitud) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span :class="obtenerClaseEstado(requerimiento.estado)" class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full">
                    {{ requerimiento.estado }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                  <NuxtLink
                    :to="`/requerimientos/${requerimiento.id}`"
                    class="text-indigo-600 hover:text-indigo-900 mr-3"
                  >
                    Editar
                  </NuxtLink>
                  <button
                    @click="eliminarRequerimientoConfirm(requerimiento.id)"
                    class="text-red-600 hover:text-red-900"
                  >
                    Eliminar
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
  
        <!-- Paginación -->
        <div v-if="hayRequerimientos" class="px-6 py-4 border-t border-gray-200">
          <div class="flex items-center justify-between">
            <div class="text-sm text-gray-700">
              Mostrando {{ ((paginacion.page - 1) * paginacion.limit) + 1 }} a 
              {{ Math.min(paginacion.page * paginacion.limit, paginacion.total) }} de 
              {{ paginacion.total }} resultados
            </div>
            <div class="flex space-x-2">
              <button
                @click="cambiarPagina(paginacion.page - 1)"
                :disabled="paginacion.page <= 1"
                class="px-3 py-1 border border-gray-300 rounded-md text-sm disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
              >
                Anterior
              </button>
              <button
                @click="cambiarPagina(paginacion.page + 1)"
                :disabled="paginacion.page >= totalPaginas"
                class="px-3 py-1 border border-gray-300 rounded-md text-sm disabled:opacity-50 disabled:cursor-not-allowed hover:bg-gray-50"
              >
                Siguiente
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { FiltrosRequerimiento } from '~/composables/useRequerimientos'
import { useRequerimientos } from '~/composables/useRequerimientos'
import { useRequerimientosTipos } from '~/composables/useRequerimientosTipos'

// Composables
const {
  requerimientos,
  loading,
  error,
  paginacion,
  totalPaginas,
  hayRequerimientos,
  requerimientosPendientes,
  requerimientosEnProceso,
  requerimientosAprobados,
  requerimientosRechazados,
  obtenerRequerimientos,
  eliminarRequerimiento,
  limpiarError
} = useRequerimientos()

const {
  requerimientosTipos,
  obtenerRequerimientosTipos
} = useRequerimientosTipos()

// Estado reactivo para filtros
const filtros = ref<FiltrosRequerimiento>({
  solicitante: '',
  tipo_codigo: '',
  estado: undefined,
  descripcion: ''
})

// Computed
const tiposRequerimientos = computed(() => 
  requerimientosTipos.value.filter(tipo => tipo.estado === 'Activo')
)

// Métodos
const eliminarRequerimientoConfirm = async (id: string) => {
  if (confirm('¿Está seguro de que desea eliminar este requerimiento?')) {
    try {
      await eliminarRequerimiento(id)
      await cargarRequerimientos()
    } catch (err) {
      console.error('Error al eliminar requerimiento:', err)
    }
  }
}

const aplicarFiltros = async () => {
  const filtrosLimpios: FiltrosRequerimiento = {}
  
  if (filtros.value.solicitante) filtrosLimpios.solicitante = filtros.value.solicitante
  if (filtros.value.tipo_codigo) filtrosLimpios.tipo_codigo = filtros.value.tipo_codigo
  if (filtros.value.estado) filtrosLimpios.estado = filtros.value.estado as 'Pendiente' | 'En Proceso' | 'Aprobado' | 'Rechazado'
  if (filtros.value.descripcion) filtrosLimpios.descripcion = filtros.value.descripcion

  await obtenerRequerimientos({
    page: 1,
    filtros: filtrosLimpios
  })
}

const limpiarFiltros = async () => {
  filtros.value = {
    solicitante: '',
    tipo_codigo: '',
    estado: undefined,
    descripcion: ''
  }
  await cargarRequerimientos()
}

const cambiarPagina = async (nuevaPagina: number) => {
  const filtrosLimpios: FiltrosRequerimiento = {}
  
  if (filtros.value.solicitante) filtrosLimpios.solicitante = filtros.value.solicitante
  if (filtros.value.tipo_codigo) filtrosLimpios.tipo_codigo = filtros.value.tipo_codigo
  if (filtros.value.estado) filtrosLimpios.estado = filtros.value.estado as 'Pendiente' | 'En Proceso' | 'Aprobado' | 'Rechazado'
  if (filtros.value.descripcion) filtrosLimpios.descripcion = filtros.value.descripcion

  await obtenerRequerimientos({
    page: nuevaPagina,
    filtros: filtrosLimpios
  })
}

const cargarRequerimientos = async () => {
  await obtenerRequerimientos({ page: 1 })
}

const formatearFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES')
}

const obtenerClaseEstado = (estado: string) => {
  const clases = {
    'Pendiente': 'bg-yellow-100 text-yellow-800',
    'En Proceso': 'bg-blue-100 text-blue-800',
    'Aprobado': 'bg-green-100 text-green-800',
    'Rechazado': 'bg-red-100 text-red-800'
  }
  return clases[estado as keyof typeof clases] || 'bg-gray-100 text-gray-800'
}

// Cargar datos iniciales
onMounted(async () => {
  await Promise.all([
    obtenerRequerimientosTipos(),
    cargarRequerimientos()
  ])
})
</script>