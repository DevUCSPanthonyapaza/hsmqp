<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-orange-50">
    <!-- Header -->
    <header class="bg-white shadow-sm border-b border-gray-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-4">
          <div class="flex items-center gap-4">
            <button 
              @click="navigateTo(`/secretaria/documentos/${documentId}`)"
              class="p-2 hover:bg-gray-100 rounded-lg transition-colors"
            >
              <svg class="w-5 h-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
              </svg>
            </button>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">Firma Digital</h1>
              <p class="text-gray-600 text-sm">Proceso seguro de firma digital</p>
            </div>
          </div>
          
          <div class="flex items-center gap-3">
            <span class="px-3 py-1 bg-gradient-to-r from-purple-600 to-orange-500 text-white rounded-full text-sm font-medium">
              🔏 Firma Segura
            </span>
          </div>
        </div>
      </div>
    </header>

    <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <!-- Panel Principal -->
        <div class="lg:col-span-2 space-y-6">
          <!-- Información del Documento -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h2 class="text-xl font-bold text-gray-900 mb-4">📋 Documento a Firmar</h2>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label class="text-sm font-medium text-gray-700">Documento</label>
                <p class="font-semibold text-gray-900">{{ document.name }}</p>
              </div>
              <div>
                <label class="text-sm font-medium text-gray-700">Proceso</label>
                <p class="font-semibold text-gray-900">{{ document.processName }}</p>
              </div>
              <div>
                <label class="text-sm font-medium text-gray-700">Fecha de Firma</label>
                <p class="font-semibold text-gray-900">{{ currentDateTime }}</p>
              </div>
              <div>
                <label class="text-sm font-medium text-gray-700">Código</label>
                <p class="font-mono font-semibold text-purple-600">{{ document.id }}</p>
              </div>
            </div>
          </div>

          <!-- Métodos de Firma -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h2 class="text-xl font-bold text-gray-900 mb-6">🖊️ Selecciona Método de Firma</h2>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-6">
              <button
                @click="selectedMethod = 'draw'"
                :class="[
                  'p-6 border-2 rounded-xl text-left transition-all hover:shadow-lg',
                  selectedMethod === 'draw'
                    ? 'border-purple-500 bg-purple-50 shadow-md'
                    : 'border-gray-200 hover:border-purple-300'
                ]"
              >
                <div class="flex items-center gap-4">
                  <div class="text-3xl">✍️</div>
                  <div>
                    <p class="font-bold text-gray-900 text-lg">Dibujar Firma</p>
                    <p class="text-gray-600">Dibuja tu firma con mouse o touch</p>
                  </div>
                </div>
              </button>

              <button
                @click="selectedMethod = 'upload'"
                :class="[
                  'p-6 border-2 rounded-xl text-left transition-all hover:shadow-lg',
                  selectedMethod === 'upload'
                    ? 'border-purple-500 bg-purple-50 shadow-md'
                    : 'border-gray-200 hover:border-purple-300'
                ]"
              >
                <div class="flex items-center gap-4">
                  <div class="text-3xl">📁</div>
                  <div>
                    <p class="font-bold text-gray-900 text-lg">Subir Firma</p>
                    <p class="text-gray-600">Usa una imagen de tu firma</p>
                  </div>
                </div>
              </button>
            </div>

            <!-- Canvas para Dibujar -->
            <div v-if="selectedMethod === 'draw'" class="space-y-4">
              <div class="border-2 border-gray-300 rounded-xl bg-white p-4">
                <canvas
                  ref="canvasRef"
                  class="w-full h-48 bg-white cursor-crosshair touch-none border border-gray-200 rounded-lg"
                  @mousedown="startDrawing"
                  @mousemove="draw"
                  @mouseup="stopDrawing"
                  @mouseleave="stopDrawing"
                  @touchstart="handleTouchStart"
                  @touchmove="handleTouchMove"
                  @touchend="stopDrawing"
                ></canvas>
              </div>

              <div class="flex flex-wrap gap-2">
                <button
                  @click="clearSignature"
                  class="px-4 py-2 bg-gray-600 hover:bg-gray-700 text-white rounded-lg font-medium transition-colors flex items-center gap-2"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/>
                  </svg>
                  Limpiar
                </button>
                <button
                  @click="undoLastStroke"
                  :disabled="!canUndo"
                  :class="[
                    'px-4 py-2 rounded-lg font-medium transition-colors flex items-center gap-2',
                    canUndo
                      ? 'bg-orange-600 hover:bg-orange-700 text-white'
                      : 'bg-gray-300 text-gray-500 cursor-not-allowed'
                  ]"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 15l4-4m0 0l4-4m-4 4L7 19"/>
                  </svg>
                  Deshacer
                </button>
              </div>
            </div>

            <!-- Upload de Firma -->
            <div v-if="selectedMethod === 'upload'" class="space-y-4">
              <div 
                @click="triggerFileInput"
                class="border-2 border-dashed border-gray-300 rounded-xl p-8 text-center cursor-pointer hover:border-purple-400 transition-colors bg-gray-50"
              >
                <input
                  ref="fileInputRef"
                  type="file"
                  accept="image/*"
                  class="hidden"
                  @change="handleFileUpload"
                />
                <div class="text-4xl mb-4">📁</div>
                <p class="text-gray-700 font-medium text-lg">Haz clic para seleccionar imagen de firma</p>
                <p class="text-sm text-gray-500 mt-2">PNG, JPG (Máx. 2MB)</p>
              </div>

              <div v-if="uploadedSignature" class="text-center">
                <p class="text-sm text-gray-600 mb-2">Vista previa de firma subida:</p>
                <img 
                  :src="uploadedSignature" 
                  alt="Firma subida"
                  class="mx-auto max-h-32 border-2 border-gray-200 rounded-lg shadow-sm"
                />
              </div>
            </div>

            <!-- Vista Previa -->
            <div v-if="signatureDataURL" class="mt-6 p-4 bg-purple-50 rounded-xl border border-purple-200">
              <h3 class="font-semibold text-purple-900 mb-3 flex items-center gap-2">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                </svg>
                Vista Previa de Firma
              </h3>
              <img 
                :src="signatureDataURL" 
                alt="Firma digital"
                class="mx-auto max-h-24 border-2 border-purple-300 rounded-lg"
              />
            </div>
          </div>

          <!-- Certificación -->
          <div class="bg-gradient-to-r from-purple-600 to-orange-500 rounded-2xl p-6 text-white">
            <div class="flex items-start gap-4">
              <div class="text-2xl">🔒</div>
              <div>
                <h3 class="font-bold text-lg mb-2">Firma Digital Certificada</h3>
                <p class="text-purple-100 text-sm">
                  Esta firma incluye certificación de autenticidad, marca de tiempo 
                  UTC y registro en blockchain. Garantiza integridad del documento 
                  y autenticidad del firmante.
                </p>
              </div>
            </div>
          </div>
        </div>

        <!-- Panel Lateral -->
        <div class="space-y-6">
          <!-- Información del Firmante -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-lg font-bold text-gray-900 mb-4">👤 Firmante</h3>
            <div class="space-y-3">
              <div>
                <label class="text-sm font-medium text-gray-700">Nombre</label>
                <p class="font-semibold text-gray-900">{{ userInfo.name }}</p>
              </div>
              <div>
                <label class="text-sm font-medium text-gray-700">Rol</label>
                <p class="font-semibold text-gray-900">{{ userInfo.role }}</p>
              </div>
              <div>
                <label class="text-sm font-medium text-gray-700">Fecha y Hora</label>
                <p class="font-semibold text-gray-900">{{ currentDateTime }}</p>
              </div>
              <div>
                <label class="text-sm font-medium text-gray-700">IP</label>
                <p class="font-mono text-sm text-gray-600">{{ userInfo.ip }}</p>
              </div>
            </div>
          </div>

          <!-- Certificado -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-lg font-bold text-gray-900 mb-4">🏷️ Certificado Digital</h3>
            <div class="space-y-3">
              <div class="flex items-center gap-2 text-green-600">
                <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd"/>
                </svg>
                <span class="text-sm">Identidad verificada</span>
              </div>
              <div class="flex items-center gap-2 text-green-600">
                <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd"/>
                </svg>
                <span class="text-sm">Marca de tiempo UTC</span>
              </div>
              <div class="flex items-center gap-2 text-green-600">
                <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd"/>
                </svg>
                <span class="text-sm">Integridad garantizada</span>
              </div>
            </div>
          </div>

          <!-- Acciones -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-lg font-bold text-gray-900 mb-4">⚡ Acciones</h3>
            <div class="space-y-3">
              <button
                @click="signDocument"
                :disabled="!canSign"
                :class="[
                  'w-full py-3 rounded-xl font-bold transition-all flex items-center justify-center gap-2',
                  canSign
                    ? 'bg-gradient-to-r from-green-500 to-green-600 hover:from-green-600 hover:to-green-700 text-white shadow-lg hover:shadow-xl transform hover:scale-105'
                    : 'bg-gray-300 text-gray-500 cursor-not-allowed'
                ]"
              >
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15.232 5.232l3.536 3.536m-2.036-5.036a2.5 2.5 0 113.536 3.536L6.5 21.036H3v-3.572L16.732 3.732z"/>
                </svg>
                Firmar Documento
              </button>

              <button
                @click="navigateTo(`/secretaria/documentos/${documentId}`)"
                class="w-full py-3 bg-gray-600 hover:bg-gray-700 text-white rounded-xl font-medium transition-colors"
              >
                Cancelar
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal de Confirmación -->
    <div v-if="showConfirmationModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl shadow-2xl max-w-md w-full">
        <div class="p-6 border-b border-gray-200">
          <h2 class="text-xl font-bold text-gray-900 flex items-center gap-2">
            <svg class="w-6 h-6 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
            </svg>
            Confirmar Firma Digital
          </h2>
        </div>

        <div class="p-6">
          <div class="text-center mb-6">
            <div class="text-4xl mb-4">🔏</div>
            <h3 class="text-lg font-semibold text-gray-900 mb-2">¿Estás seguro de firmar este documento?</h3>
            <p class="text-gray-600 text-sm">
              Esta acción es irreversible y la firma será registrada permanentemente 
              con certificación digital.
            </p>
          </div>

          <div class="bg-yellow-50 border border-yellow-200 rounded-lg p-4 mb-4">
            <div class="flex items-start gap-3">
              <svg class="w-5 h-5 text-yellow-600 mt-0.5 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"/>
              </svg>
              <div>
                <p class="text-yellow-800 font-medium">{{ document.name }}</p>
                <p class="text-yellow-700 text-sm">{{ document.processName }}</p>
              </div>
            </div>
          </div>

          <div class="bg-gray-50 rounded-lg p-4">
            <div class="flex items-center justify-between text-sm">
              <span class="text-gray-600">Firmante:</span>
              <span class="font-semibold text-gray-900">{{ userInfo.name }}</span>
            </div>
            <div class="flex items-center justify-between text-sm mt-2">
              <span class="text-gray-600">Fecha:</span>
              <span class="font-semibold text-gray-900">{{ currentDateTime }}</span>
            </div>
          </div>
        </div>

        <div class="p-6 border-t border-gray-200 bg-gray-50">
          <div class="flex gap-3 justify-end">
            <button
              @click="showConfirmationModal = false"
              class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium"
            >
              Cancelar
            </button>
            <button
              @click="confirmSignature"
              class="px-4 py-2 bg-gradient-to-r from-green-500 to-green-600 hover:from-green-600 hover:to-green-700 text-white rounded-lg font-medium transition-colors shadow-lg hover:shadow-xl"
            >
              Sí, Firmar Documento
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
// Types
interface Document {
  id: string;
  name: string;
  processName: string;
}

