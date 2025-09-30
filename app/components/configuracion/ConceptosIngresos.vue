<template>
  <div class="p-6">
    <div class="mb-6">
      <h2 class="text-lg font-semibold text-gray-900 mb-2">Gestión de Conceptos</h2>
      <p class="text-sm text-gray-600">Administra los conceptos de facturación del sistema</p>
    </div>

    <!-- Mensaje de error global -->
    <div v-if="error" class="mb-4 bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded">
      {{ error }}
    </div>

    <!-- Formulario para crear/editar concepto -->
    <div class="bg-gray-50 rounded-lg p-6 mb-6">
      <h3 class="text-md font-medium text-gray-900 mb-4">
        {{ editandoConcepto ? 'Editar Concepto' : 'Nuevo Concepto' }}
      </h3>
      
      <form @submit.prevent="guardarConcepto" class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Código *</label>
          <input
            v-model="formularioConcepto.codigo"
            type="text"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Ej: CUOTA001"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Nombre *</label>
          <input
            v-model="formularioConcepto.nombre"
            type="text"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Nombre descriptivo del concepto"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Precio *</label>
          <input
            v-model.number="formularioConcepto.precio"
            type="number"
            step="0.01"
            min="0"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="0.00"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Tipo *</label>
          <select
            v-model="formularioConcepto.tipo"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Seleccionar tipo</option>
            <option v-for="tipo in tiposConcepto" :key="tipo" :value="tipo">
              {{ formatearTipo(tipo) }}
            </option>
          </select>
        </div>

        <div class="flex items-center space-x-6">
          <div class="flex items-center">
            <input
              v-model="formularioConcepto.afecta_igv"
              type="checkbox"
              id="afecta_igv"
              class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
            />
            <label for="afecta_igv" class="ml-2 block text-sm text-gray-700">
              Afecta IGV
            </label>
          </div>

          <div class="flex items-center">
            <input
              v-model="formularioConcepto.estado"
              type="checkbox"
              id="estado"
              class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
            />
            <label for="estado" class="ml-2 block text-sm text-gray-700">
              Activo
            </label>
          </div>
        </div>

        <div class="md:col-span-2 flex gap-3">
          <button
            type="submit"
            :disabled="loading"
            class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed bg-purple-600 hover:bg-purple-700"
          >
            {{ loading ? 'Guardando...' : (editandoConcepto ? 'Actualizar' : 'Crear') }}
          </button>
          
          <button
            v-if="editandoConcepto"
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
          <label class="block text-sm font-medium text-gray-700 mb-1">Buscar por nombre</label>
          <input
            v-model="filtros.nombre"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Nombre del concepto"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Código</label>
          <input
            v-model="filtros.codigo"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            placeholder="Código"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Tipo</label>
          <select
            v-model="filtros.tipo"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Todos los tipos</option>
            <option v-for="tipo in tiposConcepto" :key="tipo" :value="tipo">
              {{ formatearTipo(tipo) }}
            </option>
          </select>
        </div>
        
        <div class="flex items-end">
          <button
            @click="aplicarFiltros"
            class="w-full px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 bg-purple-600 hover:bg-purple-700"
          >
            Filtrar
          </button>
        </div>
      </div>
    </div>

    <!-- Tabla de conceptos -->
    <div class="overflow-x-auto">
      <table class="min-w-full divide-y divide-gray-200">
        <thead class="bg-gray-50">
          <tr>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Código</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Nombre</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Precio</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Tipo</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">IGV</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
          </tr>
        </thead>
        <tbody class="bg-white divide-y divide-gray-200">
          <tr v-if="loading">
            <td colspan="7" class="px-6 py-4 text-center text-gray-500">
              Cargando conceptos...
            </td>
          </tr>
          <tr v-else-if="!hayConceptos">
            <td colspan="7" class="px-6 py-4 text-center text-gray-500">
              No se encontraron conceptos
            </td>
          </tr>
          <tr v-else v-for="concepto in conceptos" :key="concepto.id" class="hover:bg-gray-50">
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
              {{ concepto.codigo }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              {{ concepto.nombre }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              S/ {{ parseFloat(concepto.precio).toFixed(2) }}
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              <span class="inline-flex px-2 py-1 text-xs font-semibold rounded-full bg-purple-100 text-purple-800">
                {{ formatearTipo(concepto.tipo) }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              <span :class="[
                'inline-flex px-2 py-1 text-xs font-semibold rounded-full',
                concepto.afecta_igv ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'
              ]">
                {{ concepto.afecta_igv ? 'Sí' : 'No' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
              <span :class="[
                'inline-flex px-2 py-1 text-xs font-semibold rounded-full',
                concepto.estado ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'
              ]">
                {{ concepto.estado ? 'Activo' : 'Inactivo' }}
              </span>
            </td>
            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
              <div class="flex space-x-2">
                <button
                  @click="editarConcepto(concepto)"
                  class="text-blue-600 hover:text-blue-900"
                >
                  Editar
                </button>
                <button
                  @click="confirmarEliminar(concepto)"
                  class="text-red-600 hover:text-red-900"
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
    <div v-if="totalPaginas > 1" class="mt-6 flex items-center justify-between">
      <div class="text-sm text-gray-700">
        Mostrando {{ ((paginacion.page - 1) * paginacion.limit) + 1 }} a 
        {{ Math.min(paginacion.page * paginacion.limit, paginacion.total) }} de 
        {{ paginacion.total }} conceptos
      </div>
      <div class="flex space-x-2">
        <button
          @click="paginaAnterior"
          :disabled="paginacion.page <= 1"
          class="px-3 py-2 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Anterior
        </button>
        <span class="px-3 py-2 text-sm bg-blue-50 border border-blue-200 rounded-md">
          {{ paginacion.page }} de {{ totalPaginas }}
        </span>
        <button
          @click="paginaSiguiente"
          :disabled="paginacion.page >= totalPaginas"
          class="px-3 py-2 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Siguiente
        </button>
      </div>
    </div>

    <!-- Modal de confirmación para eliminar conceptos -->
    <div v-if="mostrarModalEliminar" class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50">
      <div class="relative top-20 mx-auto p-5 border w-96 shadow-lg rounded-md bg-white">
        <div class="mt-3 text-center">
          <h3 class="text-lg font-medium text-gray-900">Confirmar eliminación</h3>
          <div class="mt-2 px-7 py-3">
            <p class="text-sm text-gray-500">
              ¿Estás seguro de que deseas eliminar el concepto "{{ conceptoAEliminar?.nombre }}"?
              Esta acción no se puede deshacer.
            </p>
          </div>
          <div class="flex gap-3 justify-center mt-4">
            <button
              @click="eliminarConcepto"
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
import { ref, reactive, watch, onMounted } from 'vue'
import { useConceptos } from '~/composables/useConceptos'
import { TipoConcepto } from '~/shared/types/ingresos'
import type { CrearConceptoRequest } from '~/shared/types/ingresos'

// Composable de conceptos
const {
  conceptos,
  loading,
  error,
  paginacion,
  totalPaginas,
  hayConceptos,
  obtenerConceptos,
  crearConcepto,
  actualizarConcepto,
  eliminarConcepto: eliminarConceptoAPI,
  paginaAnterior,
  paginaSiguiente,
  aplicarFiltros: aplicarFiltrosAPI
} = useConceptos()

// Estado del formulario
const formularioConcepto = reactive<CrearConceptoRequest>({
  codigo: '',
  nombre: '',
  precio: 0,
  afecta_igv: true,
  tipo: '' as TipoConcepto,
  estado: true
})

// Estado de edición
const editandoConcepto = ref(false)
const conceptoEditando = ref<any>(null)

// Filtros
const filtros = reactive({
  nombre: '',
  codigo: '',
  tipo: '' as TipoConcepto | ''
})

// Modal de eliminación
const mostrarModalEliminar = ref(false)
const conceptoAEliminar = ref<any>(null)

// Tipos de concepto disponibles
const tiposConcepto = Object.values(TipoConcepto)

// Métodos
const formatearTipo = (tipo: string) => {
  const tipos: { [key: string]: string } = {
    'CUOTA': 'Cuota',
    'SERVICIO': 'Servicio',
    'PRODUCTO': 'Producto',
    'ALQUILER': 'Alquiler',
    'OTRO': 'Otro'
  }
  return tipos[tipo] || tipo
}

const limpiarFormulario = () => {
  formularioConcepto.codigo = ''
  formularioConcepto.nombre = ''
  formularioConcepto.precio = 0
  formularioConcepto.afecta_igv = true
  formularioConcepto.tipo = '' as TipoConcepto
  formularioConcepto.estado = true
}

const guardarConcepto = async () => {
  try {
    if (editandoConcepto.value && conceptoEditando.value) {
      await actualizarConcepto(conceptoEditando.value.id, formularioConcepto)
    } else {
      await crearConcepto(formularioConcepto)
    }
    
    limpiarFormulario()
    cancelarEdicion()
    
    // Mostrar notificación de éxito
    console.log('Concepto guardado exitosamente')
  } catch (err: any) {
    console.error('Error al guardar concepto:', err.message)
  }
}

const editarConcepto = (concepto: any) => {
  editandoConcepto.value = true
  conceptoEditando.value = concepto
  
  formularioConcepto.codigo = concepto.codigo
  formularioConcepto.nombre = concepto.nombre
  formularioConcepto.precio = concepto.precio
  formularioConcepto.afecta_igv = concepto.afecta_igv
  formularioConcepto.tipo = concepto.tipo
  formularioConcepto.estado = concepto.estado
}

const cancelarEdicion = () => {
  editandoConcepto.value = false
  conceptoEditando.value = null
  limpiarFormulario()
}

const confirmarEliminar = (concepto: any) => {
  conceptoAEliminar.value = concepto
  mostrarModalEliminar.value = true
}

const eliminarConcepto = async () => {
  if (!conceptoAEliminar.value) return
  
  try {
    await eliminarConceptoAPI(conceptoAEliminar.value.id)
    cerrarModalEliminar()
    console.log('Concepto eliminado exitosamente')
  } catch (err: any) {
    console.error('Error al eliminar concepto:', err.message)
  }
}

const cerrarModalEliminar = () => {
  mostrarModalEliminar.value = false
  conceptoAEliminar.value = null
}

const aplicarFiltros = () => {
  const filtrosActivos: any = {}
  
  if (filtros.nombre.trim()) {
    filtrosActivos.nombre = filtros.nombre.trim()
  }
  if (filtros.codigo.trim()) {
    filtrosActivos.codigo = filtros.codigo.trim()
  }
  if (filtros.tipo) {
    filtrosActivos.tipo = filtros.tipo
  }
  
  aplicarFiltrosAPI(filtrosActivos)
}

// Watchers para filtros en tiempo real con debounce manual
let timeoutId: NodeJS.Timeout | null = null
watch([() => filtros.nombre, () => filtros.codigo, () => filtros.tipo], () => {
  if (timeoutId) {
    clearTimeout(timeoutId)
  }
  timeoutId = setTimeout(() => {
    aplicarFiltros()
  }, 300)
})

// Cargar datos al montar el componente
onMounted(() => {
  obtenerConceptos()
})
</script>