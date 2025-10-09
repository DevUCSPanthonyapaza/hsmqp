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
      
      <!-- Image Preview and Crop -->
      <div v-if="imagePreview" class="space-y-4">
        <div class="flex justify-center">
          <div class="relative">
            <img
              ref="imageRef"
              :src="imagePreview"
              alt="Preview"
              class="max-w-full max-h-64 rounded-lg"
              @load="initializeCropper"
            >
          </div>
        </div>
        
        <div class="flex justify-center space-x-4">
          <button
            @click="cropImage"
            type="button"
            class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
            </svg>
            Recortar y Usar
          </button>
          
          <button
            @click="resetImage"
            type="button"
            class="inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md shadow-sm text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
            Cancelar
          </button>
        </div>
      </div>
      
      <!-- Final Preview -->
      <div v-if="croppedImage" class="mt-4">
        <h5 class="text-sm font-medium text-gray-900 mb-2">Vista previa final:</h5>
        <div class="flex justify-center">
          <img
            :src="croppedImage"
            alt="Cropped preview"
            class="w-32 h-32 rounded-full object-cover border-2 border-gray-300"
          >
        </div>
        <div class="flex justify-center mt-2">
          <button
            @click="resetImage"
            type="button"
            class="text-sm text-blue-600 hover:text-blue-800"
          >
            Cambiar imagen
          </button>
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

const imageRef = ref<HTMLImageElement>()
const imagePreview = ref<string>('')
const croppedImage = ref<string>('')
const error = ref<string>('')
const maxFileSize = 5 * 1024 * 1024 // 5MB
const maxImageSize = 680 // 680px

let cropper: any = null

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
  }
  reader.readAsDataURL(file)
}

const initializeCropper = () => {
  if (!imageRef.value) return
  
  // Aquí podrías integrar una librería de cropping como Cropper.js
  // Por simplicidad, implementamos un cropping básico
}

const cropImage = () => {
  if (!imagePreview.value) return
  
  // Crear canvas para redimensionar
  const canvas = document.createElement('canvas')
  const ctx = canvas.getContext('2d')
  const img = new Image()
  
  img.onload = () => {
    // Calcular dimensiones manteniendo aspect ratio
    let { width, height } = img
    
    if (width > height) {
      if (width > maxImageSize) {
        height = (height * maxImageSize) / width
        width = maxImageSize
      }
    } else {
      if (height > maxImageSize) {
        width = (width * maxImageSize) / height
        height = maxImageSize
      }
    }
    
    canvas.width = width
    canvas.height = height
    
    // Dibujar imagen redimensionada
    ctx?.drawImage(img, 0, 0, width, height)
    
    // Convertir a blob y crear archivo
    canvas.toBlob((blob) => {
      if (blob) {
        const file = new File([blob], 'profile-photo.jpg', { type: 'image/jpeg' })
        emit('update:modelValue', file)
        croppedImage.value = canvas.toDataURL('image/jpeg', 0.9)
        imagePreview.value = ''
      }
    }, 'image/jpeg', 0.9)
  }
  
  img.src = imagePreview.value
}

const resetImage = () => {
  imagePreview.value = ''
  croppedImage.value = ''
  error.value = ''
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