interface UserInfo {
  name: string;
  role: string;
  ip: string;
}

// Route and State
const route = useRoute();
const documentId = route.params.id as string;

const selectedMethod = ref<'draw' | 'upload'>('draw');
const signatureDataURL = ref<string | null>(null);
const uploadedSignature = ref<string | null>(null);
const showConfirmationModal = ref(false);
const isDrawing = ref(false);
const canvasRef = ref<HTMLCanvasElement>();
const fileInputRef = ref<HTMLInputElement>();
const drawingHistory: ImageData[] = [];

// Datos de ejemplo
const document = ref<Document>({
  id: documentId,
  name: 'Acta de Incorporación',
  processName: 'Ingreso Carlos Mendoza - CDR15'
});

const userInfo = ref<UserInfo>({
  name: 'Juan Pérez',
  role: 'Mayordomo',
  ip: '192.168.1.100'
});

// Computed
const currentDateTime = computed(() => {
  return new Date().toLocaleString('es-ES', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit',
    second: '2-digit'
  });
});

const canSign = computed(() => {
  return signatureDataURL.value !== null || uploadedSignature.value !== null;
});

const canUndo = computed(() => {
  return drawingHistory.length > 0;
});

// Canvas Methods
onMounted(() => {
  initCanvas();
});

const initCanvas = () => {
  const canvas = canvasRef.value;
  if (!canvas) return;

  const ctx = canvas.getContext('2d');
  if (!ctx) return;

  // Configurar canvas
  const dpr = window.devicePixelRatio || 1;
  const rect = canvas.getBoundingClientRect();
  
  canvas.width = rect.width * dpr;
  canvas.height = rect.height * dpr;
  
  ctx.scale(dpr, dpr);
  ctx.strokeStyle = '#000';
  ctx.lineWidth = 3;
  ctx.lineCap = 'round';
  ctx.lineJoin = 'round';
};

