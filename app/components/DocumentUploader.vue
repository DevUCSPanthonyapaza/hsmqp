<template>
  <div class="space-y-4">
    <!-- Modo single: si se pasa la prop 'tipo' mostramos solo ese uploader -->
    <template v-if="tipo && tipo.length">
      <div class="border border-gray-300 rounded-lg p-4">
    <div class="mb-2 text-xs text-gray-500">Modo: single - tipo: {{ tipo }}</div>
        <div class="flex items-center justify-between mb-3">
          <div>
            <h4 class="text-sm font-medium text-gray-900">{{ label || getDocumentLabel(tipo) }}</h4>
            <p class="text-xs text-gray-500">Formatos: PDF, JPG, PNG (máx. {{ humanMaxSize }})</p>
          </div>
          <span v-if="isSingleRequired" class="text-red-500 text-sm">*</span>
        </div>

        <div class="flex items-center space-x-4">
          <input
            :id="`file-${String(tipo)}`"
            type="file"
            :accept="acceptedFormats"
            @change="(e) => tipo && handleFileChange(e, tipo)"
            class="hidden"
          >

          <label
            :for="`file-${String(tipo)}`"
            class="inline-flex items-center px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 cursor-pointer"
          >
            <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
            </svg>
            Seleccionar archivo
          </label>

          <!-- Archivo seleccionado nuevo -->
          <div v-if="(getDoc(tipo) && getDoc(tipo)!.file) || singleFile" class="flex items-center space-x-2">
            <svg class="h-4 w-4 text-green-500" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
            </svg>
            <span class="text-sm text-gray-600">{{ getDoc(tipo)?.file?.name || (singleFile ? singleFile.name : '') }}</span>
            <button
              @click="removeFile(tipo)"
              type="button"
              class="text-red-500 hover:text-red-700"
            >
              <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>

          <!-- Documento existente (solo si no hay archivo nuevo seleccionado) -->
          <div v-else-if="existingFile && existingFile.url" class="flex items-center space-x-2">
            <svg class="h-4 w-4 text-blue-500" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M4 4a2 2 0 012-2h4.586A2 2 0 0112 2.586L15.414 6A2 2 0 0116 7.414V16a2 2 0 01-2 2H6a2 2 0 01-2-2V4z" clip-rule="evenodd" />
            </svg>
            <span class="text-sm text-gray-600">{{ existingFile.nombre_archivo || 'Documento existente' }}</span>
            <button
              @click="viewExistingFile"
              type="button"
              class="text-blue-500 hover:text-blue-700 text-xs"
            >
              Ver
            </button>
          </div>
        </div>

        <p v-if="errors && errors[tipo]" class="mt-2 text-sm text-red-600">{{ errors[tipo] }}</p>
      </div>
    </template>

    <!-- Modo multi (compatibilidad con uso previo) -->
    <template v-else>
      <div v-for="(documento, tipoIter) in documentos" :key="tipoIter" class="border border-gray-300 rounded-lg p-4">
        <div class="flex items-center justify-between mb-3">
          <div>
            <h4 class="text-sm font-medium text-gray-900">{{ getDocumentLabel(tipoIter) }}</h4>
            <p class="text-xs text-gray-500">Formatos: PDF, JPG, PNG (máx. {{ humanMaxSize }})</p>
          </div>
          <span v-if="documento && documento.required" class="text-red-500 text-sm">*</span>
        </div>

        <div class="flex items-center space-x-4">
          <input
            :id="`file-${tipoIter}`"
            type="file"
            :accept="acceptedFormats"
            @change="(e) => handleFileChange(e, tipoIter)"
            class="hidden"
          >

          <label
            :for="`file-${tipoIter}`"
            class="inline-flex items-center px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 cursor-pointer"
          >
            <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
            </svg>
            Seleccionar archivo
          </label>

          <div v-if="documento.file" class="flex items-center space-x-2">
            <svg class="h-4 w-4 text-green-500" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
            </svg>
            <span class="text-sm text-gray-600">{{ documento.file.name }}</span>
            <button
              @click="removeFile(tipoIter)"
              type="button"
              class="text-red-500 hover:text-red-700"
            >
              <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>
        </div>

        <p v-if="errors && errors[tipoIter]" class="mt-2 text-sm text-red-600">{{ errors[tipoIter] }}</p>
      </div>
    </template>
  </div>
</template>

<script setup lang="ts">
import { ref, watch, computed, toRefs, onMounted } from 'vue'

interface DocumentConfig {
  file: File | null
  required: boolean
}

