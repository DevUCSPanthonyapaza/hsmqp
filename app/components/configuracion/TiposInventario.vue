<template>
  <div class="p-6">
    <div class="mb-6">
      <h2 class="text-lg font-semibold text-gray-900 mb-2">Gestión de Tipos de Inventario</h2>
      <p class="text-sm text-gray-600">Administra los tipos de inventario del sistema</p>
    </div>

    <!-- Mensaje de error global -->
    <div v-if="error" class="mb-4 bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded">
      {{ error }}
    </div>

    <!-- Formulario para crear/editar tipo -->
    <div class="bg-gray-50 rounded-lg p-6 mb-6">
      <h3 class="text-md font-medium text-gray-900 mb-4">
        {{ tipoEditando ? 'Editar Tipo de Inventario' : 'Nuevo Tipo de Inventario' }}
      </h3>
      
      <form @submit.prevent="guardarTipo" class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Código *</label>
          <input
            v-model="formulario.codigo"
            type="text"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Ej: PROD001"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Nombre *</label>
          <input
            v-model="formulario.nombre"
            type="text"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Nombre del tipo de inventario"
          />
        </div>

        <div class="md:col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-1">Descripción</label>
          <textarea
            v-model="formulario.descripcion"
            rows="3"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Descripción del tipo de inventario"
          ></textarea>
        </div>

        <div class="flex items-center">
          <input
            v-model="formulario.estado"
            type="checkbox"
            id="estado"
            class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
          />
          <label for="estado" class="ml-2 block text-sm text-gray-700">
            Activo
          </label>
        </div>

        <div class="md:col-span-2 flex gap-3">
          <button
            type="submit"
            :disabled="guardando"
            class="px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            {{ guardando ? 'Guardando...' : (tipoEditando ? 'Actualizar' : 'Crear') }}
          </button>
          
          <button
            v-if="tipoEditando"
            type="button"
            @click="cancelarEdicion"
            class="px-4 py-2 bg-gray-300 text-gray-700 rounded-md hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2"
          >
            Cancelar
          </button>
        </div>
      </form>
    </div>

    <!-- Filtros -->
    <div class="bg-gray-50 rounded-lg p-4 mb-6">
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Buscar por código</label>
          <input
            v-model="filtros.codigo"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Código del tipo"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Buscar por nombre</label>
          <input
            v-model="filtros.nombre"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Nombre del tipo"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
          <select
            v-model="filtros.estado"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Todos los estados</option>
            <option value="true">Activo</option>
            <option value="false">Inactivo</option>
          </select>
        </div>
        
        <div class="flex items-end">
          <button
            @click="aplicarFiltros"
            class="w-full px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2"
          >
            Filtrar
          </button>
        </div>
      </div>
    </div>

    <!-- Tabla -->
    <div class="bg-white rounded-lg shadow overflow-hidden">
      <div v-if="cargando" class="p-8 text-center">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600 mx-auto"></div>
        <p class="mt-2 text-gray-600">Cargando tipos de inventario...</p>
      </div>

      <div v-else-if="tipos.length === 0" class="p-8 text-center text-gray-500">
        No se encontraron tipos de inventario
      </div>

      <table v-else class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Código
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Nombre
            </th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
              Descripción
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
          <tr v-for="tipo in tipos" :key="tipo.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
              {{ tipo.codigo }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              {{ tipo.nombre }}
            </td>
            <td class="px-6 py-4 text-sm text-gray-900">
              {{ tipo.descripcion || '-' }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap">
              <span
                :class="[
                  'inline-flex px-2 py-1 text-xs font-semibold rounded-full',
                  tipo.estado
                    ? 'bg-green-100 text-green-800'
                    : 'bg-red-100 text-red-800'
                ]"
              >
                {{ tipo.estado ? 'Activo' : 'Inactivo' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
              <button
                @click="editarTipo(tipo)"
                class="text-blue-600 hover:text-blue-900 mr-3"
              >
                Editar
              </button>
              <button
                @click="confirmarEliminacion(tipo)"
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
    <div v-if="paginacion && paginacion.totalPaginas > 1" class="mt-6 flex items-center justify-between">
      <div class="text-sm text-gray-700">
        Mostrando {{ ((paginacion.paginaActual - 1) * paginacion.registrosPorPagina) + 1 }} a 
        {{ Math.min(paginacion.paginaActual * paginacion.registrosPorPagina, paginacion.totalRegistros) }} 
        de {{ paginacion.totalRegistros }} resultados
      </div>
      <div class="flex space-x-2">
        <button
          @click="cambiarPagina(paginacion.paginaActual - 1)"
          :disabled="paginacion.paginaActual <= 1"
          class="px-3 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Anterior
        </button>
        <button
          @click="cambiarPagina(paginacion.paginaActual + 1)"
          :disabled="paginacion.paginaActual >= paginacion.totalPaginas"
          class="px-3 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Siguiente
        </button>
      </div>
    </div>

    <!-- Modal de confirmación de eliminación -->
    <div v-if="mostrarConfirmacion" class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50">
      <div class="relative top-20 mx-auto p-5 border w-96 shadow-lg rounded-md bg-white">
        <div class="mt-3 text-center">
          <div class="mx-auto flex items-center justify-center h-12 w-12 rounded-full bg-red-100">
            <svg class="h-6 w-6 text-red-600" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L3.732 16.5c-.77.833.192 2.5 1.732 2.5z" />
            </svg>
          </div>
          <h3 class="text-lg font-medium text-gray-900 mt-2">Confirmar eliminación</h3>
          <div class="mt-2 px-7 py-3">
            <p class="text-sm text-gray-500">
              ¿Está seguro de que desea eliminar el tipo "{{ tipoAEliminar?.nombre }}"?
              Esta acción no se puede deshacer.
            </p>
          </div>
          <div class="flex justify-center space-x-3 mt-4">
            <button
              @click="cerrarModalEliminar"
              class="px-4 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 hover:bg-gray-50"
            >
              Cancelar
            </button>
            <button
                 @click="eliminarTipoConfirmado"
                 :disabled="eliminando"
                 class="px-4 py-2 bg-red-600 text-white rounded-md text-sm font-medium hover:bg-red-700 disabled:opacity-50"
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
import { ref, reactive, onMounted, computed, watch } from 'vue'
import { useTiposInventario, type TipoInventario, type CrearTipoInventarioRequest } from '~/composables/useTiposInventario'

// Composable
const { obtenerTipos, crearTipo, actualizarTipo, eliminarTipo } = useTiposInventario()

// Estados reactivos
const tipos = ref<TipoInventario[]>([])
const cargando = ref(false)
const guardando = ref(false)
const eliminando = ref(false)
const error = ref('')
const mostrarConfirmacion = ref(false)
const tipoEditando = ref<TipoInventario | null>(null)
const tipoAEliminar = ref<TipoInventario | null>(null)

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
const formulario = reactive<CrearTipoInventarioRequest>({
  codigo: '',
  nombre: '',
  descripcion: '',
  estado: true
})

// Métodos
const limpiarFormulario = () => {
  formulario.codigo = ''
  formulario.nombre = ''
  formulario.descripcion = ''
  formulario.estado = true
}

const cargarTipos = async () => {
  try {
    cargando.value = true
    error.value = ''
    const params: any = {
      page: paginacion.value.paginaActual,
      limit: paginacion.value.registrosPorPagina
    }
    
    if (filtros.codigo) params.codigo = filtros.codigo
    if (filtros.nombre) params.nombre = filtros.nombre
    if (filtros.estado !== '') params.estado = filtros.estado === 'true'
    
    const response = await obtenerTipos(params)
    
    if (response.success) {
      tipos.value = response.data
      paginacion.value = response.pagination
    } else {
      error.value = 'Error al cargar tipos'
    }
  } catch (err: any) {
    error.value = err.message || 'Error al cargar tipos'
  } finally {
    cargando.value = false
  }
}

const aplicarFiltros = () => {
  paginacion.value.paginaActual = 1
  cargarTipos()
}

const cambiarPagina = (nuevaPagina: number) => {
  paginacion.value.paginaActual = nuevaPagina
  cargarTipos()
}

const editarTipo = (tipo: TipoInventario) => {
  tipoEditando.value = tipo
  formulario.codigo = tipo.codigo
  formulario.nombre = tipo.nombre
  formulario.descripcion = tipo.descripcion || ''
  formulario.estado = tipo.estado
}

const cancelarEdicion = () => {
  tipoEditando.value = null
  limpiarFormulario()
}

const guardarTipo = async () => {
  try {
    guardando.value = true
    error.value = ''
    
    if (tipoEditando.value) {
      const response = await actualizarTipo(tipoEditando.value.id, formulario)
      if (response.success) {
        await cargarTipos()
        cancelarEdicion()
      } else {
        error.value = 'Error al actualizar tipo'
      }
    } else {
      const response = await crearTipo(formulario)
      if (response.success) {
        await cargarTipos()
        limpiarFormulario()
      } else {
        error.value = 'Error al crear tipo'
      }
    }
  } catch (err: any) {
    error.value = err.message || 'Error al guardar tipo'
  } finally {
    guardando.value = false
  }
}

const confirmarEliminacion = (tipo: TipoInventario) => {
  tipoAEliminar.value = tipo
  mostrarConfirmacion.value = true
}

const cerrarModalEliminar = () => {
  mostrarConfirmacion.value = false
  tipoAEliminar.value = null
}

const eliminarTipoConfirmado = async () => {
  if (!tipoAEliminar.value) return
  
  eliminando.value = true
  try {
    const respuesta = await eliminarTipo(tipoAEliminar.value.id)
    if (respuesta.success) {
      await cargarTipos()
      cerrarModalEliminar()
    } else {
      error.value = respuesta.message || 'Error al eliminar el tipo'
    }
  } catch (err) {
    error.value = 'Error al eliminar el tipo'
  } finally {
    eliminando.value = false
  }
}

// Watchers para filtros en tiempo real con debounce manual
let timeoutId: NodeJS.Timeout | null = null
watch([() => filtros.codigo, () => filtros.nombre, () => filtros.estado], () => {
  if (timeoutId) {
    clearTimeout(timeoutId)
  }
  timeoutId = setTimeout(() => {
    aplicarFiltros()
  }, 300)
})

// Cargar datos al montar el componente
onMounted(() => {
  cargarTipos()
})
</script>