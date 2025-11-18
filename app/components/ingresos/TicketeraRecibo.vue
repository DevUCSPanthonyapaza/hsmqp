<template>
  <div class="ticketera-container bg-white p-4 max-w-sm mx-auto font-mono text-xs shadow-lg" ref="ticketeraElement">
    <!-- Encabezado -->
    <div class="text-center border-b border-dashed border-gray-400 pb-3 mb-3">
      <h2 class="font-bold text-base uppercase">{{ empresa || 'HERMANDAD SEÑOR DE LOS MILAGROS' }}</h2>
      <p class="text-xs">RUC: 20123456789</p>
      <p class="text-xs">Cercado - Arequipa</p>
      <p class="text-xs">Tel: (01) 427-6441</p>
    </div>

    <!-- Información del documento -->
    <div class="border-b border-dashed border-gray-400 pb-3 mb-3">
      <div class="font-bold text-center mb-2">{{ tipoDocumento || 'COMPROBANTE' }}</div>
      <div class="grid grid-cols-2 gap-2 text-xs">
        <div>
          <span class="font-semibold">SERIE:</span>
          <span class="block">{{ serie }} - {{ numero }}</span>
        </div>
        <div>
          <span class="font-semibold">FECHA:</span>
          <span class="block">{{ formatearFecha(fecha) }}</span>
        </div>
      </div>
    </div>

    <!-- Información del Cliente -->
    <div class="border-b border-dashed border-gray-400 pb-3 mb-3" v-if="nombreCliente">
      <div class="font-bold text-center mb-2">INFORMACIÓN DEL CLIENTE</div>
      <div class="text-xs">
        <div class="mb-1">
          <span class="font-semibold">NOMBRE:</span>
          <span class="block">{{ nombreCliente }}</span>
        </div>
        <div v-if="dniCliente">
          <span class="font-semibold">DOCUMENTO:</span>
          <span class="block">{{ dniCliente }}</span>
        </div>
      </div>
    </div>

    <!-- Detalles por Hermano -->
    <div class="border-b border-dashed border-gray-400 pb-2 mb-2">
      <div class="text-center font-bold mb-2 uppercase">Detalle por Hermano</div>

      <!-- Lista de Hermanos -->
      <div v-for="(hermano, index) in detalles" :key="hermano.id" 
           class="mb-3 pb-2 border-b border-dotted border-gray-300 last:border-0">
        
        <!-- Información del Hermano -->
        <div class="mb-2">
          <div class="font-semibold text-gray-800 text-xs flex justify-between">
            <span>HERMANO {{ index + 1 }}:</span>
            <span class="text-blue-600">{{ hermano.numero_documento }}</span>
          </div>
          <div class="text-xs text-gray-700 mt-1">
            <div class="flex justify-between">
              <span>{{ hermano.nombres }} {{ hermano.id }}</span>
            </div>
            <div class="text-gray-600">
              DNI: {{ hermano.numero_documento }}
            </div>
            <div class="text-gray-600 text-xs">
              Cuadrilla: {{ hermano.cuadrilla_nombre }}
            </div>
          </div>
        </div>

        <!-- Detalles del Concepto -->
        <div v-for="(concepto, conceptoIndex) in hermanosDetalles" :key="conceptoIndex" 
             class="bg-gray-50 p-2 rounded text-xs">
          <div class="grid grid-cols-2 gap-1 mb-1">
            <div class="text-gray-600">Concepto:</div>
            <div class="text-right font-semibold">{{ concepto.concepto?.nombre || 'Cuota' }}</div>
            
            <div class="text-gray-600">Cantidad:</div>
            <div class="text-right">{{ concepto.id }}</div>
            
            <div class="text-gray-600">P. Unitario:</div>
            <div class="text-right">{{ formatearMoneda(concepto.precio_unitario) }}</div>
            
            <div class="text-gray-700 font-semibold">Subtotal:</div>
            <div class="text-right font-semibold text-green-600">
              {{ formatearMoneda(concepto.cantidad * concepto.precio_unitario) }}
            </div>
          </div>
          
          <div v-if="concepto.observacion" class="text-xs text-gray-500 italic mt-1">
            {{ concepto.observacion }}
          </div>
        </div>
      </div>
    </div>

    <!-- Resumen de Totales -->
    <div class="border-b border-dashed border-gray-400 pb-2 mb-2">
      <div class="text-center font-bold mb-2 uppercase">Resumen de Totales</div>
      
      <div class="space-y-2 text-xs">
        <!-- Totales por Hermano -->
        <div v-for="(hermano, index) in hermanosDetalles" :key="'total-' + hermano.id" 
             class="flex justify-between items-center border-b border-dotted border-gray-200 pb-1">
          <div class="text-gray-700">
            <span class="font-semibold">Hno. aasas{{ index + 1 }}:</span>
            <span class="text-xs text-gray-600 ml-1">{{ hermano.numero_documento }} - {{ hermano.nombres }}</span>
          </div>
          <div class="font-semibold text-green-600">
            {{ formatearMoneda(calcularTotalHermano(hermano)) }}
          </div>
        </div>

      </div>
    </div>

    <!-- Totales -->
    <div class="border-b border-dashed border-gray-400 pb-2 mb-2">
      <div class="space-y-1 text-xs">
        <!-- Soles -->
        <div class="grid grid-cols-2 gap-2 mt-2 pt-2 border-t border-gray-300">
          <div class="font-semibold text-gray-700">SUBTOTAL (S/):</div>
          <div class="text-right font-semibold">S/ {{ formatearNumero(totalGeneral) }}</div>
          
          <div v-if="aplicaIGV" class="text-gray-600">Base Imponible (S/):</div>
          <div v-if="aplicaIGV" class="text-right text-gray-600">S/ {{ formatearNumero(baseImponibleSoles) }}</div>
          
          <div v-if="aplicaIGV" class="text-gray-600">IGV 18% (S/):</div>
          <div v-if="aplicaIGV" class="text-right text-gray-600">S/ {{ formatearNumero(igvSoles) }}</div>
          
          <div class="font-bold text-lg text-gray-900">TOTAL (S/):</div>
          <div class="text-right font-bold text-lg text-gray-900">S/ {{ formatearNumero(totalSoles) }}</div>
        </div>
      </div>

      <div v-if="!aplicaIGV" class="text-center text-xs text-gray-600 mt-2">
        (Operación sin IGV - Ley 31556)
      </div>
    </div>

    <!-- Información de pago -->
    <div class="border-b border-dashed border-gray-400 pb-2 mb-2">
      <div class="text-center font-bold mb-1 text-xs">INFORMACIÓN DE PAGO</div>
      <div class="grid grid-cols-2 gap-2 text-xs">
        <div>
          <span class="font-semibold">FORMA DE PAGO:</span>
          <span class="block">EFECTIVO</span>
        </div>
        <div>
          <span class="font-semibold">MONEDA:</span>
          <span class="block">{{ moneda === 'PEN' ? 'SOLES' : moneda }}</span>
        </div>
      </div>
    </div>

    <!-- Pie de página -->
    <div class="text-center">
      <p class="text-xs font-semibold">¡Gracias por su compra!</p>
      <p class="text-xs text-gray-600 mt-1">Representación impresa del comprobante</p>
      <p class="text-xs text-gray-600">Conserve este documento</p>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'


