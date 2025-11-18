<template>
  <div class="space-y-6">
    <div class="flex items-center justify-between">
      <h3 class="text-lg font-semibold text-gray-900">Detalle de la Venta</h3>
      <button
        type="button"
        @click="aplicarConceptoGeneral"
        class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors flex items-center space-x-2"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
        </svg>
        <span>Aplicar Concepto General</span>
      </button>
    </div>

    <!-- Lista de hermanos seleccionados -->
    <div v-if="hermanosSeleccionados.length > 0" class="space-y-4">
      <div class="flex items-center justify-between">
        <h4 class="font-semibold text-gray-900">
          Hermanos Seleccionados ({{ hermanosSeleccionados.length }})
        </h4>
        <div class="flex space-x-2">
          <button
            type="button"
            @click="limpiarTodosConceptos"
            class="px-3 py-1 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm"
          >
            Limpiar Todos
          </button>
        </div>
      </div>

      <!-- Tabla de hermanos -->
      <div class="border border-gray-300 rounded-lg overflow-hidden">
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Código
                </th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Hermano
                </th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  DNI
                </th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Conceptos
                </th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Total
                </th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Acciones
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr 
                v-for="(hermano, index) in hermanosSeleccionados" 
                :key="hermano.id"
                class="hover:bg-gray-50 transition-colors"
              >
                <!-- Código -->
                <td class="px-4 py-3 text-sm text-gray-900">
                  {{ hermano.codigo_hermano }}
                </td>
                
                <!-- Nombre -->
                <td class="px-4 py-3">
                  <div class="flex items-center space-x-3">
                    <div class="w-8 h-8 bg-purple-100 rounded-full flex items-center justify-center text-purple-600 font-bold text-sm">
                      {{ getIniciales(hermano) }}
                    </div>
                    <div>
                      <p class="font-medium text-gray-900">
                        {{ hermano.nombres }} {{ hermano.apellidos }}
                      </p>
                      <p class="text-xs text-gray-500">
                        {{ hermano.cuadrilla_nombre || 'Sin cuadrilla' }}
                      </p>
                    </div>
                  </div>
                </td>
                
                <!-- DNI -->
                <td class="px-4 py-3 text-sm text-gray-600">
                  {{ hermano.numero_documento }}
                </td>
                
                <!-- Conceptos -->
                <td class="px-4 py-3">
                  <div class="space-y-2">
                    <!-- Conceptos existentes -->
                    <div 
                      v-for="(concepto, conceptoIndex) in hermano.conceptos" 
                      :key="conceptoIndex"
                      class="flex items-center justify-between bg-gray-50 rounded-lg px-3 py-2"
                    >
                      <div class="flex-1">
                        <select
                          v-model="concepto.concepto_id"
                          @change="actualizarConcepto(hermano.id, conceptoIndex, $event)"
                          class="w-full text-sm border-0 bg-transparent focus:ring-1 focus:ring-purple-500 rounded"
                        >
                          <option value="">Seleccionar concepto...</option>
                          <optgroup 
                            v-for="(conceptosGrupo, categoria) in conceptosPorCategoria" 
                            :key="categoria"
                            :label="categoria"
                          >
                            <option 
                              v-for="conceptoOpt in conceptosGrupo" 
                              :key="conceptoOpt.id" 
                              :value="conceptoOpt.id"
                              :selected="concepto.concepto_id === conceptoOpt.id"
                            >
                              {{ conceptoOpt.codigo }} - {{ conceptoOpt.nombre }} ({{ formatearMoneda(conceptoOpt.precio) }})
                            </option>
                          </optgroup>
                        </select>
                        <div v-if="concepto.concepto_id" class="flex items-center space-x-2 mt-1 text-xs text-gray-600">
                          <span>Cantidad: {{ concepto.cantidad || 1 }}</span>
                          <span>P.Unit: {{ formatearMoneda(concepto.precio_unitario || 0) }}</span>
                          <span class="font-medium">Total: {{ formatearMoneda(calcularTotalConcepto(concepto)) }}</span>
                        </div>
                      </div>
                      <button
                        type="button"
                        @click="eliminarConceptoIndividual(hermano.id, conceptoIndex)"
                        class="ml-2 p-1 text-red-600 hover:bg-red-100 rounded transition-colors"
                      >
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                        </svg>
                      </button>
                    </div>
                    
                    <!-- Mensaje cuando no hay conceptos -->
                    <div 
                      v-if="hermano.conceptos.length === 0" 
                      class="text-center py-2 text-gray-500 text-sm bg-yellow-50 rounded-lg border border-yellow-200"
                    >
                      No hay conceptos asignados
                    </div>
                  </div>
                </td>
                
                <!-- Total -->
                <td class="px-4 py-3 text-sm font-semibold text-purple-600">
                  {{ formatearMoneda(calcularTotalHermano(hermano)) }}
                </td>
                
                <!-- Acciones -->
                <td class="px-4 py-3">
                  <div class="flex space-x-1">
                    <button
                      type="button"
                      @click="agregarConceptoIndividual(hermano.id)"
                      class="px-3 py-1 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm flex items-center space-x-1"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
                      </svg>
                      <span>Agregar</span>
                    </button>
                    
                    <button
                      type="button"
                      @click="editarHermano(hermano.id)"
                      class="px-3 py-1 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors text-sm flex items-center space-x-1"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                      </svg>
                      <span>Editar</span>
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Mensaje cuando no hay hermanos -->
    <div v-else class="text-center py-12 bg-gray-50 rounded-lg border-2 border-dashed border-gray-300">
      <svg class="w-16 h-16 mx-auto text-gray-400 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
      </svg>
      <p class="text-gray-600">No hay hermanos seleccionados</p>
      <p class="text-sm text-gray-500 mt-1">Regrese al paso 1 para seleccionar hermanos</p>
    </div>

    <!-- Resumen de totales -->
    <div v-if="hermanosSeleccionados.length > 0" class="bg-gradient-to-r from-purple-50 to-indigo-50 rounded-lg p-6 border border-purple-200">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <!-- Columna en moneda original -->
        <div>
          <h4 class="text-sm font-semibold text-gray-700 mb-3">Totales en {{ nombreMoneda }}</h4>
          <div class="space-y-2">
            <div class="flex justify-between text-sm">
              <span class="text-gray-600">Subtotal:</span>
              <span class="font-medium">{{ formatearMoneda(subtotal) }}</span>
            </div>
            <div class="flex justify-between text-lg font-bold pt-2 border-t border-purple-300">
              <span class="text-gray-900">Total:</span>
              <span class="text-purple-600">{{ formatearMoneda(total) }}</span>
            </div>
          </div>
        </div>

        <!-- Columna en soles (si es moneda extranjera) -->
        <div v-if="moneda !== 'PEN'" class="border-l border-purple-300 pl-6">
          <h4 class="text-sm font-semibold text-gray-700 mb-3">Equivalente en Soles</h4>
          <div class="space-y-2">
            <div class="flex justify-between text-sm">
              <span class="text-gray-600">Subtotal:</span>
              <span class="font-medium">S/ {{ formatearNumero(subtotalSoles) }}</span>
            </div>
            <div class="flex justify-between text-lg font-bold pt-2 border-t border-purple-300">
              <span class="text-gray-900">Total:</span>
              <span class="text-green-600">S/ {{ formatearNumero(totalSoles) }}</span>
            </div>
          </div>
          <p class="text-xs text-gray-500 mt-3">
            T.C. Venta: S/ {{ tipoCambioVenta.toFixed(3) }}
          </p>
        </div>
      </div>
    </div>

    <!-- Modal para aplicar concepto general -->
    <div v-if="mostrarModalGeneral" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-lg max-w-md w-full">
        <div class="border-b border-gray-200 px-6 py-4 flex items-center justify-between">
          <h3 class="text-lg font-semibold">Aplicar Concepto General</h3>
          <button
            type="button"
            @click="cerrarModalGeneral"
            class="text-gray-500 hover:text-gray-700"
          >
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
            </svg>
          </button>
        </div>

        <div class="p-6 space-y-4">
          <!-- Seleccionar concepto -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Concepto <span class="text-red-500">*</span>
            </label>
            <select
              v-model="conceptoGeneralSeleccionado"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
            >
              <option value="">Seleccionar...</option>
              <optgroup 
                v-for="(conceptosGrupo, categoria) in conceptosPorCategoria" 
                :key="categoria"
                :label="categoria"
              >
                <option 
                  v-for="concepto in conceptosGrupo" 
                  :key="concepto.id" 
                  :value="concepto.id"
                >
                  {{ concepto.codigo }} - {{ concepto.nombre }} ({{ formatearMoneda(concepto.precio) }})
                </option>
              </optgroup>
            </select>
          </div>

          <!-- Precio -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Precio Unitario ({{ nombreMoneda }}) <span class="text-red-500">*</span>
            </label>
            <input
              v-model.number="precioGeneral"
              type="number"
              min="0"
              step="0.01"
              placeholder="0.00"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
            />
          </div>

          <div class="bg-blue-50 border border-blue-200 rounded-lg p-3">
            <p class="text-sm text-blue-700">
              Este concepto se aplicará a todos los {{ hermanosSeleccionados.length }} hermanos seleccionados.
            </p>
          </div>
        </div>

        <div class="border-t border-gray-200 px-6 py-4 flex justify-end space-x-3">
          <button
            type="button"
            @click="cerrarModalGeneral"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50"
          >
            Cancelar
          </button>
          <button
            type="button"
            @click="confirmarConceptoGeneral"
            :disabled="!conceptoGeneralValido"
            class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed"
          >
            Aplicar a Todos
          </button>
        </div>
      </div>
    </div>

    <!-- Modal para editar hermano individual -->
    <div v-if="mostrarModalIndividual && hermanoEditando" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-lg max-w-2xl w-full max-h-[90vh] overflow-y-auto">
        <div class="border-b border-gray-200 px-6 py-4 flex items-center justify-between">
          <h3 class="text-lg font-semibold">Editar Conceptos - {{ hermanoEditando.nombres }} {{ hermanoEditando.apellidos }}</h3>
          <button
            type="button"
            @click="cerrarModalIndividual"
            class="text-gray-500 hover:text-gray-700"
          >
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
            </svg>
          </button>
        </div>

        <div class="p-6 space-y-4">
          <!-- Información del hermano -->
          <div class="bg-gray-50 rounded-lg p-4">
            <div class="flex items-center space-x-3">
              <div class="w-12 h-12 bg-purple-100 rounded-full flex items-center justify-center text-purple-600 font-bold">
                {{ getIniciales(hermanoEditando) }}
              </div>
              <div>
                <p class="font-semibold text-gray-900">
                  {{ hermanoEditando.nombres }} {{ hermanoEditando.apellidos }}
                </p>
                <p class="text-sm text-gray-600">
                  DNI: {{ hermanoEditando.numero_documento }} | 
                  Código: {{ hermanoEditando.codigo_hermano }}
                </p>
              </div>
            </div>
          </div>

          <!-- Lista de conceptos del hermano -->
          <div class="space-y-3">
            <div class="flex items-center justify-between">
              <h4 class="font-medium text-gray-900">Conceptos Asignados</h4>
              <button
                type="button"
                @click="agregarConceptoEnModal"
                class="px-3 py-1 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm flex items-center space-x-1"
              >
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
                </svg>
                <span>Agregar Concepto</span>
              </button>
            </div>

            <div 
              v-for="(concepto, index) in conceptosTemporales" 
              :key="index"
              class="border border-gray-200 rounded-lg p-4 space-y-3"
            >
              <div class="grid grid-cols-2 gap-4">
                <!-- Concepto -->
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Concepto <span class="text-red-500">*</span>
                  </label>
                  <select
                    v-model="concepto.concepto_id"
                    @change="actualizarPrecioConcepto(index, $event)"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                  >
                    <option value="">Seleccionar...</option>
                    <optgroup 
                      v-for="(conceptosGrupo, categoria) in conceptosPorCategoria" 
                      :key="categoria"
                      :label="categoria"
                    >
                      <option 
                        v-for="conceptoOpt in conceptosGrupo" 
                        :key="conceptoOpt.id" 
                        :value="conceptoOpt.id"
                      >
                        {{ conceptoOpt.codigo }} - {{ conceptoOpt.nombre }} ({{ formatearMoneda(conceptoOpt.precio) }})
                      </option>
                    </optgroup>
                  </select>
                </div>

                <!-- Cantidad -->
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Cantidad <span class="text-red-500">*</span>
                  </label>
                  <input
                    v-model.number="concepto.cantidad"
                    type="number"
                    min="1"
                    step="1"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                  />
                </div>
              </div>

              <div class="grid grid-cols-2 gap-4">
                <!-- Precio Unitario -->
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Precio Unitario ({{ nombreMoneda }}) <span class="text-red-500">*</span>
                  </label>
                  <input
                    v-model.number="concepto.precio_unitario"
                    type="number"
                    min="0"
                    step="0.01"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                  />
                </div>

                <!-- Total -->
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Total
                  </label>
                  <div class="px-3 py-2 bg-gray-50 rounded-lg border border-gray-300">
                    <p class="font-semibold text-purple-600">
                      {{ formatearMoneda(calcularTotalConcepto(concepto)) }}
                    </p>
                  </div>
                </div>
              </div>

              <!-- Observación -->
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Observación (Opcional)
                </label>
                <textarea
                  v-model="concepto.observacion"
                  rows="2"
                  placeholder="Detalles adicionales..."
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent resize-none"
                ></textarea>
              </div>

              <!-- Botón eliminar -->
              <div class="flex justify-end">
                <button
                  type="button"
                  @click="eliminarConceptoTemporal(index)"
                  class="px-3 py-1 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm flex items-center space-x-1"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                  </svg>
                  <span>Eliminar</span>
                </button>
              </div>
            </div>

            <!-- Mensaje cuando no hay conceptos -->
            <div 
              v-if="conceptosTemporales.length === 0" 
              class="text-center py-8 text-gray-500 bg-gray-50 rounded-lg border-2 border-dashed border-gray-300"
            >
              <svg class="w-12 h-12 mx-auto text-gray-400 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
              </svg>
              <p>No hay conceptos asignados</p>
              <p class="text-sm mt-1">Agregue al menos un concepto</p>
            </div>
          </div>

          <!-- Total del hermano -->
          <div class="bg-purple-50 rounded-lg p-4 border border-purple-200">
            <div class="flex justify-between items-center">
              <span class="text-lg font-semibold text-purple-900">Total del hermano:</span>
              <span class="text-2xl font-bold text-purple-600">
                {{ formatearMoneda(calcularTotalTemporal) }}
              </span>
            </div>
          </div>
        </div>

        <div class="border-t border-gray-200 px-6 py-4 flex justify-end space-x-3">
          <button
            type="button"
            @click="cerrarModalIndividual"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50"
          >
            Cancelar
          </button>
          <button
            type="button"
            @click="guardarConceptosIndividuales"
            class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700"
          >
            Guardar Cambios
          </button>
        </div>
      </div>
    </div>

    <!-- Botones de navegación -->
    <div class="flex justify-between pt-4 border-t border-gray-200">
      <button
        type="button"
        @click="$emit('anterior')"
        class="px-6 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
      >
        Anterior
      </button>
      <button
        type="button"
        @click="siguiente"
        :disabled="!puedeAvanzar"
        class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors"
      >
        Siguiente
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'

