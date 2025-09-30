<template>
  <div class="p-6">
    <!-- Header -->
    <div class="mb-6">
      <h2 class="text-xl font-semibold text-gray-900 mb-2">Métodos de Pago</h2>
      <p class="text-sm text-gray-600">Gestiona los métodos de pago disponibles en el sistema</p>
    </div>

    <!-- Formulario para crear/editar método de pago -->
    <div class="bg-gray-50 p-4 rounded-lg mb-6">
      <h3 class="text-lg font-medium text-gray-900 mb-4">
        {{ editando ? 'Editar Método de Pago' : 'Nuevo Método de Pago' }}
      </h3>
      
      <form @submit.prevent="guardarMetodoPago" class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div>
          <label for="codigo" class="block text-sm font-medium text-gray-700 mb-1">Código *</label>
          <input
            id="codigo"
            v-model="formulario.codigo"
            type="text"
            required
            maxlength="10"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Ej: 1, 2, 3..."
          />
        </div>
        
        <div>
          <label for="nombre" class="block text-sm font-medium text-gray-700 mb-1">Nombre *</label>
          <input
            id="nombre"
            v-model="formulario.nombre"
            type="text"
            required
            maxlength="100"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Ej: Pago Efectivo"
          />
        </div>
        
        <div class="flex items-end">
          <div class="flex items-center mr-4">
            <input
              id="activo"
              v-model="formulario.activo"
              type="checkbox"
              class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
            />
            <label for="activo" class="ml-2 block text-sm text-gray-700">Activo</label>
          </div>
          
          <div class="flex space-x-2">
            <button
              type="submit"
              :disabled="loading"
              class="px-4 py-2 bg-purple-600 text-white text-sm font-medium rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              {{ loading ? 'Guardando...' : (editando ? 'Actualizar' : 'Crear') }}
            </button>
            
            <button
              v-if="editando"
              type="button"
              @click="cancelarEdicion"
              class="px-4 py-2 bg-gray-300 text-gray-700 text-sm font-medium rounded-md hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2"
            >
              Cancelar
            </button>
          </div>
        </div>
      </form>
    </div>

    <!-- Filtros -->
    <div class="bg-white p-4 rounded-lg border mb-6">
      <h3 class="text-lg font-medium text-gray-900 mb-4">Filtros</h3>
      
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <div>
          <label for="filtro-codigo" class="block text-sm font-medium text-gray-700 mb-1">Código</label>
          <input
            id="filtro-codigo"
            v-model="filtrosForm.codigo"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Buscar por código"
          />
        </div>
        
        <div>
          <label for="filtro-nombre" class="block text-sm font-medium text-gray-700 mb-1">Nombre</label>
          <input
            id="filtro-nombre"
            v-model="filtrosForm.nombre"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Buscar por nombre"
          />
        </div>
        
        <div>
          <label for="filtro-activo" class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
          <select
            id="filtro-activo"
            v-model="filtrosForm.activo"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Todos</option>
            <option :value="true">Activos</option>
            <option :value="false">Inactivos</option>
          </select>
        </div>
        
        <div class="flex items-end space-x-2">
          <button
            @click="aplicarFiltros"
            class="px-4 py-2 bg-purple-600 text-white text-sm font-medium rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2"
          >
            Filtrar
          </button>
          
          <button
            @click="limpiarFiltros"
            class="px-4 py-2 bg-gray-300 text-gray-700 text-sm font-medium rounded-md hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2"
          >
            Limpiar
          </button>
        </div>
      </div>
    </div>

    <!-- Tabla de métodos de pago -->
    <div class="bg-white rounded-lg border overflow-hidden">
      <div class="px-6 py-4 border-b border-gray-200">
        <h3 class="text-lg font-medium text-gray-900">Lista de Métodos de Pago</h3>
      </div>
      
      <div v-if="loading" class="p-6 text-center">
        <div class="inline-flex items-center">
          <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-blue-600" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
          </svg>
          Cargando métodos de pago...
        </div>
      </div>
      
      <div v-else-if="error" class="p-6 text-center text-red-600">
        {{ error }}
      </div>
      
      <div v-else-if="!hayMetodosPago" class="p-6 text-center text-gray-500">
        No se encontraron métodos de pago
      </div>
      
      <div v-else class="overflow-x-auto">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Código</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Nombre</th>
              <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
              <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr v-for="metodo in metodosPago" :key="metodo.id" class="hover:bg-gray-50">
              <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                {{ metodo.codigo }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                {{ metodo.nombre }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <span :class="[
                  'inline-flex px-2 py-1 text-xs font-semibold rounded-full',
                  metodo.activo 
                    ? 'bg-green-100 text-green-800' 
                    : 'bg-red-100 text-red-800'
                ]">
                  {{ metodo.activo ? 'Activo' : 'Inactivo' }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                <div class="flex justify-end space-x-2">
                  <button
                    @click="editarMetodoPago(metodo)"
                    class="text-blue-600 hover:text-blue-900 font-medium"
                  >
                    Editar
                  </button>
                  <button
                    @click="confirmarEliminacion(metodo)"
                    class="text-red-600 hover:text-red-900 font-medium"
                  >
                    Eliminar
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
      
      <!-- Paginación -->
      <div v-if="hayMetodosPago && totalPaginas > 1" class="px-6 py-4 border-t border-gray-200">
        <div class="flex items-center justify-between">
          <div class="text-sm text-gray-700">
            Mostrando {{ ((paginacion.page - 1) * paginacion.limit) + 1 }} a 
            {{ Math.min(paginacion.page * paginacion.limit, paginacion.total) }} 
            de {{ paginacion.total }} resultados
          </div>
          
          <div class="flex space-x-2">
            <button
              @click="cambiarPagina(paginacion.page - 1)"
              :disabled="paginacion.page <= 1"
              class="px-3 py-1 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Anterior
            </button>
            
            <span class="px-3 py-1 text-sm bg-blue-600 text-white rounded-md">
              {{ paginacion.page }} / {{ totalPaginas }}
            </span>
            
            <button
              @click="cambiarPagina(paginacion.page + 1)"
              :disabled="paginacion.page >= totalPaginas"
              class="px-3 py-1 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Siguiente
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal de confirmación para eliminar -->
    <ConfirmModal
      :show="mostrarModalEliminacion"
      title="Confirmar Eliminación"
      :message="`¿Estás seguro de que deseas eliminar el método de pago '${metodoPagoAEliminar?.nombre}'? Esta acción no se puede deshacer.`"
      @confirm="eliminarMetodoPago"
      @cancel="cancelarEliminacion"
    />
  </div>
</template>

<script lang="ts" setup>
import { ref, reactive, onMounted, watch } from 'vue'
import { useMetodosPago } from '~/composables/useMetodosPago'
import type { MetodoPago, CrearMetodoPagoRequest } from '~/shared/types/metodos-pago'
import ConfirmModal from '~/components/ui/ConfirmModal.vue'

// Composables
const {
  metodosPago,
  loading,
  error,
  paginacion,
  totalPaginas,
  hayMetodosPago,
  obtenerMetodosPago,
  crearMetodoPago,
  actualizarMetodoPago,
  eliminarMetodoPago: eliminarMetodoPagoComposable,
  aplicarFiltros: aplicarFiltrosComposable,
  limpiarFiltros: limpiarFiltrosComposable,
  cambiarPagina,
  limpiarError
} = useMetodosPago()

// Estado del formulario
const formulario = reactive<CrearMetodoPagoRequest>({
  codigo: '',
  nombre: '',
  activo: true
})

// Estado de edición
const editando = ref(false)
const metodoPagoEditando = ref<MetodoPago | null>(null)

// Estado de filtros
const filtrosForm = reactive({
  codigo: '',
  nombre: '',
  activo: '' as boolean | string
})

// Estado del modal de eliminación
const mostrarModalEliminacion = ref(false)
const metodoPagoAEliminar = ref<MetodoPago | null>(null)

// Métodos del formulario
const guardarMetodoPago = async () => {
  try {
    limpiarError()
    
    if (editando.value && metodoPagoEditando.value) {
      const datosActualizacion = {
        codigo: formulario.codigo,
        nombre: formulario.nombre,
        activo: formulario.activo
      }
      await actualizarMetodoPago(metodoPagoEditando.value.id, datosActualizacion)
    } else {
      await crearMetodoPago(formulario)
    }
    
    limpiarFormulario()
    await obtenerMetodosPago()
  } catch (err) {
    console.error('Error al guardar método de pago:', err)
  }
}

const editarMetodoPago = (metodo: MetodoPago) => {
  editando.value = true
  metodoPagoEditando.value = metodo
  formulario.codigo = metodo.codigo
  formulario.nombre = metodo.nombre
  formulario.activo = metodo.activo
}

const cancelarEdicion = () => {
  editando.value = false
  metodoPagoEditando.value = null
  limpiarFormulario()
}

const limpiarFormulario = () => {
  formulario.codigo = ''
  formulario.nombre = ''
  formulario.activo = true
}

// Métodos de filtros
const aplicarFiltros = () => {
  const filtros: any = {}
  
  if (filtrosForm.codigo) filtros.codigo = filtrosForm.codigo
  if (filtrosForm.nombre) filtros.nombre = filtrosForm.nombre
  if (filtrosForm.activo !== '') filtros.activo = filtrosForm.activo
  
  aplicarFiltrosComposable(filtros)
}

const limpiarFiltros = () => {
  filtrosForm.codigo = ''
  filtrosForm.nombre = ''
  filtrosForm.activo = ''
  limpiarFiltrosComposable()
}

// Métodos de eliminación
const confirmarEliminacion = (metodo: MetodoPago) => {
  metodoPagoAEliminar.value = metodo
  mostrarModalEliminacion.value = true
}

const eliminarMetodoPago = async () => {
  if (metodoPagoAEliminar.value) {
    try {
      await eliminarMetodoPagoComposable(metodoPagoAEliminar.value.id)
      await obtenerMetodosPago()
    } catch (err) {
      console.error('Error al eliminar método de pago:', err)
    }
  }
  cancelarEliminacion()
}

const cancelarEliminacion = () => {
  mostrarModalEliminacion.value = false
  metodoPagoAEliminar.value = null
}

// Watchers para filtros en tiempo real
watch([() => filtrosForm.codigo, () => filtrosForm.nombre], () => {
  // Debounce manual simple
  setTimeout(() => {
    aplicarFiltros()
  }, 500)
})

// Cargar datos al montar el componente
onMounted(() => {
  obtenerMetodosPago()
})
</script>

<style scoped>
/* Estilos adicionales si son necesarios */
.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.3s ease;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>