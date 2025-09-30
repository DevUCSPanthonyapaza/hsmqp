<template>
  <div class="min-h-screen bg-gray-50 py-8">
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
      <!-- Header -->
      <div class="mb-8">
        <div class="flex items-center justify-between">
          <div>
            <h1 class="text-3xl font-bold text-gray-900">Crear Documento Recepcionado</h1>
            <p class="mt-2 text-gray-600">Registra un nuevo documento recepcionado en el sistema</p>
          </div>
          <NuxtLink 
            to="/documentos" 
            class="inline-flex items-center px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            <Icon name="heroicons:arrow-left" class="w-4 h-4 mr-2" />
            Volver
          </NuxtLink>
        </div>
      </div>

      <!-- Formulario -->
      <div class="bg-white shadow-sm rounded-lg">
        <form @submit.prevent="crearDocumento" class="p-6 space-y-6">
          <!-- Información básica -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Número de documento -->
            <div>
              <label for="nro_documento" class="block text-sm font-medium text-gray-700 mb-2">
                Número de Documento *
              </label>
              <input
                id="nro_documento"
                v-model="formulario.nro_documento"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                placeholder="Ej: DOC-2024-001"
                required
              />
            </div>

            <!-- Fecha de recepción -->
            <div>
              <label for="fecha_recepcion" class="block text-sm font-medium text-gray-700 mb-2">
                Fecha de Recepción *
              </label>
              <input
                id="fecha_recepcion"
                v-model="formulario.fecha_recepcion"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                required
              />
            </div>

            <!-- Remitente -->
            <div>
              <label for="remitente" class="block text-sm font-medium text-gray-700 mb-2">
                Remitente *
              </label>
              <input
                id="remitente"
                v-model="formulario.remitente"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                placeholder="Nombre del remitente"
                required
              />
            </div>

            <!-- Tipo de documento -->
            <div>
              <label for="tipo_codigo" class="block text-sm font-medium text-gray-700 mb-2">
                Tipo de Documento *
              </label>
              <div class="space-y-2">
                <select
                  v-model="formulario.tipo_codigo"
                  @change="actualizarTipoNombre"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                  required
                >
                  <option value="">Seleccionar tipo</option>
                  <option 
                    v-for="tipo in tiposDocumentoRecibidos" 
                    :key="tipo.id" 
                    :value="tipo.codigo"
                  >
                    {{ tipo.nombre }}
                  </option>
                </select>
                <input
                  v-model="formulario.tipo_nombre"
                  type="hidden"
                />
              </div>
            </div>
          </div>

          <!-- Asunto -->
          <div>
            <label for="asunto" class="block text-sm font-medium text-gray-700 mb-2">
              Asunto *
            </label>
            <input
              id="asunto"
              v-model="formulario.asunto"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              placeholder="Asunto del documento"
              required
            />
          </div>

          <!-- Archivo -->
          <div>
            <label for="archivo_url" class="block text-sm font-medium text-gray-700 mb-2">
              URL del Archivo
            </label>
            <input
              id="archivo_url"
              v-model="formulario.archivo_url"
              type="url"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              placeholder="https://ejemplo.com/documento.pdf"
            />
          </div>

          <!-- Estado -->
          <div>
            <label for="estado" class="block text-sm font-medium text-gray-700 mb-2">
              Estado *
            </label>
            <select
              id="estado"
              v-model="formulario.estado"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              required
            >
              <option value="Pendiente">Pendiente</option>
              <option value="En Revisión">En Revisión</option>
              <option value="Archivado">Archivado</option>
            </select>
          </div>

          <!-- Observaciones -->
          <div>
            <label for="observaciones" class="block text-sm font-medium text-gray-700 mb-2">
              Observaciones
            </label>
            <textarea
              id="observaciones"
              v-model="formulario.observaciones"
              rows="4"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              placeholder="Observaciones adicionales..."
            ></textarea>
          </div>

          <!-- Error -->
          <div v-if="error" class="bg-red-50 border border-red-200 rounded-md p-4">
            <div class="flex">
              <Icon name="heroicons:exclamation-triangle" class="h-5 w-5 text-red-400" />
              <div class="ml-3">
                <h3 class="text-sm font-medium text-red-800">Error</h3>
                <p class="mt-1 text-sm text-red-700">{{ error }}</p>
              </div>
            </div>
          </div>

          <!-- Botones de acción -->
          <div class="flex justify-end space-x-4 pt-6 border-t border-gray-200">
            <NuxtLink
              to="/documentos"
              class="px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              Cancelar
            </NuxtLink>
            <button
              type="submit"
              :disabled="loading"
              class="px-4 py-2 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <Icon v-if="loading" name="heroicons:arrow-path" class="w-4 h-4 mr-2 animate-spin" />
              {{ loading ? 'Creando...' : 'Crear Documento' }}
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { CrearDocumentoRecibidoRequest } from '~/composables/useDocumentosRecibidos'
import type { DocumentoTipo } from '~/composables/useDocumentosTipos'
import { useDocumentosRecibidos } from '~/composables/useDocumentosRecibidos'
import { useDocumentosTipos } from '~/composables/useDocumentosTipos'

// Composables
const { crearDocumentoRecibido, loading, error, limpiarError } = useDocumentosRecibidos()
const { documentosTipos, obtenerDocumentosTipos } = useDocumentosTipos()
const router = useRouter()

// Estado reactivo
const formulario = ref<CrearDocumentoRecibidoRequest>({
  nro_documento: '',
  fecha_recepcion: new Date().toISOString().split('T')[0],
  remitente: '',
  asunto: '',
  tipo_codigo: '',
  tipo_nombre: '',
  archivo_url: '',
  estado: 'Pendiente',
  observaciones: ''
})

// Computed
const tiposDocumentoRecibidos = computed(() => 
  documentosTipos.value.filter((tipo: DocumentoTipo) => 
    tipo.categoria === 'Recibido' && tipo.estado === 'Activo'
  )
)

// Métodos
const actualizarTipoNombre = () => {
  const tipoSeleccionado = tiposDocumentoRecibidos.value.find(
    (tipo: DocumentoTipo) => tipo.codigo === formulario.value.tipo_codigo
  )
  if (tipoSeleccionado) {
    formulario.value.tipo_nombre = tipoSeleccionado.nombre
  } else {
    formulario.value.tipo_nombre = ''
  }
}

const crearDocumento = async () => {
  try {
    limpiarError()
    
    const resultado = await crearDocumentoRecibido(formulario.value)
    
    if (resultado) {
      await router.push('/documentos')
    }
  } catch (err) {
    console.error('Error al crear documento:', err)
  }
}

// Cargar tipos de documento al montar
onMounted(async () => {
  await obtenerDocumentosTipos()
})
</script>