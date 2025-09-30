<template>
  <div class="space-y-6">
    <!-- Selector de tipo de nota -->
    <div class="bg-white p-6 rounded-lg shadow">
      <h3 class="text-lg font-medium text-gray-900 mb-4">Generar Nota</h3>
      <div class="flex space-x-4">
        <label class="flex items-center">
          <input
            v-model="tipoNota"
            type="radio"
            value="credito"
            class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300"
          />
          <span class="ml-2 text-sm font-medium text-gray-700">Nota de Crédito</span>
        </label>
        <label class="flex items-center">
          <input
            v-model="tipoNota"
            type="radio"
            value="debito"
            class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300"
          />
          <span class="ml-2 text-sm font-medium text-gray-700">Nota de Débito</span>
        </label>
      </div>
    </div>

    <!-- Información de la venta original -->
    <div v-if="ventaOriginal" class="bg-gray-50 p-4 rounded-lg">
      <h4 class="text-sm font-medium text-gray-900 mb-2">Venta Original</h4>
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4 text-sm">
        <div>
          <span class="text-gray-600">Documento:</span>
          <span class="ml-2 font-medium">{{ ventaOriginal.txtSERIE }}-{{ ventaOriginal.txtNUMERO }}</span>
        </div>
        <div>
          <span class="text-gray-600">Cliente:</span>
          <span class="ml-2 font-medium">{{ ventaOriginal.cliente?.nombre_razon_social }}</span>
        </div>
        <div>
          <span class="text-gray-600">Total:</span>
          <span class="ml-2 font-medium">S/ {{ ventaOriginal.txtTOTAL?.toFixed(2) }}</span>
        </div>
      </div>
    </div>

    <!-- Formulario de la nota -->
    <div class="bg-white p-6 rounded-lg shadow">
      <h3 class="text-lg font-medium text-gray-900 mb-4">
        {{ tipoNota === 'credito' ? 'Nota de Crédito' : 'Nota de Débito' }}
      </h3>
      
      <!-- Motivo -->
      <div class="mb-4">
        <label class="block text-sm font-medium text-gray-700 mb-1">
          Motivo *
        </label>
        <select
          v-model="formulario.motivo"
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          required
        >
          <option value="">Seleccionar motivo</option>
          <template v-if="tipoNota === 'credito'">
            <option value="ANULACION">Anulación de la operación</option>
            <option value="ANULACION_POR_ERROR_RUC">Anulación por error en el RUC</option>
            <option value="CORRECCION_POR_ERROR_DESCRIPCION">Corrección por error en la descripción</option>
            <option value="DESCUENTO_GLOBAL">Descuento global</option>
            <option value="DESCUENTO_POR_ITEM">Descuento por ítem</option>
            <option value="DEVOLUCION_TOTAL">Devolución total</option>
            <option value="DEVOLUCION_PARCIAL">Devolución parcial</option>
            <option value="BONIFICACION">Bonificación</option>
            <option value="DISMINUCION_EN_EL_VALOR">Disminución en el valor</option>
            <option value="OTROS_CONCEPTOS">Otros conceptos</option>
          </template>
          <template v-else>
            <option value="INTERES_POR_MORA">Interés por mora</option>
            <option value="AUMENTO_EN_EL_VALOR">Aumento en el valor</option>
            <option value="PENALIDADES_OTROS_CONCEPTOS">Penalidades / otros conceptos</option>
            <option value="CORRECCION_POR_ERROR_DESCRIPCION">Corrección por error en la descripción</option>
            <option value="CORRECCION_POR_ERROR_RUC">Corrección por error en el RUC</option>
            <option value="OTROS_CONCEPTOS">Otros conceptos</option>
          </template>
        </select>
      </div>

      <!-- Observaciones -->
      <div class="mb-6">
        <label class="block text-sm font-medium text-gray-700 mb-1">
          Observaciones
        </label>
        <textarea
          v-model="formulario.observaciones"
          rows="3"
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          placeholder="Observaciones adicionales..."
        ></textarea>
      </div>

      <!-- Detalles -->
      <div class="mb-6">
        <div class="flex justify-between items-center mb-4">
          <h4 class="text-md font-medium text-gray-900">Detalles</h4>
          <button
            @click="agregarDetalle"
            type="button"
            class="bg-blue-600 hover:bg-blue-700 text-white px-3 py-1 rounded-md text-sm font-medium transition-colors"
          >
            Agregar Detalle
          </button>
        </div>

        <div v-if="formulario.detalles.length === 0" class="text-center py-8 text-gray-500">
          No hay detalles agregados
        </div>

        <div v-else class="space-y-4">
          <div
            v-for="(detalle, index) in formulario.detalles"
            :key="index"
            class="border border-gray-200 rounded-lg p-4"
          >
            <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
              <!-- Concepto -->
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">
                  Concepto *
                </label>
                <ConceptoSelector
                  :model-value="detalle.concepto ? [detalle.concepto] : []"
                  @update:model-value="(conceptos: any[]) => actualizarConcepto(index, conceptos[0])"
                />
              </div>

              <!-- Cantidad -->
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">
                  Cantidad *
                </label>
                <input
                  v-model.number="detalle.cantidad"
                  type="number"
                  min="0.01"
                  step="0.01"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  required
                />
              </div>

              <!-- Precio -->
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">
                  Precio *
                </label>
                <input
                  v-model.number="detalle.precio"
                  type="number"
                  min="0.01"
                  step="0.01"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                  required
                />
              </div>

              <!-- Acciones -->
              <div class="flex items-end">
                <button
                  @click="eliminarDetalle(index)"
                  type="button"
                  class="bg-red-600 hover:bg-red-700 text-white px-3 py-2 rounded-md text-sm font-medium transition-colors"
                >
                  Eliminar
                </button>
              </div>
            </div>

            <!-- Subtotal del detalle -->
            <div class="mt-2 text-right">
              <span class="text-sm text-gray-600">
                Subtotal: S/ {{ (detalle.cantidad * detalle.precio || 0).toFixed(2) }}
              </span>
            </div>
          </div>
        </div>
      </div>

      <!-- Totales -->
      <div class="bg-gray-50 p-4 rounded-lg">
        <div class="flex justify-end">
          <div class="w-64">
            <div class="flex justify-between py-1">
              <span class="text-sm text-gray-600">Subtotal:</span>
              <span class="text-sm text-gray-900">S/ {{ subtotal.toFixed(2) }}</span>
            </div>
            <div class="flex justify-between py-1">
              <span class="text-sm text-gray-600">IGV (18%):</span>
              <span class="text-sm text-gray-900">S/ {{ igv.toFixed(2) }}</span>
            </div>
            <div class="flex justify-between py-1 border-t border-gray-200">
              <span class="text-base font-medium text-gray-900">Total:</span>
              <span class="text-base font-medium text-gray-900">S/ {{ total.toFixed(2) }}</span>
            </div>
          </div>
        </div>
      </div>

      <!-- Botones -->
      <div class="flex justify-end space-x-4 mt-6">
        <button
          @click="$emit('cancelar')"
          type="button"
          class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50"
        >
          Cancelar
        </button>
        <button
          @click="generarNota"
          :disabled="!puedeGenerar || generando"
          type="button"
          class="px-4 py-2 text-sm font-medium text-white bg-blue-600 rounded-md hover:bg-blue-700 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          {{ generando ? 'Generando...' : `Generar ${tipoNota === 'credito' ? 'Nota de Crédito' : 'Nota de Débito'}` }}
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import ConceptoSelector from './ConceptoSelector.vue'

