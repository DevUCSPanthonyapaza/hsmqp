<template>
  <div class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
    <div class="bg-white dark:bg-gray-800 rounded-lg shadow-xl max-w-4xl w-full max-h-[90vh] overflow-hidden">
      <!-- Header -->
      <div class="flex items-center justify-between p-6 border-b border-gray-200 dark:border-gray-700">
        <h2 class="text-xl font-bold text-text-light dark:text-text-dark">
          Nuevo Egreso
        </h2>
        <button 
          @click="$emit('cerrar')"
          class="p-2 hover:bg-gray-100 dark:hover:bg-gray-700 rounded-full transition-colors"
        >
          <span class="material-icons text-text-light dark:text-text-dark">close</span>
        </button>
      </div>
      
      <!-- Contenido -->
      <div class="p-6 overflow-y-auto">
        <div class="space-y-6">
          <!-- Información Básica -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <!-- Proveedor -->
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                Proveedor *
              </label>
              <select class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700">
                <option value="">Seleccionar proveedor</option>
                <option value="nuevo">+ Agregar nuevo proveedor</option>
              </select>
            </div>
            
            <!-- Tipo de Gasto -->
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                Tipo de Gasto *
              </label>
              <select class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700">
                <option value="">Seleccionar tipo</option>
                <option value="corriente">Corriente</option>
                <option value="capital">Capital</option>
                <option value="extraordinario">Extraordinario</option>
                <option value="formacion">Formación</option>
                <option value="comunicacion">Comunicación</option>
              </select>
            </div>
          </div>
          
          <!-- Documento -->
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                Tipo Documento
              </label>
              <select class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700">
                <option value="factura">Factura</option>
                <option value="boleta">Boleta</option>
                <option value="recibo">Recibo</option>
                <option value="otros">Otros</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                Serie
              </label>
              <input 
                type="text" 
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700"
                placeholder="F001"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                Número
              </label>
              <input 
                type="text" 
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700"
                placeholder="000123"
              >
            </div>
          </div>
          
          <!-- Fechas -->
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                Fecha Emisión *
              </label>
              <input 
                type="date" 
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                Fecha Vencimiento
              </label>
              <input 
                type="date" 
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                Método Pago
              </label>
              <select class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700">
                <option value="transferencia">Transferencia</option>
                <option value="cheque">Cheque</option>
                <option value="efectivo">Efectivo</option>
                <option value="tarjeta">Tarjeta</option>
              </select>
            </div>
          </div>
          
          <!-- Monto y Moneda -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                Moneda *
              </label>
              <select class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700">
                <option value="PEN">Soles (PEN)</option>
                <option value="USD">Dólares (USD)</option>
                <option value="EUR">Euros (EUR)</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
                Monto Total *
              </label>
              <input 
                type="number" 
                step="0.01"
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700"
                placeholder="0.00"
              >
            </div>
          </div>
          
          <!-- Descripción -->
          <div>
            <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">
              Descripción
            </label>
            <textarea 
              rows="3"
              class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700"
              placeholder="Descripción del gasto..."
            ></textarea>
          </div>
          
          <!-- Presupuesto -->
          <div class="bg-blue-50 dark:bg-blue-900 p-4 rounded-lg">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-blue-800 dark:text-blue-200">
                  Presupuesto Disponible
                </p>
                <p class="text-2xl font-bold text-blue-800 dark:text-blue-200">
                  S/ 5,000.00
                </p>
              </div>
              <div class="text-right">
                <p class="text-sm text-blue-600 dark:text-blue-300">
                  Restante: S/ 3,800.00
                </p>
                <div class="w-32 bg-blue-200 dark:bg-blue-700 rounded-full h-2 mt-1">
                  <div class="bg-blue-600 h-2 rounded-full" style="width: 24%"></div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      
      <!-- Footer -->
      <div class="flex justify-end space-x-3 p-6 border-t border-gray-200 dark:border-gray-700 bg-gray-50 dark:bg-gray-700">
        <button 
          @click="$emit('cerrar')"
          class="px-4 py-2 text-sm font-medium text-gray-700 dark:text-gray-300 bg-white dark:bg-gray-600 border border-gray-300 dark:border-gray-500 rounded-lg hover:bg-gray-50 dark:hover:bg-gray-500 transition-colors"
        >
          Cancelar
        </button>
        <button 
          @click="guardarEgreso"
          class="px-4 py-2 text-sm font-medium text-white bg-primary hover:bg-purple-700 rounded-lg transition-colors flex items-center"
        >
          <span class="material-icons text-sm mr-2">save</span>
          Guardar Egreso
        </button>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
const emit = defineEmits<{
  cerrar: []
  guardado: []
}>()

const guardarEgreso = () => {
  // Lógica para guardar el egreso
  console.log('Guardando egreso...')
  emit('guardado')
}
</script>

<style scoped>
.material-icons {
  font-family: 'Material Icons';
  font-weight: normal;
  font-style: normal;
  font-size: 24px;
  line-height: 1;
  letter-spacing: normal;
  text-transform: none;
  display: inline-block;
  white-space: nowrap;
  word-wrap: normal;
  direction: ltr;
  -webkit-font-feature-settings: 'liga';
  -webkit-font-smoothing: antialiased;
}

.material-icons.text-sm {
  font-size: 18px;
}
</style>