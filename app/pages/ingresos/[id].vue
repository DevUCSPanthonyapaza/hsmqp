<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-purple-100 to-indigo-50 p-6">
    <!-- Header -->
    <div class="max-w-7xl mx-auto mb-6">
      <div class="flex items-center justify-between flex-wrap gap-4">
        <div class="flex items-center space-x-4">
          <NuxtLink
            to="/ingresos"
            class="text-purple-600 hover:text-purple-800 transition-colors"
          >
            <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
            </svg>
          </NuxtLink>
          <div>
            <h1 class="text-2xl md:text-3xl font-bold text-gray-900">
              {{ ingreso?.tipo_documento || 'Ingreso' }}
              <span v-if="editando" class="text-lg text-purple-600 ml-2">(Editando)</span>
            </h1>
            <p class="text-sm md:text-base text-gray-600">
              {{ ingreso?.serie }}-{{ ingreso?.numero }} | {{ formatearFecha(ingreso?.fecha_emision) }}
            </p>
          </div>
        </div>
        
        <div class="flex space-x-2">
          <button
            v-if="!editando"
            @click="activarEdicion"
            class="inline-flex items-center gap-2 px-4 py-2 bg-green-600 hover:bg-green-700 text-white rounded-lg font-medium transition-colors shadow-sm text-sm"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
            </svg>
            Editar
          </button>
          
          <button
            v-if="editando"
            @click="guardarCambios"
            :disabled="guardando"
            class="inline-flex items-center gap-2 px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white rounded-lg font-medium transition-colors shadow-sm text-sm disabled:opacity-50"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
            </svg>
            {{ guardando ? 'Guardando...' : 'Guardar' }}
          </button>
          
          <button
            v-if="editando"
            @click="cancelarEdicion"
            class="inline-flex items-center gap-2 px-4 py-2 bg-gray-600 hover:bg-gray-700 text-white rounded-lg font-medium transition-colors shadow-sm text-sm"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
            Cancelar
          </button>

          <button
            @click="imprimirTicket"
            class="inline-flex items-center gap-2 px-4 py-2 bg-purple-600 hover:bg-purple-700 text-white rounded-lg font-medium transition-colors shadow-sm text-sm"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z" />
            </svg>
            Imprimir
          </button>
        </div>
      </div>
    </div>

    <!-- Loading state -->
    <div v-if="loading" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-12 w-12 border-4 border-purple-600 border-t-transparent"></div>
    </div>

    <!-- Error state -->
    <div v-else-if="error" class="max-w-7xl mx-auto">
      <div class="bg-red-50 border border-red-200 rounded-lg p-6">
        <div class="flex">
          <svg class="w-6 h-6 text-red-400" fill="currentColor" viewBox="0 0 20 20">
            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
          </svg>
          <div class="ml-3">
            <h3 class="text-sm font-medium text-red-800">Error al cargar el ingreso</h3>
            <p class="text-sm text-red-700 mt-1">{{ error }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Contenido principal -->
    <div v-else-if="ingreso" class="max-w-7xl mx-auto">
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <!-- Columna izquierda: Información general -->
        <div class="lg:col-span-2 space-y-6">
          <!-- Información general -->
          <div class="bg-white rounded-xl shadow-sm p-6 border border-purple-100">
            <h2 class="text-xl font-bold text-gray-900 mb-4 flex items-center gap-2">
              <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
              Información General
            </h2>
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Tipo de Documento</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ ingreso.tipo_documento }}</p>
                <select v-else v-model="form.tipo_documento_id" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                  <option value="">Seleccionar tipo</option>
                  <option v-for="tipo in tiposDocumento" :key="tipo.id" :value="tipo.id">
                    {{ tipo.nombre }}
                  </option>
                </select>
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Serie</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ ingreso.serie }}</p>
                <input v-else v-model="form.serie" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Número</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ ingreso.numero }}</p>
                <input v-else v-model="form.numero" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Fecha de Emisión</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ formatearFecha(ingreso.fecha_emision) }}</p>
                <input v-else v-model="form.fecha_emision" type="date" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Método de Pago</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ ingreso.metodo_pago || 'N/A' }}</p>
                <select v-else v-model="form.metodo_pago_id" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                  <option value="">Seleccionar método</option>
                  <option v-for="metodo in metodosPago" :key="metodo.id" :value="metodo.id">
                    {{ metodo.nombre }}
                  </option>
                </select>
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Moneda</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ ingreso.moneda }}</p>
                <select v-else v-model="form.moneda" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                  <option value="PEN">Soles (PEN)</option>
                  <option value="USD">Dólares (USD)</option>
                </select>
              </div>

              <div v-if="ingreso.moneda !== 'PEN' && ingreso.tipo_cambio">
                <label class="block text-sm font-medium text-gray-600 mb-1">Tipo de Cambio</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">S/ {{ formatearNumero(ingreso.tipo_cambio) }}</p>
                <input v-else v-model.number="form.tipo_cambio" type="number" step="0.001" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Aplica IGV</label>
                <span v-if="!editando" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium" :class="ingreso.aplicaIGV ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'">
                  {{ ingreso.aplicaIGV ? 'Sí (18%)' : 'No' }}
                </span>
                <select v-else v-model="form.aplicaIGV" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                  <option :value="true">Sí (18%)</option>
                  <option :value="false">No</option>
                </select>
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Estado</label>
                <span v-if="!editando" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium" :class="{
                  'bg-green-100 text-green-800': ingreso.estado === 1,
                  'bg-red-100 text-red-800': ingreso.estado === 0
                }">
                  {{ ingreso.estado === 1 ? 'Activo' : 'Anulado' }}
                </span>
                <select v-else v-model="form.estado" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                  <option :value="1">Activo</option>
                  <option :value="0">Anulado</option>
                </select>
              </div>
            </div>

            <div class="mt-4 pt-4 border-t border-gray-200">
              <label class="block text-sm font-medium text-gray-600 mb-1">Observaciones</label>
              <p v-if="!editando" class="text-sm text-gray-700">{{ ingreso.observaciones || 'Sin observaciones' }}</p>
              <textarea v-else v-model="form.observaciones" rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500" placeholder="Ingrese observaciones..."></textarea>
            </div>
          </div>

          <!-- Información del receptor -->
          <div v-if="ingreso.receptor" class="bg-white rounded-xl shadow-sm p-6 border border-purple-100">
            <h2 class="text-xl font-bold text-gray-900 mb-4 flex items-center gap-2">
              <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
              </svg>
              Información del {{ ingreso.tipo_receptor === 'hermano' ? 'Hermano' : 'Receptor' }}
            </h2>
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div v-if="ingreso.receptor.codigo">
                <label class="block text-sm font-medium text-gray-600 mb-1">Código</label>
                <p class="text-base font-semibold text-gray-900">{{ ingreso.receptor.codigo }}</p>
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Documento</label>
                <p class="text-base font-semibold text-gray-900">{{ ingreso.receptor.tipo_documento }} {{ ingreso.receptor.numero_documento }}</p>
              </div>
              
              <div class="sm:col-span-2">
                <label class="block text-sm font-medium text-gray-600 mb-1">Nombre Completo</label>
                <p class="text-base font-semibold text-gray-900">{{ ingreso.receptor.nombres }} {{ ingreso.receptor.apellidos }}</p>
              </div>

              <div v-if="ingreso.receptor.direccion" class="sm:col-span-2">
                <label class="block text-sm font-medium text-gray-600 mb-1">Dirección</label>
                <p class="text-sm text-gray-700">{{ ingreso.receptor.direccion }}</p>
              </div>
            </div>
          </div>

          <!-- Detalles / Conceptos -->
          <div class="bg-white rounded-xl shadow-sm p-6 border border-purple-100">
            <h2 class="text-xl font-bold text-gray-900 mb-4 flex items-center gap-2">
              <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01" />
              </svg>
              Detalle de Conceptos
            </h2>

            <div class="overflow-x-auto">
              <table class="min-w-full divide-y divide-gray-200">
                <thead class="bg-purple-50">
                  <tr>
                    <th class="px-3 py-3 text-left text-xs font-medium text-purple-800 uppercase">Concepto</th>
                    <th class="px-3 py-3 text-center text-xs font-medium text-purple-800 uppercase">Cant.</th>
                    <th class="px-3 py-3 text-right text-xs font-medium text-purple-800 uppercase">P. Unit.</th>
                    <th v-if="tieneMultiplesMonedas" class="px-3 py-3 text-right text-xs font-medium text-purple-800 uppercase">T. Cambio</th>
                    <th v-if="tieneMultiplesMonedas" class="px-3 py-3 text-right text-xs font-medium text-purple-800 uppercase">P. Soles</th>
                    <th class="px-3 py-3 text-right text-xs font-medium text-purple-800 uppercase">Desc.</th>
                    <th class="px-3 py-3 text-right text-xs font-medium text-purple-800 uppercase">Subtotal</th>
                    <th v-if="editando" class="px-3 py-3 text-center text-xs font-medium text-purple-800 uppercase">Acciones</th>
                  </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                  <tr v-for="(detalle, index) in ingreso.detalles" :key="index" class="hover:bg-purple-50/50 transition-colors">
                    <td class="px-3 py-3">
                      <div v-if="!editando" class="text-sm font-medium text-gray-900">{{ detalle.concepto_nombre }}</div>
                      <select v-else v-model="detalle.concepto_id" @change="actualizarNombreConcepto(detalle, $event)" class="w-full px-2 py-1 border border-gray-300 rounded text-sm">
                        <option value="">Seleccionar concepto</option>
                        <option v-for="concepto in conceptos" :key="concepto.id" :value="concepto.id">
                          {{ concepto.nombre }}
                        </option>
                      </select>
                      <div v-if="detalle.descripcion" class="text-xs text-gray-500 mt-1">{{ detalle.descripcion }}</div>
                    </td>
                    <td class="px-3 py-3 text-center text-sm text-gray-900">
                      <span v-if="!editando">{{ detalle.cantidad }}</span>
                      <input v-else v-model.number="detalle.cantidad" type="number" min="0" step="0.01" class="w-20 px-2 py-1 border border-gray-300 rounded text-center">
                    </td>
                    <td class="px-3 py-3 text-right text-sm text-gray-900">
                      {{ detalle.moneda }} 
                      <span v-if="!editando">{{ formatearNumero(detalle.precio_unitario) }}</span>
                      <input v-else v-model.number="detalle.precio_unitario" type="number" min="0" step="0.01" class="w-24 px-2 py-1 border border-gray-300 rounded text-right">
                    </td>
                    <td v-if="tieneMultiplesMonedas" class="px-3 py-3 text-right text-sm text-blue-600">
                      <span v-if="detalle.moneda !== 'PEN' && detalle.tipo_cambio">
                        S/ {{ formatearNumero(detalle.tipo_cambio) }}
                      </span>
                      <span v-else class="text-gray-400">-</span>
                    </td>
                    <td v-if="tieneMultiplesMonedas" class="px-3 py-3 text-right text-sm text-blue-600">
                      <span v-if="detalle.moneda !== 'PEN' && detalle.tipo_cambio">
                        S/ {{ formatearNumero(detalle.precio_unitario * detalle.tipo_cambio) }}
                      </span>
                      <span v-else class="text-gray-400">-</span>
                    </td>
                    <td class="px-3 py-3 text-right text-sm text-red-600">
                      <span v-if="!editando">
                        <span v-if="detalle.descuento > 0">- S/ {{ formatearNumero(detalle.descuento) }}</span>
                        <span v-else class="text-gray-400">-</span>
                      </span>
                      <input v-else v-model.number="detalle.descuento" type="number" min="0" step="0.01" class="w-24 px-2 py-1 border border-gray-300 rounded text-right">
                    </td>
                    <td class="px-3 py-3 text-right text-sm font-semibold text-gray-900">
                      S/ {{ formatearNumero(calcularSubtotalDetalle(detalle)) }}
                    </td>
                    <td v-if="editando" class="px-3 py-3 text-center">
                      <button @click="eliminarDetalle(index)" class="text-red-600 hover:text-red-800">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                        </svg>
                      </button>
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>

            <!-- Botón para agregar detalle en modo edición -->
            <div v-if="editando" class="mt-4">
              <button @click="agregarDetalle" class="inline-flex items-center gap-2 px-4 py-2 bg-green-600 hover:bg-green-700 text-white rounded-lg font-medium transition-colors text-sm">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
                </svg>
                Agregar Concepto
              </button>
            </div>

            <!-- Hermanos asociados -->
            <div v-if="ingreso.hermanos && ingreso.hermanos.length > 0" class="mt-6 pt-6 border-t border-gray-200">
              <h3 class="text-sm font-medium text-gray-900 mb-3">Hermanos Asociados</h3>
              <div class="flex flex-wrap gap-2">
                <span v-for="hermano in ingreso.hermanos" :key="hermano.id" class="inline-flex items-center px-3 py-1 rounded-full text-sm bg-purple-100 text-purple-800">
                  {{ hermano.codigo }} - {{ hermano.nombres }} {{ hermano.apellidos }}
                </span>
              </div>
            </div>
          </div>
        </div>

        <!-- Columna derecha: Ticketera y Totales -->
        <div class="space-y-6">
          <!-- Totales -->
          <div class="bg-gradient-to-br from-purple-600 to-indigo-600 rounded-xl shadow-lg p-6 text-white">
            <h2 class="text-lg font-bold mb-4">Resumen de Totales</h2>
            
            <div class="space-y-3">
              <div v-if="ingreso.aplicaIGV" class="flex justify-between text-sm">
                <span>Base Imponible:</span>
                <span class="font-semibold">S/ {{ formatearNumero(calcularBaseImponible()) }}</span>
              </div>
              
              <div v-if="ingreso.aplicaIGV" class="flex justify-between text-sm">
                <span>IGV (18%):</span>
                <span class="font-semibold">S/ {{ formatearNumero(calcularIGV()) }}</span>
              </div>

              <div v-if="!ingreso.aplicaIGV" class="flex justify-between text-sm">
                <span>Subtotal:</span>
                <span class="font-semibold">S/ {{ formatearNumero(ingreso.total_soles) }}</span>
              </div>
              
              <div class="pt-3 border-t border-white/30">
                <div class="flex justify-between items-center">
                  <span class="text-lg font-bold">TOTAL:</span>
                  <span class="text-2xl font-bold">S/ {{ formatearNumero(ingreso.total_soles) }}</span>
                </div>
              </div>

              <div v-if="!ingreso.aplicaIGV" class="text-center text-xs opacity-80 pt-2">
                (Operación sin IGV)
              </div>
            </div>
          </div>

          <!-- Vista previa de Ticketera -->
          <div class="bg-white rounded-xl shadow-sm p-6 border border-purple-100">
            <h2 class="text-lg font-bold text-gray-900 mb-4 text-center">Vista Previa del Ticket</h2>
            <div ref="ticketeraContainer" class="flex justify-center">
              <IngresosTicketeraReciboDetallada
                v-if="ingreso"
                :codigo="ingreso.receptor?.codigo || ''"
                :dni="ingreso.receptor?.numero_documento || ''"
                :nombre="`${ingreso.receptor?.nombres || ''} ${ingreso.receptor?.apellidos || ''}`.trim() || 'N/A'"
                :direccion="ingreso.receptor?.direccion || ''"
                :tipo-documento="ingreso.tipo_documento"
                :serie="ingreso.serie"
                :numero="ingreso.numero"
                :total="ingreso.total_soles"
                :fecha="ingreso.fecha_emision"
                :detalles="formatearDetallesParaTicketera()"
                :aplica-i-g-v="ingreso.aplicaIGV"
              />
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import domtoimage from 'dom-to-image-more'

