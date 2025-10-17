<template>
  <div class="ticketera-container bg-white p-4 max-w-sm mx-auto font-mono text-xs shadow-lg">
    <!-- Encabezado -->
    <div class="text-center border-b border-dashed border-gray-400 pb-3 mb-3">
      <h2 class="font-bold text-base uppercase">{{ empresa || 'HERMANDAD SEÑOR DE LOS MILAGROS' }}</h2>
      <p class="text-xs">RUC: 20123456789</p>
      <p class="text-xs">Jr. Huancavelica 515, Cercado de Lima</p>
      <p class="text-xs">Tel: (01) 427-6441</p>
    </div>

    <!-- Información del Hermano -->
    <div class="border-b border-dashed border-gray-400 pb-3 mb-3">
      <div class="font-bold text-center mb-2">INFORMACIÓN DEL HERMANO</div>
      <div class="flex justify-between mb-1">
        <span class="font-semibold">CÓDIGO:</span>
        <span>{{ codigo || 'N/A' }}</span>
      </div>
      <div class="flex justify-between mb-1">
        <span class="font-semibold">DNI:</span>
        <span>{{ dni || 'N/A' }}</span>
      </div>
      <div class="mb-1">
        <div class="font-semibold">NOMBRE:</div>
        <div class="text-xs">{{ nombre || 'N/A' }}</div>
      </div>
      <div v-if="direccion" class="mb-1">
        <div class="font-semibold">DIRECCIÓN:</div>
        <div class="text-xs">{{ direccion }}</div>
      </div>
    </div>

    <!-- Información del documento -->
    <div class="border-b border-dashed border-gray-400 pb-3 mb-3">
      <div class="font-bold text-center mb-2">{{ tipoDocumento || 'COMPROBANTE' }}</div>
      <div class="flex justify-between mb-1">
        <span class="font-semibold">SERIE-NÚMERO:</span>
        <span>{{ serie }}-{{ numero }}</span>
      </div>
      <div class="flex justify-between mb-1">
        <span class="font-semibold">FECHA:</span>
        <span>{{ formatearFecha(fecha) }}</span>
      </div>
      <div class="flex justify-between mb-1">
        <span class="font-semibold">HORA:</span>
        <span>{{ new Date().toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit' }) }}</span>
      </div>
    </div>

    <!-- Detalles -->
    <div class="border-b border-dashed border-gray-400 pb-2 mb-2">
      <div class="text-center font-bold mb-2 uppercase">Detalle de Conceptos</div>
      
      <div v-for="(detalle, index) in detalles" :key="index" class="mb-3 border-b border-dotted border-gray-300 pb-2 last:border-0">
        <!-- Nombre del concepto -->
        <div class="font-bold text-gray-800 mb-1">
          {{ detalle.concepto }}
        </div>
        
        <!-- Cantidad y precio unitario -->
        <div class="flex justify-between text-xs text-gray-600 mb-1">
          <span>Cantidad:</span>
          <span class="font-semibold">{{ detalle.cantidad }}</span>
        </div>
        
        <div class="flex justify-between text-xs text-gray-600 mb-1">
          <span>Precio Unit.:</span>
          <span class="font-semibold">{{ detalle.moneda || 'PEN' }} {{ formatearNumero(detalle.precio) }}</span>
        </div>
        
        <!-- Tipo de cambio (solo si no es PEN) -->
        <div v-if="detalle.moneda && detalle.moneda !== 'PEN' && detalle.tipoCambio" class="flex justify-between text-xs text-blue-600 mb-1">
          <span>Tipo Cambio:</span>
          <span class="font-semibold">S/ {{ formatearNumero(detalle.tipoCambio) }}</span>
        </div>
        
        <!-- Precio convertido (solo si no es PEN) -->
        <div v-if="detalle.moneda && detalle.moneda !== 'PEN' && detalle.tipoCambio" class="flex justify-between text-xs text-blue-600 mb-1">
          <span>Precio en Soles:</span>
          <span class="font-semibold">S/ {{ formatearNumero(detalle.precio * detalle.tipoCambio) }}</span>
        </div>
        
        <!-- Descuento si existe -->
        <div v-if="detalle.descuento && detalle.descuento > 0" class="flex justify-between text-xs text-red-500 mb-1">
          <span>Descuento:</span>
          <span class="font-semibold">- S/ {{ formatearNumero(detalle.descuento) }}</span>
        </div>
        
        <!-- Total del detalle -->
        <div class="flex justify-between text-sm font-bold text-gray-900 mt-1 pt-1 border-t border-dotted border-gray-300">
          <span>Subtotal:</span>
          <span>S/ {{ formatearNumero(detalle.total) }}</span>
        </div>
      </div>
    </div>

    <!-- Totales -->
    <div class="border-b border-dashed border-gray-400 pb-2 mb-2">
      <div v-if="aplicaIGV" class="flex justify-between text-xs mb-1">
        <span class="font-semibold">Base Imponible:</span>
        <span>S/ {{ calcularGravada() }}</span>
      </div>
      <div v-if="aplicaIGV" class="flex justify-between text-xs mb-1">
        <span class="font-semibold">I.G.V. (18%):</span>
        <span>S/ {{ calcularIGV() }}</span>
      </div>
      <div v-if="!aplicaIGV" class="flex justify-between text-xs mb-1">
        <span class="font-semibold">Subtotal:</span>
        <span>S/ {{ formatearNumero(total) }}</span>
      </div>
      <div class="flex justify-between font-bold text-base mt-2 pt-2 border-t border-gray-400">
        <span>TOTAL A PAGAR:</span>
        <span>S/ {{ formatearNumero(total) }}</span>
      </div>
      <div v-if="!aplicaIGV" class="text-xs text-center mt-1 text-gray-600">
        (Operación sin IGV)
      </div>
    </div>

    <!-- Información de pago -->
    <div class="border-b border-dashed border-gray-400 pb-2 mb-2">
      <div class="text-center font-bold mb-1">INFORMACIÓN DE PAGO</div>
      <div class="flex justify-between">
        <span>FORMA DE PAGO:</span>
        <span>EFECTIVO</span>
      </div>
      <div class="flex justify-between">
        <span>MONEDA:</span>
        <span>SOLES (S/)</span>
      </div>
    </div>

    <!-- Código QR -->
    <div class="border-b border-dashed border-gray-400 pb-2 mb-2">
      <div class="text-center">
        <div class="font-bold mb-1">CÓDIGO QR</div>
        <div ref="qrCodeElement" class="flex justify-center">
          <!-- El código QR se generará aquí -->
        </div>
        <p class="text-xs mt-1">Escanee para verificar autenticidad</p>
      </div>
    </div>

    <!-- Pie de página -->
    <div class="text-center">
      <p class="text-xs">¡Gracias por su compra!</p>
      <p class="text-xs">Representación impresa de la boleta electrónica</p>
      <p class="text-xs mt-1">Conserve este documento</p>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, watch } from 'vue'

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
  dni: {
    type: String,
    default: ''
  },
  nombre: {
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
  }
})

