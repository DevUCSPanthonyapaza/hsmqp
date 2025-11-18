<template>
  <div class="min-h-screen bg-gray-50 py-6">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <!-- Header con navegación -->
      <div class="mb-6">
        <nav class="flex items-center space-x-4 text-sm">
          <NuxtLink 
            to="/egresos" 
            class="text-gray-500 hover:text-gray-700 flex items-center"
          >
            <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18" />
            </svg>
            Egresos
          </NuxtLink>
          <span class="text-gray-400">/</span>
          <span class="text-gray-900 font-medium">Detalle del Egreso</span>
        </nav>
      </div>

      <!-- Loading state -->
      <div v-if="cargando" class="flex justify-center items-center py-12">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        <span class="ml-2 text-gray-600">Cargando egreso...</span>
      </div>

      <!-- Error state -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-md p-4">
        <div class="flex">
          <div class="flex-shrink-0">
            <svg class="h-5 w-5 text-red-400" viewBox="0 0 20 20" fill="currentColor">
              <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
            </svg>
          </div>
          <div class="ml-3">
            <h3 class="text-sm font-medium text-red-800">Error al cargar el egreso</h3>
            <p class="mt-1 text-sm text-red-700">{{ error }}</p>
          </div>
        </div>
      </div>

      <!-- Egreso content -->
      <div v-else-if="egreso" class="space-y-6">
        <!-- Header con acciones -->
        <div class="flex justify-between items-start">
          <div>
            <h1 class="text-2xl font-bold text-gray-900">
              {{ egreso.serie }}-{{ egreso.numero }}
            </h1>
            <p class="mt-1 text-sm text-gray-600">
              Información completa del egreso seleccionado
            </p>
          </div>
          <div class="flex space-x-3">
            <NuxtLink 
              :to="`/egresos/editar/${route.params.idegreso}`"
              class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
              </svg>
              Editar Egreso
            </NuxtLink>
            <button
              v-if="(egreso.saldo_pendiente || 0) > 0"
              @click="registrarPago"
              class="inline-flex items-center px-3 py-2 border border-transparent text-sm leading-4 font-medium rounded-md text-white bg-green-600 hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500"
            >
              <svg class="-ml-0.5 mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6" />
              </svg>
              Registrar Pago
            </button>
          </div>
        </div>

        <!-- Estado del egreso -->
        <div class="bg-white shadow rounded-lg p-6">
          <div class="flex items-center justify-between">
            <div>
              <h3 class="text-lg font-medium text-gray-900">Estado del Egreso</h3>
              <div class="mt-2 flex items-center space-x-4">
                <span class="text-sm text-gray-500">
                  Documento: {{ egreso.tipo_documento }}
                </span>
              </div>
            </div>
            <div class="text-right">
              <p class="text-sm text-gray-500">Saldo Pendiente</p>
              <p class="text-2xl font-bold" :class="{
                'text-red-600': (egreso.saldo_pendiente || 0) > 0,
                'text-green-600': (egreso.saldo_pendiente || 0) === 0
              }">
                {{ simboloMoneda }} {{ (egreso.saldo_pendiente || 0).toFixed(2) }}
              </p>
            </div>
          </div>
        </div>

        <!-- Información del documento -->
        <div class="bg-white shadow rounded-lg p-6">
          <h3 class="text-lg font-medium text-gray-900 mb-4">Información del Documento</h3>
          <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <div>
              <dt class="text-sm font-medium text-gray-500">Tipo de Documento</dt>
              <dd class="mt-1 text-sm text-gray-900">{{ egreso.tipo_documento }}</dd>
            </div>
            <div>
              <dt class="text-sm font-medium text-gray-500">Fecha</dt>
              <dd class="mt-1 text-sm text-gray-900">{{ egreso.fecha ? formatearFecha(egreso.fecha) : 'N/A' }}</dd>
            </div>
            <div v-if="egreso.orden_compra">
              <dt class="text-sm font-medium text-gray-500">Orden de Compra</dt>
              <dd class="mt-1 text-sm text-gray-900">{{ egreso.orden_compra }}</dd>
            </div>
            <div>
              <dt class="text-sm font-medium text-gray-500">Moneda</dt>
              <dd class="mt-1 text-sm text-gray-900">{{ egreso.moneda }}</dd>
            </div>
          </div>
        </div>

        <!-- Información del proveedor -->
        <div v-if="egreso.proveedor" class="bg-white shadow rounded-lg p-6">
          <h3 class="text-lg font-medium text-gray-900 mb-4">Información del Proveedor</h3>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <dt class="text-sm font-medium text-gray-500">Razón Social</dt>
              <dd class="mt-1 text-sm text-gray-900">{{ egreso.proveedor.razon_social }}</dd>
            </div>
            <div>
              <dt class="text-sm font-medium text-gray-500">Documento</dt>
              <dd class="mt-1 text-sm text-gray-900">
                {{ egreso.proveedor.tipo_documento }} - {{ egreso.proveedor.numero_documento }}
              </dd>
            </div>
            <div v-if="egreso.proveedor.nombre_comercial">
              <dt class="text-sm font-medium text-gray-500">Nombre Comercial</dt>
              <dd class="mt-1 text-sm text-gray-900">{{ egreso.proveedor.nombre_comercial }}</dd>
            </div>
            <div v-if="egreso.proveedor.correo">
              <dt class="text-sm font-medium text-gray-500">Correo</dt>
              <dd class="mt-1 text-sm text-gray-900">{{ egreso.proveedor.correo }}</dd>
            </div>
          </div>
        </div>

        <!-- Totales -->
        <div class="bg-white shadow rounded-lg p-6">
          <h3 class="text-lg font-medium text-gray-900 mb-4">Totales</h3>
          <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
            <div>
              <dt class="text-sm font-medium text-gray-500">Subtotal</dt>
              <dd class="mt-1 text-lg font-semibold text-gray-900">{{ simboloMoneda }} {{ (egreso.subtotal || 0).toFixed(2) }}</dd>
            </div>
            <div>
              <dt class="text-sm font-medium text-gray-500">IGV</dt>
              <dd class="mt-1 text-lg font-semibold text-gray-900">{{ simboloMoneda }} {{ (egreso.igv || 0).toFixed(2) }}</dd>
            </div>
            <div>
              <dt class="text-sm font-medium text-gray-500">Total</dt>
              <dd class="mt-1 text-xl font-bold text-gray-900">{{ simboloMoneda }} {{ (egreso.total || 0).toFixed(2) }}</dd>
            </div>
            <div>
              <dt class="text-sm font-medium text-gray-500">Total Pagado</dt>
              <dd class="mt-1 text-lg font-semibold text-green-600">{{ simboloMoneda }} {{ (egreso.total_pagado || 0).toFixed(2) }}</dd>
            </div>
          </div>
        </div>

        <!-- Detalles del egreso -->
        <div v-if="egreso.detalles && egreso.detalles.length > 0" class="bg-white shadow rounded-lg p-6">
          <h3 class="text-lg font-medium text-gray-900 mb-4">Detalles del Egreso</h3>
          <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Descripción</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Cantidad</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Precio Unit.</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Subtotal</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">IGV</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Total</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="detalle in egreso.detalles" :key="detalle.iddetalle">
                  <td class="px-6 py-4 text-sm text-gray-900">
                    {{ detalle.descripcion }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ detalle.cantidad }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ simboloMoneda }} {{ (detalle.precio || 0).toFixed(2) }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ simboloMoneda }} {{ (detalle.subtotal || 0).toFixed(2) }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ simboloMoneda }} {{ (detalle.igv || 0).toFixed(2) }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                    {{ simboloMoneda }} {{ (detalle.total || 0).toFixed(2) }}
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>

        <!-- Observaciones -->
        <div v-if="egreso.observaciones" class="bg-white shadow rounded-lg p-6">
          <h3 class="text-lg font-medium text-gray-900 mb-4">Observaciones</h3>
          <p class="text-sm text-gray-700 whitespace-pre-wrap">{{ egreso.observaciones }}</p>
        </div>

        <!-- Historial de pagos -->
        <div v-if="egreso.pagos && egreso.pagos.length > 0" class="bg-white shadow rounded-lg p-6">
          <h3 class="text-lg font-medium text-gray-900 mb-4">Historial de Pagos</h3>
          <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Fecha</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Monto</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Método</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Referencia</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="pago in egreso.pagos" :key="pago.idpago">
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ formatearFecha(pago.fecha) }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                    {{ simboloMoneda }} {{ (pago.monto || 0).toFixed(2) }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ pago.metodo_pago }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    {{ pago.referencia || '-' }}
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- Modal de pago -->
      <PagoEgresoForm
        v-if="egreso"
        :show="mostrarModalPago"
        :egreso="egreso"
        @close="mostrarModalPago = false"
        @pago-registrado="onPagoRegistrado"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