// Middleware
definePageMeta({
  middleware: ['auth']
})

const route = useRoute()

// Estado
const loading = ref(true)
const error = ref('')
const ingreso = ref<any>(null)
const ticketeraContainer = ref<HTMLElement>()
const editando = ref(false)
const guardando = ref(false)

// Datos para selects
const tiposDocumento = ref<any[]>([])
const metodosPago = ref<any[]>([])
const conceptos = ref<any[]>([]) // Nuevo: para los conceptos de pago

// Formulario de edición
const form = ref({
  tipo_documento_id: '',
  serie: '',
  numero: '',
  fecha_emision: '',
  metodo_pago_id: '',
  moneda: 'PEN',
  tipo_cambio: 1,
  aplicaIGV: true,
  estado: 1,
  observaciones: ''
})

// Función helper para conversión segura
const toNumber = (val: any): number => {
  if (val === undefined || val === null) return 0
  const num = typeof val === 'string' ? parseFloat(val) : val
  return isNaN(num) ? 0 : num
}

// Cargar datos auxiliares
const cargarDatosAuxiliares = async () => {
  try {
    // Cargar tipos de documento - CORREGIDO: usar el endpoint correcto
    const tiposDocResponse: any = await $fetch('/api/tipos-documento-ingreso')
    if (tiposDocResponse.success) {
      tiposDocumento.value = tiposDocResponse.data
    }

    // Cargar métodos de pago
    const metodosPagoResponse: any = await $fetch('/api/metodos-pago')
    if (metodosPagoResponse.success) {
      metodosPago.value = metodosPagoResponse.data
    }

    // Cargar conceptos - NUEVO: para los detalles
    const conceptosResponse: any = await $fetch('/api/conceptos')
    if (conceptosResponse.success) {
      conceptos.value = conceptosResponse.data
    }
  } catch (err) {
    console.error('Error al cargar datos auxiliares:', err)
  }
}

