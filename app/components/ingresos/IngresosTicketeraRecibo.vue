<template>
  <div class="ticketera-container bg-white p-4 border-2 border-dashed border-gray-300 max-w-xs mx-auto">
    <!-- Header -->
    <div class="text-center border-b border-gray-300 pb-2 mb-2">
      <h2 class="text-lg font-bold">ASOCIACIÓN HSMAPQ</h2>
      <p class="text-sm">RUC: 20123456789</p>
      <p class="text-xs">Av. Principal 123 - Lima</p>
    </div>

    <!-- Información del comprobante -->
    <div class="text-center border-b border-gray-300 pb-2 mb-2">
      <h3 class="font-bold text-sm">{{ tipoDocumento }}</h3>
      <p class="text-sm">{{ serie }}-{{ numero }}</p>
      <p class="text-xs">{{ formatearFecha(fecha) }}</p>
    </div>

    <!-- Información del cliente -->
    <div class="border-b border-gray-300 pb-2 mb-2 text-xs">
      <p><strong>Cliente:</strong> {{ nombre }}</p>
      <p v-if="dni"><strong>DNI:</strong> {{ dni }}</p>
      <p v-if="codigo"><strong>Código:</strong> {{ codigo }}</p>
      <p v-if="direccion"><strong>Dirección:</strong> {{ direccion }}</p>
    </div>

    <!-- Detalles -->
    <div class="border-b border-gray-300 pb-2 mb-2">
      <div v-for="(detalle, index) in detalles" :key="index" class="text-xs mb-1">
        <div class="flex justify-between">
          <span class="flex-1">{{ detalle.concepto }}</span>
          <span>S/ {{ formatearNumero(detalle.total) }}</span>
        </div>
        <div class="text-gray-600 text-xs">
          {{ detalle.cantidad }} x S/ {{ formatearNumero(detalle.precio) }}
          <span v-if="detalle.descuento > 0"> - Desc: S/ {{ formatearNumero(detalle.descuento) }}</span>
        </div>
      </div>
    </div>

    <!-- Totales -->
    <div class="text-xs">
      <div v-if="aplicaIGV" class="flex justify-between">
        <span>Base Imponible:</span>
        <span>S/ {{ formatearNumero(calcularBaseImponible()) }}</span>
      </div>
      <div v-if="aplicaIGV" class="flex justify-between">
        <span>IGV (18%):</span>
        <span>S/ {{ formatearNumero(calcularIGV()) }}</span>
      </div>
      <div class="flex justify-between font-bold border-t border-gray-300 pt-1 mt-1">
        <span>TOTAL:</span>
        <span>S/ {{ formatearNumero(total) }}</span>
      </div>
    </div>

    <!-- Footer -->
    <div class="text-center mt-3 pt-2 border-t border-gray-300 text-xs">
      <p>¡Gracias por su preferencia!</p>
      <p>{{ new Date().toLocaleDateString() }} {{ new Date().toLocaleTimeString() }}</p>
    </div>
  </div>
</template>

<script setup lang="ts">
interface DetalleTicketera {
  concepto: string
  cantidad: number
  precio: number
  descuento: number
  total: number
}

interface Props {
  codigo?: string
  dni?: string
  nombre: string
  direccion?: string
  tipoDocumento: string
  serie: string
  numero: string
  total: number
  fecha: string
  detalles: DetalleTicketera[]
  aplicaIGV?: boolean
}

const props = withDefaults(defineProps<Props>(), {
  aplicaIGV: true
})

// Función helper para conversión segura
const toNumber = (val: any): number => {
  if (val === undefined || val === null) return 0
  const num = typeof val === 'string' ? parseFloat(val) : val
  return isNaN(num) ? 0 : num
}

// ✅ Asegurar que total sea número
const totalNumerico = computed(() => toNumber(props.total))

const formatearFecha = (fecha: string) => {
  if (!fecha) return ''
  const [año, mes, dia] = fecha.split('-')
  return `${dia}/${mes}/${año}`
}

// ✅ Función corregida que acepta cualquier tipo
const formatearNumero = (numero: any): string => {
  const num = toNumber(numero)
  return num.toFixed(2)
}

const calcularBaseImponible = (): number => {
  if (!props.aplicaIGV) return totalNumerico.value
  return totalNumerico.value / 1.18
}

const calcularIGV = (): number => {
  if (!props.aplicaIGV) return 0
  return totalNumerico.value - calcularBaseImponible()
}
</script>

<style scoped>
.ticketera-container {
  font-family: 'Courier New', monospace;
  width: 280px;
}
</style>