// Props
interface Props {
  ventaOriginal?: any
}

const props = defineProps<Props>()

// Emits
const emit = defineEmits<{
  notaGenerada: [nota: any]
  cancelar: []
}>()

// Estado reactivo
const tipoNota = ref<'credito' | 'debito'>('credito')
const generando = ref(false)

const formulario = ref({
  motivo: '',
  observaciones: '',
  detalles: [] as Array<{
    concepto?: any
    nombreproducto?: string
    cantidad: number
    precio: number
    codigoproducto?: string
  }>
})

// Computed
const subtotal = computed(() => {
  return formulario.value.detalles.reduce((sum, detalle) => {
    return sum + (detalle.cantidad * detalle.precio || 0)
  }, 0)
})

const igv = computed(() => subtotal.value * 0.18)
const total = computed(() => subtotal.value + igv.value)

const puedeGenerar = computed(() => {
  return formulario.value.motivo &&
         formulario.value.detalles.length > 0 &&
         formulario.value.detalles.every(d => d.nombreproducto && d.codigoproducto && d.cantidad > 0 && d.precio > 0)
})

// Métodos
const agregarDetalle = () => {
  formulario.value.detalles.push({
    cantidad: 1,
    precio: 0
  })
}

const eliminarDetalle = (index: number) => {
  formulario.value.detalles.splice(index, 1)
}

const actualizarConcepto = (index: number, concepto: any) => {
  if (formulario.value.detalles[index]) {
    formulario.value.detalles[index].concepto = concepto
    formulario.value.detalles[index].nombreproducto = concepto.nombre
    formulario.value.detalles[index].codigoproducto = concepto.codigo
    
    // Si el concepto tiene precio, usarlo como precio inicial
    if (concepto.precio && formulario.value.detalles[index].precio === 0) {
      formulario.value.detalles[index].precio = concepto.precio
    }
  }
}

const generarNota = async () => {
  if (!puedeGenerar.value || !props.ventaOriginal) return

  generando.value = true
  
  try {
    const endpoint = tipoNota.value === 'credito' ? 'nota-credito' : 'nota-debito'
    
    const response = await $fetch(`/api/ventas/${props.ventaOriginal.idventa}/${endpoint}`, {
      method: 'POST',
      body: {
        motivo: formulario.value.motivo,
        observaciones: formulario.value.observaciones,
        detalles: formulario.value.detalles.map(d => ({
          nombreproducto: d.nombreproducto,
          cantidad: d.cantidad,
          precio: d.precio,
          codigoproducto: d.codigoproducto
        }))
      }
    })

    if (response.success) {
      emit('notaGenerada', (response as any).data)
    } else {
      console.error('Error al generar nota:', response.message)
      // Aquí podrías mostrar un toast o notificación de error
    }
  } catch (error) {
    console.error('Error al generar nota:', error)
    // Aquí podrías mostrar un toast o notificación de error
  } finally {
    generando.value = false
  }
}

// Limpiar formulario cuando cambia el tipo de nota
watch(tipoNota, () => {
  formulario.value.motivo = ''
  formulario.value.observaciones = ''
  formulario.value.detalles = []
})
</script>