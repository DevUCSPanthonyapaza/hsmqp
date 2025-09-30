<template>
  <div class="min-h-screen bg-gray-50 py-8">
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
      <!-- Header -->
      <div class="mb-8">
        <div class="flex items-center justify-between">
          <div>
            <h1 class="text-3xl font-bold text-gray-900">Editar Documento Emitido</h1>
            <p class="mt-2 text-gray-600">Modifica la información del documento emitido</p>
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

      <!-- Loading -->
      <div v-if="loading && !documentoEmitidoActual" class="flex justify-center items-center py-12">
        <Icon name="heroicons:arrow-path" class="w-8 h-8 animate-spin text-blue-500" />
        <span class="ml-2 text-gray-600">Cargando documento...</span>
      </div>

      <!-- Formulario -->
      <div v-else-if="documentoEmitidoActual" class="bg-white shadow-sm rounded-lg">
        <form @submit.prevent="actualizarDocumento" class="p-6 space-y-6">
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

            <!-- Fecha de emisión -->
            <div>
              <label for="fecha_emision" class="block text-sm font-medium text-gray-700 mb-2">
                Fecha de Emisión *
              </label>
              <input
                id="fecha_emision"
                v-model="formulario.fecha_emision"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                required
              />
            </div>

            <!-- Destinatario -->
            <div>
              <label for="destinatario" class="block text-sm font-medium text-gray-700 mb-2">
                Destinatario *
              </label>
              <input
                id="destinatario"
                v-model="formulario.destinatario"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                placeholder="Nombre del destinatario"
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
                    v-for="tipo in tiposDocumentoEmitidos" 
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
              <option value="Borrador">Borrador</option>
              <option value="Pendiente Firma">Pendiente Firma</option>
              <option value="Firmado">Firmado</option>
              <option value="Enviado">Enviado</option>
              <option value="Entregado">Entregado</option>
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
              {{ loading ? 'Actualizando...' : 'Actualizar Documento' }}
            </button>
          </div>
        </form>
      </div>

      <!-- Error al cargar -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-md p-4">
        <div class="flex">
          <Icon name="heroicons:exclamation-triangle" class="h-5 w-5 text-red-400" />
          <div class="ml-3">
            <h3 class="text-sm font-medium text-red-800">Error al cargar el documento</h3>
            <p class="mt-1 text-sm text-red-700">{{ error }}</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { ActualizarDocumentoEmitidoRequest } from '~/composables/useDocumentosEmitidos'
import type { DocumentoTipo } from '~/composables/useDocumentosTipos'
import { useDocumentosEmitidos } from '~/composables/useDocumentosEmitidos'
import { useDocumentosTipos } from '~/composables/useDocumentosTipos'

// Composables
const { 
  documentoEmitidoActual, 
  obtenerDocumentoEmitidoPorId, 
  actualizarDocumentoEmitido, 
  loading, 
  error, 
  limpiarError 
} = useDocumentosEmitidos()
const { documentosTipos, obtenerDocumentosTipos } = useDocumentosTipos()
const route = useRoute()
const router = useRouter()

// Estado reactivo
const formulario = ref<ActualizarDocumentoEmitidoRequest>({
  nro_documento: '',
  fecha_emision: '',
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

const cargarFormulario = () => {
  if (documentoEmitidoActual.value) {
    const doc = documentoEmitidoActual.value
    formulario.value = {
      nro_documento: doc.nro_documento,
      fecha_emision: doc.fecha_emision,
      destinatario: doc.destinatario,
      asunto: doc.asunto,
      tipo_codigo: doc.tipo_codigo,
      tipo_nombre: doc.tipo_nombre,
      archivo_url: doc.archivo_url || '',
      estado: doc.estado,
      observaciones: doc.observaciones || ''
    }
  }
}

const actualizarDocumento = async () => {
  try {
    limpiarError()
    
    const documentoId = route.params.id as string
    const resultado = await actualizarDocumentoEmitido(documentoId, formulario.value)
    
    if (resultado) {
      await router.push('/documentos')
    }
  } catch (err) {
    console.error('Error al actualizar documento:', err)
  }
}

// Cargar datos al montar
onMounted(async () => {
  const documentoId = route.params.id as string
  
  await Promise.all([
    obtenerDocumentosTipos(),
    obtenerDocumentoEmitidoPorId(documentoId)
  ])
  
  cargarFormulario()
})

// Observar cambios en el documento actual
watch(documentoEmitidoActual, () => {
  cargarFormulario()
})
</script>