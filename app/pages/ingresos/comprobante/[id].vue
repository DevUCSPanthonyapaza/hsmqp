<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Loading state -->
    <div v-if="loading" class="flex items-center justify-center min-h-screen">
      <div class="animate-spin rounded-full h-32 w-32 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error state -->
    <div v-else-if="error" class="flex items-center justify-center min-h-screen">
      <div class="text-center">
        <div class="text-red-600 text-6xl mb-4">⚠️</div>
        <h1 class="text-2xl font-bold text-gray-900 mb-2">Error al cargar el comprobante</h1>
        <p class="text-gray-600 mb-4">{{ error }}</p>
        <NuxtLink
          to="/ingresos"
          class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700"
        >
          Volver a Ingresos
        </NuxtLink>
      </div>
    </div>

    <!-- Comprobante content -->
    <div v-else-if="venta" class="max-w-4xl mx-auto py-8 px-4 sm:px-6 lg:px-8">
      <!-- Header con acciones -->
      <div class="mb-8 flex justify-between items-center">
        <div class="flex items-center space-x-4">
          <NuxtLink
            to="/ingresos"
            class="text-gray-500 hover:text-gray-700 transition-colors"
          >
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
            </svg>
          </NuxtLink>
          <div>
            <h1 class="text-2xl font-bold text-gray-900">{{ formatearTipoDocumento(venta.txtID_TIPO_DOCUMENTO) }}</h1>
            <p class="text-sm text-gray-600">{{ venta.txtSERIE }}-{{ venta.txtNUMERO }}</p>
          </div>
        </div>
        
        <div class="flex space-x-3">
          <button
            @click="imprimirComprobante"
            class="inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50"
          >
            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"></path>
            </svg>
            Imprimir
          </button>
          <button
            @click="descargarPDF"
            class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700"
          >
            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
            </svg>
            Descargar PDF
          </button>
        </div>
      </div>

      <!-- Comprobante -->
      <div id="comprobante-content" class="bg-white shadow-lg rounded-lg overflow-hidden">
        <!-- Header del comprobante -->
        <div class="bg-blue-600 text-white px-6 py-4">
          <div class="flex justify-between items-center">
            <div>
              <h2 class="text-xl font-bold">{{ formatearTipoDocumento(venta.txtID_TIPO_DOCUMENTO) }}</h2>
              <p class="text-blue-100">{{ venta.txtSERIE }}-{{ venta.txtNUMERO }}</p>
            </div>
            <div class="text-right">
              <p class="text-sm text-blue-100">Fecha de Emisión</p>
              <p class="text-lg font-semibold">{{ formatearFecha(venta.txtFECHA_DOCUMENTO) }}</p>
            </div>
          </div>
        </div>

        <!-- Información del cliente -->
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-900 mb-3">Información del Cliente</h3>
          <div v-if="cliente" class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700">Nombre/Razón Social</label>
              <p class="text-gray-900">{{ cliente.nombre || cliente.razon_social }}</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700">Documento</label>
              <p class="text-gray-900">{{ cliente.tipo_documento }}: {{ cliente.numero_documento }}</p>
            </div>
            <div v-if="cliente.direccion">
              <label class="block text-sm font-medium text-gray-700">Dirección</label>
              <p class="text-gray-900">{{ cliente.direccion }}</p>
            </div>
            <div v-if="cliente.telefono">
              <label class="block text-sm font-medium text-gray-700">Teléfono</label>
              <p class="text-gray-900">{{ cliente.telefono }}</p>
            </div>
          </div>
        </div>

        <!-- Detalles de la venta -->
        <div class="px-6 py-4">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Detalles de la Venta</h3>
          <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Descripción
                  </th>
                  <th class="px-4 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Cantidad
                  </th>
                  <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Precio Unit.
                  </th>
                  <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Descuento
                  </th>
                  <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Total
                  </th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="detalle in detalles" :key="detalle.id">
                  <td class="px-4 py-4 text-sm text-gray-900">
                    <div class="font-medium">{{ detalle.nombreproducto }}</div>
                    <div v-if="detalle.observaciones" class="text-xs text-gray-500">{{ detalle.observaciones }}</div>
                  </td>
                  <td class="px-4 py-4 text-sm text-gray-900 text-center">
                    {{ detalle.txtCANTIDAD_ARTICULO }}
                  </td>
                  <td class="px-4 py-4 text-sm text-gray-900 text-right">
                    {{ venta.txtID_MONEDA }} {{ Number(detalle.precio).toFixed(2) }}
                  </td>
                  <td class="px-4 py-4 text-sm text-gray-900 text-right">
                    {{ Number(detalle.descuento || 0).toFixed(2) }}%
                  </td>
                  <td class="px-4 py-4 text-sm text-gray-900 text-right font-medium">
                    {{ venta.txtID_MONEDA }} {{ Number(detalle.importe).toFixed(2) }}
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>

        <!-- Totales -->
        <div class="px-6 py-4 bg-gray-50 border-t border-gray-200">
          <div class="flex justify-end">
            <div class="w-full max-w-sm space-y-2">
              <div class="flex justify-between text-sm">
                <span class="text-gray-600">Subtotal:</span>
                <span class="text-gray-900">{{ venta.txtID_MONEDA }} {{ Number(venta.txtSUB_TOTAL || 0).toFixed(2) }}</span>
              </div>
              <div v-if="Number(venta.exonerado || 0) > 0" class="flex justify-between text-sm">
                <span class="text-gray-600">Exonerado:</span>
                <span class="text-gray-900">{{ venta.txtID_MONEDA }} {{ Number(venta.exonerado).toFixed(2) }}</span>
              </div>
              <div v-if="Number(venta.inafecta || 0) > 0" class="flex justify-between text-sm">
                <span class="text-gray-600">Inafecto:</span>
                <span class="text-gray-900">{{ venta.txtID_MONEDA }} {{ Number(venta.inafecta).toFixed(2) }}</span>
              </div>
              <div class="flex justify-between text-sm">
                <span class="text-gray-600">IGV (18%):</span>
                <span class="text-gray-900">{{ venta.txtID_MONEDA }} {{ Number(venta.txtIGV || 0).toFixed(2) }}</span>
              </div>
              <div v-if="Number(venta.descuento || 0) > 0" class="flex justify-between text-sm">
                <span class="text-gray-600">Descuento:</span>
                <span class="text-red-600">-{{ venta.txtID_MONEDA }} {{ Number(venta.descuento).toFixed(2) }}</span>
              </div>
              <div class="flex justify-between text-lg font-bold border-t pt-2">
                <span class="text-gray-900">Total:</span>
                <span class="text-gray-900">{{ venta.txtID_MONEDA }} {{ Number(venta.txtTOTAL).toFixed(2) }}</span>
              </div>
              <div v-if="venta.txtID_MONEDA !== 'PEN'" class="flex justify-between text-sm text-gray-600">
                <span>Tipo de Cambio:</span>
                <span>{{ Number(venta.tipocambio).toFixed(4) }}</span>
              </div>
            </div>
          </div>
        </div>

        <!-- Información adicional -->
        <div class="px-6 py-4 border-t border-gray-200 bg-gray-50">
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4 text-sm">
            <div>
              <label class="block font-medium text-gray-700">Método de Pago</label>
              <p class="text-gray-900">{{ venta.metodo_pago || 'CONTADO' }}</p>
            </div>
            <div>
              <label class="block font-medium text-gray-700">Tipo de Operación</label>
              <p class="text-gray-900 capitalize">{{ venta.gratuita > 0 ? 'Grabada' : 'Gratuita' }}</p>
            </div>
            <div>
              <label class="block font-medium text-gray-700">Estado</label>
              <span :class="[
                'inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium',
                venta.estado === 'ACTIVO' ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'
              ]">
                {{ venta.estado }}
              </span>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'

