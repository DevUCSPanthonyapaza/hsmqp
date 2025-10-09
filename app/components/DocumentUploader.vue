<template>
  <div class="space-y-4">
    <div v-for="(documento, tipo) in documentos" :key="tipo" class="border border-gray-300 rounded-lg p-4">
      <div class="flex items-center justify-between mb-3">
        <div>
          <h4 class="text-sm font-medium text-gray-900">{{ getDocumentLabel(tipo) }}</h4>
          <p class="text-xs text-gray-500">Formatos: PDF, JPG, PNG (máx. 5MB)</p>
        </div>
        <span v-if="documento.required" class="text-red-500 text-sm">*</span>
      </div>
      
      <div class="flex items-center space-x-4">
        <input
          :id="`file-${tipo}`"
          type="file"
          :accept="acceptedFormats"
          @change="(e) => handleFileChange(e, tipo)"
          class="hidden"
        >
        
        <label
          :for="`file-${tipo}`"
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
            @click="removeFile(tipo)"
            type="button"
            class="text-red-500 hover:text-red-700"
          >
            <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>
      </div>
      
      <p v-if="errors[tipo]" class="mt-2 text-sm text-red-600">{{ errors[tipo] }}</p>
    </div>
  </div>
</template>

<script setup lang="ts">
interface DocumentConfig {
  file: File | null
  required: boolean
}

interface Props {
  modelValue: Record<string, File | null>
  errors?: Record<string, string>
}

interface Emits {
  (e: 'update:modelValue', value: Record<string, File | null>): void
}

const props = withDefaults(defineProps<Props>(), {
  errors: () => ({})
})

const emit = defineEmits<Emits>()

const acceptedFormats = '.pdf,.jpg,.jpeg,.png'
const maxFileSize = 5 * 1024 * 1024 // 5MB

const documentos = ref<Record<string, DocumentConfig>>({
  bautizo: { file: null, required: true },
  primera_comunion: { file: null, required: true },
  confirmacion: { file: null, required: true }
})

const getDocumentLabel = (tipo: string): string => {
  const labels: Record<string, string> = {
    bautizo: 'Certificado de Bautizo',
    primera_comunion: 'Certificado de Primera Comunión',
    confirmacion: 'Certificado de Confirmación'
  }
  return labels[tipo] || tipo
}

const handleFileChange = (event: Event, tipo: string) => {
  const target = event.target as HTMLInputElement
  const file = target.files?.[0]
  
  if (!file) return
  
  // Validar tamaño
  if (file.size > maxFileSize) {
    emit('update:modelValue', { ...props.modelValue, [tipo]: null })
    return
  }
  
  // Validar formato
  const validFormats = ['application/pdf', 'image/jpeg', 'image/jpg', 'image/png']
  if (!validFormats.includes(file.type)) {
    emit('update:modelValue', { ...props.modelValue, [tipo]: null })
    return
  }
  
  documentos.value[tipo].file = file
  emit('update:modelValue', { ...props.modelValue, [tipo]: file })
}

const removeFile = (tipo: string) => {
  documentos.value[tipo].file = null
  emit('update:modelValue', { ...props.modelValue, [tipo]: null })
}

// Sincronizar con el modelo
watch(() => props.modelValue, (newValue) => {
  Object.keys(documentos.value).forEach(tipo => {
    documentos.value[tipo].file = newValue[tipo] || null
  })
}, { immediate: true })
</script>