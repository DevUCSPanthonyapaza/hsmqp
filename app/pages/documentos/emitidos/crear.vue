<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <nav class="flex" aria-label="Breadcrumb">
              <ol class="flex items-center space-x-4">
                <li>
                  <NuxtLink to="/documentos" class="text-gray-400 hover:text-gray-500">
                    <svg class="flex-shrink-0 h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                      <path d="M10.707 2.293a1 1 0 00-1.414 0l-7 7a1 1 0 001.414 1.414L9 5.414V17a1 1 0 102 0V5.414l5.293 5.293a1 1 0 001.414-1.414l-7-7z" />
                    </svg>
                    <span class="sr-only">Documentos</span>
                  </NuxtLink>
                </li>
                <li>
                  <div class="flex items-center">
                    <svg class="flex-shrink-0 h-5 w-5 text-gray-300" fill="currentColor" viewBox="0 0 20 20">
                      <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                    </svg>
                    <NuxtLink to="/documentos" class="ml-4 text-sm font-medium text-gray-500 hover:text-gray-700">
                      Documentos
                    </NuxtLink>
                  </div>
                </li>
                <li>
                  <div class="flex items-center">
                    <svg class="flex-shrink-0 h-5 w-5 text-gray-300" fill="currentColor" viewBox="0 0 20 20">
                      <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                    </svg>
                    <span class="ml-4 text-sm font-medium text-gray-500">Emitidos</span>
                  </div>
                </li>
                <li>
                  <div class="flex items-center">
                    <svg class="flex-shrink-0 h-5 w-5 text-gray-300" fill="currentColor" viewBox="0 0 20 20">
                      <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                    </svg>
                    <span class="ml-4 text-sm font-medium text-gray-900">Crear</span>
                  </div>
                </li>
              </ol>
            </nav>
            <h1 class="mt-2 text-3xl font-bold text-gray-900">Crear Documento Emitido</h1>
            <p class="mt-1 text-sm text-gray-600">
              Complete la información del nuevo documento a emitir
            </p>
          </div>
        </div>
      </div>
    </div>

    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Formulario -->
      <div class="bg-white shadow rounded-lg">
        <form @submit.prevent="guardarDocumento" class="space-y-6 p-6">
          <!-- Información básica -->
          <div class="border-b border-gray-200 pb-6">
            <h3 class="text-lg font-medium text-gray-900 mb-4">Información Básica</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label for="nro_documento" class="block text-sm font-medium text-gray-700 mb-1">
                  Número de Documento *
                </label>
                <input
                  id="nro_documento"
                  v-model="formulario.nro_documento"
                  type="text"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  placeholder="Ej: DOC-2024-001"
                />
              </div>

              <div>
                <label for="fecha_emision" class="block text-sm font-medium text-gray-700 mb-1">
                  Fecha de Emisión *
                </label>
                <input
                  id="fecha_emision"
                  v-model="formulario.fecha_emision"
                  type="date"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
              </div>

              <div>
                <label for="destinatario" class="block text-sm font-medium text-gray-700 mb-1">
                  Destinatario *
                </label>
                <input
                  id="destinatario"
                  v-model="formulario.destinatario"
                  type="text"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  placeholder="Nombre del destinatario"
                />
              </div>

              <div>
                <label for="estado" class="block text-sm font-medium text-gray-700 mb-1">
                  Estado
                </label>
                <select
                  id="estado"
                  v-model="formulario.estado"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="Borrador">Borrador</option>
                  <option value="Pendiente Firma">Pendiente Firma</option>
                  <option value="Firmado">Firmado</option>
                </select>
              </div>
            </div>
          </div>

          <!-- Tipo de documento -->
          <div class="border-b border-gray-200 pb-6">
            <h3 class="text-lg font-medium text-gray-900 mb-4">Tipo de Documento</h3>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label for="tipo_codigo" class="block text-sm font-medium text-gray-700 mb-1">
                  Código de Tipo *
                </label>
                <select
                  id="tipo_codigo"
                  v-model="formulario.tipo_codigo"
                  @change="actualizarTipoNombre"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="">Seleccione un tipo</option>
                  <option
                    v-for="tipo in tiposDocumentoEmitidos"
                    :key="tipo.codigo"
                    :value="tipo.codigo"
                  >
                    {{ tipo.codigo }} - {{ tipo.nombre }}
                  </option>
                </select>
              </div>

              <div>
                <label for="tipo_nombre" class="block text-sm font-medium text-gray-700 mb-1">
                  Nombre del Tipo *
                </label>
                <input
                  id="tipo_nombre"
                  v-model="formulario.tipo_nombre"
                  type="text"
                  required
                  readonly
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm bg-gray-50 text-gray-500"
                  placeholder="Se completará automáticamente"
                />
              </div>
            </div>
          </div>

          <!-- Contenido -->
          <div class="border-b border-gray-200 pb-6">
            <h3 class="text-lg font-medium text-gray-900 mb-4">Contenido</h3>
            <div class="space-y-6">
              <div>
                <label for="asunto" class="block text-sm font-medium text-gray-700 mb-1">
                  Asunto *
                </label>
                <input
                  id="asunto"
                  v-model="formulario.asunto"
                  type="text"
                  required
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  placeholder="Asunto del documento"
                />
              </div>

              <div>
                <label for="observaciones" class="block text-sm font-medium text-gray-700 mb-1">
                  Observaciones
                </label>
                <textarea
                  id="observaciones"
                  v-model="formulario.observaciones"
                  rows="4"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  placeholder="Observaciones adicionales..."
                ></textarea>
              </div>

              <div>
                <label for="archivo_url" class="block text-sm font-medium text-gray-700 mb-1">
                  URL del Archivo
                </label>
                <input
                  id="archivo_url"
                  v-model="formulario.archivo_url"
                  type="url"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  placeholder="https://ejemplo.com/archivo.pdf"
                />
              </div>
            </div>
          </div>

          <!-- Mensajes de error -->
          <div v-if="error" class="rounded-md bg-red-50 p-4">
            <div class="flex">
              <div class="flex-shrink-0">
                <svg class="h-5 w-5 text-red-400" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
                </svg>
              </div>
              <div class="ml-3">
                <h3 class="text-sm font-medium text-red-800">Error al crear el documento</h3>
                <div class="mt-2 text-sm text-red-700">
                  <p>{{ error }}</p>
                </div>
              </div>
            </div>
          </div>

          <!-- Botones de acción -->
          <div class="flex justify-end space-x-3 pt-6">
            <NuxtLink
              to="/documentos"
              class="inline-flex items-center px-4 py-2 border border-gray-300 shadow-sm text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              Cancelar
            </NuxtLink>
            <button
              type="submit"
              :disabled="loading"
              class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <svg v-if="loading" class="animate-spin -ml-1 mr-3 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              {{ loading ? 'Guardando...' : 'Crear Documento' }}
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { CrearDocumentoEmitidoRequest } from '~/composables/useDocumentosEmitidos'
import type { DocumentoTipo } from '~/composables/useDocumentosTipos'
import { useDocumentosEmitidos } from '~/composables/useDocumentosEmitidos'
import { useDocumentosTipos } from '~/composables/useDocumentosTipos'

// Composables
const { crearDocumentoEmitido, loading, error, limpiarError } = useDocumentosEmitidos()
const { documentosTipos, obtenerDocumentosTipos } = useDocumentosTipos()
const router = useRouter()

// Estado reactivo
const formulario = ref<CrearDocumentoEmitidoRequest>({
  nro_documento: '',
  fecha_emision: new Date().toISOString().split('T')[0],
  destinatario: '',
  asunto: '',
  tipo_codigo: '',
  tipo_nombre: '',
  archivo_url: '',
  estado: 'Borrador',
  observaciones: ''
})

// Computed
const tiposDocumentoEmitidos = computed(() => 
  documentosTipos.value.filter((tipo: DocumentoTipo) => 
    tipo.categoria === 'Emitido' && tipo.estado === 'Activo'
  )
)

// Métodos
const actualizarTipoNombre = () => {
  const tipoSeleccionado = tiposDocumentoEmitidos.value.find(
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
    
    const resultado = await crearDocumentoEmitido(formulario.value)
    
    if (resultado) {
      await router.push('/documentos')
    }
  } catch (err) {
    console.error('Error al crear documento:', err)
  }
}

// Cargar datos iniciales
onMounted(async () => {
  await obtenerDocumentosTipos()
})
</script>