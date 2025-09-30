<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <h2 class="text-lg font-semibold text-gray-900">Conceptos de Egresos</h2>
      <button
        @click="limpiarFormularioEgreso"
        class="px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2"
      >
        Nuevo Concepto
      </button>
    </div>

    <!-- Formulario de gestión de conceptos de egresos -->
    <div class="bg-gray-50 rounded-lg p-6 mb-6">
      <h3 class="text-md font-medium text-gray-900 mb-4">
        {{ editandoConceptoEgreso ? 'Editar Concepto de Egreso' : 'Nuevo Concepto de Egreso' }}
      </h3>
      
      <form @submit.prevent="guardarConceptoEgreso" class="space-y-4">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label for="codigo-egreso" class="block text-sm font-medium text-gray-700 mb-1">Código</label>
            <input
              id="codigo-egreso"
              v-model="formularioConceptoEgreso.codigo"
              type="text"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="Ej: EGR001"
            >
          </div>
          
          <div>
            <label for="descripcion-egreso" class="block text-sm font-medium text-gray-700 mb-1">Descripción</label>
            <input
              id="descripcion-egreso"
              v-model="formularioConceptoEgreso.descripcion"
              type="text"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="Descripción del concepto"
            >
          </div>
          
          <div>
            <label for="tipo-egreso" class="block text-sm font-medium text-gray-700 mb-1">Tipo</label>
            <select
              id="tipo-egreso"
              v-model="formularioConceptoEgreso.tipo"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="">Seleccionar tipo</option>
              <option v-for="tipo in tiposConceptoEgreso" :key="tipo" :value="tipo">
                {{ formatearTipoEgreso(tipo) }}
              </option>
            </select>
          </div>
          
          <div class="flex items-center">
            <input
              id="estado-egreso"
              v-model="formularioConceptoEgreso.estado"
              type="checkbox"
              class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
            >
            <label for="estado-egreso" class="ml-2 block text-sm text-gray-700">
              Activo
            </label>
          </div>
        </div>
        
        <div class="flex gap-3 pt-4">
          <button
            type="submit"
            :disabled="loadingConceptosEgresos"
            class="px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2 disabled:opacity-50"
          >
            {{ loadingConceptosEgresos ? 'Guardando...' : (editandoConceptoEgreso ? 'Actualizar' : 'Crear') }}
          </button>
          
          <button
            v-if="editandoConceptoEgreso"
            type="button"
            @click="cancelarEdicionEgreso"
            class="px-4 py-2 bg-gray-300 text-gray-700 rounded-md hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2"
          >
            Cancelar
          </button>
        </div>
      </form>
    </div>

    <!-- Filtros para conceptos de egresos -->
    <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6 mb-6">
      <h3 class="text-md font-medium text-gray-900 mb-4">Filtros</h3>
      
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <div>
          <label for="filtro-descripcion-egreso" class="block text-sm font-medium text-gray-700 mb-1">Descripción</label>
          <input
            id="filtro-descripcion-egreso"
            v-model="filtrosEgresos.descripcion"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            placeholder="Buscar por descripción"
          >
        </div>
        
        <div>
          <label for="filtro-codigo-egreso" class="block text-sm font-medium text-gray-700 mb-1">Código</label>
          <input
            id="filtro-codigo-egreso"
            v-model="filtrosEgresos.codigo"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            placeholder="Buscar por código"
          >
        </div>
        
        <div>
          <label for="filtro-tipo-egreso" class="block text-sm font-medium text-gray-700 mb-1">Tipo</label>
          <select
            id="filtro-tipo-egreso"
            v-model="filtrosEgresos.tipo"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">Todos los tipos</option>
            <option v-for="tipo in tiposConceptoEgreso" :key="tipo" :value="tipo">
              {{ formatearTipoEgreso(tipo) }}
            </option>
          </select>
        </div>
        
        <div class="flex items-end">
          <button
            @click="aplicarFiltrosEgresos"
            class="w-full px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2"
          >
            Filtrar
          </button>
        </div>
      </div>
    </div>

    <!-- Lista de conceptos de egresos -->
    <div class="bg-white rounded-lg shadow-sm border border-gray-200">
      <div class="p-6">
        <div v-if="loadingConceptosEgresos" class="text-center py-8">
          <div class="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
          <p class="mt-2 text-gray-600">Cargando conceptos...</p>
        </div>
        
        <div v-else-if="errorConceptosEgresos" class="text-center py-8">
          <p class="text-red-600">{{ errorConceptosEgresos }}</p>
        </div>
        
        <div v-else-if="!hayConceptosEgresos" class="text-center py-8">
          <p class="text-gray-600">No hay conceptos de egresos registrados</p>
        </div>
        
        <div v-else>
          <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Código</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Descripción</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Tipo</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="concepto in conceptosEgresos" :key="concepto.id" class="hover:bg-gray-50">
                  <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                    {{ concepto.codigo }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ concepto.descripcion }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ formatearTipoEgreso(concepto.tipo) }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap">
                    <span :class="concepto.estado ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'" class="inline-flex px-2 py-1 text-xs font-semibold rounded-full">
                      {{ concepto.estado ? 'Activo' : 'Inactivo' }}
                    </span>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm font-medium space-x-2">
                    <button
                      @click="editarConceptoEgreso(concepto)"
                      class="text-blue-600 hover:text-blue-900"
                    >
                      Editar
                    </button>
                    <button
                      @click="confirmarEliminarConceptoEgreso(concepto)"
                      class="text-red-600 hover:text-red-900"
                    >
                      Eliminar
                    </button>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
          
          <!-- Paginación para conceptos de egresos -->
          <div class="flex items-center justify-between mt-6">
            <div class="text-sm text-gray-700">
              Página {{ paginacionConceptosEgresos.page }} de {{ totalPaginasConceptosEgresos }}
            </div>
            <div class="flex gap-2">
              <button
                @click="paginaAnteriorEgresos"
                :disabled="paginacionConceptosEgresos.page <= 1"
                class="px-3 py-2 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                Anterior
              </button>
              <button
                @click="paginaSiguienteEgresos"
                :disabled="paginacionConceptosEgresos.page >= totalPaginasConceptosEgresos"
                class="px-3 py-2 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                Siguiente
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal de confirmación para eliminar conceptos de egresos -->
    <div v-if="mostrarModalEliminarEgreso" class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50">
      <div class="relative top-20 mx-auto p-5 border w-96 shadow-lg rounded-md bg-white">
        <div class="mt-3 text-center">
          <h3 class="text-lg font-medium text-gray-900">Confirmar eliminación</h3>
          <div class="mt-2 px-7 py-3">
            <p class="text-sm text-gray-500">
              ¿Estás seguro de que deseas eliminar el concepto de egreso "{{ conceptoEgresoAEliminar?.descripcion }}"?
              Esta acción no se puede deshacer.
            </p>
          </div>
          <div class="flex gap-3 justify-center mt-4">
            <button
              @click="eliminarConceptoEgreso"
              :disabled="loadingConceptosEgresos"
              class="px-4 py-2 bg-red-600 text-white rounded-md hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-red-500 focus:ring-offset-2 disabled:opacity-50"
            >
              {{ loadingConceptosEgresos ? 'Eliminando...' : 'Eliminar' }}
            </button>
            <button
              @click="cerrarModalEliminarEgreso"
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
import { useEgresos } from '~/composables/useEgresos'
import { TipoConceptoEgreso } from '~/shared/types/egresos'
import type { CrearConceptoEgresoRequest } from '~/shared/types/egresos'

