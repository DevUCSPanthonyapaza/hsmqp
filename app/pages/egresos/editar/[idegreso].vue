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
          <NuxtLink 
            :to="`/egresos/${route.params.idegreso}`"
            class="text-gray-500 hover:text-gray-700"
          >
            Detalle
          </NuxtLink>
          <span class="text-gray-400">/</span>
          <span class="text-gray-900 font-medium">Editar</span>
        </nav>
      </div>

      <!-- Título -->
      <div class="mb-6">
        <h1 class="text-2xl font-bold text-gray-900">Editar Egreso</h1>
        <p class="mt-1 text-sm text-gray-600">
          Modifica la información del egreso seleccionado
        </p>
      </div>

      <!-- Formulario de edición -->
      <div class="bg-white shadow rounded-lg">
        <div class="px-6 py-4 border-b border-gray-200">
          <h3 class="text-lg font-medium text-gray-900">Información del Egreso</h3>
        </div>
        <div class="p-6">
          <EgresoFormEditar 
            :egreso-id="route.params.idegreso as string"
            modo="edicion"
            @egreso-guardado="handleEgresoGuardado"
            @cancelar="handleCancelar"
          />
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
// Importar el componente explícitamente
import EgresoFormEditar from '~/components/egresos/EgresoFormEditar.vue'

const route = useRoute()
const router = useRouter()

// Validar que el parámetro idegreso existe
if (!route.params.idegreso) {
  throw createError({
    statusCode: 404,
    statusMessage: 'Egreso no encontrado'
  })
}

// Handlers para eventos del formulario
const handleEgresoGuardado = (egreso: any) => {
  // Redirigir al detalle del egreso después de guardar
  router.push(`/egresos/${egreso.idegreso}`)
}

const handleCancelar = () => {
  // Redirigir al detalle del egreso al cancelar
  router.push(`/egresos/${route.params.idegreso}`)
}

// Meta del head
definePageMeta({
  middleware: 'auth',
  layout: 'default'
})

useHead({
  title: `Editar Egreso - ${route.params.idegreso}`
})
</script>