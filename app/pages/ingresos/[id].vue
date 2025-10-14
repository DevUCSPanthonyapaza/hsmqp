<template>
  <div class="p-6">
    <!-- Header -->
    <div class="mb-6">
      <div class="flex items-center justify-between">
        <div class="flex items-center space-x-4">
          <NuxtLink
            to="/ingresos"
            class="text-gray-500 hover:text-gray-700"
          >
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
            </svg>
          </NuxtLink>
          <div>
            <h1 class="text-2xl font-bold text-gray-900">
              {{ venta?.txtID_TIPO_DOCUMENTO }} {{ venta?.txtSERIE }}-{{ venta?.txtNUMERO }}
            </h1>
            <p class="text-gray-600">Detalle de la venta</p>
          </div>
        </div>
        
        <div class="flex space-x-2">
          <NuxtLink
            :to="`/ingresos/${route.params.id}/editar`"
            class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-md font-medium transition-colors"
          >
            Editar
          </NuxtLink>
          <PDFGenerator
            :venta-id="venta?.idventa"
            button-text="Imprimir"
            button-class="bg-gray-600 hover:bg-gray-700 text-white px-4 py-2 rounded-md font-medium transition-colors"
            @success="onPDFSuccess"
            @error="onPDFError"
          />
        </div>
      </div>
    </div>

    <!-- Loading state -->
    <div v-if="loading" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error state -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-md p-4">
      <div class="flex">
        <svg class="w-5 h-5 text-red-400" fill="currentColor" viewBox="0 0 20 20">
          <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
        </svg>
        <div class="ml-3">
          <h3 class="text-sm font-medium text-red-800">Error al cargar la venta</h3>
          <p class="text-sm text-red-700 mt-1">{{ error }}</p>
        </div>
      </div>
    </div>

    <!-- Contenido principal -->
    <div v-else-if="venta" class="space-y-6">
      <!-- Información general -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-medium text-gray-900 mb-4">Información General</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Tipo de Documento
            </label>
            <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-sm font-medium" :class="{
              'bg-blue-100 text-blue-800': venta.txtID_TIPO_DOCUMENTO === '03',
              'bg-green-100 text-green-800': venta.txtID_TIPO_DOCUMENTO === '01',
              'bg-yellow-100 text-yellow-800': venta.txtID_TIPO_DOCUMENTO === 'NOTA_CREDITO',
              'bg-red-100 text-red-800': venta.txtID_TIPO_DOCUMENTO === 'NOTA_DEBITO'
            }">
              {{ venta.txtID_TIPO_DOCUMENTO }}
            </span>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Serie y Número
            </label>
            <p class="text-sm text-gray-900">{{ venta.txtSERIE }}-{{ venta.txtNUMERO }}</p>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Fecha
            </label>
            <p class="text-sm text-gray-900">{{ formatearFecha(venta.txtFECHA_DOCUMENTO) }}</p>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Estado de Pago
            </label>
            <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-sm font-medium" :class="{
              'bg-red-100 text-red-800': venta.estadopago === 'PENDIENTE',
              'bg-yellow-100 text-yellow-800': venta.estadopago === 'PARCIAL',
              'bg-green-100 text-green-800': venta.estadopago === 'PAGADO'
            }">
              {{ venta.estadopago }}
            </span>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Total
            </label>
            <p class="text-lg font-semibold text-gray-900">S/ {{ venta.txtTOTAL?.toFixed(2) }}</p>
          </div>
        </div>
        
        <div v-if="venta.observaciones" class="mt-4">
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Observaciones
          </label>
          <p class="text-sm text-gray-900">{{ venta.observaciones }}</p>
        </div>
      </div>

      <!-- Información del cliente -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-medium text-gray-900 mb-4">Cliente</h2>
        <div v-if="venta.cliente" class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Nombre / Razón Social
            </label>
            <p class="text-sm text-gray-900">{{ venta.cliente.nombre_razon_social }}</p>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Documento
            </label>
            <p class="text-sm text-gray-900">
              {{ venta.cliente.tipo_documento }} - {{ venta.cliente.numero_documento }}
            </p>
          </div>
          
          <div v-if="venta.cliente.direccion">
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Dirección
            </label>
            <p class="text-sm text-gray-900">{{ venta.cliente.direccion }}</p>
          </div>
          
          <div v-if="venta.cliente.telefono">
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Teléfono
            </label>
            <p class="text-sm text-gray-900">{{ venta.cliente.telefono }}</p>
          </div>
        </div>
      </div>

      <!-- Beneficiado (si existe) -->
      <div v-if="venta.beneficiado" class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-medium text-gray-900 mb-4">Beneficiado</h2>
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Nombre
            </label>
            <p class="text-sm text-gray-900">{{ venta.beneficiado.nombres }} {{ venta.beneficiado.apellidos }}</p>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Número de Colegiatura
            </label>
            <p class="text-sm text-gray-900">{{ venta.beneficiado.numero_colegiatura }}</p>
          </div>
        </div>
      </div>

      <!-- Detalles de la venta -->
      <div class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-medium text-gray-900 mb-4">Detalles de la Venta</h2>
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Concepto
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Cantidad
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Precio Unit.
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Subtotal
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="detalle in venta.detalles" :key="detalle.iddetalle_venta">
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="text-sm font-medium text-gray-900">{{ detalle.concepto?.nombre }}</div>
                  <div v-if="detalle.codigoproducto" class="text-sm text-gray-500">{{ detalle.codigoproducto }}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ detalle.txtCANTIDAD_ARTICULO }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  S/ {{ detalle.precio?.toFixed(2) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  S/ {{ (detalle.txtCANTIDAD_ARTICULO * detalle.precio)?.toFixed(2) }}
                </td>
              </tr>
            </tbody>
          </table>
        </div>
        
        <!-- Totales -->
        <div class="mt-6 flex justify-end">
          <div class="w-64">
            <div class="flex justify-between py-2">
              <span class="text-sm text-gray-600">Subtotal:</span>
              <span class="text-sm text-gray-900">S/ {{ venta.txtSUB_TOTAL?.toFixed(2) }}</span>
            </div>
            <div class="flex justify-between py-2">
              <span class="text-sm text-gray-600">IGV (18%):</span>
              <span class="text-sm text-gray-900">S/ {{ venta.txtIGV?.toFixed(2) }}</span>
            </div>
            <div class="flex justify-between py-2 border-t border-gray-200">
              <span class="text-base font-medium text-gray-900">Total:</span>
              <span class="text-base font-medium text-gray-900">S/ {{ venta.txtTOTAL?.toFixed(2) }}</span>
            </div>
          </div>
        </div>
      </div>

      <!-- Pagos -->
      <div v-if="venta.pagos && venta.pagos.length > 0" class="bg-white rounded-lg shadow p-6">
        <h2 class="text-lg font-medium text-gray-900 mb-4">Historial de Pagos</h2>
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Fecha
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Método
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Monto
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Referencia
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="pago in venta.pagos" :key="pago.idpago">
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ formatearFecha(pago.fecha_pago) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ pago.metodo_pago }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  S/ {{ pago.monto?.toFixed(2) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                  {{ pago.referencia || '-' }}
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import PDFGenerator from '~/components/shared/PDFGenerator.vue'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Router
const route = useRoute()

// Estado reactivo
const loading = ref(true)
const error = ref('')
const venta = ref<any>(null)

// Métodos
const cargarVenta = async () => {
  loading.value = true
  error.value = ''
  
  try {
    const response = await $fetch(`/api/ventas/${route.params.id}`)
    
    if (response.success) {
      venta.value = response.data
    } else {
      error.value = response.message || 'Error al cargar la venta'
    }
  } catch (err: any) {
    error.value = err.message || 'Error al cargar la venta'
  } finally {
    loading.value = false
  }
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return ''
  return new Date(fecha).toLocaleDateString('es-PE', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  })
}

const onPDFSuccess = () => {
  console.log('PDF generado exitosamente')
}

const onPDFError = (error: string) => {
  alert(`Error al generar PDF: ${error}`)
}

// Lifecycle
onMounted(() => {
  cargarVenta()
})
</script>