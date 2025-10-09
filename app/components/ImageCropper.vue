<template>
  <div v-if="showModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
    <div class="bg-white rounded-lg p-6 max-w-2xl w-full mx-4 max-h-[90vh] overflow-y-auto">
      <div class="flex justify-between items-center mb-4">
        <h3 class="text-lg font-medium text-gray-900">Recortar Foto de Perfil</h3>
        <button
          @click="closeModal"
          type="button"
          class="text-gray-400 hover:text-gray-600"
        >
          <svg class="h-6 w-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>
      
      <div class="space-y-4">
        <!-- Contenedor del recorte con marco fijo -->
        <div class="flex justify-center">
          <div class="relative bg-gray-100 rounded-lg overflow-hidden" :style="{ width: cropFrameSize + 'px', height: cropFrameSize + 'px' }">
            <!-- Canvas para la imagen -->
            <canvas
              ref="canvas"
              @mousedown="startDrag"
              @mousemove="onDrag"
              @mouseup="endDrag"
              @mouseleave="endDrag"
              @wheel="onWheel"
              class="cursor-move"
              :width="cropFrameSize"
              :height="cropFrameSize"
            ></canvas>
            
            <!-- Marco de recorte fijo (círculo) -->
            <div
              class="absolute border-4 border-blue-500 rounded-full pointer-events-none"
              :style="{
                left: '10px',
                top: '10px',
                width: (cropFrameSize - 20) + 'px',
                height: (cropFrameSize - 20) + 'px',
                boxShadow: '0 0 0 9999px rgba(0, 0, 0, 0.5)'
              }"
            ></div>
            
            <!-- Indicador de centro -->
            <div
              class="absolute w-2 h-2 bg-blue-500 rounded-full pointer-events-none transform -translate-x-1/2 -translate-y-1/2"
              :style="{
                left: (cropFrameSize / 2) + 'px',
                top: (cropFrameSize / 2) + 'px'
              }"
            ></div>
          </div>
        </div>
        
        <!-- Controles -->
        <div class="space-y-3">
          <!-- Control de zoom -->
          <div class="flex items-center space-x-3">
            <label class="text-sm font-medium text-gray-700 w-16">Zoom:</label>
            <input
              type="range"
              v-model="imageScale"
              @input="redrawImage"
              min="0.5"
              max="3"
              step="0.1"
              class="flex-1"
            >
            <span class="text-sm text-gray-600 w-12">{{ Math.round(imageScale * 100) }}%</span>
          </div>
          
          <!-- Botones de control -->
          <div class="flex items-center justify-center space-x-2">
            <button
              @click="resetPosition"
              type="button"
              class="px-3 py-1 text-sm bg-gray-100 text-gray-700 rounded hover:bg-gray-200"
            >
              Centrar
            </button>
            <button
              @click="imageScale = 1; redrawImage()"
              type="button"
              class="px-3 py-1 text-sm bg-gray-100 text-gray-700 rounded hover:bg-gray-200"
            >
              Zoom 100%
            </button>
          </div>
        </div>
        
        <!-- Instrucciones -->
        <div class="text-center text-sm text-gray-600 bg-blue-50 p-3 rounded">
          <p class="font-medium">Instrucciones:</p>
          <p>• Arrastra la imagen para posicionarla</p>
          <p>• Usa la rueda del mouse o el control para hacer zoom</p>
          <p>• La imagen se redimensionará automáticamente a 680px</p>
        </div>
        
        <!-- Vista previa -->
        <div v-if="previewUrl" class="text-center">
          <p class="text-sm font-medium text-gray-700 mb-2">Vista previa (680x680px):</p>
          <div class="inline-block border-2 border-gray-300 rounded-full overflow-hidden">
            <img :src="previewUrl" alt="Vista previa" class="w-24 h-24 object-cover">
          </div>
        </div>
        
        <!-- Botones de acción -->
        <div class="flex justify-end space-x-3 pt-4 border-t">
          <button
            @click="closeModal"
            type="button"
            class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-md hover:bg-gray-50"
          >
            Cancelar
          </button>
          <button
            @click="applyCrop"
            type="button"
            class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700"
          >
            Aplicar Recorte
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, watch, nextTick } from 'vue'

// Props
const props = defineProps<{
  showModal: boolean
  imageFile: File | null
}>()

// Emits
const emit = defineEmits<{
  close: []
  'crop-complete': [file: File]
}>()

// Referencias
const canvas = ref<HTMLCanvasElement>()
const previewUrl = ref('')

// Configuración del marco fijo
const cropFrameSize = 400 // Tamaño del marco cuadrado
const cropRadius = (cropFrameSize - 20) / 2 // Radio del círculo de recorte

// Estado de la imagen
const imageScale = ref(1)
const imagePosition = ref({ x: 0, y: 0 })
const isDragging = ref(false)
const lastMousePos = ref({ x: 0, y: 0 })

// Imagen cargada
let loadedImage: HTMLImageElement | null = null

// Observar cambios en el archivo de imagen
watch(() => props.imageFile, (newFile) => {
  if (newFile) {
    loadImage(newFile)
  }
}, { immediate: true })

// Cargar imagen en el canvas
const loadImage = (file: File) => {
  const reader = new FileReader()
  reader.onload = (e) => {
    const img = new Image()
    img.onload = () => {
      loadedImage = img
      // Esperar a que el canvas esté disponible
      nextTick(() => {
        if (canvas.value) {
          resetPosition()
          redrawImage()
        }
      })
    }
    img.onerror = () => {
      console.error('Error al cargar la imagen')
    }
    img.src = e.target?.result as string
  }
  reader.onerror = () => {
    console.error('Error al leer el archivo')
  }
  reader.readAsDataURL(file)
}

