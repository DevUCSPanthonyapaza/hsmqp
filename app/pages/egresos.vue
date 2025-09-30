<template>
  <div class="p-6">
    <!-- Header -->
    <div class="mb-6">
      <div class="flex justify-between items-center">
        <div>
          <h1 class="text-2xl font-bold text-gray-900">Gestión de Egresos</h1>
          <p class="text-gray-600">Administra los gastos, facturas de proveedores y pagos del sistema</p>
        </div>
        <button
          @click="activeTab = 'nuevo-egreso'"
          class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-md font-medium transition-colors"
        >
          Nuevo Egreso
        </button>
      </div>
    </div>

    <!-- Navegación por pestañas -->
    <div class="mb-6">
      <nav class="flex space-x-8" aria-label="Tabs">
        <button
          v-for="tab in tabs"
          :key="tab.id"
          @click="activeTab = tab.id"
          :class="[
            activeTab === tab.id
              ? 'border-blue-500 text-blue-600'
              : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300',
            'whitespace-nowrap py-2 px-1 border-b-2 font-medium text-sm'
          ]"
        >
          {{ tab.name }}
        </button>
      </nav>
    </div>

    <!-- Contenido de las pestañas -->
    <div class="tab-content">
      <!-- Pestaña Lista de Egresos -->
      <div v-if="activeTab === 'lista'" class="space-y-6">
        <EgresoLista />
      </div>

      <!-- Pestaña Nuevo/Editar Egreso -->
      <div v-else-if="activeTab === 'nuevo-egreso' || activeTab === 'editar-egreso'" class="space-y-6">
        <div class="mb-4">
          <button
            @click="onEgresoCancelado"
            class="inline-flex items-center px-3 py-2 border border-gray-300 shadow-sm text-sm leading-4 font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            <svg class="-ml-0.5 mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18" />
            </svg>
            Volver a la Lista
          </button>
        </div>
        <EgresoForm 
          :idegreso="egresoEditando"
          :modo="activeTab === 'editar-egreso' ? 'editar' : 'crear'"
          @guardado="onEgresoGuardado"
          @cancelado="onEgresoCancelado"
        />
      </div>

      <!-- Pestaña Detalle de Egreso -->
      <div v-else-if="activeTab === 'detalle'" class="space-y-6">
        <div class="mb-4">
          <button
            @click="volverALista"
            class="inline-flex items-center px-3 py-2 border border-gray-300 shadow-sm text-sm leading-4 font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            <svg class="-ml-0.5 mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18" />
            </svg>
            Volver a la Lista
          </button>
        </div>
        <EgresoDetalle 
          v-if="egresoSeleccionado"
          :idegreso="egresoSeleccionado"
          @editar="editarEgreso"
        />
      </div>

      <!-- Pestaña Proveedores -->
      <div v-else-if="activeTab === 'proveedores'" class="space-y-6">
        <div class="bg-yellow-50 border border-yellow-200 rounded-md p-4">
          <div class="flex">
            <div class="flex-shrink-0">
              <svg class="h-5 w-5 text-yellow-400" viewBox="0 0 20 20" fill="currentColor">
                <path fill-rule="evenodd" d="M8.257 3.099c.765-1.36 2.722-1.36 3.486 0l5.58 9.92c.75 1.334-.213 2.98-1.742 2.98H4.42c-1.53 0-2.493-1.646-1.743-2.98l5.58-9.92zM11 13a1 1 0 11-2 0 1 1 0 012 0zm-1-8a1 1 0 00-1 1v3a1 1 0 002 0V6a1 1 0 00-1-1z" clip-rule="evenodd" />
              </svg>
            </div>
            <div class="ml-3">
              <h3 class="text-sm font-medium text-yellow-800">Módulo en desarrollo</h3>
              <p class="mt-1 text-sm text-yellow-700">La gestión de proveedores estará disponible próximamente.</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Pestaña Pagos -->
      <div v-else-if="activeTab === 'pagos'" class="space-y-6">
        <div class="bg-yellow-50 border border-yellow-200 rounded-md p-4">
          <div class="flex">
            <div class="flex-shrink-0">
              <svg class="h-5 w-5 text-yellow-400" viewBox="0 0 20 20" fill="currentColor">
                <path fill-rule="evenodd" d="M8.257 3.099c.765-1.36 2.722-1.36 3.486 0l5.58 9.92c.75 1.334-.213 2.98-1.742 2.98H4.42c-1.53 0-2.493-1.646-1.743-2.98l5.58-9.92zM11 13a1 1 0 11-2 0 1 1 0 012 0zm-1-8a1 1 0 00-1 1v3a1 1 0 002 0V6a1 1 0 00-1-1z" clip-rule="evenodd" />
              </svg>
            </div>
            <div class="ml-3">
              <h3 class="text-sm font-medium text-yellow-800">Módulo en desarrollo</h3>
              <p class="mt-1 text-sm text-yellow-700">La lista de pagos estará disponible próximamente.</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Pestaña Reportes -->
      <div v-else-if="activeTab === 'reportes'" class="space-y-6">
        <div class="bg-yellow-50 border border-yellow-200 rounded-md p-4">
          <div class="flex">
            <div class="flex-shrink-0">
              <svg class="h-5 w-5 text-yellow-400" viewBox="0 0 20 20" fill="currentColor">
                <path fill-rule="evenodd" d="M8.257 3.099c.765-1.36 2.722-1.36 3.486 0l5.58 9.92c.75 1.334-.213 2.98-1.742 2.98H4.42c-1.53 0-2.493-1.646-1.743-2.98l5.58-9.92zM11 13a1 1 0 11-2 0 1 1 0 012 0zm-1-8a1 1 0 00-1 1v3a1 1 0 002 0V6a1 1 0 00-1-1z" clip-rule="evenodd" />
              </svg>
            </div>
            <div class="ml-3">
              <h3 class="text-sm font-medium text-yellow-800">Módulo en desarrollo</h3>
              <p class="mt-1 text-sm text-yellow-700">Los reportes de egresos estarán disponibles próximamente.</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, onMounted, provide } from 'vue'
