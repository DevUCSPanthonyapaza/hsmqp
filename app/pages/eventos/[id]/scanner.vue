<template>
  <div class="scanner-app min-h-screen bg-gradient-to-br from-purple-600 to-purple-800">
    <!-- Header Minimalista PWA -->
    <header class="bg-white/10 backdrop-blur-sm border-b border-white/20 sticky top-0 z-10">
      <div class="px-4 py-3">
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-3">
            <button 
              @click="switchToFullApp"
              class="text-white hover:text-purple-200 transition-all flex items-center gap-2"
            >
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
              </svg>
            </button>
            <div class="text-white">
              <h1 class="font-bold text-lg truncate max-w-[200px]">{{ event?.title || 'Cargando...' }}</h1>
              <p class="text-sm text-purple-200">Modo Scanner</p>
            </div>
          </div>
          
          <div class="flex items-center gap-2">
            <div class="bg-white/20 backdrop-blur-sm rounded-lg px-3 py-1 text-white text-sm">
              {{ event?.attendees || 0 }}/{{ event?.capacity }}
            </div>
          </div>
        </div>
      </div>
    </header>

    <main class="p-4 space-y-4">
      <!-- Estado de carga -->
      <div v-if="loading" class="flex justify-center items-center py-20">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-white"></div>
      </div>

      <!-- Scanner Principal -->
      <div v-else-if="event" class="space-y-6">
        <!-- Área de Scanner Optimizada para Móvil -->
        <div class="bg-white rounded-2xl shadow-xl p-4">
          <div class="text-center mb-4">
            <h2 class="text-xl font-bold text-gray-900">Escanear QR</h2>
            <p class="text-gray-600 text-sm">Apunte la cámara al código QR del hermano</p>
          </div>

          <!-- Contenedor de Cámara Mejorado -->
          <div class="relative bg-black rounded-xl overflow-hidden mb-4" style="height: 300px;">
            <div 
              v-if="!cameraActive && !cameraError" 
              class="absolute inset-0 flex items-center justify-center text-white"
            >
              <div class="text-center">
                <div class="text-4xl mb-2">📷</div>
                <p class="text-sm">Iniciando cámara...</p>
              </div>
            </div>
            
            <div 
              v-if="cameraError" 
              class="absolute inset-0 flex items-center justify-center text-white bg-red-500/20"
            >
              <div class="text-center p-4">
                <div class="text-4xl mb-2">❌</div>
                <p class="text-sm font-medium">{{ cameraError }}</p>
                <p class="text-xs mt-2">Use los métodos alternativos</p>
              </div>
            </div>

            <div id="pwa-scanner-container" class="w-full h-full"></div>
            
            <!-- Overlay de escaneo -->
            <div class="absolute inset-0 pointer-events-none">
              <div class="absolute top-1/2 left-1/2 transform -translate-x-1/2 -translate-y-1/2">
                <div class="w-64 h-64 border-2 border-green-400 rounded-xl shadow-lg"></div>
                <div class="absolute top-0 left-0 w-8 h-8 border-t-2 border-l-2 border-green-400 rounded-tl-lg"></div>
                <div class="absolute top-0 right-0 w-8 h-8 border-t-2 border-r-2 border-green-400 rounded-tr-lg"></div>
                <div class="absolute bottom-0 left-0 w-8 h-8 border-b-2 border-l-2 border-green-400 rounded-bl-lg"></div>
                <div class="absolute bottom-0 right-0 w-8 h-8 border-b-2 border-r-2 border-green-400 rounded-br-lg"></div>
              </div>
            </div>
          </div>

          <!-- Controles de Cámara -->
          <div class="flex justify-center gap-3 mb-4">
            <button 
              v-if="cameraActive"
              @click="switchCamera"
              class="px-4 py-2 bg-purple-600 hover:bg-purple-700 text-white rounded-lg text-sm font-medium transition-all flex items-center gap-2"
            >
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 9a2 2 0 012-2h.93a2 2 0 001.664-.89l.812-1.22A2 2 0 0110.07 4h3.86a2 2 0 011.664.89l.812 1.22A2 2 0 0018.07 7H19a2 2 0 012 2v9a2 2 0 01-2 2H5a2 2 0 01-2-2V9z"/>
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 13a3 3 0 11-6 0 3 3 0 016 0z"/>
              </svg>
              Cambiar
            </button>
            
            <button 
              @click="toggleFlash"
              class="px-4 py-2 bg-amber-500 hover:bg-amber-600 text-white rounded-lg text-sm font-medium transition-all flex items-center gap-2"
            >
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"/>
              </svg>
              {{ flashOn ? 'Apagar' : 'Flash' }}
            </button>
          </div>

          <!-- Métodos Alternativos -->
          <div class="space-y-3">
            <button 
              @click="showManualInput = !showManualInput"
              class="w-full flex items-center justify-center gap-2 bg-gray-100 hover:bg-gray-200 text-gray-700 py-3 px-4 rounded-lg font-medium transition-all"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 20l4-16m4 4l4 4-4 4M6 16l-4-4 4-4"/>
              </svg>
              Ingresar Código Manualmente
            </button>

            <!-- Input Manual -->
            <div v-if="showManualInput" class="space-y-3">
              <input
                v-model="manualCode"
                type="text"
                placeholder="Código del hermano (HERMANO-123)"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg text-lg text-center font-mono"
                @keyup.enter="processManualCode"
              >
              <button
                @click="processManualCode"
                :disabled="!manualCode"
                class="w-full bg-green-500 hover:bg-green-600 disabled:bg-gray-300 text-white py-3 px-4 rounded-lg font-medium transition-all"
              >
                Registrar Asistencia
              </button>
            </div>
          </div>
        </div>

        <!-- Lista Rápida de Últimos Registros -->
        <div class="bg-white rounded-2xl shadow-xl p-4">
          <div class="flex items-center justify-between mb-4">
            <h3 class="font-bold text-gray-900">Últimos Registros</h3>
            <span class="bg-purple-100 text-purple-700 px-2 py-1 rounded-full text-sm font-medium">
              {{ recentScans.length }}
            </span>
          </div>
          
          <div class="space-y-3 max-h-64 overflow-y-auto">
            <div 
              v-for="scan in recentScans" 
              :key="scan.id"
              class="flex items-center gap-3 p-3 bg-gray-50 rounded-lg"
            >
              <div class="w-10 h-10 bg-green-100 rounded-full flex items-center justify-center text-green-600">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                </svg>
              </div>
              <div class="flex-1 min-w-0">
                <p class="font-medium text-gray-900 truncate">{{ scan.nombre }}</p>
                <p class="text-xs text-gray-500">{{ formatTime(scan.timestamp) }}</p>
              </div>
            </div>
            
            <div v-if="recentScans.length === 0" class="text-center py-8 text-gray-500">
              <div class="text-4xl mb-2">👥</div>
              <p>No hay registros recientes</p>
            </div>
          </div>
        </div>

        <!-- Estadísticas Rápidas -->
        <div class="grid grid-cols-2 gap-3">
          <div class="bg-white rounded-xl p-4 text-center shadow-sm">
            <div class="text-2xl font-bold text-purple-600">{{ event.attendees || 0 }}</div>
            <div class="text-xs text-gray-600">Confirmados</div>
          </div>
          <div class="bg-white rounded-xl p-4 text-center shadow-sm">
            <div class="text-2xl font-bold text-green-600">{{ event.capacity - (event.attendees || 0) }}</div>
            <div class="text-xs text-gray-600">Disponibles</div>
          </div>
        </div>
      </div>

      <!-- Estado de Error -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <div class="text-red-600 text-lg font-semibold mb-2">Error</div>
        <p class="text-red-500 mb-4">{{ error }}</p>
        <button 
          @click="loadEventData"
          class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg transition-colors"
        >
          Reintentar
        </button>
      </div>
    </main>

    <!-- Notificación de Estado de Escaneo -->
    <div 
      v-if="scanStatus !== 'ready'"
      class="fixed top-20 left-1/2 transform -translate-x-1/2 z-50 max-w-sm w-full mx-4"
    >
      <div 
        class="rounded-lg p-4 shadow-lg border backdrop-blur-sm transition-all"
        :class="getStatusClass(scanStatus)"
      >
        <div class="flex items-center gap-3">
          <div class="text-2xl">{{ getStatusIcon(scanStatus) }}</div>
          <div class="flex-1">
            <p class="font-medium text-sm">{{ getStatusTitle(scanStatus) }}</p>
            <p class="text-xs opacity-90 mt-1">{{ scanMessage }}</p>
          </div>
          <button 
            @click="scanStatus = 'ready'"
            class="text-current opacity-70 hover:opacity-100"
          >
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
            </svg>
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
// Types (puedes reutilizar los de tu página principal)
interface Event {
  id: string;
  title: string;
  description: string;
  date: string;
  startTime: string;
  endTime: string;
  location: string;
  capacity: number;
  attendees?: number;
}