// Cargar datos del ingreso
const cargarIngreso = async () => {
  try {
    loading.value = true
    error.value = ''
    
    const response: any = await $fetch(`/api/ingresos/${route.params.id}`)
    
    if (response.success) {
      // ✅ CONVERTIR TODOS LOS VALORES NUMÉRICOS
      ingreso.value = {
        ...response.data,
        // Convertir valores principales
        total_soles: toNumber(response.data.total_soles),
        subtotal: toNumber(response.data.subtotal),
        igv: toNumber(response.data.igv),
        tipo_cambio: toNumber(response.data.tipo_cambio),
        aplicaIGV: Boolean(response.data.aplicaIGV),
        estado: Number(response.data.estado),
        
        // Convertir detalles
        detalles: (response.data.detalles || []).map((detalle: any) => ({
          ...detalle,
          cantidad: toNumber(detalle.cantidad),
          precio_unitario: toNumber(detalle.precio_unitario),
          descuento: toNumber(detalle.descuento),
          total: toNumber(detalle.total),
          tipo_cambio: toNumber(detalle.tipo_cambio),
          concepto_id: detalle.concepto_id || null // Asegurar que existe concepto_id
        })),
        
        // Convertir hermanos si existen
        hermanos: (response.data.hermanos || []).map((hermano: any) => ({
          ...hermano,
          // Agregar conversiones si hay campos numéricos
        }))
      }
      
      // Inicializar formulario con datos actuales
      Object.assign(form.value, {
        tipo_documento_id: response.data.tipo_documento_id,
        serie: response.data.serie,
        numero: response.data.numero,
        fecha_emision: formatearFechaParaInput(response.data.fecha_emision),
        metodo_pago_id: response.data.metodo_pago_id,
        moneda: response.data.moneda,
        tipo_cambio: toNumber(response.data.tipo_cambio) || 1,
        aplicaIGV: Boolean(response.data.aplicaIGV),
        estado: Number(response.data.estado),
        observaciones: response.data.observaciones || ''
      })
    } else {
      error.value = response.message || 'No se pudo cargar el ingreso'
    }
  } catch (err: any) {
    console.error('Error al cargar ingreso:', err)
    error.value = err.message || 'Error al cargar el ingreso'
  } finally {
    loading.value = false
  }
}

