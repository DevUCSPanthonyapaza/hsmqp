<template>
  <div class="p-6">
    <!-- Botón Nuevo -->
    <div class="mb-6 flex justify-between items-center">
      <h2 class="text-2xl font-bold text-gray-900">Tipos de Movimiento</h2>
      <button
        @click="abrirModal()"
        class="px-4 py-2 bg-green-600 text-white rounded-md hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-green-500 flex items-center gap-2"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
        </svg>
        Nuevo Tipo
      </button>
    </div>

    <!-- Filtros -->
    <div class="mb-6 bg-white rounded-lg shadow-sm border border-gray-200 p-4">
      <h3 class="text-lg font-medium text-gray-900 mb-4">Filtros</h3>
      <div class="grid grid-cols-1 md:grid-cols-5 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Código</label>
          <input
            v-model="filtros.codigo"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            placeholder="Buscar por código..."
          />
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Nombre</label>
          <input
            v-model="filtros.nombre"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            placeholder="Buscar por nombre..."
          />
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Tipo</label>
          <select
            v-model="filtros.tipo"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
          >
            <option value="">Todos</option>
            <option value="entrada">Entrada</option>
            <option value="salida">Salida</option>
          </select>
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
          <select
            v-model="filtros.estado"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
          >
            <option value="">Todos</option>
            <option value="true">Activo</option>
            <option value="false">Inactivo</option>
          </select>
        </div>
        <div class="flex items-end">
          <button
            @click="aplicarFiltros"
            class="w-full px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-blue-500"
          >
            Aplicar Filtros
          </button>
        </div>
      </div>
    </div>

    <!-- Tabla -->
    <div class="bg-white rounded-lg shadow-sm border border-gray-200 overflow-hidden">
      <div v-if="cargando" class="p-8 text-center">
        <div class="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        <p class="mt-2 text-gray-600">Cargando tipos de movimiento...</p>
      </div>
      
      <div v-else-if="tiposMovimiento.length === 0" class="p-8 text-center text-gray-500">
        No se encontraron tipos de movimiento
      </div>
      
      <table v-else class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Código</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Nombre</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Tipo</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Descripción</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="tipoMovimiento in tiposMovimiento" :key="tipoMovimiento.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
              {{ tipoMovimiento.codigo }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              {{ tipoMovimiento.nombre }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span
                :class="tipoMovimiento.tipo === 'entrada' 
                  ? 'bg-green-100 text-green-800' 
                  : 'bg-red-100 text-red-800'"
                class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full"
              >
                {{ tipoMovimiento.tipo === 'entrada' ? 'Entrada' : 'Salida' }}
              </span>
            </td>
            <td class="px-6 py-4 text-sm text-gray-900">
              {{ tipoMovimiento.descripcion || '-' }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span
                :class="tipoMovimiento.estado 
                  ? 'bg-green-100 text-green-800' 
                  : 'bg-red-100 text-red-800'"
                class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full"
              >
                {{ tipoMovimiento.estado ? 'Activo' : 'Inactivo' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium space-x-2">
              <button
                @click="abrirModal(tipoMovimiento)"
                class="text-blue-600 hover:text-blue-900"
              >
                Editar
              </button>
              <button
                @click="confirmarEliminacion(tipoMovimiento)"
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
    <div v-if="paginacion.totalPaginas > 1" class="mt-6 flex items-center justify-between">
      <div class="text-sm text-gray-700">
        Mostrando {{ ((paginacion.paginaActual - 1) * paginacion.registrosPorPagina) + 1 }} a 
        {{ Math.min(paginacion.paginaActual * paginacion.registrosPorPagina, paginacion.totalRegistros) }} 
        de {{ paginacion.totalRegistros }} registros
      </div>
      <div class="flex space-x-2">
        <button
          @click="cambiarPagina(paginacion.paginaActual - 1)"
          :disabled="paginacion.paginaActual <= 1"
          class="px-3 py-2 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Anterior
        </button>
        <span class="px-3 py-2 text-sm bg-blue-600 text-white rounded-md">
          {{ paginacion.paginaActual }}
        </span>
        <button
          @click="cambiarPagina(paginacion.paginaActual + 1)"
          :disabled="paginacion.paginaActual >= paginacion.totalPaginas"
          class="px-3 py-2 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Siguiente
        </button>
      </div>
    </div>

    <!-- Modal Formulario -->
    <div v-if="mostrarModal" class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50">
      <div class="relative top-20 mx-auto p-5 border w-96 shadow-lg rounded-md bg-white">
        <div class="mt-3">
          <h3 class="text-lg font-medium text-gray-900 mb-4">
            {{ tipoMovimientoEditando ? 'Editar Tipo de Movimiento' : 'Nuevo Tipo de Movimiento' }}
          </h3>
          <form @submit.prevent="guardarTipoMovimiento" class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Código *</label>
              <input
                v-model="formulario.codigo"
                type="text"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                placeholder="Código del tipo de movimiento"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Nombre *</label>
              <input
                v-model="formulario.nombre"
                type="text"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                placeholder="Nombre del tipo de movimiento"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Tipo *</label>
              <select
                v-model="formulario.tipo"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              >
                <option value="">Seleccionar tipo</option>
                <option value="entrada">Entrada</option>
                <option value="salida">Salida</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Descripción</label>
              <textarea
                v-model="formulario.descripcion"
                rows="3"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                placeholder="Descripción del tipo de movimiento"
              ></textarea>
            </div>
            <div>
              <label class="flex items-center">
                <input
                  v-model="formulario.estado"
                  type="checkbox"
                  class="rounded border-gray-300 text-blue-600 shadow-sm focus:border-blue-300 focus:ring focus:ring-blue-200 focus:ring-opacity-50"
                />
                <span class="ml-2 text-sm text-gray-700">Activo</span>
              </label>
            </div>
            <div class="flex justify-end space-x-3 pt-4">
              <button
                type="button"
                @click="cerrarModal"
                class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 border border-gray-300 rounded-md hover:bg-gray-200 focus:outline-none focus:ring-2 focus:ring-gray-500"
              >
                Cancelar
              </button>
              <button
                type="submit"
                :disabled="guardando"
                class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 disabled:opacity-50"
              >
                {{ guardando ? 'Guardando...' : (tipoMovimientoEditando ? 'Actualizar' : 'Crear') }}
              </button>
            </div>
          </form>
        </div>
      </div>
    </div>

    <!-- Modal Confirmación Eliminación -->
    <div v-if="mostrarConfirmacion" class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50">
      <div class="relative top-20 mx-auto p-5 border w-96 shadow-lg rounded-md bg-white">
        <div class="mt-3 text-center">
          <div class="mx-auto flex items-center justify-center h-12 w-12 rounded-full bg-red-100">
            <svg class="h-6 w-6 text-red-600" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.732-.833-2.5 0L3.732 16.5c-.77.833.192 2.5 1.732 2.5z" />
            </svg>
          </div>
          <h3 class="text-lg font-medium text-gray-900 mt-2">Confirmar Eliminación</h3>
          <div class="mt-2 px-7 py-3">
            <p class="text-sm text-gray-500">
              ¿Estás seguro de que deseas eliminar el tipo de movimiento "{{ tipoMovimientoAEliminar?.nombre }}"?
              Esta acción no se puede deshacer.
            </p>
          </div>
          <div class="flex justify-center space-x-3 mt-4">
            <button
              @click="mostrarConfirmacion = false"
              class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 border border-gray-300 rounded-md hover:bg-gray-200 focus:outline-none focus:ring-2 focus:ring-gray-500"
            >
              Cancelar
            </button>
            <button
              @click="eliminarTipoMovimientoConfirmado"
              :disabled="eliminando"
              class="px-4 py-2 text-sm font-medium text-white bg-red-600 border border-transparent rounded-md hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-red-500 disabled:opacity-50"
            >
              {{ eliminando ? 'Eliminando...' : 'Eliminar' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { useTiposMovimiento, type TipoMovimiento, type CrearTipoMovimientoRequest } from '~/composables/useTiposMovimiento'

// Composable
const { obtenerTiposMovimiento, crearTipoMovimiento, actualizarTipoMovimiento, eliminarTipoMovimiento } = useTiposMovimiento()

// Estados reactivos
const tiposMovimiento = ref<TipoMovimiento[]>([])
const cargando = ref(false)
const guardando = ref(false)
const eliminando = ref(false)
const mostrarModal = ref(false)
const mostrarConfirmacion = ref(false)
const tipoMovimientoEditando = ref<TipoMovimiento | null>(null)
const tipoMovimientoAEliminar = ref<TipoMovimiento | null>(null)

// Paginación
const paginacion = ref({
  paginaActual: 1,
  totalPaginas: 1,
  totalRegistros: 0,
  registrosPorPagina: 10
})

// Filtros
const filtros = reactive({
  codigo: '',
  nombre: '',
  tipo: '',
  estado: ''
})

// Formulario
const formulario = reactive<CrearTipoMovimientoRequest>({
  codigo: '',
  nombre: '',
  tipo: 'entrada',
  descripcion: '',
  estado: true
})

// Métodos
const cargarTiposMovimiento = async () => {
  try {
    cargando.value = true
    const params: any = {
      page: paginacion.value.paginaActual,
      limit: paginacion.value.registrosPorPagina
    }
    
    if (filtros.codigo) params.codigo = filtros.codigo
    if (filtros.nombre) params.nombre = filtros.nombre
    if (filtros.tipo) params.tipo = filtros.tipo
    if (filtros.estado !== '') params.estado = filtros.estado === 'true'
    
    const response = await obtenerTiposMovimiento(params)
    
    if (response.success) {
      tiposMovimiento.value = response.data
      paginacion.value = response.pagination
    }
  } catch (error) {
    console.error('Error al cargar tipos de movimiento:', error)
  } finally {
    cargando.value = false
  }
}

const aplicarFiltros = () => {
  paginacion.value.paginaActual = 1
  cargarTiposMovimiento()
}

const cambiarPagina = (nuevaPagina: number) => {
  paginacion.value.paginaActual = nuevaPagina
  cargarTiposMovimiento()
}

const abrirModal = (tipoMovimiento?: TipoMovimiento) => {
  if (tipoMovimiento) {
    tipoMovimientoEditando.value = tipoMovimiento
    formulario.codigo = tipoMovimiento.codigo
    formulario.nombre = tipoMovimiento.nombre
    formulario.tipo = tipoMovimiento.tipo
    formulario.descripcion = tipoMovimiento.descripcion || ''
    formulario.estado = tipoMovimiento.estado
  } else {
    tipoMovimientoEditando.value = null
    formulario.codigo = ''
    formulario.nombre = ''
    formulario.tipo = 'entrada'
    formulario.descripcion = ''
    formulario.estado = true
  }
  mostrarModal.value = true
}

const cerrarModal = () => {
  mostrarModal.value = false
  tipoMovimientoEditando.value = null
}

const guardarTipoMovimiento = async () => {
  try {
    guardando.value = true
    
    if (tipoMovimientoEditando.value) {
      const response = await actualizarTipoMovimiento(tipoMovimientoEditando.value.id, formulario)
      if (response.success) {
        await cargarTiposMovimiento()
        cerrarModal()
      }
    } else {
      const response = await crearTipoMovimiento(formulario)
      if (response.success) {
        await cargarTiposMovimiento()
        cerrarModal()
      }
    }
  } catch (error) {
    console.error('Error al guardar tipo de movimiento:', error)
  } finally {
    guardando.value = false
  }
}

const confirmarEliminacion = (tipoMovimiento: TipoMovimiento) => {
  tipoMovimientoAEliminar.value = tipoMovimiento
  mostrarConfirmacion.value = true
}

const eliminarTipoMovimientoConfirmado = async () => {
  if (!tipoMovimientoAEliminar.value) return
  
  try {
    eliminando.value = true
    const response = await eliminarTipoMovimiento(tipoMovimientoAEliminar.value.id)
    
    if (response.success) {
      await cargarTiposMovimiento()
      mostrarConfirmacion.value = false
      tipoMovimientoAEliminar.value = null
    }
  } catch (error) {
    console.error('Error al eliminar tipo de movimiento:', error)
  } finally {
    eliminando.value = false
  }
}

// Cargar datos al montar el componente
onMounted(() => {
  cargarTiposMovimiento()
})
</script>