<template>
  <div class="max-w-6xl mx-auto p-6 bg-white rounded-lg shadow-lg">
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
            class="flex items-center justify-center w-10 h-10 rounded-full border-2 text-sm font-medium"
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
            class="flex-1 h-0.5 mx-4"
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
          class="text-xs font-medium text-center"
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
    <div class="min-h-[400px]">
      <!-- Paso 1: Documento y Receptor -->
      <Paso1DocumentoReceptor
        v-if="pasoActual === 0"
        :datos-venta="datosVenta"
        @actualizar="actualizarDatos"
      />
      
      <!-- Paso 2: Fecha y Método de Pago -->
      <Paso2FechaMetodoPago
        v-else-if="pasoActual === 1"
        :datos-venta="datosVenta"
        @actualizar="actualizarDatos"
      />
      
      <!-- Paso 3: Detalles de Venta -->
      <Paso3DetallesVenta
        v-else-if="pasoActual === 2"
        :datos-venta="datosVenta"
        @actualizar="actualizarDatos"
      />
      
      <!-- Paso 4: Previsualización -->
      <Paso4Previsualizacion
        v-else-if="pasoActual === 3"
        :datos-venta="datosVenta"
        @confirmar="finalizarVenta"
        @regresar="pasoAnterior"
        @cancelar="cancelar"
      />
      
      <!-- Paso 5: Confirmación de Éxito -->
      <Paso5Exito
        v-else-if="pasoActual === 4"
        :datos-venta="datosVenta"
        :venta-id="ventaGeneradaId"
        @nueva-venta="reiniciarVenta"
        @ir-lista="irAListaVentas"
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

interface DatosVenta {
  // Paso 1: Documento y receptor
  tipoDocumento: string
  serie: string
  numero: string
  tipoReceptor: string // '00' = hermano, '6' = ruc, '1' = dni
  documentoReceptor: string
  receptor: any
  tieneBeneficiario?: boolean
  codigoBeneficiario?: string
  beneficiario?: any
  
  // Paso 2: Fecha y método de pago
  fechaEmision: string
  metodoPago: string
  tipoOperacion: string // 'grabada' | 'gratuita'
  
  // Paso 3: Detalles
  detalles: any[]
  subtotal: number
  igv: number
  total: number
  txtID_MONEDA: string
  tipocambio: number
  
  // Paso 4: Previsualización (solo lectura)
  // Paso 5: Confirmación (solo lectura)
}

// Props
interface Props {
  ventaInicial?: any
}

const props = withDefaults(defineProps<Props>(), {
  ventaInicial: () => null
})

// Emits
const emit = defineEmits<{
  'venta-creada': [venta: any]
  'cancelar': []
}>()

// Estado reactivo
const pasoActual = ref(0)
const procesando = ref(false)

// Composables
const { metodosPago, obtenerMetodosPago } = useMetodosPago()

const pasos: Paso[] = [
  {
    titulo: 'Documento y Receptor',
    descripcion: 'Selecciona el tipo de documento y el receptor'
  },
  {
    titulo: 'Fecha y Método de Pago',
    descripcion: 'Configura la fecha de emisión y método de pago'
  },
  {
    titulo: 'Detalles de Venta',
    descripcion: 'Agrega los conceptos y cantidades'
  },
  {
    titulo: 'Previsualización',
    descripcion: 'Revisa todos los datos antes de generar'
  },
  {
    titulo: 'Confirmación',
    descripcion: 'Venta generada exitosamente'
  }
]

const datosVenta = ref<DatosVenta>({
  // Paso 1
  tipoDocumento: '',
  serie: '',
  numero: '',
  tipoReceptor: '',
  documentoReceptor: '',
  receptor: null,
  tieneBeneficiario: false,
  codigoBeneficiario: '',
  beneficiario: null,
  
  // Paso 2
  fechaEmision: new Date().toISOString().split('T')[0] || '',
  metodoPago: '',
  tipoOperacion: 'gratuita',
  
  // Paso 3
  detalles: [],
  subtotal: 0,
  igv: 0,
  total: 0,
  txtID_MONEDA: 'PEN',
  tipocambio: 1
})

// Computed
const puedeAvanzar = computed(() => {
  switch (pasoActual.value) {
    case 0: // Documento y receptor
      return datosVenta.value.tipoDocumento && 
             datosVenta.value.serie && 
             datosVenta.value.numero && 
             datosVenta.value.tipoReceptor && 
             datosVenta.value.documentoReceptor && 
             datosVenta.value.receptor
    
    case 1: // Fecha y método de pago
      return datosVenta.value.fechaEmision && 
             datosVenta.value.metodoPago && 
             datosVenta.value.tipoOperacion
    
    case 2: // Detalles
      return datosVenta.value.detalles.length > 0
    
    case 3: // Previsualización
      return true
    
    default:
      return false
  }
})

// Métodos
const siguientePaso = () => {
  if (pasoActual.value >= 4) return
  if (puedeAvanzar.value && pasoActual.value < pasos.length - 1) {
    pasoActual.value++
  }
}

