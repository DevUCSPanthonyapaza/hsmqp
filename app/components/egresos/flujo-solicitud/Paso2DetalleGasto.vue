<!-- components/egresos/flujo-solicitud/Paso2DetalleGasto.vue -->
<template>
  <div class="max-w-2xl mx-auto">
    <!-- Header del Paso -->
    <div class="text-center mb-8">
      <div class="w-16 h-16 bg-purple-100 rounded-full flex items-center justify-center mx-auto mb-4">
        <svg class="w-8 h-8 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
        </svg>
      </div>
      <h2 class="text-2xl font-bold text-gray-900 mb-2">Justificación y Detalles</h2>
      <p class="text-gray-600">Explica la necesidad y urgencia del gasto</p>
    </div>

    <!-- Formulario -->
    <div class="space-y-6">
      <!-- Justificación -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Justificación del Gasto *
        </label>
        <textarea
          v-model="datosLocales.justificacion"
          rows="4"
          placeholder="Explica por qué es necesario este gasto, qué problema resuelve o qué beneficio aporta a la hermandad..."
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors resize-none"
          @input="onDatosCambiados"
        ></textarea>
        <p class="text-xs text-gray-500 mt-1">
          Esta justificación será revisada por el mayordomo para la aprobación
        </p>
      </div>

      <!-- Urgencia y Fecha -->
      <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-3">
            Nivel de Urgencia *
          </label>
          <div class="space-y-3">
            <div 
              v-for="nivel in nivelesUrgencia"
              :key="nivel.id"
              class="relative"
            >
              <input
                type="radio"
                :id="`urgencia-${nivel.id}`"
                v-model="datosLocales.urgencia"
                :value="nivel.id"
                class="sr-only"
                @change="onDatosCambiados"
              >
              <label 
                :for="`urgencia-${nivel.id}`"
                :class="[
                  'block p-4 border-2 rounded-lg cursor-pointer transition-all duration-200',
                  datosLocales.urgencia === nivel.id 
                    ? 'border-purple-500 bg-purple-50 shadow-sm' 
                    : 'border-gray-200 hover:border-gray-300'
                ]"
              >
                <div class="flex items-center">
                  <div class="flex-shrink-0">
                    <div 
                      class="w-4 h-4 rounded-full border-2 flex items-center justify-center"
                      :class="datosLocales.urgencia === nivel.id ? 'border-purple-500 bg-purple-500' : 'border-gray-300'"
                    >
                      <div v-if="datosLocales.urgencia === nivel.id" class="w-2 h-2 rounded-full bg-white"></div>
                    </div>
                  </div>
                  <div class="ml-3">
                    <div class="flex items-center">
                      <span 
                        class="w-3 h-3 rounded-full mr-2"
                        :class="nivel.color"
                      ></span>
                      <span class="text-sm font-medium text-gray-900">{{ nivel.nombre }}</span>
                    </div>
                    <p class="text-xs text-gray-500 mt-1">{{ nivel.descripcion }}</p>
                  </div>
                </div>
              </label>
            </div>
          </div>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Fecha Requerida *
          </label>
          <div class="relative">
            <input
              v-model="datosLocales.fecha_requerida"
              type="date"
              :min="fechaMinima"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white"
              @change="onDatosCambiados"
            >
            <div class="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400">
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
              </svg>
            </div>
          </div>
          <p class="text-xs text-gray-500 mt-1">
            Fecha límite para realizar el pago
          </p>
          
          <!-- Indicador de días restantes -->
          <div v-if="datosLocales.fecha_requerida" class="mt-2">
            <div class="text-xs text-gray-600 bg-gray-50 px-3 py-2 rounded-lg">
              <span class="font-medium">{{ diasRestantes }}</span> días restantes para la fecha requerida
            </div>
          </div>
        </div>
      </div>

      <!-- Documentos Adjuntos -->
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-3">
          Documentos Adjuntos (Opcional)
        </label>
        
        <!-- Área de Dropzone -->
        <div 
          @click="seleccionarArchivos"
          @drop.prevent="manejarDrop"
          @dragover.prevent
          class="border-2 border-dashed border-gray-300 rounded-lg p-6 text-center cursor-pointer transition-colors hover:border-purple-400 hover:bg-purple-25"
          :class="{ 'opacity-50 pointer-events-none': subiendoArchivos }"
        >
          <div v-if="subiendoArchivos" class="flex flex-col items-center">
            <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600 mb-3"></div>
            <p class="text-sm text-gray-600 font-medium">Subiendo archivos...</p>
          </div>
          <div v-else>
            <svg class="w-12 h-12 text-gray-400 mx-auto mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12"/>
            </svg>
            <p class="text-sm text-gray-600 mb-2 font-medium">
              Arrastra documentos aquí o haz clic para seleccionar
            </p>
            <p class="text-xs text-gray-500">
              Formatos: PDF, JPG, PNG, DOC, DOCX (Máx. 10MB por archivo)
            </p>
            <button
              type="button"
              class="mt-3 px-4 py-2 bg-purple-600 text-white rounded-lg text-sm font-medium hover:bg-purple-700 transition-colors shadow-sm"
            >
              Seleccionar Archivos
            </button>
          </div>
        </div>

        <!-- Lista de documentos seleccionados -->
        <div v-if="datosLocales.documentos.length > 0" class="mt-4 space-y-2">
          <div 
            v-for="(documento, index) in datosLocales.documentos"
            :key="index"
            class="flex items-center justify-between p-3 bg-gray-50 rounded-lg border border-gray-200"
          >
            <div class="flex items-center flex-1">
              <svg class="w-5 h-5 text-gray-400 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
              </svg>
              <div class="min-w-0 flex-1">
                <p class="text-sm font-medium text-gray-700 truncate">{{ documento.nombre_archivo }}</p>
                <p class="text-xs text-gray-500">{{ formatBytes(documento.tamano_bytes || 0) }}</p>
              </div>
            </div>
            <div class="flex items-center space-x-2 ml-4">
              <span class="text-xs text-gray-500 bg-white px-2 py-1 rounded border">{{ getExtension(documento.nombre_archivo) }}</span>
              <button 
                @click.stop="eliminarDocumento(index)"
                class="text-red-500 hover:text-red-700 transition-colors p-1 rounded hover:bg-red-50"
              >
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/>
                </svg>
              </button>
            </div>
          </div>
        </div>
      </div>

      <!-- Resumen del Monto -->
      <div class="bg-gradient-to-r from-purple-500 to-purple-600 rounded-lg p-4 text-white">
        <div class="flex items-center justify-between">
          <div>
            <div class="text-purple-100 font-medium text-sm">Monto Solicitado</div>
            <div class="text-white text-2xl font-bold">
              {{ getSimboloMoneda(datos.moneda) }} {{ datos.monto_total?.toFixed(2) || '0.00' }}
            </div>
            <div 
              v-if="datos.moneda !== 'PEN'"
              class="text-purple-100 text-sm mt-1"
            >
              Equivalente: S/ {{ ((datos.monto_total || 0) * (datos.tipo_cambio || 1)).toFixed(2) }}
            </div>
          </div>
          <div class="text-right">
            <div class="text-purple-100 text-sm">Proveedor</div>
            <div class="text-white font-medium">{{ datos.proveedor_nombre || 'Por definir' }}</div>
            <div class="text-purple-100 text-xs mt-1">{{ datos.tipo_gasto || 'Tipo no definido' }}</div>
          </div>
        </div>
      </div>
    </div>

    <!-- Navegación -->
    <div class="flex justify-between pt-8 mt-8 border-t border-gray-200">
      <button
        @click="anterior"
        class="px-6 py-3 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors flex items-center shadow-sm hover:shadow-md transform hover:-translate-y-0.5"
      >
        <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
        </svg>
        Anterior
      </button>
      
      <button
        @click="siguiente"
        :disabled="!formularioValido"
        :class="[
          'px-6 py-3 rounded-lg font-medium transition-all duration-200 flex items-center',
          formularioValido
            ? 'bg-purple-600 text-white hover:bg-purple-700 shadow-sm hover:shadow-md transform hover:-translate-y-0.5'
            : 'bg-gray-100 text-gray-400 cursor-not-allowed'
        ]"
      >
        Continuar
        <svg class="w-4 h-4 ml-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
        </svg>
      </button>
    </div>
  </div>
