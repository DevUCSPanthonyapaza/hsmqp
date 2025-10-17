<template>
  <div v-if="show" class="fixed inset-0 bg-black bg-opacity-60 flex items-center justify-center z-50 p-4">
    <div class="bg-white rounded-2xl shadow-2xl w-full max-w-md overflow-hidden border-4 border-purple-700">
      <!-- Header con gradiente morado -->
      <div class="bg-gradient-to-r from-purple-800 to-purple-600 py-6 px-6 text-white">
        <div class="flex items-center justify-center space-x-3">
          <div class="flex items-center justify-center w-12 h-12 bg-white bg-opacity-20 rounded-full">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
            </svg>
          </div>
          <div class="text-center">
            <h3 class="text-2xl font-bold">¡Registro Exitoso!</h3>
            <p class="text-purple-100 text-sm mt-1">Hermandad del Señor de los Milagros</p>
          </div>
        </div>
      </div>

      <!-- Contenido -->
      <div class="p-6">
        <p class="text-gray-700 text-center mb-6 leading-relaxed">
          El hermano ha sido registrado correctamente en el sistema de la hermandad.
        </p>
        
        <!-- Tarjeta de información del hermano -->
        <div class="bg-gradient-to-br from-purple-50 to-white border-2 border-purple-200 rounded-xl p-5 mb-6 shadow-sm">
          <div class="space-y-4">
            <!-- Código -->
            <div class="flex items-center space-x-3">
              <div class="flex-shrink-0 w-8 h-8 bg-purple-100 rounded-lg flex items-center justify-center">
                <svg class="w-4 h-4 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 20l4-16m4 4l4 4-4 4M6 16l-4-4 4-4" />
                </svg>
              </div>
              <div>
                <p class="text-xs text-purple-500 font-semibold">CÓDIGO</p>
                <p class="text-lg font-bold text-gray-900">{{ hermanoData.codigo }}</p>
              </div>
            </div>

            <!-- Línea divisoria -->
            <div class="border-t border-purple-100"></div>

            <!-- Nombre -->
            <div class="flex items-center space-x-3">
              <div class="flex-shrink-0 w-8 h-8 bg-purple-100 rounded-lg flex items-center justify-center">
                <svg class="w-4 h-4 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                </svg>
              </div>
              <div>
                <p class="text-xs text-purple-500 font-semibold">NOMBRE COMPLETO</p>
                <p class="text-lg font-semibold text-gray-900">{{ hermanoData.nombres }} {{ hermanoData.apellidos }}</p>
              </div>
            </div>

            <!-- Línea divisoria -->
            <div class="border-t border-purple-100"></div>

            <!-- DNI -->
            <div class="flex items-center space-x-3">
              <div class="flex-shrink-0 w-8 h-8 bg-purple-100 rounded-lg flex items-center justify-center">
                <svg class="w-4 h-4 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                </svg>
              </div>
              <div>
                <p class="text-xs text-purple-500 font-semibold">DOCUMENTO</p>
                <p class="text-lg font-mono font-bold text-gray-900">{{ hermanoData.dni }}</p>
              </div>
            </div>
          </div>
        </div>

        <!-- Botones de acción -->
        <div class="space-y-3">
          <!-- Ver Fotocheck -->
          <button
            @click="verFotocheck"
            class="w-full flex items-center justify-center py-3 px-4 bg-gradient-to-r from-purple-600 to-purple-700 hover:from-purple-700 hover:to-purple-800 text-white font-semibold rounded-xl shadow-lg transition-all duration-200 transform hover:scale-[1.02] active:scale-[0.98] group"
          >
            <svg class="w-5 h-5 mr-3 group-hover:scale-110 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 10l4.553-2.276A1 1 0 0121 8.618v6.764a1 1 0 01-1.447.894L15 14M5 18h8a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v8a2 2 0 002 2z" />
            </svg>
            Ver Fotocheck
          </button>

          <div class="grid grid-cols-2 gap-3">
            <!-- Nuevo Hermano -->
            <button
              @click="nuevoRegistro"
              class="flex items-center justify-center py-3 px-4 bg-gradient-to-r from-emerald-500 to-green-600 hover:from-emerald-600 hover:to-green-700 text-white font-semibold rounded-xl shadow-lg transition-all duration-200 transform hover:scale-[1.02] active:scale-[0.98] group"
            >
              <svg class="w-5 h-5 mr-2 group-hover:rotate-90 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6" />
              </svg>
              <span class="text-sm">Nuevo Hermano</span>
            </button>

            <!-- Nueva Venta -->
            <button
              @click="nuevaVenta"
              class="flex items-center justify-center py-3 px-4 bg-gradient-to-r from-blue-500 to-indigo-600 hover:from-blue-600 hover:to-indigo-700 text-white font-semibold rounded-xl shadow-lg transition-all duration-200 transform hover:scale-[1.02] active:scale-[0.98] group"
            >
              <svg class="w-5 h-5 mr-2 group-hover:scale-110 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
              </svg>
              <span class="text-sm">Nueva Venta</span>
            </button>
          </div>

          <div class="grid grid-cols-2 gap-3">
            <!-- Ver Hermanos -->
            <button
              @click="verHermanos"
              class="flex items-center justify-center py-3 px-4 bg-gradient-to-r from-amber-500 to-orange-600 hover:from-amber-600 hover:to-orange-700 text-white font-semibold rounded-xl shadow-lg transition-all duration-200 transform hover:scale-[1.02] active:scale-[0.98] group"
            >
              <svg class="w-5 h-5 mr-2 group-hover:scale-110 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
              </svg>
              <span class="text-sm">Ver Hermanos</span>
            </button>

            <!-- Salir -->
            <button
              @click="salir"
              class="flex items-center justify-center py-3 px-4 border-2 border-purple-200 text-purple-700 hover:bg-purple-50 font-semibold rounded-xl transition-all duration-200 transform hover:scale-[1.02] active:scale-[0.98] group"
            >
              <svg class="w-5 h-5 mr-2 group-hover:-translate-y-0.5 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1" />
              </svg>
              <span class="text-sm">Salir</span>
            </button>
          </div>
        </div>

        <!-- Footer decorativo -->
        <div class="mt-6 text-center">
          <div class="inline-flex items-center space-x-1 text-xs text-purple-400">
            <svg class="w-3 h-3" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm1-11a1 1 0 10-2 0v2H7a1 1 0 100 2h2v2a1 1 0 102 0v-2h2a1 1 0 100-2h-2V7z" clip-rule="evenodd" />
            </svg>
            <span>Sistema HSMA - Hermandad del Señor de los Milagros</span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { useRouter } from 'vue-router'

