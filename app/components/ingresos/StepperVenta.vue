<template>
  <div class="bg-white rounded-lg shadow-lg p-6">
    <!-- Indicador de pasos -->
    <div class="mb-8">
      <div class="flex items-center justify-between">
        <div 
          v-for="(paso, index) in pasos" 
          :key="index"
          class="flex items-center"
          :class="{ 'flex-1': index < pasos.length - 1 }"
        >
          <!-- Círculo del paso -->
          <div 
            class="flex items-center justify-center w-10 h-10 rounded-full border-2 text-sm font-medium transition-all"
            :class="{
              'bg-purple-600 border-purple-600 text-white': index <= pasoActual,
              'bg-gray-200 border-gray-300 text-gray-500': index > pasoActual
            }"
          >
            <svg v-if="index < pasoActual" class="w-5 h-5" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
            </svg>
            <span v-else>{{ index + 1 }}</span>
          </div>
          
          <!-- Línea conectora -->
          <div 
            v-if="index < pasos.length - 1"
            class="flex-1 h-0.5 mx-4 transition-all"
            :class="{
              'bg-purple-600': index < pasoActual,
              'bg-gray-300': index >= pasoActual
            }"
          ></div>
        </div>
      </div>
      
      <!-- Títulos de los pasos -->
      <div class="flex justify-between mt-3">
        <div 
          v-for="(paso, index) in pasos" 
          :key="index"
          class="text-xs font-medium text-center transition-colors"
          :class="{
            'text-purple-600': index <= pasoActual,
            'text-gray-500': index > pasoActual
          }"
          style="width: calc(100% / 5)"
        >
          {{ paso.titulo }}
        </div>
      </div>
    </div>

    <!-- Contenido del paso actual -->
    <div class="mt-6">
      <!-- Paso 1: Tipo Documento y Receptor -->
      <Paso1TipoDocumento
        v-if="pasoActual === 0"
        :datos-iniciales="datosVenta.paso1"
        @siguiente="siguientePaso"
        @actualizar-datos="actualizarDatosPaso1"
      />

      <!-- Paso 2: Configuración -->
      <Paso2Configuracion
        v-if="pasoActual === 1"
        :datos-iniciales="datosVenta.paso2"
        @siguiente="siguientePaso"
        @anterior="anteriorPaso"
        @actualizar-datos="actualizarDatosPaso2"
      />

      <!-- Paso 3: Detalle de Venta -->
      <Paso3DetalleVenta
        v-if="pasoActual === 2"
        :datos-iniciales="datosVenta.paso3"
        :moneda="datosVenta.paso2.moneda"
        :tipo-cambio-venta="datosVenta.paso2.tipo_cambio_venta"
        :hermanos-grupo="hermanosGrupo"
        @siguiente="siguientePaso"
        @anterior="anteriorPaso"
        @actualizar-datos="actualizarDatosPaso3"
      />

      <!-- Paso 4: Resumen -->
      <Paso4Resumen
        v-if="pasoActual === 3"
        :tipo-documento="tipoDocumentoNombre"
        :serie="datosVenta.paso1.serie"
        :numero="datosVenta.paso1.numero"
        :fecha-emision="datosVenta.paso2.fecha_emision"
        :metodo-pago="metodoPagoNombre"
        :tipo-pago="datosVenta.paso2.tipo_pago"
        :tipo-operacion="datosVenta.paso2.tipo_operacion"
        :tipo-receptor="datosVenta.paso1.tipo_receptor"
        :receptor-nombre="receptorNombre"
        :receptor-documento="receptorDocumento"
        :receptor-tipo-documento="datosVenta.paso1.receptor_tipo_documento"
        :receptor-codigo="receptorCodigo"
        :receptor-telefono="receptorTelefono"
        :receptor-email="receptorEmail"
        :hermanos-grupo="hermanosGrupo"
        :moneda="datosVenta.paso2.moneda"
        :tipo-cambio-venta="datosVenta.paso2.tipo_cambio_venta"
        :detalles="datosVenta.paso3.detalles"
        :subtotal="datosVenta.paso3.subtotal"
        :igv="datosVenta.paso3.igv"
        :total="datosVenta.paso3.total"
        :subtotal-soles="datosVenta.paso3.subtotal_soles"
        :igv-soles="datosVenta.paso3.igv_soles"
        :total-soles="datosVenta.paso3.total_soles"
        :observaciones="datosVenta.paso2.observaciones"
        @anterior="anteriorPaso"
        @confirmar="procesarVenta"
      />

      <!-- Paso 5: Éxito -->
      <Paso5Exito
        v-if="pasoActual === 4"
        :ingreso-id="ingresoCreado?.id"
        :tipo-documento="tipoDocumentoNombre"
        :serie="datosVenta.paso1.serie"
        :numero="datosVenta.paso1.numero"
        :fecha-emision="datosVenta.paso2.fecha_emision"
        :total="datosVenta.paso3.total"
        :moneda="datosVenta.paso2.moneda"
        :hermanos-actualizados="ingresoCreado?.hermanos_actualizados || 0"
        :codigo="receptorCodigo"
        :dni="receptorDocumento"
        :nombre="receptorNombre"
        :direccion="receptorDireccion"
        :detalles="datosVenta.paso3.detalles"
        :aplica-i-g-v="datosVenta.paso3.aplicaIGV || false"
        @nueva-venta="reiniciar"
        @ir-ingresos="irAIngresos"
      />
    </div>

    <!-- Botones de navegación -->
    <div v-if="pasoActual < 4" class="flex justify-between pt-6 border-t mt-6">
      <button
        v-if="pasoActual > 0"
        @click="pasoAnterior"
        type="button"
        class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500"
      >
        Anterior
      </button>
      <div v-else></div>

      <div class="flex space-x-3">
        <button
          @click="cancelar"
          :disabled="pasoActual === 3 && procesando"
          type="button"
          class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Cancelar
        </button>
        
        <button
          v-if="pasoActual < 3"
          @click="siguientePaso"
          :disabled="!puedeAvanzar"
          type="button"
          class="px-4 py-2 text-sm font-medium text-white bg-purple-600 border border-transparent rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          Siguiente
        </button>

        <button
          v-else-if="pasoActual === 3"
          @click="finalizarVenta"
          :disabled="procesando"
          type="button"
          class="px-4 py-2 text-sm font-medium text-white bg-green-600 border border-transparent rounded-md hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500 disabled:opacity-50 disabled:cursor-not-allowed"
        >
          <span v-if="procesando" class="flex items-center">
            <div class="animate-spin rounded-full h-4 w-4 border-b-2 border-white mr-2"></div>
            Procesando...
          </span>
          <span v-else>Generar Venta</span>
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useMetodosPago } from '~/composables/useMetodosPago'
import Paso1DocumentoReceptor from './pasos/Paso1DocumentoReceptor.vue'
import Paso2FechaMetodoPago from './pasos/Paso2FechaMetodoPago.vue'
import Paso3DetallesVenta from './pasos/Paso3DetallesVenta.vue'
import Paso4Previsualizacion from './pasos/Paso4Previsualizacion.vue'
import Paso5Exito from './pasos/Paso5Exito.vue'