const pasoAnterior = () => {
  // No permitir retroceder en el paso de éxito
  if (pasoActual.value >= 4) return
  if (pasoActual.value > 0) {
    pasoActual.value--
  }
}

const finalizarVenta = async () => {
  procesando.value = true
  
  try {
    // Generar ID único para el cliente si no existe
    const clienteId = datosVenta.value.receptor?.id || `cliente_${Date.now()}_${Math.random().toString(36).substr(2, 9)}`
    
    // Obtener el método de pago seleccionado para extraer nombre y código
    const metodoPagoSeleccionado = metodosPago.value.find(m => m.codigo === datosVenta.value.metodoPago)
    
    // Preparar datos para el API siguiendo el esquema esperado por el backend
    const ventaData = {
      // Campos requeridos según el esquema de validación
      idcliente: clienteId,
      txtID_TIPO_DOCUMENTO: datosVenta.value.tipoDocumento === 'BOLETA' ? '03' : 
                           datosVenta.value.tipoDocumento === 'FACTURA' ? '01' : 
                           datosVenta.value.tipoDocumento === 'NOTA_CREDITO' ? '07' : 
                           datosVenta.value.tipoDocumento === 'NOTA_DEBITO' ? '08' : '03',
      txtID_MONEDA: datosVenta.value.txtID_MONEDA,
      tipocambio: datosVenta.value.tipocambio,
      txtFECHA_DOCUMENTO: datosVenta.value.fechaEmision,
      tipo_pago: 'CONTADO',
      
      // Datos del receptor para crear cliente si no existe
      receptor: datosVenta.value.receptor ? {
        tipo_documento: datosVenta.value.tipoReceptor === '00' ? 'CODIGO' : 
                       datosVenta.value.tipoReceptor === '6' ? 'RUC' : 'DNI',
        numero_documento: datosVenta.value.documentoReceptor,
        nombre_razon_social: datosVenta.value.receptor.nombre,
        nombre: datosVenta.value.receptor.nombre,
        direccion: datosVenta.value.receptor.direccion,
        telefono: datosVenta.value.receptor.telefono,
        correo: datosVenta.value.receptor.correo || datosVenta.value.receptor.email
      } : null,
      
      // Detalles según el esquema de validación
      detalles: datosVenta.value.detalles?.map(detalle => ({
        nombreproducto: detalle.concepto?.nombre || detalle.concepto?.descripcion || 'Producto/Servicio',
        codigoproducto: detalle.concepto?.codigo || detalle.concepto?.id || `PROD_${Date.now()}`,
        txtCANTIDAD_ARTICULO: Number(detalle.cantidad),
        precio: Number(detalle.precioUnitario),
        descuento: Number(detalle.descuento || 0),
        unidadmedida: 'UND',
        tipo: 'GRAVADO'
      })) || [],
      
      // Campos opcionales con valores por defecto
      idlocal: '1',
      txtSERIE: datosVenta.value.serie || 'B001',
      txtNUMERO: datosVenta.value.numero || '001',
      tipoOperacion: datosVenta.value.tipoOperacion, // Agregar tipo de operación
      
      // Nuevos campos para método de pago
      metodo_pago: metodoPagoSeleccionado?.nombre || null,
      codigo_metodo_pago: metodoPagoSeleccionado?.codigo || null
    }

    console.log('Enviando datos de venta:', ventaData)

    const response = await $fetch('/api/ventas', {
      method: 'POST',
      body: ventaData
    })

    console.log('Respuesta del servidor:', response)

    if (response.success) {
      // Avanzar al paso de confirmación
      pasoActual.value = 4
      // El API devuelve la venta completa en response.data, que incluye el idventa
      ventaGeneradaId.value = response.data?.idventa || undefined
      console.log('Venta ID asignado:', ventaGeneradaId.value)
      emit('venta-creada', response.data)
    } else {
      throw new Error(response.message || 'Error al crear la venta')
    }
  } catch (error: any) {
    console.error('Error al crear venta:', error)
    
    // Mostrar error más detallado
    let errorMessage = 'Error al crear la venta'
    if (error.data?.message) {
      errorMessage = error.data.message
    } else if (error.message) {
      errorMessage = error.message
    }
    
    alert(errorMessage)
  } finally {
    procesando.value = false
  }
}

const cancelar = () => {
  if (pasoActual.value >= 4) return
  emit('cancelar')
}

// Variables adicionales
const ventaGeneradaId = ref<string | undefined>(undefined)

// Método para actualizar datos desde los componentes hijos
const actualizarDatos = (nuevosdatos: Partial<DatosVenta>) => {
  Object.assign(datosVenta.value, nuevosdatos)
}

// Método para reiniciar la venta
const reiniciarVenta = () => {
  pasoActual.value = 0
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
  ventaGeneradaId.value = undefined
}

// Método para ir a la lista de ventas
const irAListaVentas = () => {
  navigateTo('/ingresos')
}

// Exponer métodos y datos para uso externo
defineExpose({
  datosVenta,
  pasoActual,
  siguientePaso,
  pasoAnterior
})

// Cargar métodos de pago al inicializar el componente
onMounted(async () => {
  await obtenerMetodosPago()
})
</script>