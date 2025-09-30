<template>
  <div class="max-w-6xl mx-auto p-6 bg-white rounded-lg shadow-lg">
    <div class="mb-6">
      <h2 class="text-2xl font-bold text-gray-900 mb-2">
        {{ esEdicion ? 'Editar Venta' : 'Nueva Venta' }}
      </h2>
      <p class="text-gray-600">
        {{ esEdicion ? 'Modifica los datos de la venta' : 'Completa los datos para crear una nueva venta' }}
      </p>
    </div>

    <form @submit.prevent="guardarVenta" class="space-y-6">
      <!-- Información del documento -->
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4 p-4 bg-gray-50 rounded-lg">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Tipo de Documento *
          </label>
          <select
            v-model="venta.txtID_TIPO_DOCUMENTO"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Seleccionar...</option>
            <option value="BOLETA">Boleta de Venta</option>
            <option value="FACTURA">Factura</option>
            <option value="NOTA_CREDITO">Nota de Crédito</option>
            <option value="NOTA_DEBITO">Nota de Débito</option>
          </select>
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Serie *
          </label>
          <input
            v-model="serieNumero.serie"
            type="text"
            required
            maxlength="4"
            placeholder="B001, F001, etc."
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Número *
          </label>
          <input
            v-model="serieNumero.numero"
            type="text"
            required
            maxlength="8"
            placeholder="00000001"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
      </div>

      <!-- Fecha de emisión -->
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Fecha de Emisión *
          </label>
          <input
            v-model="venta.txtFECHA_DOCUMENTO"
            type="date"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Fecha de Vencimiento
          </label>
          <input
            v-model="fechaVencimiento"
            type="date"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
      </div>

      <!-- Selector de cliente -->
      <div>
        <h3 class="text-lg font-medium text-gray-900 mb-3">Cliente</h3>
        <ClienteSelector v-model="clienteSeleccionado" />
      </div>

      <!-- Selector de conceptos -->
      <div>
        <h3 class="text-lg font-medium text-gray-900 mb-3">Conceptos</h3>
        <ConceptoSelector v-model="conceptosSeleccionados" />
      </div>

      <!-- Observaciones -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-1">
          Observaciones
        </label>
        <textarea
          v-model="observaciones"
          rows="3"
          placeholder="Observaciones adicionales..."
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
        ></textarea>
      </div>

      <!-- Resumen de totales -->
      <div v-if="conceptosSeleccionados.length > 0" class="bg-gray-50 p-4 rounded-lg">
        <h4 class="text-lg font-medium text-gray-900 mb-3">Resumen</h4>
        <div class="space-y-2">
          <div class="flex justify-between">
            <span>Subtotal:</span>
            <span>S/ {{ subtotal.toFixed(2) }}</span>
          </div>
          <div class="flex justify-between">
            <span>IGV (18%):</span>
            <span>S/ {{ igv.toFixed(2) }}</span>
          </div>
          <div class="flex justify-between font-semibold text-lg border-t pt-2">
            <span>Total:</span>
            <span>S/ {{ total.toFixed(2) }}</span>
          </div>
        </div>
      </div>

      <!-- Botones de acción -->
      <div class="flex justify-end space-x-3 pt-6 border-t">
        <button
          type="button"
          @click="cancelar"
          class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
        >
          Cancelar
        </button>
        
        <button
          type="submit"
          :disabled="!puedeGuardar || guardando"
          class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          <span v-if="guardando" class="flex items-center">
            <div class="animate-spin rounded-full h-4 w-4 border-b-2 border-white mr-2"></div>
            Guardando...
          </span>
          <span v-else>
            {{ esEdicion ? 'Actualizar Venta' : 'Crear Venta' }}
          </span>
        </button>
      </div>
    </form>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import type { CrearVentaRequest, TipoDocumento, TipoPago } from '~/shared/types/ingresos'
import ClienteSelector from './ClienteSelector.vue'
import ConceptoSelector from './ConceptoSelector.vue'

// Tipos
interface ConceptoSeleccionado {
  concepto: any
  cantidad: number
  precio_unitario: number
  subtotal: number
}

// Props
interface Props {
  ventaId?: string
  ventaInicial?: any
}

const props = withDefaults(defineProps<Props>(), {
  ventaId: undefined,
  ventaInicial: undefined
})

// Emits
const emit = defineEmits<{
  'venta-guardada': [venta: any]
  'cancelar': []
}>()

// Estado reactivo
const guardando = ref(false)
const clienteSeleccionado = ref<any>(null)
const conceptosSeleccionados = ref<ConceptoSeleccionado[]>([])
const serieNumero = ref({ serie: '', numero: '' })
const fechaVencimiento = ref('')
const observaciones = ref('')