// Tipos
interface Paso {
  titulo: string
  descripcion: string
}

const emit = defineEmits(['paso-cambiado', 'venta-finalizada', 'cancelar'])

const pasos = [
  { titulo: 'Documento' },
  { titulo: 'Configuración' },
  { titulo: 'Detalle' },
  { titulo: 'Resumen' },
  { titulo: 'Finalizado' }
]

const pasoActual = ref(0)
const ingresoCreado = ref<any>(null)

const datosVenta = ref({
  paso1: {
    tipo_documento_id: '',
    serie: '',
    numero: '',
    tipo_receptor: 'hermano',
    receptor_id: null,
    receptor_tipo_documento: 'DNI',
    receptor_numero_documento: '',
    receptor_nombre: '',
    hermanos_ids: [] as string[]
  },
  paso2: {
    fecha_emision: new Date().toISOString().split('T')[0],
    metodo_pago_id: '',
    tipo_pago: 'CONTADO',
    tipo_operacion: 'CUOTA',
    moneda: 'PEN',
    tipo_cambio_compra: 0,
    tipo_cambio_venta: 0,
    observaciones: ''
  },
  paso3: {
    detalles: [] as any[],
    subtotal: 0,
    igv: 0,
    total: 0,
    subtotal_soles: 0,
    igv_soles: 0,
    total_soles: 0,
    aplicaIGV: true
  }
})