// Props
const props = defineProps({
  empresa: {
    type: String,
    default: 'HERMANDAD SEÑOR DE LOS MILAGROS'
  },
  codigo: {
    type: String,
    default: ''
  },
  dniCliente: {
    type: String,
    default: ''
  },
  nombreCliente: {
    type: String,
    default: ''
  },
  direccion: {
    type: String,
    default: ''
  },
  tipoDocumento: {
    type: String,
    default: 'RECIBO DE INGRESO'
  },
  serie: {
    type: String,
    default: 'R001'
  },
  numero: {
    type: String,
    default: '00000001'
  },
  total: {
    type: [String, Number],
    default: '0.00'
  },
  fecha: {
    type: String,
    default: ''
  },
  detalles: {
    type: Array as () => any[],
    default: () => []
  },
  aplicaIGV: {
    type: Boolean,
    default: true
  },
  moneda: {
    type: String,
    default: 'PEN'
  },
  tipoCambio: {
    type: Number,
    default: 1
  },
  // Nuevas props para la estructura de hermanos
  hermanosDetalles: {
    type: Array as () => any[],
    default: () => []
  },
  conceptoGeneral: {
    type: Object as () => any,
    default: () => ({})
  },
  precioUnitarioGeneral: {
    type: Number,
    default: 0
  }
})

// Referencia para la ticketera
const ticketeraElement = ref<HTMLElement>()

// Computed properties
const totalGeneral = computed(() => {
  if (props.hermanosDetalles && props.hermanosDetalles.length > 0) {
    return props.hermanosDetalles.reduce((total, hermano) => {
      return total + calcularTotalHermano(hermano)
    }, 0)
  }
  
  // Fallback al total original si no hay hermanos
  const totalNum = typeof props.total === 'string' ? parseFloat(props.total) : props.total
  return totalNum || 0
})

const subtotalSoles = computed(() => {
  return props.moneda === 'PEN' ? totalGeneral.value : totalGeneral.value * props.tipoCambio
})

const totalSoles = computed(() => {
  return props.moneda === 'PEN' ? totalGeneral.value : totalGeneral.value * props.tipoCambio
})