// Composable de egresos (para conceptos de egresos)
const {
  conceptosEgresos,
  loadingConceptosEgresos,
  errorConceptosEgresos,
  paginacionConceptosEgresos,
  totalPaginasConceptosEgresos,
  hayConceptosEgresos,
  obtenerConceptosEgresos,
  crearConceptoEgreso
} = useEgresos()

// Estado del formulario - Conceptos de Egresos
const formularioConceptoEgreso = reactive<CrearConceptoEgresoRequest>({
  codigo: '',
  descripcion: '',
  tipo: '' as TipoConceptoEgreso,
  estado: true
})

// Estado de edición - Conceptos de Egresos
const editandoConceptoEgreso = ref(false)
const conceptoEgresoEditando = ref<any>(null)

// Filtros - Conceptos de Egresos
const filtrosEgresos = reactive({
  descripcion: '',
  codigo: '',
  tipo: '' as TipoConceptoEgreso | ''
})

// Modal de eliminación - Conceptos de Egresos
const mostrarModalEliminarEgreso = ref(false)
const conceptoEgresoAEliminar = ref<any>(null)

// Tipos de concepto disponibles
const tiposConceptoEgreso = Object.values(TipoConceptoEgreso)

// Métodos para conceptos de egresos
const formatearTipoEgreso = (tipo: string) => {
  const tipos: { [key: string]: string } = {
    'OPERATIVO': 'Operativo',
    'ADMINISTRATIVO': 'Administrativo',
    'FINANCIERO': 'Financiero',
    'MARKETING': 'Marketing',
    'OTRO': 'Otro'
  }
  return tipos[tipo] || tipo
}

