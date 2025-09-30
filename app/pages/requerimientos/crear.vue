<template>
  <div class="container mx-auto px-4 py-8">
    <div class="max-w-4xl mx-auto">
      <!-- Header -->
      <div class="mb-6">
        <div class="flex items-center justify-between">
          <div>
            <h1 class="text-2xl font-bold text-gray-900">Crear Nuevo Requerimiento</h1>
            <p class="text-gray-600 mt-1">Complete el formulario para crear un nuevo requerimiento</p>
          </div>
          <NuxtLink 
            to="/requerimientos" 
            class="inline-flex items-center px-4 py-2 bg-gray-500 text-white rounded-md hover:bg-gray-600 transition-colors"
          >
            <Icon name="heroicons:arrow-left" class="w-5 h-5 mr-2" />
            Volver
          </NuxtLink>
        </div>
      </div>

      <!-- Formulario -->
      <div class="bg-white rounded-lg shadow-md p-6">
        <form @submit.prevent="guardarRequerimiento" class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Solicitante *
            </label>
            <input
              v-model="formularioRequerimiento.solicitante"
              type="text"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              placeholder="Nombre del solicitante"
            />
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Fecha de Solicitud *
            </label>
            <input
              v-model="formularioRequerimiento.fecha_solicitud"
              type="date"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            />
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Tipo de Requerimiento *
            </label>
            <select
              v-model="formularioRequerimiento.tipo_codigo"
              @change="actualizarTipoNombre"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            >
              <option value="">Seleccionar tipo</option>
              <option
                v-for="tipo in tiposRequerimientos"
                :key="tipo.codigo"
                :value="tipo.codigo"
              >
                {{ tipo.codigo }} - {{ tipo.nombre }}
              </option>
            </select>
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Estado
            </label>
            <select
              v-model="formularioRequerimiento.estado"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
            >
              <option value="Pendiente">Pendiente</option>
              <option value="En Proceso">En Proceso</option>
              <option value="Aprobado">Aprobado</option>
              <option value="Rechazado">Rechazado</option>
            </select>
          </div>

          <div class="md:col-span-2">
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Descripción *
            </label>
            <textarea
              v-model="formularioRequerimiento.descripcion"
              required
              rows="3"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              placeholder="Descripción detallada del requerimiento"
            ></textarea>
          </div>

          <div class="md:col-span-2">
            <label class="block text-sm font-medium text-gray-700 mb-1">
              Observaciones
            </label>
            <textarea
              v-model="formularioRequerimiento.observaciones"
              rows="2"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              placeholder="Observaciones adicionales"
            ></textarea>
          </div>

          <div class="md:col-span-2 flex gap-2">
            <button
              type="submit"
              :disabled="loading"
              class="px-4 py-2 bg-blue-600 text-white rounded-md hover:bg-blue-700 disabled:opacity-50 flex items-center"
            >
              <Icon v-if="loading" name="heroicons:arrow-path" class="w-4 h-4 mr-2 animate-spin" />
              {{ loading ? 'Creando...' : 'Crear Requerimiento' }}
            </button>
            
            <NuxtLink
              to="/requerimientos"
              class="px-4 py-2 bg-gray-500 text-white rounded-md hover:bg-gray-600"
            >
              Cancelar
            </NuxtLink>
          </div>
        </form>

        <!-- Mostrar errores -->
        <div v-if="error" class="mt-4 p-3 bg-red-100 border border-red-400 text-red-700 rounded">
          {{ error }}
        </div>

        <!-- Mostrar éxito -->
        <div v-if="exito" class="mt-4 p-3 bg-green-100 border border-green-400 text-green-700 rounded">
          {{ exito }}
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { useRequerimientos } from '~/composables/useRequerimientos'
import { useRequerimientosTipos } from '~/composables/useRequerimientosTipos'

// Composables
const {
  loading,
  error,
  crearRequerimiento,
  limpiarError
} = useRequerimientos()

const {
  requerimientosTipos,
  obtenerRequerimientosTipos
} = useRequerimientosTipos()

// Estado reactivo
const exito = ref('')

const formularioRequerimiento = ref<{
  solicitante: string
  tipo_codigo: string
  tipo_nombre: string
  descripcion: string
  fecha_solicitud: string
  estado: 'Pendiente' | 'En Proceso' | 'Aprobado' | 'Rechazado'
  observaciones: string
}>({
  solicitante: '',
  tipo_codigo: '',
  tipo_nombre: '',
  descripcion: '',
  fecha_solicitud: new Date().toISOString().split('T')[0],
  estado: 'Pendiente' as const,
  observaciones: ''
})

// Computed
const tiposRequerimientos = computed(() => 
  requerimientosTipos.value.filter(tipo => tipo.estado === 'Activo')
)

// Métodos
const actualizarTipoNombre = () => {
  const tipoSeleccionado = tiposRequerimientos.value.find(
    tipo => tipo.codigo === formularioRequerimiento.value.tipo_codigo
  )
  if (tipoSeleccionado && tipoSeleccionado.nombre) {
    formularioRequerimiento.value.tipo_nombre = tipoSeleccionado.nombre
  } else {
    formularioRequerimiento.value.tipo_nombre = ''
  }
}

const guardarRequerimiento = async () => {
  try {
    limpiarError()
    exito.value = ''
    
    await crearRequerimiento(formularioRequerimiento.value)
    
    exito.value = 'Requerimiento creado exitosamente'
    
    // Limpiar formulario después de crear
    setTimeout(() => {
      limpiarFormulario()
      exito.value = ''
      // Redirigir a la lista después de 2 segundos
      navigateTo('/requerimientos')
    }, 2000)
    
  } catch (err) {
    console.error('Error al crear requerimiento:', err)
  }
}

const limpiarFormulario = () => {
  formularioRequerimiento.value = {
    solicitante: '',
    tipo_codigo: '',
    tipo_nombre: '',
    descripcion: '',
    fecha_solicitud: new Date().toISOString().split('T')[0],
    estado: 'Pendiente' as const,
    observaciones: ''
  }
}

// Cargar tipos de requerimientos al montar
onMounted(async () => {
  await obtenerRequerimientosTipos()
})
</script>