const emit = defineEmits(['siguiente', 'anterior', 'entregar-datos-paso4'])

const props = defineProps({
  datosIniciales: {
    type: Object,
    default: () => ({})
  },
  conceptoGeneral: {
    type: Object,
    default: () => ({})
  },
  moneda: {
    type: String,
    default: 'PEN'
  },
  tipoCambioVenta: {
    type: Number,
    default: 1
  },
  hermanosGrupo: {
    type: Array as () => any[],
    default: () => []
  }
})

// Estado reactivo
const conceptos = ref<any[]>([])
const hermanosSeleccionados = ref<any[]>([])
const mostrarModalGeneral = ref(false)
const mostrarModalIndividual = ref(false)
const conceptoGeneralSeleccionado = ref('')
const precioGeneral = ref(0)
const hermanoEditando = ref<any>(null)
const conceptosTemporales = ref<any[]>([])

// Computed
const conceptosPorCategoria = computed(() => {
  const categorias: { [key: string]: any[] } = {}
  conceptos.value.forEach(concepto => {
    const categoria = concepto.categoria?.nombre || 'Otros'
    if (!categorias[categoria]) {
      categorias[categoria] = []
    }
    categorias[categoria].push(concepto)
  })
  return categorias
})

const conceptoGeneralValido = computed(() => {
  return conceptoGeneralSeleccionado.value && precioGeneral.value > 0
})