// Referencia para el elemento QR
const qrCodeElement = ref<HTMLElement>()

// Métodos
const formatearNumero = (numero: number | string | undefined) => {
  if (numero === undefined || numero === null) return '0.00'
  const num = typeof numero === 'string' ? parseFloat(numero) : numero
  if (isNaN(num)) return '0.00'
  return num.toFixed(2)
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return new Date().toLocaleDateString('es-PE')
  const [año, mes, dia] = fecha.split('-')
  return `${dia}/${mes}/${año}`
}

const calcularGravada = () => {
  if (!props.aplicaIGV) return formatearNumero(props.total)
  const totalNum = typeof props.total === 'string' ? parseFloat(props.total) : props.total
  return formatearNumero(totalNum / 1.18)
}

const calcularIGV = () => {
  if (!props.aplicaIGV) return '0.00'
  const totalNum = typeof props.total === 'string' ? parseFloat(props.total) : props.total
  return formatearNumero(totalNum - (totalNum / 1.18))
}

// Generar código QR
const generarQR = async () => {
  if (!qrCodeElement.value) return

  try {
    // Limpiar contenido previo
    qrCodeElement.value.innerHTML = ''

    // Datos para el QR
    const qrData = JSON.stringify({
      emp: props.empresa.substring(0, 20),
      doc: `${props.serie}-${props.numero}`,
      dni: props.dni,
      tot: props.total,
      fec: props.fecha || new Date().toISOString().split('T')[0]
    })

    // Usar API de QRServer (gratuita) para generar el QR
    const qrUrl = `https://api.qrserver.com/v1/create-qr-code/?size=100x100&data=${encodeURIComponent(qrData)}`
    
    const img = document.createElement('img')
    img.src = qrUrl
    img.alt = 'Código QR del comprobante'
    img.className = 'w-24 h-24'
    
    qrCodeElement.value.appendChild(img)
  } catch (error) {
    console.error('Error al generar QR:', error)
    // Fallback: mostrar mensaje de error
    if (qrCodeElement.value) {
      qrCodeElement.value.innerHTML = '<div class="text-red-500 text-xs">Error al generar QR</div>'
    }
  }
}

// Observar cambios en los props para regenerar QR
watch(() => [props.empresa, props.serie, props.numero, props.dni, props.total, props.fecha], () => {
  generarQR()
})

// Generar QR al montar el componente
onMounted(() => {
  generarQR()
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