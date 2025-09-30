<template>
  <div class="p-6">
    <!-- Header -->
    <div class="mb-6">
      <div class="flex items-center space-x-4">
        <NuxtLink
          :to="`/ingresos/${route.params.id}`"
          class="text-gray-500 hover:text-gray-700"
        >
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
          </svg>
        </NuxtLink>
        <div>
          <h1 class="text-2xl font-bold text-gray-900">
            Editar Venta
            <span v-if="ventaOriginal" class="text-gray-500">
              {{ ventaOriginal.txtSERIE }}-{{ ventaOriginal.txtNUMERO }}
            </span>
          </h1>
          <p class="text-gray-600">Modificar los datos de la venta</p>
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

    <!-- Formulario de edición -->
    <div v-else-if="ventaOriginal" class="bg-white rounded-lg shadow">
      <FormularioVenta
        :venta-inicial="ventaOriginal"
        :modo="'editar'"
        @guardar="manejarGuardar"
        @cancelar="manejarCancelar"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import FormularioVenta from '~/components/ingresos/FormularioVenta.vue'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Router
const route = useRoute()

// Estado reactivo
const loading = ref(true)
const error = ref('')
const ventaOriginal = ref<any>(null)

// Métodos
const cargarVenta = async () => {
  loading.value = true
  error.value = ''
  
  try {
    const response = await $fetch(`/api/ventas/${route.params.id}`)
    
    if (response.success) {
      ventaOriginal.value = response.data
    } else {
      error.value = response.message || 'Error al cargar la venta'
    }
  } catch (err: any) {
    error.value = err.message || 'Error al cargar la venta'
  } finally {
    loading.value = false
  }
}

const manejarGuardar = async (datosVenta: any) => {
  try {
    const response = await $fetch(`/api/ventas/${route.params.id}`, {
      method: 'PUT' as any,
      body: datosVenta
    })

    if (response.success) {
      // Mostrar mensaje de éxito
      console.log('Venta actualizada exitosamente:', response.data)
      
      // Redirigir al detalle de la venta
      await navigateTo(`/ingresos/${route.params.id}`)
    } else {
      console.error('Error al actualizar venta:', response.message)
      // Aquí podrías mostrar un toast o notificación de error
    }
  } catch (error) {
    console.error('Error al actualizar venta:', error)
    // Aquí podrías mostrar un toast o notificación de error
  }
}

const manejarCancelar = () => {
  navigateTo(`/ingresos/${route.params.id}`)
}

// Lifecycle
onMounted(() => {
  cargarVenta()
})
</script>