// Definir metadata de la página
definePageMeta({
  middleware: 'auth'
})

// Estado reactivo
const loading = ref(true)
const error = ref<string | null>(null)
const venta = ref<any>(null)
const cliente = ref<any>(null)
const detalles = ref<any[]>([])

// Obtener el ID de la ruta
const route = useRoute()
const ventaId = route.params.id as string

// Métodos
const cargarVenta = async () => {
  try {
    loading.value = true
    error.value = null

    // Obtener datos de la venta
    const response = await $fetch(`/api/ventas/${ventaId}`)
    
    if (response && response.success && response.data) {
      venta.value = response.data.venta
      cliente.value = response.data.cliente
      detalles.value = response.data.detalles || []
    } else {
      throw new Error((response && response.message) || 'Error al cargar la venta')
    }
  } catch (err: any) {
    console.error('Error al cargar venta:', err)
    error.value = err.message || 'Error al cargar el comprobante'
  } finally {
    loading.value = false
  }
}

const formatearTipoDocumento = (tipo: string) => {
  const tipos: Record<string, string> = {
    '01': 'FACTURA',
    '03': 'BOLETA DE VENTA',
    '07': 'NOTA DE CRÉDITO',
    '08': 'NOTA DE DÉBITO'
  }
  return tipos[tipo] || tipo
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return ''
  return new Date(fecha).toLocaleDateString('es-PE', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const imprimirComprobante = () => {
  window.print()
}

const descargarPDF = async () => {
  try {
    const response = await fetch(`/api/ventas/${ventaId}/pdf`)
    
    if (response.ok) {
      const blob = await response.blob()
      const url = window.URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = `${formatearTipoDocumento(venta.value.txtID_TIPO_DOCUMENTO)}_${venta.value.txtSERIE}-${venta.value.txtNUMERO}.pdf`
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      window.URL.revokeObjectURL(url)
    } else {
      throw new Error('Error al descargar el PDF')
    }
  } catch (error) {
    console.error('Error al descargar PDF:', error)
    alert('Error al descargar el PDF. Por favor, inténtalo de nuevo.')
  }
}

// Cargar datos al montar el componente
onMounted(() => {
  if (ventaId) {
    cargarVenta()
  } else {
    error.value = 'ID de venta no válido'
    loading.value = false
  }
})
</script>

<style scoped>
@media print {
  .no-print {
    display: none !important;
  }
  
  body {
    background: white !important;
  }
  
  #comprobante-content {
    box-shadow: none !important;
    border: 1px solid #ddd !important;
  }
}
</style>