// Computed
const tieneMultiplesMonedas = computed(() => {
  if (!ingreso.value?.detalles) return false
  return ingreso.value.detalles.some((d: any) => d.moneda !== 'PEN')
})

// Métodos
const formatearFecha = (fecha: string) => {
  if (!fecha) return ''
  try {
    // Manejar diferentes formatos de fecha
    const date = new Date(fecha)
    if (isNaN(date.getTime())) {
      // Si es formato YYYY-MM-DD
      const [año, mes, dia] = fecha.split('-')
      return `${dia}/${mes}/${año}`
    }
    return date.toLocaleDateString('es-PE')
  } catch {
    return fecha
  }
}

const formatearFechaParaInput = (fecha: string) => {
  if (!fecha) return ''
  try {
    const date = new Date(fecha)
    if (isNaN(date.getTime())) {
      // Si ya está en formato YYYY-MM-DD
      if (fecha.includes('-')) {
        return fecha
      }
      return ''
    }
    return date.toISOString().split('T')[0]
  } catch {
    return ''
  }
}

const formatearNumero = (numero: number | string | undefined): string => {
  const num = toNumber(numero)
  return num.toFixed(2)
}

const calcularSubtotalDetalle = (detalle: any): number => {
  const cantidad = toNumber(detalle.cantidad)
  const precioUnitario = toNumber(detalle.precio_unitario)
  const descuento = toNumber(detalle.descuento)
  
  const subtotal = (cantidad * precioUnitario) - descuento
  
  // Si no es PEN y tiene tipo de cambio, convertir a soles
  if (detalle.moneda !== 'PEN' && detalle.tipo_cambio) {
    const tipoCambio = toNumber(detalle.tipo_cambio)
    return subtotal * tipoCambio
  }
  return subtotal
}

