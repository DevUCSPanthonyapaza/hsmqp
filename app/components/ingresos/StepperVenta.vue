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
        @solicitar-aprobacion="manejarSolicitudAprobacion"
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
        @entregar-datos-paso4="recibirDatosPaso4"
      />

      <!-- Paso 4: Resumen -->
      <Paso4Resumen
        v-if="pasoActual === 3"
        :datos-iniciales="datosResumen"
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
        :total="datosPaso4Recibidos?.total"
        :moneda="datosVenta.paso2.moneda"
        :hermanos-actualizados="ingresoCreado?.hermanos_actualizados || 0"
        :codigo="receptorCodigo"
        :dni="receptorDocumento"
        :nombre="receptorNombre"
        :direccion="receptorDireccion"
        :detalles="datosPaso4Recibidos?.detalles_por_hermano"
        @nueva-venta="reiniciar"
        @ir-ingresos="irAIngresos"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed } from 'vue'
import { useRouter } from 'vue-router'
import Paso1TipoDocumento from './Paso1TipoDocumento.vue'
import Paso2Configuracion from './Paso2Configuracion.vue'
import Paso3DetalleVenta from './Paso3DetalleVenta.vue'
import Paso4Resumen from './Paso4Resumen.vue'
import Paso5Exito from './Paso5Exito.vue'

const router = useRouter()

const emit = defineEmits(['paso-cambiado', 'venta-finalizada', 'cancelar', 'solicitar-aprobacion'])

const pasos = [
  { titulo: 'Documento' },
  { titulo: 'Configuración' },
  { titulo: 'Detalle' },
  { titulo: 'Resumen' },
  { titulo: 'Finalizado' }
]

const pasoActual = ref(0)
const ingresoCreado = ref<any>(null)
const requiereAprobacion = ref(false)
const datosPaso4Recibidos = ref<any>(null)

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
    hermanos_ids: [] as string[],
    hermanos_detalles: [] as any[],
    requiere_aprobacion: false,
    justificacion_aprobacion: ''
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
    concepto_general: null as any,
    detalles_por_hermano: [] as any[],
    subtotal: 0,
    total: 0,
    subtotal_soles: 0,
    total_soles: 0,
    aplicaIGV: true
  }
})

// Datos auxiliares
const tiposDocumento = ref<any[]>([])
const metodosPago = ref<any[]>([])
const hermanos = ref<any[]>([])

// Computed - CORREGIDO para datos coherentes
const hermanosGrupo = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'grupo') {
    return datosVenta.value.paso1.hermanos_detalles || []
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

// Computed properties para datos del receptor - CORREGIDOS
const receptorNombre = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'hermano') {
    const hermano = datosVenta.value.paso1.hermanos_detalles?.[0]
    if (hermano) {
      return `${hermano.nombres} ${hermano.apellidos || ''}`
    }
  } else if (datosVenta.value.paso1.tipo_receptor === 'grupo') {
    const cantidad = datosVenta.value.paso1.hermanos_detalles?.length || 0
    return `Grupo de ${cantidad} hermano(s)`
  }
  
  return datosVenta.value.paso1.receptor_nombre || 'Sin nombre'
})

const receptorDocumento = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'hermano') {
    const hermano = datosVenta.value.paso1.hermanos_detalles?.[0]
    if (hermano) {
      return hermano.numero_documento || hermano.dni || ''
    }
  } else if (datosVenta.value.paso1.tipo_receptor === 'grupo') {
    const primerHermano = datosVenta.value.paso1.hermanos_detalles?.[0]
    return primerHermano?.numero_documento || 'Varios documentos'
  }
  return datosVenta.value.paso1.receptor_numero_documento || ''
})

const receptorCodigo = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'hermano') {
    const hermano = datosVenta.value.paso1.hermanos_detalles?.[0]
    return hermano?.codigo_hermano || hermano?.codigo || ''
  }
  return ''
})

const receptorTelefono = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'hermano') {
    const hermano = datosVenta.value.paso1.hermanos_detalles?.[0]
    return hermano?.celular || hermano?.telefono || ''
  }
  return ''
})

const receptorEmail = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'hermano') {
    const hermano = datosVenta.value.paso1.hermanos_detalles?.[0]
    return hermano?.email || ''
  }
  return ''
})

const receptorDireccion = computed(() => {
  if (datosVenta.value.paso1.tipo_receptor === 'hermano') {
    const hermano = datosVenta.value.paso1.hermanos_detalles?.[0]
    return hermano?.direccion || ''
  }
  return ''
})

// NUEVO: Datos para el resumen
const datosResumen = computed(() => {
  return {
    ...datosVenta.value.paso1,
    ...datosVenta.value.paso2,
    ...datosPaso4Recibidos.value,
    tipo_documento_nombre: tipoDocumentoNombre.value,
    metodo_pago_nombre: metodoPagoNombre.value,
    receptor_nombre: receptorNombre.value,
    receptor_documento: receptorDocumento.value,
    receptor_codigo: receptorCodigo.value,
    receptor_telefono: receptorTelefono.value,
    receptor_email: receptorEmail.value,
    receptor_direccion: receptorDireccion.value,
    hermanos_grupo: hermanosGrupo.value
  }
})

