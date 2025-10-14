<template>
  <div>
    <div v-if="!scanning">
      <button @click="startScanner" class="px-3 py-2 bg-blue-600 text-white rounded">Abrir Escáner QR</button>
    </div>
    <div v-else>
      <div id="qr-reader" class="w-full"></div>
      <div class="mt-2">
        <button @click="stopScanner" class="px-3 py-2 bg-red-600 text-white rounded">Cerrar</button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onBeforeUnmount } from 'vue'
import { Html5Qrcode } from 'html5-qrcode'

const emit = defineEmits(['decoded'])
const scanning = ref(false)
let html5QrCode: Html5Qrcode | null = null

const startScanner = async () => {
  try {
    html5QrCode = new Html5Qrcode('qr-reader')
    const config = { fps: 10, qrbox: 250 }
    await html5QrCode.start({ facingMode: 'environment' }, config, (decodedText) => {
      emit('decoded', decodedText)
    })
    scanning.value = true
  } catch (e) {
    console.error('startScanner', e)
    alert('No se pudo iniciar la cámara. Asegúrate de permitir acceso.')
  }
}

const stopScanner = async () => {
  if (html5QrCode) {
    await html5QrCode.stop().catch(() => {})
    await html5QrCode.clear().catch(() => {})
    html5QrCode = null
  }
  scanning.value = false
}

onBeforeUnmount(() => {
  if (html5QrCode) {
    html5QrCode.stop().catch(() => {})
    html5QrCode.clear().catch(() => {})
    html5QrCode = null
  }
})
</script>

<style scoped>
#qr-reader { width: 100%; max-width: 480px; height: auto }
</style>