const baseImponibleSoles = computed(() => {
  if (!props.aplicaIGV) return subtotalSoles.value
  return subtotalSoles.value / 1.18
})

const igvSoles = computed(() => {
  if (!props.aplicaIGV) return 0
  return subtotalSoles.value - baseImponibleSoles.value
})

// Métodos
const calcularTotalHermano = (hermano: any) => {
  if (!hermano.conceptos || !Array.isArray(hermano.conceptos)) return 0
  
  return hermano.conceptos.reduce((total: number, concepto: any) => {
    const cantidad = concepto.cantidad || 0
    const precioUnitario = concepto.precio_unitario || 0
    return total + (cantidad * precioUnitario)
  }, 0)
}

const formatearNumero = (numero: number | string | undefined) => {
  if (numero === undefined || numero === null) return '0.00'
  const num = typeof numero === 'string' ? parseFloat(numero) : numero
  if (isNaN(num)) return '0.00'
  return num.toFixed(2)
}

const formatearMoneda = (valor: number, moneda: string = 'PEN') => {
  const simbolos: { [key: string]: string } = {
    'PEN': 'S/',
    'USD': '$',
    'EUR': '€'
  }
  const simbolo = simbolos[moneda] || 'S/'
  return `${simbolo} ${formatearNumero(valor)}`
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return new Date().toLocaleDateString('es-PE')
  const [año, mes, dia] = fecha.split('-')
  return `${dia}/${mes}/${año}`
}

// Método para imprimir (mantenido igual)
const imprimirTicketera = () => {
  if (!ticketeraElement.value) return
  
  const ventanaImpresion = window.open('', '_blank')
  if (!ventanaImpresion) {
    alert('Por favor, permite ventanas emergentes para imprimir')
    return
  }
  
  ventanaImpresion.document.write(`
    <!DOCTYPE html>
    <html>
      <head>
        <title>Comprobante - ${props.serie}-${props.numero}</title>
        <style>
          body { 
            font-family: 'Courier New', monospace; 
            font-size: 12px; 
            margin: 0; 
            padding: 10px;
            width: 280px;
          }
          .ticketera-container { 
            width: 100%; 
            border: 1px dashed #ccc; 
            padding: 15px; 
          }
          .text-center { text-align: center; }
          .border-b { border-bottom: 1px dashed #ccc; }
          .border-dotted { border-bottom: 1px dotted #ccc; }
          .pb-3 { padding-bottom: 12px; }
          .mb-3 { margin-bottom: 12px; }
          .pb-2 { padding-bottom: 8px; }
          .mb-2 { margin-bottom: 8px; }
          .mb-1 { margin-bottom: 4px; }
          .mt-2 { margin-top: 8px; }
          .pt-2 { padding-top: 8px; }
          .font-bold { font-weight: bold; }
          .font-semibold { font-weight: 600; }
          .text-xs { font-size: 11px; }
          .text-lg { font-size: 14px; }
          .text-gray-600 { color: #6b7280; }
          .text-gray-700 { color: #374151; }
          .text-gray-800 { color: #1f2937; }
          .text-gray-900 { color: #111827; }
          .text-blue-600 { color: #2563eb; }
          .text-green-600 { color: #059669; }
          .text-green-700 { color: #047857; }
          .grid { display: grid; }
          .grid-cols-2 { grid-template-columns: 1fr 1fr; }
          .gap-2 { gap: 8px; }
          .flex { display: flex; }
          .justify-between { justify-content: space-between; }
          .items-start { align-items: flex-start; }
          .flex-1 { flex: 1; }
          .text-right { text-align: right; }
          .leading-tight { line-height: 1.1; }
          .space-y-1 > * + * { margin-top: 4px; }
          .space-y-2 > * + * { margin-top: 8px; }
          .last\\:border-0:last-child { border-bottom: 0; }
          .bg-gray-50 { background-color: #f9fafb; }
          .rounded { border-radius: 4px; }
          @media print {
            body { margin: 0; padding: 0; }
            .ticketera-container { border: none; box-shadow: none; }
          }
        </style>
      </head>
      <body>
        ${ticketeraElement.value.innerHTML}
      </body>
    </html>
  `)
  
  ventanaImpresion.document.close()
  ventanaImpresion.focus()
  
  setTimeout(() => {
    ventanaImpresion.print()
    ventanaImpresion.onafterprint = () => {
      ventanaImpresion.close()
    }
  }, 500)
}

// Exponer método de impresión
defineExpose({
  imprimirTicketera
})
</script>

<style scoped>
.ticketera-container {
  width: 280px;
  min-height: 400px;
  font-family: 'Courier New', monospace;
}

@media print {
  .ticketera-container {
    box-shadow: none;
    border: 1px dashed #ccc;
  }
}
</style>