// Métodos
const actualizarDatosPaso1 = async (datos: any) => {
  datosVenta.value.paso1 = { ...datosVenta.value.paso1, ...datos }
  requiereAprobacion.value = datos.requiere_aprobacion || false
  
  // Cargar catálogos si no están cargados
  if (tiposDocumento.value.length === 0) {
    await cargarTiposDocumento()
  }
}

const actualizarDatosPaso2 = async (datos: any) => {
  datosVenta.value.paso2 = { ...datosVenta.value.paso2, ...datos }
  
  // Cargar métodos de pago si no están cargados
  if (metodosPago.value.length === 0) {
    await cargarMetodosPago()
  }
}

// Método para recibir datos del Paso 3
const recibirDatosPaso4 = (datos: any) => {
  console.log('🎯 Stepper - RECIBIENDO datos del Paso 3 para Paso 4:', datos)
  datosPaso4Recibidos.value = datos
  
  // También actualizar datosVenta.paso3
  datosVenta.value.paso3 = { ...datosVenta.value.paso3, ...datos }
}

const siguientePaso = () => {
  if (pasoActual.value < pasos.length - 1) {
    pasoActual.value++
    emit('paso-cambiado', pasoActual.value)
  }
}

const anteriorPaso = () => {
  if (pasoActual.value > 0) {
    pasoActual.value--
    emit('paso-cambiado', pasoActual.value)
  }
}

const manejarSolicitudAprobacion = (solicitud: any) => {
  emit('solicitar-aprobacion', solicitud)
  reiniciar()
}

const procesarVenta = async () => {
  try {
    // Si requiere aprobación, enviar solicitud en lugar de procesar venta
    if (requiereAprobacion.value) {
      const solicitud = {
        tipo_documento_id: datosVenta.value.paso1.tipo_documento_id,
        tipo_receptor: datosVenta.value.paso1.tipo_receptor,
        receptor_id: datosVenta.value.paso1.receptor_id,
        receptor_nombre: receptorNombre.value,
        receptor_documento: receptorDocumento.value,
        tipo_operacion: datosVenta.value.paso2.tipo_operacion,
        total: datosPaso4Recibidos.value?.total || datosVenta.value.paso3.total,
        moneda: datosVenta.value.paso2.moneda,
        justificacion: datosVenta.value.paso1.justificacion_aprobacion,
        fecha_solicitud: new Date().toISOString(),
        hermanos: datosVenta.value.paso1.hermanos_detalles,
        concepto_general: datosPaso4Recibidos.value?.concepto_general,
        detalles_por_hermano: datosPaso4Recibidos.value?.detalles_por_hermano
      }
      
      emit('solicitar-aprobacion', solicitud)
      return
    }

    // Preparar datos para enviar al backend (venta normal)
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
      hermanos_detalles: datosVenta.value.paso1.hermanos_detalles,
      
      // Paso 2
      fecha_emision: datosVenta.value.paso2.fecha_emision,
      metodo_pago_id: datosVenta.value.paso2.metodo_pago_id,
      tipo_pago: datosVenta.value.paso2.tipo_pago,
      tipo_operacion: datosVenta.value.paso2.tipo_operacion,
      moneda: datosVenta.value.paso2.moneda,
      tipo_cambio_compra: datosVenta.value.paso2.tipo_cambio_compra,
      tipo_cambio_venta: datosVenta.value.paso2.tipo_cambio_venta,
      observaciones: datosVenta.value.paso2.observaciones,
      
      // Paso 3 - Usar datos recibidos directamente del Paso 3
      concepto_general: datosPaso4Recibidos.value?.concepto_general,
      detalles_por_hermano: datosPaso4Recibidos.value?.detalles_por_hermano,
      subtotal: datosPaso4Recibidos.value?.subtotal,
      total: datosPaso4Recibidos.value?.total,
      subtotal_soles: datosPaso4Recibidos.value?.subtotal_soles,
      total_soles: datosPaso4Recibidos.value?.total_soles,
      aplicaIGV: datosVenta.value.paso3.aplicaIGV
    }

    console.log('📤 Enviando datos al backend:', ventaData)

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

const cargarTiposDocumento = async () => {
  try {
    const response = await $fetch('/api/tipos-documento-ingreso', {
      query: { estado: 1, limit: 100 }
    })
    if (response.success) {
      tiposDocumento.value = response.data
    }
  } catch (error) {
    console.error('Error al cargar tipos de documento:', error)
  }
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

const reiniciar = () => {
  pasoActual.value = 0
  ingresoCreado.value = null
  requiereAprobacion.value = false
  datosPaso4Recibidos.value = null
  datosVenta.value = {
    paso1: {
      tipo_documento_id: '',
      serie: '',
      numero: '',
      tipo_receptor: 'hermano',
      receptor_id: null,
      receptor_tipo_documento: 'DNI',
      receptor_numero_documento: '',
      receptor_nombre: '',
      hermanos_ids: [],
      hermanos_detalles: [],
      requiere_aprobacion: false,
      justificacion_aprobacion: ''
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
      concepto_general: null,
      detalles_por_hermano: [],
      subtotal: 0,
      total: 0,
      subtotal_soles: 0,
      total_soles: 0,
      aplicaIGV: true
    }
  }
  emit('paso-cambiado', 0)
}

const irAIngresos = () => {
  router.push('/ingresos')
}
</script>