// Resetear posición de la imagen
const resetPosition = () => {
  if (!loadedImage) return
  
  // Calcular escala inicial para que la imagen llene el círculo
  const minScale = Math.max(
    (cropRadius * 2) / loadedImage.width,
    (cropRadius * 2) / loadedImage.height
  )
  
  imageScale.value = Math.max(minScale, 0.5)
  imagePosition.value = { x: 0, y: 0 }
}

// Redibujar imagen en el canvas
const redrawImage = () => {
  if (!canvas.value || !loadedImage) return
  
  const ctx = canvas.value.getContext('2d')
  if (!ctx) return
  
  // Limpiar canvas
  ctx.clearRect(0, 0, cropFrameSize, cropFrameSize)
  
  // Calcular dimensiones de la imagen escalada
  const scaledWidth = loadedImage.width * imageScale.value
  const scaledHeight = loadedImage.height * imageScale.value
  
  // Calcular posición centrada con offset del usuario
  const centerX = cropFrameSize / 2
  const centerY = cropFrameSize / 2
  const drawX = centerX - scaledWidth / 2 + imagePosition.value.x
  const drawY = centerY - scaledHeight / 2 + imagePosition.value.y
  
  // Dibujar imagen
  ctx.drawImage(loadedImage, drawX, drawY, scaledWidth, scaledHeight)
  
  // Generar vista previa
  generatePreview()
}

// Generar vista previa del recorte circular
const generatePreview = () => {
  if (!canvas.value || !loadedImage) return
  
  const ctx = canvas.value.getContext('2d')
  if (!ctx) return
  
  // Crear canvas temporal para el recorte circular
  const tempCanvas = document.createElement('canvas')
  const tempCtx = tempCanvas.getContext('2d')
  if (!tempCtx) return
  
  const size = cropRadius * 2
  tempCanvas.width = size
  tempCanvas.height = size
  
  // Crear máscara circular
  tempCtx.beginPath()
  tempCtx.arc(cropRadius, cropRadius, cropRadius, 0, Math.PI * 2)
  tempCtx.clip()
  
  // Copiar área circular del canvas principal
  const centerX = cropFrameSize / 2
  const centerY = cropFrameSize / 2
  const sourceX = centerX - cropRadius
  const sourceY = centerY - cropRadius
  
  tempCtx.drawImage(
    canvas.value,
    sourceX, sourceY, size, size,
    0, 0, size, size
  )
  
  previewUrl.value = tempCanvas.toDataURL('image/jpeg', 0.9)
}

// Iniciar arrastre
const startDrag = (event: MouseEvent) => {
  isDragging.value = true
  lastMousePos.value = { x: event.clientX, y: event.clientY }
}

// Arrastrar imagen
const onDrag = (event: MouseEvent) => {
  if (!isDragging.value) return
  
  const deltaX = event.clientX - lastMousePos.value.x
  const deltaY = event.clientY - lastMousePos.value.y
  
  imagePosition.value.x += deltaX
  imagePosition.value.y += deltaY
  
  lastMousePos.value = { x: event.clientX, y: event.clientY }
  
  redrawImage()
}

// Finalizar arrastre
const endDrag = () => {
  isDragging.value = false
}

// Manejar zoom con rueda del mouse
const onWheel = (event: WheelEvent) => {
  event.preventDefault()
  
  const delta = event.deltaY > 0 ? -0.1 : 0.1
  const newScale = Math.max(0.5, Math.min(3, imageScale.value + delta))
  
  imageScale.value = newScale
  redrawImage()
}

// Aplicar recorte y generar archivo final
const applyCrop = async () => {
  if (!canvas.value || !loadedImage) return
  
  // Crear canvas final de 680x680
  const finalCanvas = document.createElement('canvas')
  const finalCtx = finalCanvas.getContext('2d')
  if (!finalCtx) return
  
  finalCanvas.width = 680
  finalCanvas.height = 680
  
  // Crear máscara circular
  finalCtx.beginPath()
  finalCtx.arc(340, 340, 340, 0, Math.PI * 2)
  finalCtx.clip()
  
  // Calcular escalado para el canvas final
  const scale = 680 / (cropRadius * 2)
  const scaledWidth = loadedImage.width * imageScale.value * scale
  const scaledHeight = loadedImage.height * imageScale.value * scale
  
  // Calcular posición en el canvas final
  const centerX = 340
  const centerY = 340
  const drawX = centerX - scaledWidth / 2 + (imagePosition.value.x * scale)
  const drawY = centerY - scaledHeight / 2 + (imagePosition.value.y * scale)
  
  // Configurar suavizado para mejor calidad
  finalCtx.imageSmoothingEnabled = true
  finalCtx.imageSmoothingQuality = 'high'
  
  // Dibujar imagen escalada
  finalCtx.drawImage(loadedImage, drawX, drawY, scaledWidth, scaledHeight)
  
  // Convertir a blob y crear archivo
  finalCanvas.toBlob((blob) => {
    if (blob && props.imageFile) {
      const croppedFile = new File([blob], props.imageFile.name, {
        type: 'image/jpeg',
        lastModified: Date.now()
      })
      emit('crop-complete', croppedFile)
    }
  }, 'image/jpeg', 0.9)
}

// Cerrar modal
const closeModal = () => {
  previewUrl.value = ''
  emit('close')
}

// Inicializar cuando se monta el componente
onMounted(() => {
  nextTick(() => {
    if (props.imageFile && canvas.value) {
      loadImage(props.imageFile)
    }
  })
})
</script>