// Datos auxiliares
const tiposDocumento = ref<any[]>([])
const metodosPago = ref<any[]>([])
const hermanos = ref<any[]>([])

// Computed
const hermanosGrupo = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'grupo' && datosVenta.value.paso1.hermanos_ids.length > 0) {
    return hermanos.value.filter(h => datosVenta.value.paso1.hermanos_ids.includes(h.id))
  }
  return []
})

const tipoDocumentoNombre = computed(() => {
  const tipo = tiposDocumento.value.find(t => t.id === datosVenta.value.paso1.tipo_documento_id)
  return tipo ? `${tipo.codigo} - ${tipo.nombre}` : ''
})

const metodoPagoNombre = computed(() => {
  const metodo = metodosPago.value.find(m => m.id === datosVenta.value.paso2.metodo_pago_id)
  return metodo?.nombre || ''
})

const receptorNombre = computed(() => {
  console.log('🔍 Calculando receptorNombre:', {
    tipo_receptor: datosVenta.value.paso1.tipo_receptor,
    receptor_id: datosVenta.value.paso1.receptor_id,
    hermanos_length: hermanos.value.length,
    receptor_nombre_directo: datosVenta.value.paso1.receptor_nombre
  })
  
  // Paso 2
  fechaEmision: new Date().toISOString().split('T')[0] || '',
  metodoPago: '',
  tipoOperacion: 'gratuita',
  
  // Fallback al nombre directo
  return datosVenta.value.paso1.receptor_nombre || 'Sin nombre'
})

const receptorDocumento = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'hermano') {
    const hermano = hermanos.value.find(h => h.id === datosVenta.value.paso1.receptor_id)
    if (hermano) {
      // Usar numero_documento en lugar de tipo_documento + numero_documento
      return hermano.numero_documento || hermano.dni || ''
    }
  }
  return datosVenta.value.paso1.receptor_numero_documento || ''
})

const receptorCodigo = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'hermano') {
    const hermano = hermanos.value.find(h => h.id === datosVenta.value.paso1.receptor_id)
    return hermano?.codigo || ''
  }
  return ''
})

const receptorTelefono = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'hermano') {
    const hermano = hermanos.value.find(h => h.id === datosVenta.value.paso1.receptor_id)
    return hermano?.celular || hermano?.telefono || ''
  }
  return ''
})

const receptorEmail = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'hermano') {
    const hermano = hermanos.value.find(h => h.id === datosVenta.value.paso1.receptor_id)
    return hermano?.email || ''
  }
  return ''
})

const receptorDireccion = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'hermano') {
    const hermano = hermanos.value.find(h => h.id === datosVenta.value.paso1.receptor_id)
    return hermano?.direccion || ''
  }
  return ''
})

// Métodos
const actualizarDatosPaso1 = async (datos: any) => {
  datosVenta.value.paso1 = { ...datosVenta.value.paso1, ...datos }
  
  // Cargar catálogos si no están cargados
  if (tiposDocumento.value.length === 0) {
    await cargarTiposDocumento()
  }
  
  // Cargar hermanos si es necesario
  if (datos.hermanos_ids && datos.hermanos_ids.length > 0) {
    await cargarHermanos(datos.hermanos_ids)
  }
}

const actualizarDatosPaso2 = async (datos: any) => {
  datosVenta.value.paso2 = { ...datosVenta.value.paso2, ...datos }
  
  // Cargar métodos de pago si no están cargados
  if (metodosPago.value.length === 0) {
    await cargarMetodosPago()
  }
}

const actualizarDatosPaso3 = (datos: any) => {
  datosVenta.value.paso3 = { ...datosVenta.value.paso3, ...datos }
}

const siguientePaso = () => {
  if (pasoActual.value >= 4) return
  if (puedeAvanzar.value && pasoActual.value < pasos.length - 1) {
    pasoActual.value++
    emit('paso-cambiado', pasoActual.value)
  }
}

