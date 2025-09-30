<template>
  <div class="p-6">
    <!-- Botón Nuevo reemplazado por formulario directo -->
    <div class="mb-6">
      <h2 class="text-2xl font-bold text-gray-900 mb-4">Ubicaciones de Inventario</h2>
      
      <!-- Formulario directo en la página -->
      <div class=" rounded-lg bg-gray-50 p-6 mb-6">
        <h3 class="text-lg font-medium text-gray-900 mb-4">
          {{ ubicacionEditando ? 'Editar Ubicación' : 'Nueva Ubicación' }}
        </h3>
        <form @submit.prevent="guardarUbicacion" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Código *</label>
            <input
              v-model="formulario.codigo"
              type="text"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              placeholder="Código de la ubicación"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Nombre *</label>
            <input
              v-model="formulario.nombre"
              type="text"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              placeholder="Nombre de la ubicación"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Descripción</label>
            <input
              v-model="formulario.descripcion"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              placeholder="Descripción de la ubicación"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Dirección</label>
            <input
              v-model="formulario.direccion"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              placeholder="Dirección de la ubicación"
            />
          </div>
          <div class="flex items-center">
            <label class="flex items-center">
              <input
                v-model="formulario.estado"
                type="checkbox"
                class="rounded border-gray-300 text-blue-600 shadow-sm focus:border-blue-300 focus:ring focus:ring-blue-200 focus:ring-opacity-50"
              />
              <span class="ml-2 text-sm text-gray-700">Activo</span>
            </label>
          </div>
          <div class="flex items-end space-x-2">
            <button
              type="submit"
              :disabled="guardando"
              class="px-4 py-2 text-sm font-medium text-white bg-purple-600 border border-transparent rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-blue-500 disabled:opacity-50"
            >
              {{ guardando ? 'Guardando...' : (ubicacionEditando ? 'Actualizar' : 'Crear') }}
            </button>
            <button
              v-if="ubicacionEditando"
              type="button"
              @click="cancelarEdicion"
              class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 border border-gray-300 rounded-md hover:bg-gray-200 focus:outline-none focus:ring-2 focus:ring-gray-500"
            >
              Cancelar
            </button>
          </div>
        </form>
        <div v-if="error" class="mt-4 p-3 bg-red-100 border border-red-400 text-red-700 rounded">
          {{ error }}
        </div>
      </div>
    </div>

    <!-- Filtros -->
    <div class="mb-6 bg-white rounded-lg shadow-sm border border-gray-200 p-4">
      <h3 class="text-lg font-medium text-gray-900 mb-4">Filtros</h3>
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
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
            class="w-full px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500"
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
        <p class="mt-2 text-gray-600">Cargando ubicaciones...</p>
      </div>
      
      <div v-else-if="ubicaciones.length === 0" class="p-8 text-center text-gray-500">
        No se encontraron ubicaciones
      </div>
      
      <table v-else class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Código</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Nombre</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Descripción</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Dirección</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-for="ubicacion in ubicaciones" :key="ubicacion.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
              {{ ubicacion.codigo }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              {{ ubicacion.nombre }}
            </td>
            <td class="px-6 py-4 text-sm text-gray-900">
              {{ ubicacion.descripcion || '-' }}
            </td>
            <td class="px-6 py-4 text-sm text-gray-900">
              {{ ubicacion.direccion || '-' }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span
                :class="ubicacion.estado 
                  ? 'bg-green-100 text-green-800' 
                  : 'bg-red-100 text-red-800'"
                class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full"
              >
                {{ ubicacion.estado ? 'Activo' : 'Inactivo' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium space-x-2">
              <button
                @click="editarUbicacion(ubicacion)"
                class="text-blue-600 hover:text-blue-900"
              >
                Editar
              </button>
              <button
                @click="confirmarEliminacion(ubicacion)"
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
              ¿Estás seguro de que deseas eliminar la ubicación "{{ ubicacionAEliminar?.nombre }}"?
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
              @click="eliminarUbicacionConfirmado"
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
import { useUbicacionesInventario, type UbicacionInventario, type CrearUbicacionInventarioRequest } from '~/composables/useUbicacionesInventario'

// Composable
const { obtenerUbicaciones, crearUbicacion, actualizarUbicacion, eliminarUbicacion } = useUbicacionesInventario()

// Estados reactivos
const ubicaciones = ref<UbicacionInventario[]>([])
const cargando = ref(false)
const guardando = ref(false)
const eliminando = ref(false)
const mostrarConfirmacion = ref(false)
const ubicacionEditando = ref<UbicacionInventario | null>(null)
const ubicacionAEliminar = ref<UbicacionInventario | null>(null)
const error = ref('')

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
  estado: ''
})

// Formulario
const formulario = reactive<CrearUbicacionInventarioRequest>({
  codigo: '',
  nombre: '',
  descripcion: '',
  direccion: '',
  estado: true
})

// Métodos
const cargarUbicaciones = async () => {
  try {
    cargando.value = true
    const params: any = {
      page: paginacion.value.paginaActual,
      limit: paginacion.value.registrosPorPagina
    }
    
    if (filtros.codigo) params.codigo = filtros.codigo
    if (filtros.nombre) params.nombre = filtros.nombre
    if (filtros.estado !== '') params.estado = filtros.estado === 'true'
    
    const response = await obtenerUbicaciones(params)
    
    if (response.success) {
      ubicaciones.value = response.data
      paginacion.value = response.pagination
    }
  } catch (error) {
    console.error('Error al cargar ubicaciones:', error)
  } finally {
    cargando.value = false
  }
}

const aplicarFiltros = () => {
  paginacion.value.paginaActual = 1
  cargarUbicaciones()
}

const cambiarPagina = (nuevaPagina: number) => {
  paginacion.value.paginaActual = nuevaPagina
  cargarUbicaciones()
}

const editarUbicacion = (ubicacion: UbicacionInventario) => {
  ubicacionEditando.value = ubicacion
  formulario.codigo = ubicacion.codigo
  formulario.nombre = ubicacion.nombre
  formulario.descripcion = ubicacion.descripcion || ''
  formulario.direccion = ubicacion.direccion || ''
  formulario.estado = ubicacion.estado
}

const cancelarEdicion = () => {
  ubicacionEditando.value = null
  formulario.codigo = ''
  formulario.nombre = ''
  formulario.descripcion = ''
  formulario.direccion = ''
  formulario.estado = true
  error.value = ''
}

const guardarUbicacion = async () => {
  try {
    guardando.value = true
    error.value = ''
    
    if (ubicacionEditando.value) {
      const response = await actualizarUbicacion(ubicacionEditando.value.id, formulario)
      if (response.success) {
        await cargarUbicaciones()
        cancelarEdicion()
      } else {
        error.value = 'Error al actualizar la ubicación'
      }
    } else {
      const response = await crearUbicacion(formulario)
      if (response.success) {
        await cargarUbicaciones()
        cancelarEdicion()
      } else {
        error.value = 'Error al crear la ubicación'
      }
    }
  } catch (err) {
    console.error('Error al guardar ubicación:', err)
    error.value = 'Error al guardar la ubicación'
  } finally {
    guardando.value = false
  }
}

const confirmarEliminacion = (ubicacion: UbicacionInventario) => {
  ubicacionAEliminar.value = ubicacion
  mostrarConfirmacion.value = true
}

const eliminarUbicacionConfirmado = async () => {
  if (!ubicacionAEliminar.value) return
  
  try {
    eliminando.value = true
    const response = await eliminarUbicacion(ubicacionAEliminar.value.id)
    
    if (response.success) {
      await cargarUbicaciones()
      mostrarConfirmacion.value = false
      ubicacionAEliminar.value = null
    }
  } catch (error) {
    console.error('Error al eliminar ubicación:', error)
  } finally {
    eliminando.value = false
  }
}

// Cargar datos al montar el componente
onMounted(() => {
  cargarUbicaciones()
})
</script>