const calcularBaseImponible = (): number => {
  if (!ingreso.value?.aplicaIGV) return toNumber(ingreso.value?.total_soles)
  return toNumber(ingreso.value.total_soles) / 1.18
}

const calcularIGV = (): number => {
  if (!ingreso.value?.aplicaIGV) return 0
  return toNumber(ingreso.value.total_soles) - calcularBaseImponible()
}

const formatearDetallesParaTicketera = () => {
  if (!ingreso.value?.detalles) return []
  
  return ingreso.value.detalles.map((detalle: any) => ({
    concepto: detalle.concepto_nombre,
    cantidad: toNumber(detalle.cantidad),
    precio: toNumber(detalle.precio_unitario),
    moneda: detalle.moneda,
    tipoCambio: toNumber(detalle.tipo_cambio),
    descuento: toNumber(detalle.descuento),
    total: calcularSubtotalDetalle(detalle)
  }))
}

const actualizarNombreConcepto = (detalle: any, event: Event) => {
  const select = event.target as HTMLSelectElement
  const conceptoId = select.value
  const conceptoSeleccionado = conceptos.value.find(c => c.id == conceptoId)
  
  if (conceptoSeleccionado) {
    detalle.concepto_nombre = conceptoSeleccionado.nombre
    detalle.concepto_id = conceptoId
  }
}

