<template>
  <div class="space-y-4">
    <div class="border border-gray-300 rounded-lg p-4">
      <div class="flex items-center justify-between mb-3">
        <div>
          <h4 class="text-sm font-medium text-gray-900">Foto de Perfil</h4>
          <p class="text-xs text-gray-500">JPG, PNG (máx. 680px, 5MB)</p>
        </div>
      </div>
      
      <!-- File Input -->
      <div v-if="!imagePreview" class="flex items-center justify-center w-full">
        <label
          for="photo-upload"
          class="flex flex-col items-center justify-center w-full h-32 border-2 border-gray-300 border-dashed rounded-lg cursor-pointer bg-gray-50 hover:bg-gray-100"
        >
          <div class="flex flex-col items-center justify-center pt-5 pb-6">
            <svg class="w-8 h-8 mb-4 text-gray-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
            </svg>
            <p class="mb-2 text-sm text-gray-500">
              <span class="font-semibold">Clic para subir</span> o arrastra la imagen
            </p>
            <p class="text-xs text-gray-500">PNG, JPG (MAX. 5MB)</p>
          </div>
          <input
            id="photo-upload"
            type="file"
            accept="image/jpeg,image/jpg,image/png"
            @change="handleFileSelect"
            class="hidden"
          >
        </label>
      </div>
      
      <!-- Image Preview and Crop (Cropper.js) -->
      <div v-if="imagePreview" class="space-y-4">
        <div class="flex justify-center">
          <div class="relative">
            <img
              ref="imageRef"
              :src="imagePreview"
              alt="Preview"
              class="max-w-full max-h-96 rounded-lg"
              @load="onImageLoaded"
            />
          </div>
        </div>

        <div class="flex items-center justify-center space-x-3">
          <label class="text-sm text-gray-700">Aspecto:</label>
          <select v-model="selectedAspect" class="px-2 py-1 border rounded">
            <option value="1">Cuadrado (1:1)</option>
            <option value="0.75">Tipo DNI - Vertical (3:4)</option>
            <option value="0.667">Carnet vertical (2:3)</option>
          </select>

          <label class="text-sm text-gray-700">Ancho final (px):</label>
          <select v-model.number="outputWidth" class="px-2 py-1 border rounded">
            <option :value="200">200</option>
            <option :value="300">300</option>
            <option :value="400">400</option>
            <option :value="600">600</option>
          </select>

          <!-- Botón que cambia de nombre después del primer recorte -->
          <button 
            v-if="!hasCropped" 
            @click="applyCrop" 
            type="button" 
            class="px-3 py-1 bg-blue-600 text-white rounded"
          >
            Recortar y Usar
          </button>
          <button 
            v-else 
            @click="editCrop" 
            type="button" 
            class="px-3 py-1 bg-yellow-600 text-white rounded"
          >
            Editar Recorte
          </button>
          <button @click="resetImage" type="button" class="px-3 py-1 border rounded">Cancelar</button>
        </div>

      </div>
      
      <!-- Final Preview -->
      <div v-if="croppedImage" class="mt-4">
        <h5 class="text-sm font-medium text-gray-900 mb-2">Vista previa final:</h5>
        <div class="flex justify-center">
          <img
            :src="croppedImage"
            alt="Cropped preview"
            class="w-40 h-56 object-cover border-2 border-gray-300"
          >
        </div>
        <div class="flex justify-center mt-2 space-x-3">
          <button @click="resetImage" type="button" class="text-sm text-blue-600 hover:text-blue-800">Cambiar imagen</button>
          <button @click="downloadImage" type="button" class="text-sm bg-green-600 text-white px-3 py-1 rounded">Descargar</button>
        </div>
      </div>
      
      <p v-if="error" class="mt-2 text-sm text-red-600">{{ error }}</p>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Props {
  modelValue: File | null
}

