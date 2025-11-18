<template>
  <div class="p-6">
    <div class="mb-6">
      <h2 class="text-lg font-semibold text-gray-900 mb-2">Tipos de Documento de Ingreso</h2>
      <p class="text-sm text-gray-600">Administra los tipos de documentos usados en ingresos</p>
    </div>

    <!-- Mensaje de error global -->
    <div v-if="error" class="mb-4 bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded">
      {{ error }}
    </div>

    <!-- Mensaje de éxito -->
    <div v-if="mensajeExito" class="mb-4 bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded">
      {{ mensajeExito }}
    </div>

    <!-- Formulario -->
    <div class="bg-gray-50 rounded-lg p-6 mb-6">
      <h3 class="text-md font-medium text-gray-900 mb-4">
        {{ editando ? 'Editar Tipo de Documento' : 'Nuevo Tipo de Documento' }}
      </h3>

      <form @submit.prevent="guardar" class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Código *</label>
          <input 
            v-model="form.codigo" 
            type="text" 
            required 
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent" 
            placeholder="Código interno"
            :disabled="editando"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Nombre *</label>
          <input 
            v-model="form.nombre" 
            type="text" 
            required 
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent" 
            placeholder="Ej: Recibo, Boleta, etc." 
          />
        </div>

        <div class="md:col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-1">Descripción</label>
          <textarea 
            v-model="form.descripcion" 
            rows="3" 
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent" 
            placeholder="Descripción del tipo de documento"
          ></textarea>
        </div>

        <div class="flex items-center">
          <input 
            v-model="form.activo" 
            type="checkbox" 
            id="activo" 
            class="h-4 w-4 text-purple-600 focus:ring-purple-500 border-gray-300 rounded" 
          />
          <label for="activo" class="ml-2 block text-sm text-gray-700">Activo</label>
        </div>

        <div class="md:col-span-2 flex gap-3">
          <button 
            type="submit" 
            :disabled="loading" 
            class="px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2 disabled:opacity-50"
          >
            {{ loading ? 'Guardando...' : (editando ? 'Actualizar' : 'Crear') }}
          </button>
          <button 
            v-if="editando" 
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
          <label class="block text-sm font-medium text-gray-700 mb-1">Buscar</label>
          <input 
            v-model="filtroSearch" 
            type="text" 
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent" 
            placeholder="Nombre o código" 
          />
        </div>
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
          <select 
            v-model="filtroEstado" 
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="">Todos</option>
            <option :value="1">Activo</option>
            <option :value="0">Inactivo</option>
          </select>
        </div>
        <div class="flex items-end">
          <button 
            @click="aplicarFiltros" 
            class="w-full px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2"
          >
            Filtrar
          </button>
        </div>
      </div>
    </div>

    <!-- Tabla -->
    <div class="overflow-x-auto">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Código</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Nombre</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Descripción</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-if="loading">
            <td colspan="5" class="px-6 py-4 text-center text-gray-500">Cargando...</td>
          </tr>
          <tr v-else-if="!hayTipos">
            <td colspan="5" class="px-6 py-4 text-center text-gray-500">No se encontraron tipos de documento</td>
          </tr>
          <tr v-else v-for="tipo in tiposDocumento" :key="tipo.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ tipo.codigo }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ tipo.nombre }}</td>
            <td class="px-6 py-4 text-sm text-gray-900">{{ tipo.descripcion || '-' }}</td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              <span 
                :class="[
                  'inline-flex px-2 py-1 text-xs font-semibold rounded-full', 
                  Number(tipo.activo) === 1 ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'
                ]"
              >
                {{ Number(tipo.activo) === 1 ? 'Activo' : 'Inactivo' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
              <div class="flex space-x-2">
                <button @click="editar(tipo)" class="text-blue-600 hover:text-blue-900">Editar</button>
                <button @click="confirmarEliminar(tipo)" class="text-red-600 hover:text-red-900">Eliminar</button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>
    </div>

    <!-- Paginación -->
    <div v-if="totalPaginas > 1" class="mt-6 flex items-center justify-between">
      <div class="text-sm text-gray-700">
        Mostrando {{ ((paginacion.page - 1) * paginacion.limit) + 1 }} a 
        {{ Math.min(paginacion.page * paginacion.limit, paginacion.total) }} de 
        {{ paginacion.total }} registros
      </div>
      <div class="flex space-x-2">
        <button 
          @click="irAPagina(paginacion.page - 1)" 
          :disabled="paginacion.page <= 1" 
          class="px-3 py-2 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50"
        >
          Anterior
        </button>
        <span class="px-3 py-2 text-sm bg-purple-50 border border-purple-200 rounded-md">
          {{ paginacion.page }} de {{ totalPaginas }}
        </span>
        <button 
          @click="irAPagina(paginacion.page + 1)" 
          :disabled="paginacion.page >= totalPaginas" 
          class="px-3 py-2 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50"
        >
          Siguiente
        </button>
      </div>
    </div>

    <!-- Modal de Eliminación -->
    <div v-if="mostrarModalEliminar" class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50">
      <div class="relative top-20 mx-auto p-5 border w-96 shadow-lg rounded-md bg-white">
        <div class="mt-3 text-center">
          <h3 class="text-lg font-medium text-gray-900">Confirmar eliminación</h3>
          <div class="mt-2 px-7 py-3">
            <p class="text-sm text-gray-500">
              ¿Está seguro de eliminar el tipo "{{ tipoAEliminar?.nombre }}"?
            </p>
            <p class="text-xs text-red-500 mt-2">
              Esta acción no se puede deshacer.
            </p>
          </div>
          <div class="flex gap-3 justify-center mt-4">
            <button 
              @click="eliminar" 
              :disabled="loading" 
              class="px-4 py-2 bg-red-600 text-white rounded-md hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-red-500 focus:ring-offset-2 disabled:opacity-50"
            >
              {{ loading ? 'Eliminando...' : 'Eliminar' }}
            </button>
            <button 
              @click="cerrarModalEliminar" 
              class="px-4 py-2 bg-gray-300 text-gray-700 rounded-md hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2"
            >
              Cancelar
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, reactive, onMounted } from 'vue'

const {
  tiposDocumento,
  loading,
  error,
  paginacion,
  totalPaginas,
  hayTipos,
  obtenerTiposDocumento,
  crearTipoDocumento,
  actualizarTipoDocumento,
  eliminarTipoDocumento,
  irAPagina,
  aplicarFiltros
} = useTiposDocumentoIngreso()

const form = reactive({
  codigo: '',
  nombre: '',
  descripcion: '',
  activo: true
})

const editando = ref(false)
const tipoEditando = ref<any>(null)
const mensajeExito = ref('')
const filtroSearch = ref('')
const filtroEstado = ref<number | ''>('')
const mostrarModalEliminar = ref(false)
const tipoAEliminar = ref<any>(null)

const guardar = async () => {
  try {
    let resultado
    
    if (editando.value && tipoEditando.value) {
      resultado = await actualizarTipoDocumento(tipoEditando.value.id, {
        codigo: form.codigo,
        nombre: form.nombre,
        descripcion: form.descripcion,
        activo: form.activo ? 1 : 0
      })
    } else {
      resultado = await crearTipoDocumento({
        codigo: form.codigo,
        nombre: form.nombre,
        descripcion: form.descripcion,
        activo: form.activo ? 1 : 0
      })
    }

    if (resultado?.success) {
      mensajeExito.value = resultado.message || (editando.value ? 'Tipo de documento actualizado correctamente' : 'Tipo de documento creado correctamente')
      limpiarFormulario()
      cancelarEdicion()
      
      // Limpiar mensaje después de 3 segundos
      setTimeout(() => {
        mensajeExito.value = ''
      }, 3000)
    }
  } catch (err: any) {
    console.error('Error al guardar tipo de documento:', err)
    // El error ya está manejado en el composable
  }
}

const editar = (tipo: any) => {
  editando.value = true
  tipoEditando.value = tipo
  form.codigo = tipo.codigo
  form.nombre = tipo.nombre
  form.descripcion = tipo.descripcion || ''
  form.activo = Number(tipo.activo) === 1
}

const cancelarEdicion = () => {
  editando.value = false
  tipoEditando.value = null
  limpiarFormulario()
}

const limpiarFormulario = () => {
  form.codigo = ''
  form.nombre = ''
  form.descripcion = ''
  form.activo = true
}

const confirmarEliminar = (tipo: any) => {
  tipoAEliminar.value = tipo
  mostrarModalEliminar.value = true
}

const eliminar = async () => {
  if (!tipoAEliminar.value) return
  
  try {
    const resultado = await eliminarTipoDocumento(tipoAEliminar.value.id)
    
    if (resultado?.success) {
      mensajeExito.value = resultado.message || 'Tipo de documento eliminado correctamente'
      
      // Limpiar mensaje después de 3 segundos
      setTimeout(() => {
        mensajeExito.value = ''
      }, 3000)
    }
    
    cerrarModalEliminar()
  } catch (err: any) {
    console.error('Error al eliminar tipo:', err)
    // El error ya está manejado en el composable
  }
}

const cerrarModalEliminar = () => {
  mostrarModalEliminar.value = false
  tipoAEliminar.value = null
}

const aplicar = () => {
  const filtros: any = {}
  if (filtroSearch.value.trim()) filtros.search = filtroSearch.value.trim()
  if (filtroEstado.value !== '') filtros.estado = filtroEstado.value
  aplicarFiltros(filtros)
}

onMounted(() => {
  obtenerTiposDocumento()
})
</script>