const activarEdicion = () => {
  editando.value = true
}

const cancelarEdicion = () => {
  editando.value = false
  // Recargar datos originales
  cargarIngreso()
}

const guardarCambios = async () => {
  try {
    guardando.value = true
    
    // Validar que el tipo_documento_id existe en los tipos disponibles
    if (form.value.tipo_documento_id && !tiposDocumento.value.find(t => t.id == form.value.tipo_documento_id)) {
      error.value = 'El tipo de documento seleccionado no es válido'
      alert('Error: El tipo de documento seleccionado no es válido')
      guardando.value = false
      return
    }

    // Preparar datos para enviar
    const datosActualizados = {
      ...form.value,
      // Asegurar que los IDs sean números
      tipo_documento_id: form.value.tipo_documento_id ? parseInt(form.value.tipo_documento_id) : null,
      metodo_pago_id: form.value.metodo_pago_id ? parseInt(form.value.metodo_pago_id) : null,
      detalles: ingreso.value.detalles.map((detalle: any) => ({
        ...detalle,
        // Asegurar que los valores numéricos se envíen como números
        cantidad: toNumber(detalle.cantidad),
        precio_unitario: toNumber(detalle.precio_unitario),
        descuento: toNumber(detalle.descuento),
        concepto_id: detalle.concepto_id ? parseInt(detalle.concepto_id) : null
      }))
    }

    console.log('Enviando datos:', datosActualizados)

    const response: any = await $fetch(`/api/ingresos/${route.params.id}`, {
      method: 'PUT',
      body: datosActualizados
    })

    if (response.success) {
      editando.value = false
      await cargarIngreso() // Recargar datos actualizados
      // Mostrar mensaje de éxito
      alert('Cambios guardados correctamente')
    } else {
      error.value = response.message || 'Error al guardar los cambios'
      alert('Error: ' + response.message)
    }
  } catch (err: any) {
    console.error('Error al guardar cambios:', err)
    error.value = err.message || 'Error al guardar los cambios'
    alert('Error: ' + err.message)
  } finally {
    guardando.value = false
  }
}

