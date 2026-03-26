<template>
  <div class="min-h-screen bg-gray-50 py-12 px-4 sm:px-6 lg:px-8">
    <div class="max-w-3xl mx-auto">
      <!-- Header -->
      <div class="text-center mb-12">
        <div class="flex justify-center mb-6">
          <div class="w-24 h-24 bg-purple-900 rounded-full flex items-center justify-center">
            <i class="fas fa-church text-white text-4xl"></i>
          </div>
        </div>
        
        <h1 class="text-3xl font-bold text-gray-900 mb-4">
          Manual de Usuario
        </h1>
        <p class="text-lg text-gray-600 mb-2">
          Sistema Administrativo Web
        </p>
        <p class="text-sm text-gray-500">
          Hermandad del Señor de los Milagros de Arequipa
        </p>
      </div>

      <!-- Card principal -->
      <div class="bg-white shadow-lg rounded-2xl overflow-hidden border border-gray-200">
        <!-- Header de la card -->
        <div class="bg-gradient-to-r from-purple-900 to-purple-700 px-8 py-6">
          <div class="flex items-center justify-between">
            <div class="flex items-center">
              <div class="bg-white/20 backdrop-blur-sm p-3 rounded-xl mr-4">
                <i class="fas fa-book text-white text-2xl"></i>
              </div>
              <div>
                <h2 class="text-xl font-bold text-white">
                  Documentación Completa
                </h2>
                <p class="text-purple-100 text-sm">
                  Versión 1.0 | 14 páginas
                </p>
              </div>
            </div>
            <div class="hidden sm:block">
              <div class="bg-yellow-500 text-white px-4 py-2 rounded-lg font-bold">
                PDF Disponible
              </div>
            </div>
          </div>
        </div>

        <!-- Contenido -->
        <div class="p-8">
          <div class="mb-8">
            <h3 class="text-lg font-semibold text-gray-900 mb-4">
              ¿Qué incluye este manual?
            </h3>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-6">
              <div class="flex items-start p-4 bg-purple-50 rounded-lg">
                <i class="fas fa-info-circle text-purple-600 mt-1 mr-3"></i>
                <div>
                  <p class="font-medium text-gray-900">Introducción al Sistema</p>
                  <p class="text-sm text-gray-600">Propósito, alcance y requisitos técnicos</p>
                </div>
              </div>
              
              <div class="flex items-start p-4 bg-blue-50 rounded-lg">
                <i class="fas fa-sign-in-alt text-blue-600 mt-1 mr-3"></i>
                <div>
                  <p class="font-medium text-gray-900">Acceso al Sistema</p>
                  <p class="text-sm text-gray-600">Gestión de usuarios y recuperación de contraseña</p>
                </div>
              </div>
              
              <div class="flex items-start p-4 bg-green-50 rounded-lg">
                <i class="fas fa-money-check-alt text-green-600 mt-1 mr-3"></i>
                <div>
                  <p class="font-medium text-gray-900">Módulo de Tesorería</p>
                  <p class="text-sm text-gray-600">Gestión de ingresos, egresos e inventario</p>
                </div>
              </div>
              
              <div class="flex items-start p-4 bg-yellow-50 rounded-lg">
                <i class="fas fa-file-contract text-yellow-600 mt-1 mr-3"></i>
                <div>
                  <p class="font-medium text-gray-900">Módulo de Secretaría</p>
                  <p class="text-sm text-gray-600">Gestión documentaria y padrón de hermanos</p>
                </div>
              </div>
            </div>
          </div>

          <!-- Sección de descarga -->
          <div class="border-t border-gray-200 pt-8">
            <div class="bg-gray-50 rounded-xl p-6 mb-6">
              <div class="flex items-center justify-between mb-4">
                <div class="flex items-center">
                  <div class="bg-white p-3 rounded-lg shadow-sm mr-4">
                    <i class="fas fa-file-pdf text-red-500 text-2xl"></i>
                  </div>
                  <div>
                    <h4 class="font-bold text-gray-900">Manual Completo en PDF</h4>
                    <p class="text-sm text-gray-600">Optimizado para impresión y lectura</p>
                  </div>
                </div>
                <div class="text-right">
                  <p class="text-sm font-medium text-gray-900">14.5 MB</p>
                  <p class="text-xs text-gray-500">Formato A4</p>
                </div>
              </div>
              
              <div class="space-y-3 text-sm text-gray-600">
                <div class="flex items-center">
                  <i class="fas fa-check-circle text-green-500 mr-2"></i>
                  <span>Diseño profesional con colores institucionales</span>
                </div>
                <div class="flex items-center">
                  <i class="fas fa-check-circle text-green-500 mr-2"></i>
                  <span>Imágenes y diagramas explicativos</span>
                </div>
                <div class="flex items-center">
                  <i class="fas fa-check-circle text-green-500 mr-2"></i>
                  <span>Instrucciones paso a paso detalladas</span>
                </div>
              </div>
            </div>

            <!-- Botón de descarga -->
            <div class="text-center">
              <button
                @click="exportManual"
                :disabled="loading"
                class="inline-flex items-center justify-center w-full sm:w-auto px-8 py-4 bg-gradient-to-r from-purple-900 to-purple-700 hover:from-purple-800 hover:to-purple-600 text-white font-bold rounded-xl shadow-lg hover:shadow-xl transition-all duration-300 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <div class="flex items-center">
                  <i class="fas fa-download text-xl mr-3"></i>
                  <div class="text-left">
                    <div class="text-lg">
                      <span v-if="loading">
                        <i class="fas fa-spinner fa-spin mr-2"></i>
                        Generando PDF...
                      </span>
                      <span v-else>Descargar Manual Completo</span>
                    </div>
                    <div class="text-sm font-normal opacity-90">
                      Formato PDF · 14 páginas
                    </div>
                  </div>
                </div>
              </button>
              
              <p v-if="error" class="mt-4 text-red-600 text-sm">
                <i class="fas fa-exclamation-triangle mr-2"></i>
                {{ error }}
              </p>
              
              <p class="mt-4 text-xs text-gray-500">
                <i class="fas fa-info-circle mr-1"></i>
                El PDF se generará en el servidor y se descargará automáticamente
              </p>
            </div>
          </div>
        </div>
      </div>

      <!-- Información adicional -->
      <div class="mt-8 grid grid-cols-1 md:grid-cols-3 gap-6">
        <div class="bg-white p-6 rounded-xl shadow-sm border border-gray-200">
          <div class="flex items-center mb-4">
            <div class="bg-blue-100 p-3 rounded-lg mr-4">
              <i class="fas fa-sync-alt text-blue-600"></i>
            </div>
            <div>
              <h4 class="font-bold text-gray-900">Actualizaciones</h4>
              <p class="text-sm text-gray-600">Versión actual: 1.0</p>
            </div>
          </div>
          <p class="text-sm text-gray-600">
            El manual se actualiza automáticamente con cada modificación del código HTML.
          </p>
        </div>
        
        <div class="bg-white p-6 rounded-xl shadow-sm border border-gray-200">
          <div class="flex items-center mb-4">
            <div class="bg-green-100 p-3 rounded-lg mr-4">
              <i class="fas fa-code text-green-600"></i>
            </div>
            <div>
              <h4 class="font-bold text-gray-900">Modificación Fácil</h4>
              <p class="text-sm text-gray-600">Edita solo el HTML</p>
            </div>
          </div>
          <p class="text-sm text-gray-600">
            Para actualizar el contenido, simplemente modifica el código HTML en el archivo del API.
          </p>
        </div>
        
        <div class="bg-white p-6 rounded-xl shadow-sm border border-gray-200">
          <div class="flex items-center mb-4">
            <div class="bg-yellow-100 p-3 rounded-lg mr-4">
              <i class="fas fa-headset text-yellow-600"></i>
            </div>
            <div>
              <h4 class="font-bold text-gray-900">Soporte Técnico</h4>
              <p class="text-sm text-gray-600">GOBY Agencia Digital</p>
            </div>
          </div>
          <p class="text-sm text-gray-600">
            Contacto: +51 947 375 986<br>
            Correo: goby.agencia@gmail.com
          </p>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useManualPDF } from '~/composables/useManualPDF'

const { loading, error, exportManualToPDF } = useManualPDF()

const exportManual = async () => {
  await exportManualToPDF()
}
</script>

<style scoped>
/* Estilos adicionales si son necesarios */
</style>