interface Props {
  show: boolean
  hermanoData: {
    id: string
    codigo: string
    nombres: string
    apellidos: string
    dni: string
  }
}

interface Emits {
  (e: 'close'): void
  (e: 'nuevo-registro'): void
  (e: 'ver-fotocheck'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()
const router = useRouter()

const verFotocheck = () => {
  if (props.hermanoData && props.hermanoData.id) {
    emit('close')
    router.push(`/fotocheck/${props.hermanoData.id}`)
  }
}

const nuevoRegistro = () => {
  emit('close')
  emit('nuevo-registro')
  router.push('/hermanos/crear')
}

const nuevaVenta = () => {
  emit('close')
  // Navegar a la página de ventas (ajusta la ruta según tu aplicación)
  router.push('/ventas')
}

const verHermanos = () => {
  emit('close')
  router.push('/hermanos')
}

const salir = () => {
  emit('close')
  router.push('/hermanos')
}
</script>

<style scoped>
/* Efectos de animación suave */
.fixed {
  animation: fadeIn 0.3s ease-out;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: scale(0.95);
  }
  to {
    opacity: 1;
    transform: scale(1);
  }
}

/* Mejora la legibilidad */
.bg-gradient-to-r {
  background-size: 200% 200%;
  animation: gradientShift 3s ease infinite;
}

@keyframes gradientShift {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}
</style>