const nombreMoneda = computed(() => {
  const monedas: { [key: string]: string } = {
    'PEN': 'Soles (S/)',
    'USD': 'Dólares ($)',
    'EUR': 'Euros (€)'
  }
  return monedas[props.moneda] || 'Soles (S/)'
})

// Totales
const subtotal = computed(() => {
  let total = 0
  hermanosSeleccionados.value.forEach(hermano => {
    total += calcularTotalHermano(hermano)
  })
  return total
})

const total = computed(() => {
  return subtotal.value
})

const subtotalSoles = computed(() => {
  if (props.moneda === 'PEN') return subtotal.value
  return subtotal.value * (props.tipoCambioVenta || 1)
})

const totalSoles = computed(() => {
  if (props.moneda === 'PEN') return total.value
  return total.value * (props.tipoCambioVenta || 1)
})

const calcularTotalTemporal = computed(() => {
  return conceptosTemporales.value.reduce((total, concepto) => {
    return total + calcularTotalConcepto(concepto)
  }, 0)
})

const puedeAvanzar = computed(() => {
  return hermanosSeleccionados.value.length > 0 && 
         hermanosSeleccionados.value.some(hermano => hermano.conceptos.length > 0)
})

// Métodos
const cargarConceptos = async () => {
  try {
    const response = await $fetch('/api/conceptos', {
      query: { activo: 1, limit: 100 }
    })
    if (response.success) {
      conceptos.value = response.data
    } else {
      throw new Error('Error en la respuesta del servidor')
    }
  } catch (error) {
    console.error('Error al cargar conceptos:', error)
    // Datos de ejemplo para desarrollo
    conceptos.value = [
      {
        id: '1',
        codigo: 'CUO',
        nombre: 'Cuota Ordinaria',
        precio: 50,
        categoria: { nombre: 'Cuotas' }
      },
      {
        id: '2',
        codigo: 'MED',
        nombre: 'Medalla',
        precio: 100,
        categoria: { nombre: 'Insignias' }
      },
      {
        id: '3',
        codigo: 'APO',
        nombre: 'Aporte Extraordinario',
        precio: 200,
        categoria: { nombre: 'Aportes' }
      },
      {
        id: '4',
        codigo: 'UNI',
        nombre: 'Uniforme',
        precio: 150,
        categoria: { nombre: 'Vestimenta' }
      }
    ]
  }
}

