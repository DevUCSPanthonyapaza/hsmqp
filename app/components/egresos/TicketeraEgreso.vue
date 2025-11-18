<!-- components/egresos/TicketeraEgreso.vue -->
<template>
  <div 
    ref="ticketeraElement"
    class="ticketera-container bg-white p-4 max-w-sm mx-auto font-mono text-xs shadow-lg print:shadow-none"
    :style="ticketeraStyles"
  >
    <!-- Encabezado -->
    <div class="text-center border-b border-dashed border-gray-400 pb-3 mb-3">
      <h2 class="font-bold text-base uppercase">HERMANDAD DEL SEÑOR DE LOS MILAGROS</h2>
      <p class="text-xs">ASOCIACIÓN HSMAPQ</p>
      <p class="text-xs">RUC: -----------</p>
      <p class="text-xs">C. Sucre 113A - Cercado - Arequipa</p>
    </div>

    <!-- Información del Comprobante -->
    <div class="border-b border-dashed border-gray-400 pb-3 mb-3">
      <div class="font-bold text-center mb-2">{{ tipoDocumento }}</div>
      <div class="flex justify-between mb-1">
        <span class="font-semibold">SERIE-NÚMERO:</span>
        <span>{{ serie }}-{{ numero }}</span>
      </div>
      <div class="flex justify-between mb-1">
        <span class="font-semibold">FECHA:</span>
        <span>{{ formatearFecha(fechaEmision) }}</span>
      </div>
      <div class="flex justify-between mb-1">
        <span class="font-semibold">HORA:</span>
        <span>{{ new Date().toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit' }) }}</span>
      </div>
    </div>

    <!-- Información del Proveedor -->
    <div class="border-b border-dashed border-gray-400 pb-3 mb-3">
      <div class="font-bold text-center mb-2">INFORMACIÓN DEL PROVEEDOR</div>
      <div class="mb-1">
        <div class="font-semibold">RAZÓN SOCIAL:</div>
        <div class="text-xs">{{ proveedorNombre }}</div>
      </div>
      <div v-if="proveedorDocumento" class="flex justify-between mb-1">
        <span class="font-semibold">RUC/DNI:</span>
        <span>{{ proveedorDocumento }}</span>
      </div>
      <div class="flex justify-between mb-1">
        <span class="font-semibold">TIPO GASTO:</span>
        <span>{{ tipoGasto }}</span>
      </div>
      <div class="flex justify-between mb-1">
        <span class="font-semibold">CATEGORÍA:</span>
        <span>{{ categoria }}</span>
      </div>
      <div class="flex justify-between mb-1">
        <span class="font-semibold">MÉTODO PAGO:</span>
        <span>{{ metodoPago }}</span>
      </div>
    </div>

    <!-- Detalles del Egreso -->
    <div class="border-b border-dashed border-gray-400 pb-2 mb-2">
      <div class="text-center font-bold mb-2 uppercase">DETALLE DEL EGRESO</div>
      
      <div 
        v-for="(detalle, index) in detalles" 
        :key="index" 
        class="mb-3 border-b border-dotted border-gray-300 pb-2 last:border-0"
      >
        <div class="font-bold text-gray-800 mb-1">
          {{ detalle.concepto }}
        </div>
        <div class="flex justify-between text-xs text-gray-600 mb-1">
          <span>Cantidad:</span>
          <span class="font-semibold">{{ detalle.cantidad }}</span>
        </div>
        <div class="flex justify-between text-xs text-gray-600 mb-1">
          <span>Precio Unit.:</span>
          <span class="font-semibold">{{ getSimboloMoneda(moneda) }} {{ formatearNumero(detalle.precio) }}</span>
        </div>
        <div class="flex justify-between text-sm font-bold text-gray-900 mt-1 pt-1 border-t border-dotted border-gray-300">
          <span>Subtotal:</span>
          <span>{{ getSimboloMoneda(moneda) }} {{ formatearNumero(detalle.total) }}</span>
        </div>
      </div>
    </div>

    <!-- Totales -->
    <div class="border-b border-dashed border-gray-400 pb-2 mb-2">
      <div v-if="aplicaIGV" class="flex justify-between text-xs mb-1">
        <span class="font-semibold">Base Imponible:</span>
        <span>{{ getSimboloMoneda(moneda) }} {{ formatearNumero(calcularBaseImponible()) }}</span>
      </div>
      <div v-if="aplicaIGV" class="flex justify-between text-xs mb-1">
        <span class="font-semibold">I.G.V. (18%):</span>
        <span>{{ getSimboloMoneda(moneda) }} {{ formatearNumero(calcularIGV()) }}</span>
      </div>
      <div class="flex justify-between font-bold text-base mt-2 pt-2 border-t border-gray-400">
        <span>TOTAL EGRESO:</span>
        <span>{{ getSimboloMoneda(moneda) }} {{ formatearNumero(total) }}</span>
      </div>
      
      <div v-if="moneda !== 'PEN'" class="flex justify-between text-xs mt-1 text-blue-600">
        <span class="font-semibold">Equivalente en Soles:</span>
        <span class="font-semibold">S/ {{ formatearNumero(totalSoles) }}</span>
      </div>
    </div>

    <!-- Información Adicional -->
    <div class="border-b border-dashed border-gray-400 pb-2 mb-2">
      <div class="text-center font-bold mb-1">INFORMACIÓN ADICIONAL</div>
      <div v-if="descripcion" class="mb-1">
        <div class="font-semibold">DESCRIPCIÓN:</div>
        <div class="text-xs">{{ descripcion }}</div>
      </div>
      <div v-if="ordenCompra" class="flex justify-between">
        <span>ORDEN COMPRA:</span>
        <span>{{ ordenCompra }}</span>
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
      <p class="text-xs">¡Que el Señor de los Milagros bendiga este gasto!</p>
      <p class="text-xs">Comprobante de egreso registrado</p>
      <p class="text-xs mt-1">Conserve este documento</p>
      <p class="text-xs text-gray-600">{{ new Date().toLocaleDateString('es-ES') }} {{ new Date().toLocaleTimeString() }}</p>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, watch, computed } from 'vue'
import { jsPDF } from 'jspdf'
import QRCode from 'qrcode'

// Props
interface Props {
  tipoDocumento?: string
  serie?: string
  numero?: string
  fechaEmision?: string
  proveedorNombre?: string
  proveedorDocumento?: string
  tipoGasto?: string
  categoria?: string
  metodoPago?: string
  moneda?: string
  total?: number | string
  totalSoles?: number | string
  detalles?: any[]
  aplicaIGV?: boolean
  descripcion?: string
  ordenCompra?: string
  requiereAprobacion?: boolean
}

const props = withDefaults(defineProps<Props>(), {
  tipoDocumento: 'COMPROBANTE DE EGRESO',
  serie: 'F001',
  numero: '000001',
  fechaEmision: '',
  proveedorNombre: 'Proveedor no especificado',
  proveedorDocumento: '',
  tipoGasto: 'No especificado',
  categoria: 'No especificada',
  metodoPago: 'No especificado',
  moneda: 'PEN',
  total: 0,
  totalSoles: 0,
  detalles: () => [],
  aplicaIGV: true,
  descripcion: '',
  ordenCompra: '',
  requiereAprobacion: false
})

// Refs
const ticketeraElement = ref<HTMLElement>()
const qrCodeElement = ref<HTMLElement>()
const qrCodeDataURL = ref<string>('')

// Estilos específicos para impresión
const ticketeraStyles = computed(() => ({
  width: '280px',
  minHeight: '450px',
  fontFamily: "'Courier New', monospace, 'Arial Narrow'",
  fontSize: '11px',
  lineHeight: '1.1'
}))

// Métodos de formato
const formatearNumero = (numero: number | string | undefined): string => {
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

const calcularBaseImponible = (): number => {
  if (!props.aplicaIGV) return typeof props.total === 'string' ? parseFloat(props.total) : props.total
  const totalNum = typeof props.total === 'string' ? parseFloat(props.total) : props.total
  return totalNum / 1.18
}

const calcularIGV = (): number => {
  if (!props.aplicaIGV) return 0
  const totalNum = typeof props.total === 'string' ? parseFloat(props.total) : props.total
  return totalNum - calcularBaseImponible()
}

const getSimboloMoneda = (moneda: string) => {
  switch (moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return moneda
  }
}

// Generar código QR como Data URL
const generarQRDataURL = async (): Promise<string> => {
  try {
    const qrData = JSON.stringify({
      tipo: 'EGRESO',
      documento: `${props.serie}-${props.numero}`,
      proveedor: props.proveedorNombre.substring(0, 20),
      total: props.total,
      moneda: props.moneda,
      fecha: props.fechaEmision || new Date().toISOString().split('T')[0],
      aprobacion: props.requiereAprobacion ? 'PENDIENTE' : 'APROBADO'
    })

    return await QRCode.toDataURL(qrData, {
      width: 80,
      height: 80,
      margin: 1,
      color: {
        dark: '#000000',
        light: '#FFFFFF'
      }
    })
  } catch (error) {
    console.error('Error generando QR Data URL:', error)
    throw error
  }
}

// Generar código QR en el DOM
const generarQR = async () => {
  if (!qrCodeElement.value) return

  try {
    qrCodeElement.value.innerHTML = ''
    const qrDataURL = await generarQRDataURL()
    qrCodeDataURL.value = qrDataURL
    
    const img = document.createElement('img')
    img.src = qrDataURL
    img.alt = 'Código QR del comprobante de egreso'
    img.className = 'w-20 h-20'
    
    qrCodeElement.value.appendChild(img)
  } catch (error) {
    console.error('Error al generar QR:', error)
    if (qrCodeElement.value) {
      qrCodeElement.value.innerHTML = '<div class="text-red-500 text-xs">Error al generar QR</div>'
    }
  }
}

// CALCULAR ALTURA DINÁMICA DEL PDF BASADO EN EL CONTENIDO
const calcularAlturaPDF = (): number => {
  const alturaBase = 140 // Altura base sin detalles
  const alturaPorDetalle = 15 // Altura aproximada por cada detalle
  const alturaDetalles = props.detalles.length * alturaPorDetalle
  
  // Altura total mínima de 200mm, máxima adaptativa
  return Math.max(200, alturaBase + alturaDetalles)
}

// MÉTODO MEJORADO PARA GENERAR PDF CON ALTURA DINÁMICA
const generarPDF = async (): Promise<jsPDF> => {
  const qrDataURL = await generarQRDataURL()

  // Calcular altura dinámica basada en el contenido
  const alturaPDF = calcularAlturaPDF()

  // Configurar PDF con dimensiones dinámicas
  const pdf = new jsPDF({
    orientation: 'portrait',
    unit: 'mm',
    format: [80, alturaPDF] // Ancho fijo 80mm, alto dinámico
  })

  // Configurar fuente monoespaciada
  pdf.setFont('courier')
  
  // Dimensiones y márgenes exactos
  const pageWidth = 80
  const margin = 3
  const contentWidth = pageWidth - (margin * 2)
  let yPosition = margin

  // Función para agregar línea de texto con alineación
  const agregarLinea = (texto: string, tamaño: number = 7, esCentro: boolean = false, esNegrita: boolean = false) => {
    pdf.setFontSize(tamaño)
    pdf.setFont(undefined, esNegrita ? 'bold' : 'normal')
    
    const xPosition = esCentro ? pageWidth / 2 : margin
    const options = esCentro ? { align: 'center' } : {}
    
    // Manejar texto largo con wrap automático
    const lineas = pdf.splitTextToSize(texto, contentWidth)
    lineas.forEach((linea: string, index: number) => {
      if (yPosition > alturaPDF - 10) {
        // Si se acaba el espacio, crear nueva página
        pdf.addPage([80, alturaPDF])
        yPosition = margin
      }
      pdf.text(linea, xPosition, yPosition, options)
      yPosition += tamaño / 2.5
    })
  }

  // Función para línea separadora
  const agregarSeparador = () => {
    if (yPosition > alturaPDF - 5) {
      pdf.addPage([80, alturaPDF])
      yPosition = margin
    }
    pdf.setLineWidth(0.1)
    pdf.line(margin, yPosition, pageWidth - margin, yPosition)
    yPosition += 2
  }

  // Función para línea punteada
  const agregarSeparadorPunteado = () => {
    pdf.setLineWidth(0.1)
    pdf.setLineDashPattern([1, 1], 0)
    pdf.line(margin, yPosition, pageWidth - margin, yPosition)
    pdf.setLineDashPattern([], 0)
    yPosition += 2
  }

  // ENCABEZADO
  agregarLinea('HERMANDAD DEL SEÑOR DE LOS MILAGROS', 8, true, true)
  agregarLinea('ASOCIACIÓN HSMAPQ', 6, true)
  agregarLinea('RUC: -----------', 6, true)
  agregarLinea('C. Sucre 113A - Cercado - Arequipa', 6, true)
  yPosition += 2

  agregarSeparador()

  // INFORMACIÓN DEL COMPROBANTE
  agregarLinea(props.tipoDocumento, 7, true, true)
  agregarLinea(`SERIE-NÚMERO: ${props.serie}-${props.numero}`, 6)
  agregarLinea(`FECHA: ${formatearFecha(props.fechaEmision)}`, 6)
  agregarLinea(`HORA: ${new Date().toLocaleTimeString('es-PE', { hour: '2-digit', minute: '2-digit' })}`, 6)
  yPosition += 2

  agregarSeparador()

  // INFORMACIÓN DEL PROVEEDOR
  agregarLinea('INFORMACIÓN DEL PROVEEDOR', 7, true, true)
  agregarLinea(`RAZÓN SOCIAL: ${props.proveedorNombre}`, 6)
  
  if (props.proveedorDocumento) {
    agregarLinea(`RUC/DNI: ${props.proveedorDocumento}`, 6)
  }
  agregarLinea(`TIPO GASTO: ${props.tipoGasto}`, 6)
  agregarLinea(`CATEGORÍA: ${props.categoria}`, 6)
  agregarLinea(`MÉTODO PAGO: ${props.metodoPago}`, 6)
  yPosition += 2

  agregarSeparador()

  // DETALLES DEL EGRESO
  agregarLinea('DETALLE DEL EGRESO', 7, true, true)
  yPosition += 1

  props.detalles.forEach((detalle, index) => {
    const concepto = detalle.descripcion || detalle.concepto || 'Item sin descripción'
    const cantidad = detalle.cantidad || 1
    const precio = detalle.precioUnitario || detalle.precio || 0
    const subtotal = cantidad * precio

    // Concepto
    agregarLinea(concepto, 6, false, true)
    agregarLinea(`Cantidad: ${cantidad}`, 6)
    agregarLinea(`Precio Unit.: ${getSimboloMoneda(props.moneda)} ${formatearNumero(precio)}`, 6)
    agregarLinea(`Subtotal: ${getSimboloMoneda(props.moneda)} ${formatearNumero(subtotal)}`, 6, false, true)
    
    yPosition += 1

    // Separador punteado entre items (excepto el último)
    if (index < props.detalles.length - 1) {
      agregarSeparadorPunteado()
    }
  })

  yPosition += 2
  agregarSeparador()

  // TOTALES
  if (props.aplicaIGV) {
    agregarLinea(`Base Imponible: ${getSimboloMoneda(props.moneda)} ${formatearNumero(calcularBaseImponible())}`, 6)
    agregarLinea(`I.G.V. (18%): ${getSimboloMoneda(props.moneda)} ${formatearNumero(calcularIGV())}`, 6)
  }

  // Línea de TOTAL
  pdf.setLineWidth(0.2)
  pdf.line(margin, yPosition, pageWidth - margin, yPosition)
  yPosition += 2

  agregarLinea(`TOTAL EGRESO: ${getSimboloMoneda(props.moneda)} ${formatearNumero(props.total)}`, 8, false, true)

  if (props.moneda !== 'PEN') {
    agregarLinea(`Equivalente en Soles: S/ ${formatearNumero(props.totalSoles)}`, 6, false, true)
  }

  yPosition += 3

  // INFORMACIÓN ADICIONAL
  if (props.descripcion || props.ordenCompra) {
    agregarSeparador()
    agregarLinea('INFORMACIÓN ADICIONAL', 7, true, true)
    
    if (props.descripcion) {
      agregarLinea(`DESCRIPCIÓN: ${props.descripcion}`, 6)
    }
    
    if (props.ordenCompra) {
      agregarLinea(`ORDEN COMPRA: ${props.ordenCompra}`, 6)
    }
    
    yPosition += 2
  }

  // CÓDIGO QR
  agregarSeparador()
  agregarLinea('CÓDIGO QR', 7, true, true)
  yPosition += 2

  // Agregar QR centrado
  try {
    const qrSize = 25
    const qrX = (pageWidth - qrSize) / 2
    pdf.addImage(qrDataURL, 'PNG', qrX, yPosition, qrSize, qrSize)
    yPosition += qrSize + 2
  } catch (error) {
    console.error('Error agregando QR:', error)
    agregarLinea('QR no disponible', 6, true)
    yPosition += 3
  }

  agregarLinea('Escanee para verificar autenticidad', 6, true)
  yPosition += 3

  // PIE DE PÁGINA
  agregarSeparador()
  agregarLinea('¡Que el Señor de los Milagros bendiga este gasto!', 6, true)
  agregarLinea('Comprobante de egreso registrado', 6, true)
  agregarLinea('Conserve este documento', 6, true)
  agregarLinea(`${new Date().toLocaleDateString('es-ES')} ${new Date().toLocaleTimeString()}`, 6, true)

  return pdf
}

// MÉTODO CORREGIDO PARA IMPRIMIR - SIN CIERRE AUTOMÁTICO
const imprimirPDF = async (): Promise<void> => {
  const pdf = await generarPDF()
  
  // Crear blob y abrir en nueva ventana para que el usuario decida imprimir
  const pdfBlob = pdf.output('blob')
  const pdfUrl = URL.createObjectURL(pdfBlob)
  
  // Abrir en nueva pestaña para que el usuario controle la impresión
  const printWindow = window.open(pdfUrl, '_blank')
  
  if (printWindow) {
    // Mostrar mensaje al usuario
    printWindow.document.title = `Ticket Egreso - ${props.serie}-${props.numero}`
    
    // NO cerrar automáticamente - dejar que el usuario controle
    console.log('PDF abierto en nueva pestaña. El usuario debe usar Ctrl+P para imprimir.')
  } else {
    // Fallback: descargar el PDF si no se puede abrir ventana
    alert('No se pudo abrir la ventana de impresión. Se descargará el PDF.')
    pdf.save(`ticket-egreso-${props.serie}-${props.numero}.pdf`)
  }
}

// Observar cambios en los props para regenerar QR
watch(() => [
  props.tipoDocumento, 
  props.serie, 
  props.numero, 
  props.proveedorNombre, 
  props.total, 
  props.moneda,
  props.fechaEmision,
  props.requiereAprobacion
], () => {
  generarQR()
})

// Generar QR al montar el componente
onMounted(() => {
  generarQR()
})

// Exponer métodos
defineExpose({
  generarPDF,
  imprimirPDF,
  ticketeraElement
})
</script>

<style scoped>
.ticketera-container {
  width: 280px;
  min-height: 450px;
  font-family: 'Courier New', monospace, 'Arial Narrow';
  line-height: 1.2;
}

@media print {
  .ticketera-container {
    box-shadow: none;
    border: 1px dashed #ccc;
    width: 280px !important;
    margin: 0 auto;
  }
  
  @page {
    size: 80mm;
    margin: 0;
  }
  
  body {
    margin: 0;
    padding: 0;
    width: 280px;
  }
}

/* Estilos específicos para mantener consistencia */
.text-center {
  text-align: center;
}

.text-xs {
  font-size: 11px;
}

.font-bold {
  font-weight: bold;
}

.border-b {
  border-bottom: 1px solid #d1d5db;
}

.border-dashed {
  border-style: dashed;
}

.flex {
  display: flex;
}

.justify-between {
  justify-content: space-between;
}

.justify-center {
  justify-content: center;
}

.mb-1 {
  margin-bottom: 0.25rem;
}

.mb-2 {
  margin-bottom: 0.5rem;
}

.mb-3 {
  margin-bottom: 0.75rem;
}

.mt-1 {
  margin-top: 0.25rem;
}

.mt-2 {
  margin-top: 0.5rem;
}

.pb-2 {
  padding-bottom: 0.5rem;
}

.pb-3 {
  padding-bottom: 0.75rem;
}

.pt-1 {
  padding-top: 0.25rem;
}

.pt-2 {
  padding-top: 0.5rem;
}
</style>