// Importación explícita del componente
import PagoEgresoForm from '~/components/egresos/PagoEgresoForm.vue'

const route = useRoute()

// Validar que el parámetro idegreso existe
if (!route.params.idegreso) {
  throw createError({
    statusCode: 404,
    statusMessage: 'Egreso no encontrado'
  })
}

// Meta del head
definePageMeta({
  middleware: 'auth',
  layout: 'default'
})

useHead({
  title: `Detalle del Egreso - ${route.params.idegreso}`
})

// Estados reactivos
const cargando = ref(true)
const error = ref<string | null>(null)
const egreso = ref<any>(null)
const mostrarModalPago = ref(false)

// Símbolo de moneda
const simboloMoneda = 'S/.'

// Función para formatear fechas
const formatearFecha = (fecha: string) => {
  if (!fecha) return 'N/A'
  try {
    return new Date(fecha).toLocaleDateString('es-PE', {
      year: 'numeric',
      month: '2-digit',
      day: '2-digit'
    })
  } catch (e) {
    return fecha
  }
}

// Función para cargar el egreso
const cargarEgreso = async () => {
  try {
    cargando.value = true
    error.value = null
    
    const idegreso = route.params.idegreso as string
    
    if (!idegreso) {
      throw new Error('ID del egreso no válido')
    }

    const response = await $fetch(`/api/egresos/${idegreso}`)
    
    if (!response || !response.success) {
      throw new Error(response?.message || 'No se encontró el egreso')
    }
    
    egreso.value = response.data
  } catch (e: any) {
    console.error('Error al cargar egreso:', e)
    error.value = e.message || 'Error al cargar el egreso'
  } finally {
    cargando.value = false
  }
}

// Función para registrar pago
const registrarPago = () => {
  mostrarModalPago.value = true
}

// Función que se ejecuta cuando se registra un pago
const onPagoRegistrado = () => {
  mostrarModalPago.value = false
  // Recargar el egreso para actualizar los datos
  cargarEgreso()
}

// Cargar el egreso al montar el componente
onMounted(() => {
  cargarEgreso()
})

// Observar cambios en la ruta para recargar si cambia el ID
watch(() => route.params.idegreso, () => {
  if (route.params.idegreso) {
    cargarEgreso()
  }
})
</script>