const agregarDetalle = () => {
  if (!ingreso.value.detalles) {
    ingreso.value.detalles = []
  }
  
  ingreso.value.detalles.push({
    concepto_id: '',
    concepto_nombre: 'Nuevo concepto',
    cantidad: 1,
    precio_unitario: 0,
    moneda: 'PEN',
    descuento: 0,
    descripcion: ''
  })
}

const eliminarDetalle = (index: number) => {
  if (ingreso.value.detalles && ingreso.value.detalles.length > 1) {
    ingreso.value.detalles.splice(index, 1)
  } else {
    alert('Debe haber al menos un detalle')
  }
}

const imprimirTicket = () => {
  window.print()
}

const descargarPDF = async () => {
  if (!ticketeraContainer.value) return
  
  try {
    const ticketera = ticketeraContainer.value.querySelector('.ticketera-container')
    if (!ticketera) return

    const dataUrl = await domtoimage.toPng(ticketera as HTMLElement, {
      quality: 0.95,
      bgcolor: '#ffffff'
    })

    // Crear un link de descarga
    const link = document.createElement('a')
    link.download = `ingreso-${ingreso.value.serie}-${ingreso.value.numero}.png`
    link.href = dataUrl
    link.click()
  } catch (err) {
    console.error('Error al generar PDF:', err)
    alert('Error al generar el archivo de descarga')
  }
}

// Lifecycle
onMounted(async () => {
  await cargarDatosAuxiliares()
  await cargarIngreso()
})
</script>

<style scoped>
@media print {
  .ticketera-container {
    page-break-inside: avoid;
  }
  
  button, .no-print {
    display: none !important;
  }
}
</style>