const props = withDefaults(defineProps<{
  modelValue: Record<string, File | null | undefined>
  errors?: Record<string, string>
  tipo?: string
  label?: string
  maxSize?: number
  existingFile?: any // URL o información del documento existente
}>(), {
  errors: () => ({}),
  maxSize: 5 * 1024 * 1024,
  existingFile: undefined
})

const emit = defineEmits<{
  (e: 'update:modelValue', value: Record<string, File | null>): void
}>()

// Exponer props para la plantilla
const { tipo, label } = toRefs(props)
const errors = props.errors || {}

const acceptedFormats = '.pdf,.jpg,.jpeg,.png'
const maxFileSize = props.maxSize // default 5MB

const documentos = ref<Record<string, DocumentConfig>>({
  bautizo: { file: null, required: true },
  primera_comunion: { file: null, required: true },
  confirmacion: { file: null, required: true },
  matrimonio_civil: { file: null, required: false },
  antecedentes_penales: { file: null, required: false },
  antecedentes_judiciales: { file: null, required: false },
  antecedentes_policiales: { file: null, required: false },
  ficha_registro: { file: null, required: true }
})

const getDocumentLabel = (tipo: string): string => {
  const labels: Record<string, string> = {
    bautizo: 'Certificado de Bautizo',
    primera_comunion: 'Certificado de Primera Comunión',
    confirmacion: 'Certificado de Confirmación',
    matrimonio_civil: 'Certificado de Matrimonio Civil',
    antecedentes_penales: 'Certificado de Antecedentes Penales',
    antecedentes_judiciales: 'Certificado de Antecedentes Judiciales',
    antecedentes_policiales: 'Certificado de Antecedentes Policiales',
    ficha_registro: 'Ficha de Registro del Hermano'
  }
  return labels[tipo] || tipo
}

const singleFile = ref<File | null>(null)

const handleFileChange = (event: Event, tipoKey: string) => {
  const target = event.target as HTMLInputElement
  const file = target.files?.[0]
  if (!file) return

  // Validar tamaño
  if (file.size > maxFileSize) {
    emit('update:modelValue', { ...(props as any).modelValue, [tipoKey]: null })
    return
  }

  // Validar formato
  const validFormats = ['application/pdf', 'image/jpeg', 'image/jpg', 'image/png']
  if (!validFormats.includes(file.type)) {
    emit('update:modelValue', { ...(props as any).modelValue, [tipoKey]: null })
    return
  }

  if (props.tipo) {
    singleFile.value = file
    emit('update:modelValue', { ...(props as any).modelValue, [props.tipo]: file })
  } else {
    if (documentos.value[tipoKey]) {
      documentos.value[tipoKey].file = file
    }
    emit('update:modelValue', { ...(props as any).modelValue, [tipoKey]: file })
  }
}

const removeFile = (tipoKey: string) => {
  if (props.tipo) singleFile.value = null
  if (documentos.value[tipoKey]) documentos.value[tipoKey]!.file = null
  emit('update:modelValue', { ...(props as any).modelValue, [tipoKey]: null })
}

const viewExistingFile = () => {
  if (props.existingFile && props.existingFile.url) {
    window.open(props.existingFile.url, '_blank')
  } else if (props.existingFile && props.existingFile.ruta_archivo) {
    window.open(props.existingFile.ruta_archivo, '_blank')
  }
}

// Helper to safely access the documentos config by possibly-undefined key
const getDoc = (k?: string) => {
  if (!k) return undefined
  return documentos.value[k]
}

// computed helper for single mode required flag used in template
const isSingleRequired = computed(() => {
  const k = props.tipo as string | undefined
  if (!k) return false
  const d = getDoc(k)
  return !!(d && d.required)
})

// Sincronizar con el modelo
watch(() => props.modelValue, (newValue) => {
  const safeValue = newValue || {}
  Object.keys(documentos.value).forEach(tipoKey => {
    if (documentos.value[tipoKey]) {
      documentos.value[tipoKey]!.file = safeValue[tipoKey] || null
    }
  })
  // Si estamos en modo single, sincronizar singleFile
  if (props.tipo) singleFile.value = safeValue[props.tipo] || null
}, { immediate: true })

const humanMaxSize = computed(() => {
  const size = props.maxSize || 5 * 1024 * 1024
  if (size >= 1024 * 1024) return (size / (1024 * 1024)).toFixed(1) + 'MB'
  if (size >= 1024) return (size / 1024).toFixed(1) + 'KB'
  return size + 'B'
})

  onMounted(() => {
  // debug
  console.debug('[DocumentUploader] mounted, tipo=', props.tipo, 'typeof=', typeof props.tipo)
})
</script>