const limpiarFormularioEgreso = () => {
  formularioConceptoEgreso.codigo = ''
  formularioConceptoEgreso.descripcion = ''
  formularioConceptoEgreso.tipo = '' as TipoConceptoEgreso
  formularioConceptoEgreso.estado = true
}

const guardarConceptoEgreso = async () => {
  try {
    if (editandoConceptoEgreso.value && conceptoEgresoEditando.value) {
      // await actualizarConceptoEgreso(conceptoEgresoEditando.value.id, formularioConceptoEgreso)
      console.log('Actualizar concepto de egreso - pendiente de implementar API')
    } else {
      await crearConceptoEgreso(formularioConceptoEgreso)
    }
    
    limpiarFormularioEgreso()
    cancelarEdicionEgreso()
    
    // Mostrar notificación de éxito
    console.log('Concepto de egreso guardado exitosamente')
  } catch (err: any) {
    console.error('Error al guardar concepto de egreso:', err.message)
  }
}

const editarConceptoEgreso = (concepto: any) => {
  editandoConceptoEgreso.value = true
  conceptoEgresoEditando.value = concepto
  
  formularioConceptoEgreso.codigo = concepto.codigo
  formularioConceptoEgreso.descripcion = concepto.descripcion
  formularioConceptoEgreso.tipo = concepto.tipo
  formularioConceptoEgreso.estado = concepto.estado
}

const cancelarEdicionEgreso = () => {
  editandoConceptoEgreso.value = false
  conceptoEgresoEditando.value = null
  limpiarFormularioEgreso()
}

const confirmarEliminarConceptoEgreso = (concepto: any) => {
  conceptoEgresoAEliminar.value = concepto
  mostrarModalEliminarEgreso.value = true
}

const eliminarConceptoEgreso = async () => {
  if (!conceptoEgresoAEliminar.value) return
  
  try {
    // await eliminarConceptoEgresoAPI(conceptoEgresoAEliminar.value.id)
    console.log('Eliminar concepto de egreso - pendiente de implementar API')
    cerrarModalEliminarEgreso()
    console.log('Concepto de egreso eliminado exitosamente')
  } catch (err: any) {
    console.error('Error al eliminar concepto de egreso:', err.message)
  }
}

const cerrarModalEliminarEgreso = () => {
  mostrarModalEliminarEgreso.value = false
  conceptoEgresoAEliminar.value = null
}

const aplicarFiltrosEgresos = () => {
  const filtrosActivos: any = {}
  
  if (filtrosEgresos.descripcion.trim()) {
    filtrosActivos.descripcion = filtrosEgresos.descripcion.trim()
  }
  if (filtrosEgresos.codigo.trim()) {
    filtrosActivos.codigo = filtrosEgresos.codigo.trim()
  }
  if (filtrosEgresos.tipo) {
    filtrosActivos.tipo = filtrosEgresos.tipo
  }
  
  // aplicarFiltrosEgresosAPI(filtrosActivos)
  console.log('Aplicar filtros de egresos - pendiente de implementar API')
}

const paginaAnteriorEgresos = () => {
  // Implementar cuando esté disponible en useEgresos
  console.log('Página anterior egresos - pendiente de implementar')
}

const paginaSiguienteEgresos = () => {
  // Implementar cuando esté disponible en useEgresos
  console.log('Página siguiente egresos - pendiente de implementar')
}

// Cargar datos al montar el componente
onMounted(() => {
  // obtenerConceptosEgresos() // Descomentar cuando esté implementado
})
</script>