// MODIFICADO: Inicializar hermanos desde datosIniciales
const inicializarHermanosSeleccionados = () => {
  console.log('🔄 Inicializando hermanos seleccionados...')
  console.log('📦 datosIniciales:', props.datosIniciales)
  console.log('👥 hermanos_detalles:', props.datosIniciales?.hermanos_detalles)
  
  // Usar hermanos_detalles de datosIniciales (que viene del Paso 1)
  if (props.datosIniciales?.hermanos_detalles?.length > 0) {
    hermanosSeleccionados.value = props.datosIniciales.hermanos_detalles.map((hermano: any) => ({
      ...hermano,
      conceptos: hermano.conceptos || [] // Preservar conceptos existentes si los hay
    }))
    console.log('✅ Hermanos seleccionados inicializados desde datosIniciales:', hermanosSeleccionados.value.length)
  } 
  // Si no hay en datosIniciales, usar hermanosGrupo prop (por si acaso)
  else if (props.hermanosGrupo?.length > 0) {
    hermanosSeleccionados.value = props.hermanosGrupo.map((hermano: any) => ({
      ...hermano,
      conceptos: hermano.conceptos || []
    }))
    console.log('✅ Hermanos seleccionados inicializados desde hermanosGrupo:', hermanosSeleccionados.value.length)
  }
  else {
    console.log('⚠️ No hay hermanos para inicializar')
    hermanosSeleccionados.value = []
  }
  
  console.log('👥 Hermanos finales:', hermanosSeleccionados.value)
}