const startDrawing = (event: MouseEvent) => {
  if (!canvasRef.value) return;
  
  isDrawing.value = true;
  const ctx = canvasRef.value.getContext('2d');
  if (!ctx) return;

  saveCanvasState();

  const rect = canvasRef.value.getBoundingClientRect();
  ctx.beginPath();
  ctx.moveTo(event.clientX - rect.left, event.clientY - rect.top);
};

const draw = (event: MouseEvent) => {
  if (!isDrawing.value || !canvasRef.value) return;

  const ctx = canvasRef.value.getContext('2d');
  if (!ctx) return;

  const rect = canvasRef.value.getBoundingClientRect();
  ctx.lineTo(event.clientX - rect.left, event.clientY - rect.top);
  ctx.stroke();

  updateSignaturePreview();
};

const stopDrawing = () => {
  if (!isDrawing.value) return;
  
  isDrawing.value = false;
  const ctx = canvasRef.value?.getContext('2d');
  if (ctx) {
    ctx.closePath();
  }
};

const handleTouchStart = (event: TouchEvent) => {
  event.preventDefault();
  if (!canvasRef.value || !event.touches[0]) return;

  isDrawing.value = true;
  const ctx = canvasRef.value.getContext('2d');
  if (!ctx) return;

  saveCanvasState();

  const rect = canvasRef.value.getBoundingClientRect();
  const touch = event.touches[0];
  ctx.beginPath();
  ctx.moveTo(touch.clientX - rect.left, touch.clientY - rect.top);
};