interface ScanRecord {
  id: string;
  nombre: string;
  timestamp: string;
}

// Route
const route = useRoute();
const eventId = route.params.id as string;

// Estado reactivo
const event = ref<Event | null>(null);
const loading = ref(true);
const error = ref<string | null>(null);

// Estados del scanner
const cameraActive = ref(false);
const cameraError = ref('');
const flashOn = ref(false);
const showManualInput = ref(false);
const manualCode = ref('');
const scanStatus = ref<'ready' | 'scanning' | 'success' | 'error' | 'duplicate'>('ready');
const scanMessage = ref('');
const recentScans = ref<ScanRecord[]>([]);

let html5QrcodeScanner: any = null;

// Cargar datos del evento
const loadEventData = async () => {
  loading.value = true;
  error.value = null;
  
  try {
    // Simular datos para prueba - reemplaza con tu API real
    event.value = {
      id: eventId,
      title: 'Evento de Prueba PWA',
      description: 'Este es un evento de prueba para el modo scanner PWA',
      date: new Date().toISOString(),
      startTime: '09:00',
      endTime: '18:00',
      location: 'Sala Principal',
      capacity: 100,
      attendees: 45
    };
    
    // Simular registros recientes
    recentScans.value = [
      { id: '1', nombre: 'Juan Pérez', timestamp: new Date().toISOString() },
      { id: '2', nombre: 'María García', timestamp: new Date(Date.now() - 5 * 60000).toISOString() },
      { id: '3', nombre: 'Carlos López', timestamp: new Date(Date.now() - 10 * 60000).toISOString() },
    ];
    
  } catch (err: any) {
    error.value = err.message || 'Error al cargar el evento';
  } finally {
    loading.value = false;
  }
};