const aplicarConceptoGeneral = () => {
  conceptoGeneralSeleccionado.value = ''
  precioGeneral.value = 0
  mostrarModalGeneral.value = true
}

const confirmarConceptoGeneral = () => {
  const concepto = conceptos.value.find(c => c.id === conceptoGeneralSeleccionado.value)
  if (!concepto) {
    alert('Por favor seleccione un concepto válido')
    return
  }

  // Aplicar el concepto a todos los hermanos
  hermanosSeleccionados.value.forEach(hermano => {
    // Verificar si ya existe un concepto igual para evitar duplicados
    const conceptoExistente = hermano.conceptos.find((c: any) => c.concepto_id === conceptoGeneralSeleccionado.value)
    if (!conceptoExistente) {
      hermano.conceptos.push({
        concepto_id: conceptoGeneralSeleccionado.value,
        concepto: concepto,
        cantidad: 1,
        precio_unitario: precioGeneral.value,
        observacion: ''
      })
    }
  })

  console.log('✅ Concepto general aplicado a todos los hermanos')
  cerrarModalGeneral()
  actualizarDatos()
}

const agregarConceptoIndividual = (hermanoId: string) => {
  const hermano = hermanosSeleccionados.value.find(h => h.id === hermanoId)
  if (hermano) {
    hermano.conceptos.push({
      concepto_id: '',
      concepto: null,
      cantidad: 1,
      precio_unitario: 0,
      observacion: ''
    })
    console.log('➕ Concepto individual agregado para hermano:', hermanoId)
    actualizarDatos()
  }
}

