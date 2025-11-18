<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-purple-100 to-indigo-100 p-4 sm:p-6 lg:p-8">
    <!-- Header -->
    <div class="bg-white  border-b border-gray-200 ">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-4">
          <div class="flex items-center space-x-4">
            <NuxtLink 
              to="/egresos"
              class="p-2 hover:bg-gray-100 rounded-lg transition-colors"
            >
              <svg class="w-5 h-5 text-gray-600 " fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
              </svg>
            </NuxtLink>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">Nueva Solicitud de Egreso</h1>
              <p class="text-sm text-gray-600 ">Solicita aprobación para un gasto importante</p>
            </div>
          </div>
          
          <div class="flex items-center space-x-3">
            <button 
              @click="cancelar"
              class="px-4 py-2 text-sm font-medium text-gray-700  bg-white  border border-gray-300  rounded-lg hover:bg-gray-50 transition-colors"
            >
              Cancelar
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Contenido Principal -->
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <StepperSolicitud 
        :paso-actual="pasoActual"
        @cambiar-paso="cambiarPaso"
        @completado="onSolicitudEnviada"
      />
    </div>
  </div>
</template>
<script lang="ts" setup>

import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { navigateTo } from '#app'
import { definePageMeta } from '#imports'
import { useAuth } from '~/composables/useAuth'
import StepperSolicitud from '~/components/egresos/flujo-solicitud/StepperSolicitud.vue'
import Paso1InfoBasica from '~/components/egresos/flujo-solicitud/Paso1InfoBasica.vue'
import Paso2DetalleGasto from '~/components/egresos/flujo-solicitud/Paso2DetalleGasto.vue'
import Paso3Resumen from '~/components/egresos/flujo-solicitud/Paso3Resumen.vue'

// Estado del flujo
const pasoActual = ref(1)

// Métodos de navegación
const cambiarPaso = (nuevoPaso: number) => {
  pasoActual.value = nuevoPaso
}

const cancelar = () => {
  if (confirm('¿Estás seguro de que quieres cancelar? Se perderán los datos no guardados.')) {
    navigateTo('/egresos')
  }
}

const onSolicitudEnviada = () => {
  navigateTo('/egresos/solicitudes')
}
</script>