// Inicializar scanner
const initScanner = async () => {
  try {
    const { Html5Qrcode } = await import('html5-qrcode');
    
    html5QrcodeScanner = new Html5Qrcode('pwa-scanner-container');
    
    const cameras = await Html5Qrcode.getCameras();
    if (cameras.length === 0) {
      throw new Error('No se encontraron cámaras');
    }
    
    const cameraId = cameras[0].id;
    
    await html5QrcodeScanner.start(
      cameraId,
      { 
        fps: 10, 
        qrbox: { width: 250, height: 250 },
        aspectRatio: 1.0
      },
      onScanSuccess,
      onScanFailure
    );
    
    cameraActive.value = true;
    cameraError.value = '';
    
  } catch (err: any) {
    cameraError.value = err.message;
    cameraActive.value = false;
  }
};

const onScanSuccess = (decodedText: string) => {
  processScannedCode(decodedText);
};

const onScanFailure = (error: string) => {
  // Errores normales de escaneo, no mostrar al usuario
  console.log('Scan error:', error);
};

const processScannedCode = async (code: string) => {
  scanStatus.value = 'scanning';
  scanMessage.value = 'Procesando código...';
  
  try {
    // Simular procesamiento - reemplaza con tu API real
    await new Promise(resolve => setTimeout(resolve, 1000));
    
    // Simular éxito o error aleatorio para prueba
    const random = Math.random();
    if (random > 0.3) {
      scanStatus.value = 'success';
      scanMessage.value = `Asistencia registrada: ${code}`;
      
      // Agregar a registros recientes
      recentScans.value.unshift({
        id: Date.now().toString(),
        nombre: `Hermano ${code}`,
        timestamp: new Date().toISOString()
      });
      
      // Actualizar contador
      if (event.value) {
        event.value.attendees = (event.value.attendees || 0) + 1;
      }
      
      // Reiniciar después de 2 segundos
      setTimeout(() => {
        scanStatus.value = 'ready';
      }, 2000);
      
    } else if (random > 0.1) {
      scanStatus.value = 'duplicate';
      scanMessage.value = 'Asistencia ya registrada';
    } else {
      scanStatus.value = 'error';
      scanMessage.value = 'Hermano no encontrado';
    }
    
  } catch (err) {
    scanStatus.value = 'error';
    scanMessage.value = 'Error al procesar';
  }
};