const actualizarConcepto = (hermanoId: string, conceptoIndex: number, event: Event) => {
  const target = event.target as HTMLSelectElement
  const conceptoId = target.value
  const concepto = conceptos.value.find(c => c.id === conceptoId)
  
  const hermano = hermanosSeleccionados.value.find(h => h.id === hermanoId)
  if (hermano && hermano.conceptos[conceptoIndex]) {
    hermano.conceptos[conceptoIndex].concepto_id = conceptoId
    hermano.conceptos[conceptoIndex].concepto = concepto
    if (concepto) {
      hermano.conceptos[conceptoIndex].precio_unitario = concepto.precio || 0
    }
    console.log('✏️ Concepto actualizado:', hermano.conceptos[conceptoIndex])
    actualizarDatos()
  }
}

const eliminarConceptoIndividual = (hermanoId: string, conceptoIndex: number) => {
  const hermano = hermanosSeleccionados.value.find(h => h.id === hermanoId)
  if (hermano) {
    hermano.conceptos.splice(conceptoIndex, 1)
    console.log('🗑️ Concepto individual eliminado')
    actualizarDatos()
  }
}

const editarHermano = (hermanoId: string) => {
  const hermano = hermanosSeleccionados.value.find(h => h.id === hermanoId)
  if (hermano) {
    hermanoEditando.value = hermano
    // Crear copia temporal de los conceptos para edición
    conceptosTemporales.value = hermano.conceptos.map((concepto: any) => ({
      ...concepto
    }))
    mostrarModalIndividual.value = true
  }
}

const agregarConceptoEnModal = () => {
  conceptosTemporales.value.push({
    concepto_id: '',
    concepto: null,
    cantidad: 1,
    precio_unitario: 0,
    observacion: ''
  })
}

const actualizarPrecioConcepto = (index: number, event: Event) => {
  const target = event.target as HTMLSelectElement
  const conceptoId = target.value
  const concepto = conceptos.value.find(c => c.id === conceptoId)
  
  if (concepto && conceptosTemporales.value[index]) {
    conceptosTemporales.value[index].concepto = concepto
    conceptosTemporales.value[index].precio_unitario = concepto.precio || 0
  }
}

const eliminarConceptoTemporal = (index: number) => {
  conceptosTemporales.value.splice(index, 1)
}

const guardarConceptosIndividuales = () => {
  if (!hermanoEditando.value) return

  // Actualizar los conceptos del hermano con los temporales
  const hermano = hermanosSeleccionados.value.find(h => h.id === hermanoEditando.value.id)
  if (hermano) {
    hermano.conceptos = [...conceptosTemporales.value]
    console.log('💾 Conceptos individuales guardados para:', hermano.nombres)
    cerrarModalIndividual()
    actualizarDatos()
  }
}

