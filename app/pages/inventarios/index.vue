<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b border-gray-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <h1 class="text-2xl font-bold text-gray-900">Gestión de Inventarios</h1>
            <p class="mt-1 text-sm text-gray-500">
              Administra tu inventario, productos y movimientos
            </p>
          </div>
        </div>
      </div>
    </div>

    <!-- Navigation Tabs -->
    <div class="bg-white border-b border-gray-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <nav class="-mb-px flex space-x-8" aria-label="Tabs">
          <button
            v-for="tab in tabs"
            :key="tab.id"
            @click="activeTab = tab.id"
            :class="[
              activeTab === tab.id
                ? 'border-blue-500 text-blue-600'
                : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300',
              'whitespace-nowrap py-4 px-1 border-b-2 font-medium text-sm flex items-center'
            ]"
          >
            <component :is="tab.icon" class="w-5 h-5 mr-2" />
            {{ tab.name }}
          </button>
        </nav>
      </div>
    </div>

    <!-- Content -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Inventarios -->
      <div v-if="activeTab === 'inventarios'">
        <InventariosList />
      </div>

      <!-- Movimientos -->
      <div v-if="activeTab === 'movimientos'">
        <MovimientosInventario />
      </div>

      <!-- Reportes 
      <div v-if="activeTab === 'reportes'">
        <ReportesInventario />
      </div>
       -->
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, h } from 'vue'

// Definir meta de la página
definePageMeta({
  title: 'Inventarios',
  requiresAuth: true
})

// Estado reactivo
const activeTab = ref('inventarios')

// Definir tabs con iconos SVG
const tabs = [
  {
    id: 'inventarios',
    name: 'Inventarios',
    icon: () => h('svg', {
      class: 'w-5 h-5',
      fill: 'none',
      stroke: 'currentColor',
      viewBox: '0 0 24 24'
    }, [
      h('path', {
        'stroke-linecap': 'round',
        'stroke-linejoin': 'round',
        'stroke-width': '2',
        d: 'M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4'
      })
    ])
  },
  {
    id: 'movimientos',
    name: 'Movimientos',
    icon: () => h('svg', {
      class: 'w-5 h-5',
      fill: 'none',
      stroke: 'currentColor',
      viewBox: '0 0 24 24'
    }, [
      h('path', {
        'stroke-linecap': 'round',
        'stroke-linejoin': 'round',
        'stroke-width': '2',
        d: 'M8 7h12m0 0l-4-4m4 4l-4 4m0 6H4m0 0l4 4m-4-4l4-4'
      })
    ])
  },
  //{
  //  id: 'reportes',
  //  name: 'Reportes',
  //  icon: () => h('svg', {
  //    class: 'w-5 h-5',
  //    fill: 'none',
  //    stroke: 'currentColor',
  //    viewBox: '0 0 24 24'
  //  }, [
  //    h('path', {
  //      'stroke-linecap': 'round',
  //      'stroke-linejoin': 'round',
  //      'stroke-width': '2',
  //      d: 'M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z'
  //    })
  //  ])
  //}
]
</script>

<style scoped>
@reference "tailwindcss";

/* Iconos SVG como componentes */
svg.inventory {
  @apply w-5 h-5;
}

svg.movements {
  @apply w-5 h-5;
}

svg.reports {
  @apply w-5 h-5;
}
</style>