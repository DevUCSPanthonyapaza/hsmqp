<template>
  <div class="proveedores-list">
    <!-- Header -->
    <div class="flex justify-between items-center mb-6">
      <h2 class="text-2xl font-bold text-gray-900">Proveedores</h2>
      <button
        @click="emit('nuevo')"
        class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg flex items-center gap-2 transition-colors"
      >
        <Icon name="heroicons:plus" class="w-5 h-5" />
        Nuevo Proveedor
      </button>
    </div>

    <!-- Filtros -->
    <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 mb-6">
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <!-- Búsqueda -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Buscar
          </label>
          <div class="relative">
            <input
              v-model="busqueda"
              type="text"
              placeholder="Buscar por razón social, documento..."
              class="w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              @keyup.enter="buscarProveedoresHandler"
            />
            <Icon name="heroicons:magnifying-glass" class="absolute left-3 top-2.5 w-5 h-5 text-gray-400" />
          </div>
        </div>

        <!-- Filtro por tipo de documento -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Tipo de Documento
          </label>
          <select
            v-model="filtroTipoDocumento"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            @change="buscarProveedoresHandler"
          >
            <option value="">Todos</option>
            <option v-for="tipo in tiposDocumento" :key="tipo.value" :value="tipo.value">
              {{ tipo.label }}
            </option>
          </select>
        </div>

        <!-- Botón de búsqueda -->
        <div class="flex items-end">
          <button
            @click="buscarProveedoresHandler"
            class="bg-gray-600 hover:bg-gray-700 text-white px-4 py-2 rounded-lg flex items-center gap-2 transition-colors"
          >
            <Icon name="heroicons:magnifying-glass" class="w-5 h-5" />
            Buscar
          </button>
        </div>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
      <span class="ml-2 text-gray-600">Cargando proveedores...</span>
    </div>

    <!-- Error -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-lg p-4 mb-6">
      <div class="flex items-center">
        <Icon name="heroicons:exclamation-triangle" class="w-5 h-5 text-red-500 mr-2" />
        <span class="text-red-700">{{ error }}</span>
      </div>
    </div>

    <!-- Lista vacía -->
    <div v-else-if="!proveedores.length" class="text-center py-12">
      <Icon name="heroicons:building-office-2" class="w-16 h-16 text-gray-300 mx-auto mb-4" />
      <h3 class="text-lg font-medium text-gray-900 mb-2">No hay proveedores</h3>
      <p class="text-gray-500 mb-4">
        {{ busqueda || filtroTipoDocumento ? 'No se encontraron proveedores con los filtros aplicados.' : 'Comienza agregando tu primer proveedor.' }}
      </p>
      <button
        @click="emit('nuevo')"
        class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg inline-flex items-center gap-2 transition-colors"
      >
        <Icon name="heroicons:plus" class="w-5 h-5" />
        Agregar Proveedor
      </button>
    </div>

    <!-- Tabla de proveedores -->
    <div v-else class="bg-white rounded-lg shadow-sm border border-gray-200 overflow-hidden">
      <div class="overflow-x-auto">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Proveedor
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Documento
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Contacto
              </th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Fecha Registro
              </th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                Acciones
              </th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr v-for="proveedor in proveedores" :key="proveedor.id" class="hover:bg-gray-50">
              <td class="px-6 py-4 whitespace-nowrap">
                <div>
                  <div class="text-sm font-medium text-gray-900">
                    {{ proveedor.razon_social }}
                  </div>
                  <div v-if="proveedor.nombre_comercial" class="text-sm text-gray-500">
                    {{ proveedor.nombre_comercial }}
                  </div>
                </div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="text-sm text-gray-900">
                  {{ proveedor.tipo_documento }}: {{ proveedor.numero_documento }}
                </div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="text-sm text-gray-900">
                  <div v-if="proveedor.telefono" class="flex items-center gap-1">
                    <Icon name="heroicons:phone" class="w-4 h-4 text-gray-400" />
                    {{ proveedor.telefono }}
                  </div>
                  <div v-if="proveedor.correo" class="flex items-center gap-1">
                    <Icon name="heroicons:envelope" class="w-4 h-4 text-gray-400" />
                    {{ proveedor.correo }}
                  </div>
                  <div v-if="proveedor.direccion" class="flex items-center gap-1">
                    <Icon name="heroicons:map-pin" class="w-4 h-4 text-gray-400" />
                    {{ proveedor.direccion }}
                  </div>
                </div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                {{ formatearFecha(proveedor.created_at) }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                <div class="flex justify-end gap-2">
                  <button
                    @click="editarProveedor(proveedor)"
                    class="text-blue-600 hover:text-blue-900 p-1 rounded transition-colors"
                    title="Editar"
                  >
                    <Icon name="heroicons:pencil" class="w-4 h-4" />
                  </button>
                  <button
                    @click="confirmarEliminacion(proveedor)"
                    class="text-red-600 hover:text-red-900 p-1 rounded transition-colors"
                    title="Eliminar"
                  >
                    <Icon name="heroicons:trash" class="w-4 h-4" />
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Paginación -->
      <div v-if="totalProveedores > elementosPorPagina" class="bg-gray-50 px-6 py-3 border-t border-gray-200">
        <div class="flex items-center justify-between">
          <div class="text-sm text-gray-700">
            Mostrando {{ ((paginaActual - 1) * elementosPorPagina) + 1 }} a 
            {{ Math.min(paginaActual * elementosPorPagina, totalProveedores) }} de 
            {{ totalProveedores }} proveedores
          </div>
          <div class="flex gap-2">
            <button
              @click="cambiarPagina(paginaActual - 1)"
              :disabled="paginaActual <= 1"
              class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-100 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Anterior
            </button>
            <span class="px-3 py-1 text-sm bg-blue-600 text-white rounded">
              {{ paginaActual }}
            </span>
            <button
              @click="cambiarPagina(paginaActual + 1)"
              :disabled="paginaActual >= Math.ceil(totalProveedores / elementosPorPagina)"
              class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-100 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Siguiente
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal de confirmación de eliminación -->
    <div v-if="mostrarModalEliminacion" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
      <div class="bg-white rounded-lg p-6 max-w-md w-full mx-4">
        <div class="flex items-center mb-4">
          <Icon name="heroicons:exclamation-triangle" class="w-6 h-6 text-red-500 mr-3" />
          <h3 class="text-lg font-medium text-gray-900">Confirmar eliminación</h3>
        </div>
        <p class="text-gray-600 mb-6">
          ¿Estás seguro de que deseas eliminar al proveedor 
          <strong>{{ proveedorAEliminar?.razon_social }}</strong>?
          Esta acción no se puede deshacer.
        </p>
        <div class="flex justify-end gap-3">
          <button
            @click="cancelarEliminacion"
            class="px-4 py-2 text-gray-700 bg-gray-100 hover:bg-gray-200 rounded-lg transition-colors"
          >
            Cancelar
          </button>
          <button
            @click="eliminarProveedorConfirmado"
            :disabled="loading"
            class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors disabled:opacity-50"
          >
            {{ loading ? 'Eliminando...' : 'Eliminar' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, computed } from 'vue'
import { useProveedores, type Proveedor } from '~/composables/useProveedores'

// Props y emits
const emit = defineEmits<{
  nuevo: []
  editar: [proveedor: Proveedor]
}>()

// Composables
const { 
  proveedores, 
  loading, 
  error, 
  totalProveedores,
  tiposDocumento,
  obtenerProveedores,
  eliminarProveedor
} = useProveedores()

// Estado local
const busqueda = ref('')
const filtroTipoDocumento = ref('')
const paginaActual = ref(1)
const elementosPorPagina = ref(10)
const mostrarModalEliminacion = ref(false)
const proveedorAEliminar = ref<Proveedor | null>(null)

// Computed
const totalPaginas = computed(() => Math.ceil(totalProveedores.value / elementosPorPagina.value))

// Métodos
const cargarProveedores = async () => {
  await obtenerProveedores({
    pagina: paginaActual.value,
    limite: elementosPorPagina.value,
    busqueda: busqueda.value,
    tipo_documento: filtroTipoDocumento.value || undefined
  })
}

const buscarProveedoresHandler = async () => {
  paginaActual.value = 1
  await cargarProveedores()
}

const cambiarPagina = async (nuevaPagina: number) => {
  paginaActual.value = nuevaPagina
  await cargarProveedores()
}

const editarProveedor = (proveedor: Proveedor) => {
  emit('editar', proveedor)
}

const confirmarEliminacion = (proveedor: Proveedor) => {
  proveedorAEliminar.value = proveedor
  mostrarModalEliminacion.value = true
}

const eliminarProveedorConfirmado = async () => {
  if (!proveedorAEliminar.value?.id) return

  const exito = await eliminarProveedor(proveedorAEliminar.value.id)
  if (exito) {
    mostrarModalEliminacion.value = false
    proveedorAEliminar.value = null
    await cargarProveedores()
  }
}

const cancelarEliminacion = () => {
  mostrarModalEliminacion.value = false
  proveedorAEliminar.value = null
}

const formatearFecha = (fecha: string | null | undefined): string => {
  if (!fecha) return 'N/A'
  return new Date(fecha).toLocaleDateString('es-PE', {
    year: 'numeric',
    month: 'short',
    day: 'numeric'
  })
}

// Lifecycle
onMounted(() => {
  cargarProveedores()
})
</script>