const limpiarTodosConceptos = () => {
  if (confirm('¿Está seguro de que desea limpiar todos los conceptos de todos los hermanos?')) {
    hermanosSeleccionados.value.forEach(hermano => {
      hermano.conceptos = []
    })
    console.log('🧹 Todos los conceptos limpiados')
    actualizarDatos()
  }
}

const cerrarModalGeneral = () => {
  mostrarModalGeneral.value = false
  conceptoGeneralSeleccionado.value = ''
  precioGeneral.value = 0
}

const cerrarModalIndividual = () => {
  mostrarModalIndividual.value = false
  hermanoEditando.value = null
  conceptosTemporales.value = []
}

const calcularTotalConcepto = (concepto: any) => {
  const cantidad = concepto.cantidad || 1
  const precio = concepto.precio_unitario || 0
  return cantidad * precio
}

const calcularTotalHermano = (hermano: any) => {
  return hermano.conceptos.reduce((total: number, concepto: any) => {
    return total + calcularTotalConcepto(concepto)
  }, 0)
}

const formatearMoneda = (valor: any) => {
  try {
    const simbolos: { [key: string]: string } = {
      'PEN': 'S/',
      'USD': '$',
      'EUR': '€'
    }
    
    let numero = 0
    if (valor !== null && valor !== undefined) {
      numero = typeof valor === 'number' ? valor : parseFloat(valor) || 0
    }
    
    return `${simbolos[props.moneda] || 'S/'} ${numero.toFixed(2)}`
  } catch (error) {
    console.error('Error al formatear moneda:', error, valor)
    return `${props.moneda === 'USD' ? '$' : 'S/'} 0.00`
  }
}

const formatearNumero = (valor: any) => {
  try {
    let numero = 0
    if (valor !== null && valor !== undefined) {
      numero = typeof valor === 'number' ? valor : parseFloat(valor) || 0
    }
    return numero.toFixed(2)
  } catch (error) {
    console.error('Error al formatear número:', error, valor)
    return '0.00'
  }
}

const getIniciales = (hermano: any) => {
  if (!hermano) return '??'
  const nombres = hermano.nombres || ''
  const apellidos = hermano.apellidos || ''
  
  if (nombres && apellidos) {
    return `${nombres.charAt(0)}${apellidos.charAt(0)}`.toUpperCase()
  } else if (nombres) {
    return nombres.substring(0, 2).toUpperCase()
  }
  return '??'
}

const actualizarDatos = () => {
  // Transformar la estructura de hermanos_detalles a detalles_por_hermano
  const detallesPorHermano = hermanosSeleccionados.value.map(hermano => ({
    hermano: {
      id: hermano.id,
      codigo_hermano: hermano.codigo_hermano,
      nombres: hermano.nombres,
      apellidos: hermano.apellidos,
      numero_documento: hermano.numero_documento,
      telefono: hermano.telefono,
      celular: hermano.celular,
      email: hermano.email,
      cuadrilla_nombre: hermano.cuadrilla_nombre,
      estado_actual: hermano.estado_actual,
      categoria_nombre: hermano.categoria_nombre
    },
    conceptos: hermano.conceptos.map((concepto: any) => ({
      ...concepto,
      total: calcularTotalConcepto(concepto)
    }))
  }))

  const datosDetalle = {
    hermanos_detalles: detallesPorHermano,
    detalles_por_hermano: obtenerDetallesPorHermano(),
    subtotal: subtotal.value,
    total: total.value,
    subtotal_soles: subtotalSoles.value,
    total_soles: totalSoles.value,
    concepto_general: obtenerConceptoGeneral()
  }
  
  // 🚨 DEBUG CRÍTICO - Ver qué se está enviando
  console.log('🚀 Paso3 - ENVIANDO datos:')
  
  emit('entregar-datos-paso4', datosDetalle)
}

