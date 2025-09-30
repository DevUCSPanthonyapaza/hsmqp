<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white border-b border-gray-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between h-16">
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
              <h1 class="text-2xl font-bold text-gray-900">Nueva Venta</h1>
              <p class="text-sm text-gray-600">Crear comprobante de venta paso a paso</p>
            </div>
          </div>
          
          <!-- Indicador de progreso en header -->
          <div v-if="pasoActual > 0 && pasoActual < 5" class="hidden md:flex items-center space-x-2 text-sm text-gray-600">
            <span>Paso {{ pasoActual }} de 4</span>
            <div class="w-24 bg-gray-200 rounded-full h-2">
              <div 
                class="bg-purple-600 h-2 rounded-full transition-all duration-300"
                :style="{ width: `${(pasoActual / 4) * 100}%` }"
              ></div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Contenido principal -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <StepperVenta
        :venta-inicial="ventaInicial"
        @paso-cambiado="manejarCambioPaso"
        @venta-finalizada="manejarVentaFinalizada"
        @cancelar="manejarCancelar"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import StepperVenta from '~/components/ingresos/StepperVenta.vue'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Estado reactivo
const pasoActual = ref(1)
const ventaInicial = ref(null)

// Métodos
const manejarCambioPaso = (nuevoPaso: number) => {
  pasoActual.value = nuevoPaso
}

const manejarVentaFinalizada = async (datosVenta: any) => {
  try {
    // Preparar los datos para enviar al backend
    const ventaParaEnviar = {
      tipo_documento: datosVenta.tipoDocumento,
      serie: datosVenta.serie,
      numero: datosVenta.numero,
      fecha_emision: datosVenta.fechaEmision,
      tipo_pago: datosVenta.metodoPago || 'EFECTIVO',
      tipo_operacion: datosVenta.tipoOperacion,
      tipo_receptor: datosVenta.tipoReceptor,
      receptor_id: datosVenta.receptor?.id,
      receptor_documento: datosVenta.receptor?.documento,
      receptor_nombre: datosVenta.receptor?.nombre,
      receptor_direccion: datosVenta.receptor?.direccion,
      subtotal: datosVenta.subtotal || 0,
      igv: datosVenta.igv || 0,
      total: datosVenta.total || 0,
      detalles: datosVenta.detalles?.map((detalle: any) => ({
        concepto_id: detalle.concepto?.id,
        concepto_nombre: detalle.concepto?.nombre,
        cantidad: detalle.cantidad,
        precio_unitario: detalle.precioUnitario,
        descuento: detalle.descuento || 0,
        total: detalle.total,
        observacion: detalle.observacion || ''
      })) || []
    }

    const response = await $fetch('/api/ventas', {
      method: 'POST',
      body: ventaParaEnviar
    })

    if (response.success) {
      console.log('Venta creada exitosamente:', response.data)
      // El stepper manejará la navegación al paso de éxito
      return response.data
    } else {
      console.error('Error al crear venta:', response.message)
      throw new Error(response.message || 'Error al crear la venta')
    }
  } catch (error) {
    console.error('Error al crear venta:', error)
    throw error
  }
}

const manejarCancelar = () => {
  navigateTo('/ingresos')
}

// Verificar si hay datos de venta en la URL (para edición)
const route = useRoute()
if (route.query.editar && route.query.id) {
  // Cargar datos de venta existente para edición
  // Esta funcionalidad se puede implementar más adelante
  console.log('Modo edición para venta ID:', route.query.id)
}
</script>