interface Emits {
  (e: 'update:modelValue', value: File | null): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

import Cropper from 'cropperjs'
import 'cropperjs/dist/cropper.css'
import { ref, watch, onUnmounted } from 'vue'

const imageRef = ref<HTMLImageElement>()
const imagePreview = ref<string>('')
const croppedImage = ref<string>('')
const error = ref<string>('')
const maxFileSize = 5 * 1024 * 1024 // 5MB
const hasCropped = ref(false) // Controla si ya se ha hecho un recorte

let cropper: Cropper | null = null
const selectedAspect = ref<number | string>(1)
const outputWidth = ref<number>(300)

const handleFileSelect = (event: Event) => {
  const target = event.target as HTMLInputElement
  const file = target.files?.[0]
  
  if (!file) return
  
  error.value = ''
  
  // Validar tamaño
  if (file.size > maxFileSize) {
    error.value = 'El archivo es demasiado grande. Máximo 5MB.'
    return
  }
  
  // Validar formato
  if (!['image/jpeg', 'image/jpg', 'image/png'].includes(file.type)) {
    error.value = 'Formato no válido. Solo JPG y PNG.'
    return
  }
  
  // Crear preview
  const reader = new FileReader()
  reader.onload = (e) => {
    imagePreview.value = e.target?.result as string
    croppedImage.value = ''
    hasCropped.value = false
  }
  reader.readAsDataURL(file)
}

// Inicializar cropper cuando la imagen se carga
const onImageLoaded = () => {
  initializeCropper()
}

const initializeCropper = () => {
  if (!imageRef.value) return
  
  // Destruir cropper existente
  if (cropper) {
    cropper.destroy()
    cropper = null
  }
  
  // Inicializar nuevo cropper
  cropper = new Cropper(imageRef.value, {
    viewMode: 1,
    aspectRatio: Number(selectedAspect.value),
    autoCropArea: 0.8, // Área de recorte automático más grande
    responsive: true,
    background: false,
    movable: true,
    zoomable: true,
    rotatable: false,
    scalable: true,
    cropBoxMovable: true,
    cropBoxResizable: true,
    ready() {
      console.log('Cropper inicializado correctamente')
    }
  })
}

// Watcher para actualizar el aspecto cuando cambia el select
watch(selectedAspect, (newAspect) => {
  if (cropper) {
    cropper.setAspectRatio(Number(newAspect))
  }
})

// Watcher para cuando se carga la imagen preview
watch(imagePreview, (newPreview) => {
  if (newPreview && imageRef.value) {
    // Esperar a que el DOM se actualice y luego inicializar cropper
    setTimeout(() => {
      if (imageRef.value && imageRef.value.complete) {
        initializeCropper()
      }
    }, 100)
  }
})

// Apply crop using cropper instance
const applyCrop = async () => {
  if (!cropper) {
    error.value = 'El recortador no está inicializado. Por favor, espere a que cargue la imagen.'
    return
  }
  
  try {
    // Obtener canvas recortado
    const canvas = cropper.getCroppedCanvas({ 
      width: outputWidth.value,
      imageSmoothingEnabled: true,
      imageSmoothingQuality: 'high'
    })
    
    if (!canvas) {
      error.value = 'No se pudo generar el recorte.'
      return
    }
    
    // Convertir a data URL para preview
    const dataUrl = canvas.toDataURL('image/jpeg', 0.92)
    croppedImage.value = dataUrl
    
    // Convertir a blob y crear archivo
    canvas.toBlob((blob: Blob | null) => {
      if (!blob) {
        error.value = 'Error al procesar la imagen recortada.'
        return
      }
      
      const file = new File([blob], 'perfil_recortado.jpg', { 
        type: 'image/jpeg',
        lastModified: Date.now()
      })
      
      emit('update:modelValue', file)
      hasCropped.value = true // Marcar que ya se ha recortado
      error.value = ''
      
    }, 'image/jpeg', 0.92)
    
  } catch (err) {
    console.error('Error aplicando recorte:', err)
    error.value = 'Error al aplicar el recorte. Intente nuevamente.'
  }
}

// Permitir editar el recorte
const editCrop = () => {
  croppedImage.value = ''
  hasCropped.value = false
  emit('update:modelValue', null)
  
  // Re-inicializar cropper si es necesario
  if (imageRef.value && !cropper) {
    initializeCropper()
  }
}

const downloadImage = () => {
  if (!croppedImage.value) return
  const a = document.createElement('a')
  a.href = croppedImage.value
  a.download = 'perfil_recortado.jpg'
  a.click()
}

const resetImage = () => {
  // Limpiar cropper
  if (cropper) {
    cropper.destroy()
    cropper = null
  }
  
  imagePreview.value = ''
  croppedImage.value = ''
  error.value = ''
  hasCropped.value = false
  emit('update:modelValue', null)
  
  // Reset file input
  const input = document.getElementById('photo-upload') as HTMLInputElement
  if (input) input.value = ''
}

// Cleanup cropper on unmount
onUnmounted(() => {
  if (cropper) {
    cropper.destroy()
  }
})
</script>