import { useEgresos } from '~/composables/useEgresos'
import EgresoLista from '~/components/egresos/EgresoLista.vue'
import EgresoForm from '~/components/egresos/EgresoForm.vue'
import EgresoDetalle from '~/components/egresos/EgresoDetalle.vue'

// Configuración de pestañas
const tabs = [
  { id: 'lista', name: 'Lista de Egresos' },
  { id: 'nuevo-egreso', name: 'Nuevo Egreso' },
  { id: 'proveedores', name: 'Proveedores' },
  { id: 'pagos', name: 'Pagos' },
  { id: 'reportes', name: 'Reportes' }
]

// Estado de la pestaña activa
const activeTab = ref('lista')

// Estados para navegación
const egresoEditando = ref<number | null>(null)
const egresoSeleccionado = ref<number | null>(null)

// Composable de egresos
const {
  limpiarTodoElEstado
} = useEgresos()

// Métodos de navegación
const editarEgreso = (id: number) => {
  egresoEditando.value = id
  activeTab.value = 'editar-egreso'
}

const verDetalleEgreso = (id: number) => {
  egresoSeleccionado.value = id
  activeTab.value = 'detalle'
}

const volverALista = () => {
  activeTab.value = 'lista'
  egresoSeleccionado.value = null
  egresoEditando.value = null
}

const onEgresoGuardado = () => {
  // Volver a la lista después de guardar
  volverALista()
  // Aquí podrías mostrar una notificación de éxito
  console.log('Egreso guardado exitosamente')
}

const onEgresoCancelado = () => {
  // Volver a la lista si se cancela
  volverALista()
}

// Proporcionar métodos a los componentes hijos
provide('editarEgreso', editarEgreso)
provide('verDetalleEgreso', verDetalleEgreso)
provide('volverALista', volverALista)

// Limpiar estado al montar
onMounted(() => {
  limpiarTodoElEstado()
})

// Meta del head
definePageMeta({
  middleware: 'auth',
  layout: 'default'
})

useHead({
  title: 'Gestión de Egresos'
})
</script>

<style scoped>
.tab-content {
  min-height: 400px;
}

.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.3s ease;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>