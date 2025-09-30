<template>
  <div class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50">
    <div class="relative top-20 mx-auto p-5 border w-11/12 max-w-4xl shadow-lg rounded-md bg-white">
      <!-- Header -->
      <div class="flex items-center justify-between pb-4 border-b border-gray-200">
        <h3 class="text-lg font-medium text-gray-900">
          Detalles del Inventario
        </h3>
        <button
          @click="$emit('cerrar')"
          class="text-gray-400 hover:text-gray-600 focus:outline-none"
        >
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>

      <!-- Contenido -->
      <div class="mt-6">
        <!-- Información básica -->
        <div class="bg-gray-50 p-6 rounded-lg mb-6">
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <h4 class="text-lg font-medium text-gray-900 mb-4">Información General</h4>
              
              <div class="space-y-3">
                <div>
                  <label class="block text-sm font-medium text-gray-700">Código</label>
                  <p class="mt-1 text-sm text-gray-900">{{ inventario?.codigo }}</p>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700">Nombre</label>
                  <p class="mt-1 text-sm text-gray-900">{{ inventario?.nombre }}</p>
                </div>
                
                <div v-if="inventario?.descripcion">
                  <label class="block text-sm font-medium text-gray-700">Descripción</label>
                  <p class="mt-1 text-sm text-gray-900">{{ inventario.descripcion }}</p>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700">Estado</label>
                  <span
                    :class="[
                      inventario?.estado === 'ACTIVO'
                        ? 'bg-green-100 text-green-800'
                        : 'bg-red-100 text-red-800',
                      'inline-flex px-2 py-1 text-xs font-semibold rounded-full mt-1'
                    ]"
                  >
                    {{ inventario?.estado === 'ACTIVO' ? 'Activo' : 'Inactivo' }}
                  </span>
                </div>
              </div>
            </div>

            <div>
              <h4 class="text-lg font-medium text-gray-900 mb-4">Clasificación</h4>
              
              <div class="space-y-3">
                <div>
                  <label class="block text-sm font-medium text-gray-700">Tipo de Inventario</label>
                  <p class="mt-1 text-sm text-gray-900">
                    {{ inventario?.tipo_inventario?.nombre || 'Sin tipo' }}
                  </p>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700">Categoría</label>
                  <p class="mt-1 text-sm text-gray-900">
                    {{ inventario?.categoria_inventario?.nombre || 'Sin categoría' }}
                  </p>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700">Unidad de Medida</label>
                  <p class="mt-1 text-sm text-gray-900">
                    {{ inventario?.unidad_medida?.nombre || 'Sin unidad' }}
                    <span v-if="inventario?.unidad_medida?.abreviatura" class="text-gray-500">
                      ({{ inventario.unidad_medida.abreviatura }})
                    </span>
                  </p>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700">Ubicación</label>
                  <p class="mt-1 text-sm text-gray-900">
                    {{ inventario?.ubicacion?.nombre || 'Sin ubicación' }}
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Stock y precios -->
        <div class="bg-white border border-gray-200 rounded-lg p-6 mb-6">
          <h4 class="text-lg font-medium text-gray-900 mb-4">Stock y Precios</h4>
          
          <div class="grid grid-cols-1 md:grid-cols-4 gap-6">
            <div class="text-center">
              <div class="bg-blue-50 rounded-lg p-4">
                <div class="text-2xl font-bold text-blue-600">
                  {{ inventario?.stock_actual || 0 }}
                </div>
                <div class="text-sm text-gray-600 mt-1">Stock Actual</div>
              </div>
            </div>
            
            <div class="text-center">
              <div class="bg-yellow-50 rounded-lg p-4">
                <div class="text-2xl font-bold text-yellow-600">
                  {{ inventario?.stock_minimo || 0 }}
                </div>
                <div class="text-sm text-gray-600 mt-1">Stock Mínimo</div>
              </div>
            </div>
            
            <div class="text-center">
              <div class="bg-green-50 rounded-lg p-4">
                <div class="text-2xl font-bold text-green-600">
                  {{ inventario?.stock_maximo || 0 }}
                </div>
                <div class="text-sm text-gray-600 mt-1">Stock Máximo</div>
              </div>
            </div>
            
            <div class="text-center">
              <div class="bg-purple-50 rounded-lg p-4">
                <div class="text-2xl font-bold text-purple-600">
                  S/ {{ Number(inventario?.precio_unitario || 0).toFixed(2) }}
                </div>
                <div class="text-sm text-gray-600 mt-1">Precio Unitario</div>
              </div>
            </div>
          </div>

          <!-- Alerta de stock bajo -->
          <div 
            v-if="inventario && inventario.stock_actual <= inventario.stock_minimo"
            class="mt-4 bg-red-50 border border-red-200 rounded-md p-4"
          >
            <div class="flex">
              <div class="flex-shrink-0">
                <svg class="h-5 w-5 text-red-400" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M8.257 3.099c.765-1.36 2.722-1.36 3.486 0l5.58 9.92c.75 1.334-.213 2.98-1.742 2.98H4.42c-1.53 0-2.493-1.646-1.743-2.98l5.58-9.92zM11 13a1 1 0 11-2 0 1 1 0 012 0zm-1-8a1 1 0 00-1 1v3a1 1 0 002 0V6a1 1 0 00-1-1z" clip-rule="evenodd" />
                </svg>
              </div>
              <div class="ml-3">
                <h3 class="text-sm font-medium text-red-800">
                  Stock Bajo
                </h3>
                <div class="mt-2 text-sm text-red-700">
                  <p>
                    El stock actual ({{ inventario.stock_actual }}) está por debajo o igual al stock mínimo ({{ inventario.stock_minimo }}).
                    Se recomienda reabastecer este producto.
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Observaciones -->
        <div v-if="inventario?.observaciones" class="bg-white border border-gray-200 rounded-lg p-6 mb-6">
          <h4 class="text-lg font-medium text-gray-900 mb-4">Observaciones</h4>
          <p class="text-sm text-gray-700">{{ inventario.observaciones }}</p>
        </div>

        <!-- Información de auditoría -->
        <div class="bg-gray-50 rounded-lg p-6">
          <h4 class="text-lg font-medium text-gray-900 mb-4">Información de Auditoría</h4>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700">Fecha de Creación</label>
              <p class="mt-1 text-sm text-gray-900">
                {{ formatearFecha(inventario?.created_at) }}
              </p>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700">Última Actualización</label>
              <p class="mt-1 text-sm text-gray-900">
                {{ formatearFecha(inventario?.updated_at) }}
              </p>
            </div>
          </div>
        </div>
      </div>

      <!-- Botones -->
      <div class="flex justify-end space-x-3 mt-8 pt-6 border-t border-gray-200">
        <button
          @click="$emit('cerrar')"
          class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
        >
          Cerrar
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { Inventario } from '~/composables/useInventario'

// Props
interface Props {
  inventario: Inventario | null
}

defineProps<Props>()

// Emits
defineEmits<{
  cerrar: []
}>()

// Métodos
const formatearFecha = (fecha: string | undefined): string => {
  if (!fecha) return 'No disponible'
  
  try {
    return new Date(fecha).toLocaleString('es-PE', {
      year: 'numeric',
      month: 'long',
      day: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    })
  } catch (error) {
    return 'Fecha inválida'
  }
}
</script>