const handleTouchMove = (event: TouchEvent) => {
  event.preventDefault();
  if (!isDrawing.value || !canvasRef.value || !event.touches[0]) return;

  const ctx = canvasRef.value.getContext('2d');
  if (!ctx) return;

  const rect = canvasRef.value.getBoundingClientRect();
  const touch = event.touches[0];
  ctx.lineTo(touch.clientX - rect.left, touch.clientY - rect.top);
  ctx.stroke();

  updateSignaturePreview();
};

const saveCanvasState = () => {
  const canvas = canvasRef.value;
  const ctx = canvas?.getContext('2d');
  if (!canvas || !ctx) return;

  const imageData = ctx.getImageData(0, 0, canvas.width, canvas.height);
  drawingHistory.push(imageData);

  if (drawingHistory.length > 10) {
    drawingHistory.shift();
  }
};

const clearSignature = () => {
  const canvas = canvasRef.value;
  const ctx = canvas?.getContext('2d');
  if (!canvas || !ctx) return;

  ctx.clearRect(0, 0, canvas.width, canvas.height);
  signatureDataURL.value = null;
  drawingHistory.length = 0;
};

const undoLastStroke = () => {
  if (drawingHistory.length === 0) return;

  const canvas = canvasRef.value;
  const ctx = canvas?.getContext('2d');
  if (!canvas || !ctx) return;

  drawingHistory.pop();

  if (drawingHistory.length > 0) {
    const previousState = drawingHistory[drawingHistory.length - 1];
    ctx.putImageData(previousState, 0, 0);
  } else {
    ctx.clearRect(0, 0, canvas.width, canvas.height);
  }

  updateSignaturePreview();
};

