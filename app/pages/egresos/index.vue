<template>
  <div class="min-h-screen bg-gray-50 py-6">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <!-- Header -->
      <div class="mb-6">
        <div class="flex justify-between items-center">
          <div>
            <h1 class="text-2xl font-bold text-gray-900">Gestión de Egresos</h1>
            <p class="text-gray-600">Administra los gastos, facturas de proveedores y pagos del sistema</p>
          </div>
          <NuxtLink
            to="/egresos/crear"
            class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-md font-medium transition-colors inline-flex items-center"
          >
            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
            </svg>
            Nuevo Egreso
          </NuxtLink>
        </div>
      </div>

      <!-- Lista de Egresos -->
      <EgresoLista />
    </div>
  </div>
</template>

<script setup lang="ts">
// Importación explícita del componente
import EgresoLista from '~/components/egresos/EgresoLista.vue'

// Meta del head
definePageMeta({
  middleware: 'auth',
  layout: 'default'
})

useHead({
  title: 'Gestión de Egresos'
})
</script>