</template>

<script lang="ts" setup>
interface Props {
  datos: any
}

interface Emits {
  (e: 'actualizar-datos', datos: any): void
  (e: 'siguiente'): void
  (e: 'anterior'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Datos locales del paso
const datosLocales = ref({
  justificacion: '',
  urgencia: 'normal' as 'normal' | 'media' | 'alta',
  fecha_requerida: '',
  documentos: [] as Array<{
    nombre_archivo: string
    ruta_archivo: string
    tipo_mime?: string
    tamano_bytes?: number
  }>
})

// Estado de carga
const subiendoArchivos = ref(false)
const inputFile = ref<HTMLInputElement | null>(null)

// Niveles de urgencia
const nivelesUrgencia = [
  { 
    id: 'alta', 
    nombre: 'Alta Urgencia', 
    color: 'bg-red-500', 
    descripcion: 'Necesidad inmediata (1-2 días)' 
  },
  { 
    id: 'media', 
    nombre: 'Urgencia Media', 
    color: 'bg-orange-500', 
    descripcion: 'Necesidad en los próximos días (3-7 días)' 
  },
  { 
    id: 'normal', 
    nombre: 'Urgencia Normal', 
    color: 'bg-green-500', 
    descripcion: 'Puede esperar planificación (8+ días)' 
  }
]

// Computed
const formularioValido = computed(() => {
  return datosLocales.value.justificacion &&
         datosLocales.value.urgencia &&
         datosLocales.value.fecha_requerida
})

const fechaMinima = computed(() => {
  return new Date().toISOString().split('T')[0]
})

const diasRestantes = computed(() => {
  if (!datosLocales.value.fecha_requerida) return 0
  const hoy = new Date()
  const fechaRequerida = new Date(datosLocales.value.fecha_requerida)
  const diferencia = fechaRequerida.getTime() - hoy.getTime()
  return Math.ceil(diferencia / (1000 * 3600 * 24))
})

// Métodos
const getSimboloMoneda = (moneda: string) => {
  switch (moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return moneda
  }
}

const seleccionarArchivos = () => {
  // Crear input file dinámicamente
  const input = document.createElement('input')
  input.type = 'file'
  input.multiple = true
  input.accept = '.pdf,.jpg,.jpeg,.png,.doc,.docx'
  
  input.onchange = async (e: Event) => {
    const target = e.target as HTMLInputElement
    if (target.files && target.files.length > 0) {
      await subirArchivos(Array.from(target.files))
    }
  }
  
  input.click()
}

const subirArchivos = async (archivos: File[]) => {
  subiendoArchivos.value = true

  try {
    const formData = new FormData()
    
    for (const archivo of archivos) {
      // Validar tamaño (máximo 10MB)
      if (archivo.size > 10 * 1024 * 1024) {
        alert(`El archivo ${archivo.name} excede el tamaño máximo de 10MB`)
        continue
      }
      
      formData.append('files', archivo)
    }

    const response = await $fetch<any>('/api/egresos/solicitudes/documentos/upload', {
      method: 'POST',
      body: formData
    })

    if (response.success && response.data) {
      datosLocales.value.documentos = [...datosLocales.value.documentos, ...response.data]
      onDatosCambiados()
    } else {
      alert('Error al subir archivos: ' + (response.message || 'Error desconocido'))
    }
  } catch (error: any) {
    console.error('Error al subir archivos:', error)
    alert('Error al subir archivos. Por favor, intenta nuevamente.')
  } finally {
    subiendoArchivos.value = false
  }
}

const formatBytes = (bytes: number): string => {
  if (bytes === 0) return '0 Bytes'
  const k = 1024
  const sizes = ['Bytes', 'KB', 'MB', 'GB']
  const i = Math.floor(Math.log(bytes) / Math.log(k))
  return Math.round(bytes / Math.pow(k, i) * 100) / 100 + ' ' + sizes[i]
}

const getExtension = (filename: string): string => {
  return filename.split('.').pop()?.toUpperCase() || ''
}

const manejarDrop = async (event: DragEvent) => {
  const archivos = event.dataTransfer?.files
  if (archivos && archivos.length > 0) {
    await subirArchivos(Array.from(archivos))
  }
}

const eliminarDocumento = (index: number) => {
  datosLocales.value.documentos.splice(index, 1)
  onDatosCambiados()
}

const onDatosCambiados = () => {
  emit('actualizar-datos', datosLocales.value)
}

const siguiente = () => {
  if (formularioValido.value) {
    emit('siguiente')
  }
}

const anterior = () => {
  emit('anterior')
}

// Inicializar con datos existentes
watchEffect(() => {
  if (props.datos) {
    datosLocales.value = { ...datosLocales.value, ...props.datos }
  }
})

// Establecer fecha requerida por defecto (7 días desde hoy)
onMounted(() => {
  if (!datosLocales.value.fecha_requerida) {
    const fecha = new Date()
    fecha.setDate(fecha.getDate() + 7)
    datosLocales.value.fecha_requerida = fecha.toISOString().split('T')[0] || ''
    onDatosCambiados()
  }
})
</script>

<style scoped>
.hover\:bg-purple-25:hover {
  background-color: rgba(139, 92, 246, 0.02);
}
</style>