const updateSignaturePreview = () => {
  if (!canvasRef.value) return;
  
  signatureDataURL.value = canvasRef.value.toDataURL('image/png');
};

// File Upload Methods
const triggerFileInput = () => {
  fileInputRef.value?.click();
};

const handleFileUpload = (event: Event) => {
  const target = event.target as HTMLInputElement;
  if (!target.files || !target.files[0]) return;

  const file = target.files[0];
  
  if (!file.type.startsWith('image/')) {
    alert('Por favor selecciona un archivo de imagen válido');
    return;
  }

  if (file.size > 2 * 1024 * 1024) {
    alert('El archivo debe ser menor a 2MB');
    return;
  }

  const reader = new FileReader();
  reader.onload = (e) => {
    uploadedSignature.value = e.target?.result as string;
    signatureDataURL.value = uploadedSignature.value;
  };
  reader.readAsDataURL(file);
};

// Signature Methods
const signDocument = () => {
  if (!canSign.value) return;
  showConfirmationModal.value = true;
};

const confirmSignature = async () => {
  try {
    // Simular proceso de firma
    console.log('Firmando documento:', {
      documentId: document.value.id,
      signature: signatureDataURL.value,
      timestamp: new Date().toISOString(),
      signer: userInfo.value,
      method: selectedMethod.value
    });

    // Simular delay de proceso
    await new Promise(resolve => setTimeout(resolve, 2000));

    // Mostrar éxito
    alert('✅ Documento firmado exitosamente con certificación digital');
    
    // Redirigir al proceso
    navigateTo('/secretaria/procesos/proc-001');

  } catch (error) {
    console.error('Error al firmar documento:', error);
    alert('❌ Error al firmar el documento. Por favor, intenta nuevamente.');
  } finally {
    showConfirmationModal.value = false;
  }
};

// Navigation
const navigateTo = (path: string) => {
  alert(`Navegando a: ${path}`);
};
</script>

<style scoped>
/* Estilos personalizados para la firma */
canvas {
  touch-action: none;
}

.bg-gradient-to-r {
  background-size: 200% 200%;
  animation: gradient 3s ease infinite;
}

@keyframes gradient {
  0% {
    background-position: 0% 50%;
  }
  50% {
    background-position: 100% 50%;
  }
  100% {
    background-position: 0% 50%;
  }
}
</style>