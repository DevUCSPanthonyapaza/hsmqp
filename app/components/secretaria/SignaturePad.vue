<template>
  <div class="space-y-4">
    <!-- Canvas para firma -->
    <div class="border-2 border-gray-300 rounded-lg overflow-hidden bg-white">
      <canvas
        ref="canvasRef"
        :width="canvasWidth"
        :height="canvasHeight"
        class="cursor-crosshair touch-none"
        @mousedown="startDrawing"
        @mousemove="draw"
        @mouseup="stopDrawing"
        @mouseleave="stopDrawing"
        @touchstart.prevent="handleTouchStart"
        @touchmove.prevent="handleTouchMove"
        @touchend.prevent="stopDrawing"
      ></canvas>
    </div>

    <!-- Botones de Acción -->
    <div class="flex flex-wrap gap-2">
      <Button 
        label="Borrar" 
        icon="pi pi-times" 
        outlined
        severity="secondary"
        @click="clear"
      />
      <Button 
        label="Deshacer" 
        icon="pi pi-undo" 
        outlined
        severity="secondary"
        :disabled="!canUndo"
        @click="undo"
      />
      <Button 
        v-if="savedSignatures.length > 0"
        label="Usar Firma Guardada" 
        icon="pi pi-bookmark" 
        outlined
        severity="info"
        @click="showSavedSignatures = true"
      />
    </div>

    <!-- Preview de Firma -->
    <div v-if="signatureDataURL" class="border border-gray-200 rounded-lg p-4 bg-gray-50">
      <p class="text-sm font-medium text-gray-700 mb-2">Vista Previa:</p>
      <img :src="signatureDataURL" alt="Firma" class="max-h-32 mx-auto" />
    </div>

    <!-- Dialog de Firmas Guardadas -->
    <Dialog 
      v-model:visible="showSavedSignatures" 
      header="Firmas Guardadas" 
      :style="{ width: '90vw', maxWidth: '600px' }"
      :modal="true"
    >
      <div class="grid grid-cols-2 gap-4">
        <div
          v-for="(sig, index) in savedSignatures"
          :key="index"
          class="border-2 border-gray-200 rounded-lg p-4 hover:border-purple-500 cursor-pointer transition-all"
          :class="{ 'border-purple-500 bg-purple-50': selectedSavedSignature === index }"
          @click="selectSavedSignature(index)"
        >
          <img :src="sig" alt="Firma guardada" class="w-full h-24 object-contain" />
        </div>
      </div>
      <template #footer>
        <Button label="Cancelar" text @click="showSavedSignatures = false" />
        <Button 
          label="Usar Esta Firma" 
          severity="info"
          class="bg-purple-600 border-purple-600"
          :disabled="selectedSavedSignature === null"
          @click="useSavedSignature"
        />
      </template>
    </Dialog>
  </div>
</template>

<script setup lang="ts">
const emit = defineEmits<{
  'update:signature': [signature: string];
  clear: [];
}>();

// Refs
const canvasRef = ref<HTMLCanvasElement | null>(null);
const showSavedSignatures = ref(false);
const selectedSavedSignature = ref<number | null>(null);

// State
const isDrawing = ref(false);
const canvasWidth = ref(600);
const canvasHeight = ref(200);
const signatureDataURL = ref<string | null>(null);
const history = ref<ImageData[]>([]);
const savedSignatures = ref<string[]>([]);

// Computed
const canUndo = computed(() => history.value.length > 0);

// Canvas context
let ctx: CanvasRenderingContext2D | null = null;

// Lifecycle
onMounted(() => {
  initCanvas();
  handleResize();
  window.addEventListener('resize', handleResize);
});

onUnmounted(() => {
  window.removeEventListener('resize', handleResize);
});

// Methods
const initCanvas = () => {
  if (!canvasRef.value) return;
  
  ctx = canvasRef.value.getContext('2d');
  if (!ctx) return;
  
  ctx.strokeStyle = '#000';
  ctx.lineWidth = 2;
  ctx.lineCap = 'round';
  ctx.lineJoin = 'round';
};

const handleResize = () => {
  const container = canvasRef.value?.parentElement;
  if (container) {
    const width = Math.min(600, container.clientWidth - 32);
    canvasWidth.value = width;
  }
};

const startDrawing = (event: MouseEvent) => {
  if (!ctx || !canvasRef.value) return;
  
  // Guardar estado para undo
  saveState();
  
  isDrawing.value = true;
  const rect = canvasRef.value.getBoundingClientRect();
  ctx.beginPath();
  ctx.moveTo(event.clientX - rect.left, event.clientY - rect.top);
};

const draw = (event: MouseEvent) => {
  if (!isDrawing.value || !ctx || !canvasRef.value) return;
  
  const rect = canvasRef.value.getBoundingClientRect();
  ctx.lineTo(event.clientX - rect.left, event.clientY - rect.top);
  ctx.stroke();
  
  updateSignature();
};

const stopDrawing = () => {
  if (!isDrawing.value) return;
  
  isDrawing.value = false;
  if (ctx) {
    ctx.closePath();
  }
};

const handleTouchStart = (event: TouchEvent) => {
  if (!ctx || !canvasRef.value || !event.touches[0]) return;
  
  saveState();
  
  isDrawing.value = true;
  const rect = canvasRef.value.getBoundingClientRect();
  const touch = event.touches[0];
  ctx.beginPath();
  ctx.moveTo(touch.clientX - rect.left, touch.clientY - rect.top);
};

const handleTouchMove = (event: TouchEvent) => {
  if (!isDrawing.value || !ctx || !canvasRef.value || !event.touches[0]) return;
  
  const rect = canvasRef.value.getBoundingClientRect();
  const touch = event.touches[0];
  ctx.lineTo(touch.clientX - rect.left, touch.clientY - rect.top);
  ctx.stroke();
  
  updateSignature();
};

const saveState = () => {
  if (!ctx || !canvasRef.value) return;
  
  const imageData = ctx.getImageData(0, 0, canvasRef.value.width, canvasRef.value.height);
  history.value.push(imageData);
  
  // Limitar historial a 10 estados
  if (history.value.length > 10) {
    history.value.shift();
  }
};

const clear = () => {
  if (!ctx || !canvasRef.value) return;
  
  ctx.clearRect(0, 0, canvasRef.value.width, canvasRef.value.height);
  signatureDataURL.value = null;
  history.value = [];
  emit('clear');
  emit('update:signature', '');
};

const undo = () => {
  if (history.value.length === 0 || !ctx) return;
  
  const previousState = history.value.pop();
  if (previousState && canvasRef.value) {
    ctx.putImageData(previousState, 0, 0);
    updateSignature();
  }
};

const updateSignature = () => {
  if (!canvasRef.value) return;
  
  signatureDataURL.value = canvasRef.value.toDataURL('image/png');
  emit('update:signature', signatureDataURL.value);
};

const selectSavedSignature = (index: number) => {
  selectedSavedSignature.value = index;
};

const useSavedSignature = () => {
  if (selectedSavedSignature.value === null) return;
  
  const signature = savedSignatures.value[selectedSavedSignature.value];
  if (!ctx || !canvasRef.value || !signature) return;
  
  const img = new Image();
  img.onload = () => {
    if (!ctx || !canvasRef.value) return;
    ctx.clearRect(0, 0, canvasRef.value.width, canvasRef.value.height);
    ctx.drawImage(img, 0, 0);
    updateSignature();
  };
  img.src = signature;
  
  showSavedSignatures.value = false;
  selectedSavedSignature.value = null;
};
</script>

<style scoped>
canvas {
  width: 100%;
  height: auto;
}
</style>