const pasoAnterior = () => {
  // No permitir retroceder en el paso de éxito
  if (pasoActual.value >= 4) return
  if (pasoActual.value > 0) {
    pasoActual.value--
    emit('paso-cambiado', pasoActual.value)
  }
}

const procesarVenta = async () => {
  try {
    // Preparar datos para enviar al backend
    const ventaData = {
      // Paso 1
      tipo_documento_id: datosVenta.value.paso1.tipo_documento_id,
      serie: datosVenta.value.paso1.serie,
      numero: datosVenta.value.paso1.numero,
      tipo_receptor: datosVenta.value.paso1.tipo_receptor,
      receptor_id: datosVenta.value.paso1.receptor_id,
      receptor_tipo_documento: datosVenta.value.paso1.receptor_tipo_documento,
      receptor_numero_documento: datosVenta.value.paso1.receptor_numero_documento,
      receptor_nombre: datosVenta.value.paso1.receptor_nombre,
      hermanos_ids: datosVenta.value.paso1.hermanos_ids,
      
      // Paso 2
      fecha_emision: datosVenta.value.paso2.fecha_emision,
      metodo_pago_id: datosVenta.value.paso2.metodo_pago_id,
      tipo_pago: datosVenta.value.paso2.tipo_pago,
      tipo_operacion: datosVenta.value.paso2.tipo_operacion,
      moneda: datosVenta.value.paso2.moneda,
      tipo_cambio_compra: datosVenta.value.paso2.tipo_cambio_compra,
      tipo_cambio_venta: datosVenta.value.paso2.tipo_cambio_venta,
      observaciones: datosVenta.value.paso2.observaciones,
      
      // Paso 3
      detalles: datosVenta.value.paso3.detalles.map(d => ({
        concepto_id: d.concepto.id,
        concepto_nombre: d.concepto.nombre,
        cantidad: d.cantidad,
        precio_unitario: d.precio_unitario,
        descuento: d.descuento || 0,
        total: d.total,
        observacion: d.observacion || '',
        hermanos: d.hermanos?.map((h: any) => h.id) || []
      })),
      subtotal: datosVenta.value.paso3.subtotal,
      igv: datosVenta.value.paso3.igv,
      total: datosVenta.value.paso3.total
    }

    const response: any = await $fetch('/api/ingresos', {
      method: 'POST',
      body: ventaData
    })

    if (response.success) {
      ingresoCreado.value = response.data
      siguientePaso()
      emit('venta-finalizada', response.data)
    } else {
      throw new Error(response.message || 'Error al procesar la venta')
    }
  } catch (error: any) {
    console.error('Error al procesar venta:', error)
    alert(error.message || 'Error al procesar la venta. Por favor, intente nuevamente.')
  }
}

const cancelar = () => {
  if (pasoActual.value >= 4) return
  emit('cancelar')
}

const cargarMetodosPago = async () => {
  try {
    const response: any = await $fetch('/api/metodos-pago', {
      query: { activo: 1 }
    })
    if (response.success && response.data) {
      metodosPago.value = response.data
    }
  } catch (error) {
    console.error('Error al cargar métodos de pago:', error)
  }
}

const cargarHermanos = async (ids: string[]) => {
  try {
    const response = await $fetch('/api/hermanos/bulk', {
      method: 'POST',
      body: { ids }
    })
    if (response.success) {
      hermanos.value = response.data
    }
  } catch (error) {
    console.error('Error al cargar hermanos:', error)
  }
}

const reiniciar = () => {
  pasoActual.value = 0
  ingresoCreado.value = null
  datosVenta.value = {
    tipoDocumento: '',
    serie: '',
    numero: '',
    tipoReceptor: '',
    documentoReceptor: '',
    receptor: null,
    tieneBeneficiario: false,
    codigoBeneficiario: '',
    beneficiario: null,
    fechaEmision: new Date().toISOString().split('T')[0] || '',
    metodoPago: '',
    tipoOperacion: 'gratuita',
    detalles: [],
    subtotal: 0,
    igv: 0,
    total: 0,
    txtID_MONEDA: 'PEN',
    tipocambio: 1
  }
  emit('paso-cambiado', 0)
}

const irAIngresos = () => {
  navigateTo('/ingresos')
}
</script>