const venta = ref<CrearVentaRequest>({
  idcliente: '',
  idlocal: '1', // Valor por defecto
  txtID_TIPO_DOCUMENTO: 'BOLETA' as TipoDocumento,
  txtID_MONEDA: 'PEN',
  txtFECHA_DOCUMENTO: new Date().toISOString().split('T')[0],
  tipo_pago: 'EFECTIVO' as TipoPago,
  referencia: '',
  detalles: [],
  pagos: []
})

// Computed
const esEdicion = computed(() => !!props.ventaId)

const subtotal = computed(() => {
  return conceptosSeleccionados.value.reduce((sum, item) => {
    const itemSubtotal = item.concepto.afecta_igv ? item.subtotal / 1.18 : item.subtotal
    return sum + itemSubtotal
  }, 0)
})

const igv = computed(() => {
  return conceptosSeleccionados.value.reduce((sum, item) => {
    if (item.concepto.afecta_igv) {
      const baseImponible = item.subtotal / 1.18
      return sum + (baseImponible * 0.18)
    }
    return sum
  }, 0)
})

const total = computed(() => {
  return conceptosSeleccionados.value.reduce((sum, item) => sum + item.subtotal, 0)
})

const puedeGuardar = computed(() => {
  return (
    venta.value.txtID_TIPO_DOCUMENTO &&
    serieNumero.value.serie &&
    serieNumero.value.numero &&
    venta.value.txtFECHA_DOCUMENTO &&
    clienteSeleccionado.value &&
    conceptosSeleccionados.value.length > 0
  )
})

// Watchers
watch(clienteSeleccionado, (nuevoCliente) => {
  if (nuevoCliente) {
    venta.value.idcliente = nuevoCliente.id
  } else {
    venta.value.idcliente = ''
  }
})

watch(conceptosSeleccionados, (nuevosConceptos) => {
  venta.value.detalles = nuevosConceptos.map(item => ({
    unidadmedida: 'UND',
    txtCANTIDAD_ARTICULO: item.cantidad,
    precio: item.precio_unitario,
    tipo: 'PRODUCTO',
    descuento: 0,
    nombreproducto: item.concepto.nombre,
    codigoproducto: item.concepto.codigo
  }))
}, { deep: true })

// Inicializar datos si es edición
watch(() => props.ventaInicial, (ventaInicial) => {
  if (ventaInicial) {
    venta.value.txtID_TIPO_DOCUMENTO = ventaInicial.txtID_TIPO_DOCUMENTO
    venta.value.txtFECHA_DOCUMENTO = ventaInicial.txtFECHA_DOCUMENTO.split('T')[0]
    venta.value.idcliente = ventaInicial.idcliente
    venta.value.tipo_pago = ventaInicial.tipo_pago
    venta.value.referencia = ventaInicial.referencia || ''
    
    serieNumero.value.serie = ventaInicial.txtSERIE || ''
    serieNumero.value.numero = ventaInicial.txtNUMERO || ''
    observaciones.value = ventaInicial.observaciones || ''
    
    clienteSeleccionado.value = ventaInicial.cliente
    
    // Cargar conceptos seleccionados
    if (ventaInicial.detalles) {
      conceptosSeleccionados.value = ventaInicial.detalles.map((detalle: any) => ({
        concepto: {
          id: detalle.id || '',
          codigo: detalle.codigoproducto,
          nombre: detalle.nombreproducto,
          precio: detalle.precio,
          afecta_igv: true
        },
        cantidad: detalle.txtCANTIDAD_ARTICULO,
        precio_unitario: detalle.precio,
        subtotal: detalle.txtCANTIDAD_ARTICULO * detalle.precio
      }))
    }
  }
}, { immediate: true })

// Métodos
const guardarVenta = async () => {
  if (!puedeGuardar.value) return

  guardando.value = true
  try {
    let response
    
    // Preparar datos para envío
    const datosVenta = {
      ...venta.value,
      txtSERIE: serieNumero.value.serie,
      txtNUMERO: serieNumero.value.numero,
      observaciones: observaciones.value
    }

    if (esEdicion.value) {
      // Actualizar venta existente
      response = await $fetch(`/api/ventas/${props.ventaId}`, {
        method: 'PUT' as any,
        body: datosVenta
      })
    } else {
      // Crear nueva venta
      response = await $fetch('/api/ventas', {
        method: 'POST',
        body: datosVenta
      })
    }

    if (response.success) {
      emit('venta-guardada', response.data)
    } else {
      throw new Error(response.message || 'Error al guardar la venta')
    }
  } catch (error: any) {
    console.error('Error al guardar venta:', error)
    // Aquí podrías mostrar un toast o notificación de error
    alert(error.message || 'Error al guardar la venta')
  } finally {
    guardando.value = false
  }
}

const cancelar = () => {
  emit('cancelar')
}
</script>