const processManualCode = () => {
  if (manualCode.value.trim()) {
    processScannedCode(manualCode.value.trim());
    manualCode.value = '';
    showManualInput.value = false;
  }
};

const switchCamera = async () => {
  await stopScanner();
  await initScanner();
};

const toggleFlash = () => {
  flashOn.value = !flashOn.value;
  // Aquí implementarías el control real del flash si la librería lo soporta
};

const stopScanner = async () => {
  if (html5QrcodeScanner) {
    try {
      await html5QrcodeScanner.stop();
      html5QrcodeScanner.clear();
    } catch (err) {
      console.log('Error stopping scanner:', err);
    }
    html5QrcodeScanner = null;
    cameraActive.value = false;
  }
};

const switchToFullApp = () => {
  navigateTo(`/eventos/${eventId}`);
};

// Utilidades
const formatTime = (timeString: string) => {
  return new Date(timeString).toLocaleTimeString('es-ES', {
    hour: '2-digit',
    minute: '2-digit'
  });
};

const getStatusClass = (status: string) => {
  const classes = {
    scanning: 'bg-blue-500 text-white border-blue-600',
    success: 'bg-green-500 text-white border-green-600',
    error: 'bg-red-500 text-white border-red-600',
    duplicate: 'bg-orange-500 text-white border-orange-600'
  };
  return classes[status as keyof typeof classes] || 'bg-gray-500 text-white';
};

const getStatusIcon = (status: string) => {
  const icons = {
    scanning: '🔍',
    success: '✅',
    error: '❌',
    duplicate: '⚠️'
  };
  return icons[status as keyof typeof icons] || '📱';
};

const getStatusTitle = (status: string) => {
  const titles = {
    scanning: 'Escaneando...',
    success: '¡Éxito!',
    error: 'Error',
    duplicate: 'Duplicado'
  };
  return titles[status as keyof typeof titles] || 'Listo';
};

// Lifecycle
onMounted(() => {
  loadEventData();
  initScanner();
});

onUnmounted(() => {
  stopScanner();
});
</script>

<style scoped>
.scanner-app {
  min-height: 100vh;
  height: 100vh;
  overflow: hidden;
}

/* Mejoras para PWA */
#pwa-scanner-container {
  width: 100%;
  height: 100%;
}

#pwa-scanner-container video {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

/* Ocultar elementos del dashboard de html5-qrcode */
#pwa-scanner-container__dashboard {
  display: none !important;
}
</style>