// Método para obtener concepto general (simplificado)
const obtenerConceptoGeneral = () => {
  // Si todos los hermanos tienen exactamente el mismo concepto, considerarlo como general
  if (hermanosSeleccionados.value.length === 0) return null
  
  const primerHermano = hermanosSeleccionados.value[0]
  if (primerHermano.conceptos.length === 0) return null
  
  const primerConcepto = primerHermano.conceptos[0]
  
  // Verificar si todos los hermanos tienen el mismo concepto
  const todosMismoConcepto = hermanosSeleccionados.value.every(hermano => 
    hermano.conceptos.length === 1 && 
    hermano.conceptos[0].concepto_id === primerConcepto.concepto_id &&
    hermano.conceptos[0].precio_unitario === primerConcepto.precio_unitario
  )
  
  if (todosMismoConcepto) {
    return {
      concepto_id: primerConcepto.concepto_id,
      concepto: primerConcepto.concepto,
      precio_unitario: primerConcepto.precio_unitario,
      cantidad: 1,
      observacion: 'Concepto aplicado a todos los hermanos'
    }
  }
  
  return null
}

// NUEVO: Método para transformar a la estructura que espera el Paso 4
const obtenerDetallesPorHermano = () => {
  return hermanosSeleccionados.value.map(hermano => ({
    hermano: {
      id: hermano.id,
      nombres: hermano.nombres,
      apellidos: hermano.apellidos,
      numero_documento: hermano.numero_documento,
      codigo_hermano: hermano.codigo_hermano
    },
    conceptos: hermano.conceptos.map((concepto: any) => ({
      ...concepto,
      total: calcularTotalConcepto(concepto)
    }))
  }))
}

const siguiente = () => {
  if (!puedeAvanzar.value) {
    alert('Debe asignar al menos un concepto a algún hermano para continuar')
    return
  }
  
  console.log('➡️ Paso 3 - Preparando datos para Paso 4...')
  
  // Obtener los datos completos para enviar al Paso 4
  const datosParaPaso4 = obtenerDatosParaPaso4()
  console.log('📤 Paso 3 - Entregando datos para Paso 4:', datosParaPaso4)
  
  // 1. PRIMERO enviar los datos al Paso 4
  emit('entregar-datos-paso4', datosParaPaso4)
  
  // 2. LUEGO navegar al siguiente paso
  console.log('🚀 Navegando al Paso 4...')
  emit('siguiente')
}

// MODIFICADO: Método para obtener datos para Paso 4
const obtenerDatosParaPaso4 = () => {
  const detallesPorHermano = hermanosSeleccionados.value.map(hermano => ({
    hermano: {
      id: hermano.id,
      codigo_hermano: hermano.codigo_hermano,
      nombres: hermano.nombres,
      apellidos: hermano.apellidos,
      numero_documento: hermano.numero_documento,
      telefono: hermano.telefono,
      celular: hermano.celular,
      email: hermano.email,
      cuadrilla_nombre: hermano.cuadrilla_nombre,
      estado_actual: hermano.estado_actual,
      categoria_nombre: hermano.categoria_nombre
    },
    conceptos: hermano.conceptos.map((concepto: any) => ({
      ...concepto,
      total: calcularTotalConcepto(concepto)
    }))
  }))

  return {
    concepto_general: obtenerConceptoGeneral(),
    detalles_por_hermano: detallesPorHermano, // CORREGIDO: usar detallesPorHermano, no obtenerConceptoGeneral()
    subtotal: subtotal.value,
    total: total.value,
    subtotal_soles: subtotalSoles.value,
    total_soles: totalSoles.value
  }
}
// Lifecycle
onMounted(() => {
  console.log('🚀 Paso3DetalleVenta montado')
  console.log('📥 Props recibidos:', {
    datosIniciales: props.datosIniciales,
    hermanosGrupo: props.hermanosGrupo,
    moneda: props.moneda,
    tipoCambioVenta: props.tipoCambioVenta
  })
  
  cargarConceptos().then(() => {
    // Inicializar después de cargar conceptos
    inicializarHermanosSeleccionados()
  })
})

// Watch para datos iniciales - MODIFICADO
watch(() => props.datosIniciales, (nuevosDatos) => {
  console.log('📥 Datos iniciales actualizados:', nuevosDatos)
  if (nuevosDatos?.hermanos_detalles) {
    inicializarHermanosSeleccionados()
  }
}, { deep: true })
</script>