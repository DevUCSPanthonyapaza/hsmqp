<template>
  <div class="min-h-screen bg-gray-50 py-8">
    <div class="max-w-md mx-auto px-4">
      <!-- Encabezado -->
      <div class="text-center mb-6">
        <h1 class="text-2xl font-bold text-gray-900">Generador de Ticketera</h1>
        <p class="text-gray-600">Prueba del componente de ticketera con QR</p>
      </div>

      <!-- Controles para generar ticketera -->
      <div class="bg-white rounded-lg shadow-md p-6 mb-6">
        <h2 class="text-lg font-semibold mb-4">Configurar Ticketera</h2>
        
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Empresa</label>
            <input 
              v-model="config.empresa" 
              type="text" 
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500"
              placeholder="Nombre de la empresa"
            >
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Número de Documento</label>
            <input 
              v-model="config.numeroDocumento" 
              type="text" 
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500"
              placeholder="B001-00001234"
            >
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Total</label>
            <input 
              v-model="config.total" 
              type="number" 
              step="0.01" 
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500"
              placeholder="150.00"
            >
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Fecha</label>
            <input 
              v-model="config.fecha" 
              type="date" 
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500"
            >
          </div>
          
          <button
            @click="generarTicketera"
            class="w-full bg-purple-600 text-white py-2 px-4 rounded-md hover:bg-purple-700 transition-colors"
          >
            Generar Ticketera
          </button>
        </div>
      </div>

      <!-- Ticketera generada -->
      <div v-if="mostrarTicketera" class="bg-white rounded-lg shadow-lg overflow-hidden">
        <TicketeraRecibo 
          :empresa="config.empresa"
          :numero-documento="config.numeroDocumento"
          :total="config.total"
          :fecha="config.fecha"
          :detalles="detallesEjemplo"
        />
        
        <div class="p-4 bg-gray-50 border-t border-gray-200">
          <button
            @click="imprimirTicketera"
            class="w-full bg-green-600 text-white py-2 px-4 rounded-md hover:bg-green-700 transition-colors flex items-center justify-center space-x-2"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"></path>
            </svg>
            <span>Imprimir Ticketera</span>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import TicketeraRecibo from '~/components/ingresos/TicketeraRecibo.vue'

// Configuración de la ticketera
const config = ref({
  empresa: 'HERMANDAD DEL SEÑOR DE LOS MILAGROS',
  numeroDocumento: 'B001-00001234',
  total: '150.00',
  fecha: new Date().toISOString().split('T')[0]
})

const mostrarTicketera = ref(false)

// Detalles de ejemplo para la ticketera
const detallesEjemplo = [
  { concepto: 'Cuota Ordinaria Octubre', cantidad: 1, precio: '50.00', total: '50.00' },
  { concepto: 'Contribución Especial', cantidad: 1, precio: '100.00', total: '100.00' }
]

const generarTicketera = () => {
  mostrarTicketera.value = true
}

const imprimirTicketera = () => {
  window.print()
}
</script>

<style>
@media print {
  body * {
    visibility: hidden;
  }
  .ticketera-container, .ticketera-container * {
    visibility: visible;
  }
  .ticketera-container {
    position: absolute;
    left: 0;
    top: 0;
    width: 100%;
    box-shadow: none;
  }
  .no-print {
    display: none !important;
  }
}
</style>