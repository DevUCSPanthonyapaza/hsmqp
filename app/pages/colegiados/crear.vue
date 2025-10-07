<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b">
      <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between py-6">
          <div class="flex items-center space-x-4">
            <NuxtLink 
              to="/colegiados" 
              class="inline-flex items-center text-sm font-medium text-gray-500 hover:text-gray-700"
            >
              <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
              </svg>
              Volver a Hermanos
            </NuxtLink>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">Nuevo Hermano</h1>
              <p class="text-sm text-gray-600 mt-1">Registrar un nuevo hermano en el sistema</p>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Form Container -->
    <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <form @submit.prevent="submitForm" class="space-y-8">
        <!-- Progress Steps -->
        <div class="bg-white rounded-lg shadow-sm border p-6">
          <nav aria-label="Progress">
            <ol class="flex items-center">
              <li v-for="(step, index) in steps" :key="step.id" class="relative flex-1">
                <div v-if="index !== steps.length - 1" class="absolute top-4 left-4 -ml-px mt-0.5 h-full w-0.5 bg-gray-300" aria-hidden="true"></div>
                <div class="group relative flex items-start">
                  <span class="h-9 flex items-center">
                    <span :class="[
                      'relative z-10 w-8 h-8 flex items-center justify-center rounded-full text-sm font-semibold',
                      currentStep >= index + 1 ? 'bg-blue-600 text-white' : 'bg-white border-2 border-gray-300 text-gray-500'
                    ]">
                      {{ index + 1 }}
                    </span>
                  </span>
                  <span class="ml-4 min-w-0 flex flex-col">
                    <span :class="[
                      'text-sm font-medium',
                      currentStep >= index + 1 ? 'text-blue-600' : 'text-gray-500'
                    ]">
                      {{ step.title }}
                    </span>
                    <span class="text-sm text-gray-500">{{ step.description }}</span>
                  </span>
                </div>
              </li>
            </ol>
          </nav>
        </div>

        <!-- Step Content -->
        <div class="bg-white rounded-lg shadow-sm border">
          <!-- Step 1: Datos de Acceso -->
          <div v-if="currentStep === 1" class="p-6">
            <div class="mb-6">
              <h2 class="text-lg font-medium text-gray-900">Datos de Acceso</h2>
              <p class="text-sm text-gray-600 mt-1">Información para el acceso al sistema</p>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label for="email" class="block text-sm font-medium text-gray-700 mb-2">
                  Email <span class="text-red-500">*</span>
                </label>
                <input
                  id="email"
                  v-model="formData.email"
                  type="email"
                  required
                  :class="[
                    'block w-full px-3 py-2 border rounded-md shadow-sm focus:outline-none',
                    errors.email ? 'border-red-500 focus:ring-red-500 focus:border-red-500' : 'border-gray-300 focus:ring-blue-500 focus:border-blue-500'
                  ]"
                  placeholder="correo@ejemplo.com"
                >
                <p v-if="errors.email" class="mt-1 text-sm text-red-600">{{ errors.email }}</p>
              </div>
            </div>
            
            <!-- Información sobre credenciales automáticas -->
            <div class="mt-6 p-4 bg-blue-50 border border-blue-200 rounded-md">
              <div class="flex">
                <div class="flex-shrink-0">
                  <svg class="h-5 w-5 text-blue-400" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd" />
                  </svg>
                </div>
                <div class="ml-3">
                  <h3 class="text-sm font-medium text-blue-800">Credenciales Automáticas</h3>
                  <div class="mt-2 text-sm text-blue-700">
                    <p>Las credenciales de acceso se generarán automáticamente:</p>
                    <ul class="list-disc list-inside mt-1 space-y-1">
                      <li><strong>Usuario:</strong> Primera letra del nombre + primer apellido (ej: jperez)</li>
                      <li><strong>Contraseña:</strong> Número de DNI</li>
                    </ul>
                    <p class="mt-2 text-xs">El hermano podrá cambiar su contraseña desde su perfil una vez que acceda al sistema.</p>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Step 2: Información Personal -->
          <div v-if="currentStep === 2" class="p-6">
            <div class="mb-6">
              <h2 class="text-lg font-medium text-gray-900">Información Personal</h2>
              <p class="text-sm text-gray-600 mt-1">Datos personales del hermano</p>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label for="nombres" class="block text-sm font-medium text-gray-700 mb-2">
                  Nombres <span class="text-red-500">*</span>
                </label>
                <input
                  id="nombres"
                  v-model="formData.nombres"
                  type="text"
                  required
                  :class="[
                    'block w-full px-3 py-2 border rounded-md shadow-sm focus:outline-none',
                    errors.nombres ? 'border-red-500 focus:ring-red-500 focus:border-red-500' : 'border-gray-300 focus:ring-blue-500 focus:border-blue-500'
                  ]"
                >
                <p v-if="errors.nombres" class="mt-1 text-sm text-red-600">{{ errors.nombres }}</p>
              </div>
              
              <div>
                <label for="apellidos" class="block text-sm font-medium text-gray-700 mb-2">
                  Apellidos <span class="text-red-500">*</span>
                </label>
                <input
                  id="apellidos"
                  v-model="formData.apellidos"
                  type="text"
                  required
                  :class="[
                    'block w-full px-3 py-2 border rounded-md shadow-sm focus:outline-none',
                    errors.apellidos ? 'border-red-500 focus:ring-red-500 focus:border-red-500' : 'border-gray-300 focus:ring-blue-500 focus:border-blue-500'
                  ]"
                >
                <p v-if="errors.apellidos" class="mt-1 text-sm text-red-600">{{ errors.apellidos }}</p>
              </div>
              
              <div>
                <label for="dni" class="block text-sm font-medium text-gray-700 mb-2">
                  DNI <span class="text-red-500">*</span>
                </label>
                <input
                  id="dni"
                  v-model="formData.dni"
                  type="text"
                  maxlength="8"
                  required
                  :class="[
                    'block w-full px-3 py-2 border rounded-md shadow-sm focus:outline-none',
                    errors.dni ? 'border-red-500 focus:ring-red-500 focus:border-red-500' : 'border-gray-300 focus:ring-blue-500 focus:border-blue-500'
                  ]"
                  placeholder="12345678"
                >
                <p v-if="errors.dni" class="mt-1 text-sm text-red-600">{{ errors.dni }}</p>
              </div>
              
              <div>
                <label for="codigo" class="block text-sm font-medium text-gray-700 mb-2">
                  Código de Hermano
                </label>
                <input
                  id="codigo"
                  v-model="formData.codigo"
                  type="text"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
              
              <div>
                <label for="sexo" class="block text-sm font-medium text-gray-700 mb-2">
                  Sexo
                </label>
                <select
                  id="sexo"
                  v-model="formData.sexo"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="">Seleccionar</option>
                  <option value="M">Masculino</option>
                  <option value="F">Femenino</option>
                  <option value="Otro">Otro</option>
                </select>
              </div>
              
              <div>
                <label for="fecha_nacimiento" class="block text-sm font-medium text-gray-700 mb-2">
                  Fecha de Nacimiento
                </label>
                <input
                  id="fecha_nacimiento"
                  v-model="formData.fecha_nacimiento"
                  type="date"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
              
              <div>
                <label for="telefono" class="block text-sm font-medium text-gray-700 mb-2">
                  Teléfono
                </label>
                <input
                  id="telefono"
                  v-model="formData.telefono"
                  type="tel"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
              
              <div>
                <label for="celular" class="block text-sm font-medium text-gray-700 mb-2">
                  Celular
                </label>
                <input
                  id="celular"
                  v-model="formData.celular"
                  type="tel"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
            </div>
            
            <!-- Credenciales Generadas Automáticamente -->
            <div v-if="formData.nombres && formData.apellidos && formData.dni" class="mt-8 p-4 bg-blue-50 border border-blue-200 rounded-lg">
              <h3 class="text-md font-medium text-blue-900 mb-3">Credenciales de Acceso (Generadas Automáticamente)</h3>
              <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div>
                  <label class="block text-sm font-medium text-blue-700 mb-1">Usuario:</label>
                  <div class="px-3 py-2 bg-white border border-blue-300 rounded text-sm font-mono">{{ generatedUsername }}</div>
                </div>
                <div>
                  <label class="block text-sm font-medium text-blue-700 mb-1">Contraseña:</label>
                  <div class="px-3 py-2 bg-white border border-blue-300 rounded text-sm font-mono">{{ formData.dni }}</div>
                </div>
              </div>
              <p class="mt-3 text-xs text-blue-600">
                <strong>Nota:</strong> Estas credenciales se generan automáticamente. El usuario podrá cambiar su contraseña desde su perfil una vez que acceda al sistema.
              </p>
            </div>
          </div>

          <!-- Step 3: Residencia -->
          <div v-if="currentStep === 3" class="p-6">
            <div class="mb-6">
              <h2 class="text-lg font-medium text-gray-900">Información de Residencia</h2>
              <p class="text-sm text-gray-600 mt-1">Dirección y ubicación del hermano</p>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div class="md:col-span-2">
                <label for="direccion" class="block text-sm font-medium text-gray-700 mb-2">
                  Dirección
                </label>
                <input
                  id="direccion"
                  v-model="formData.residencia!.direccion"
                  type="text"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
              
              <div class="md:col-span-2">
                <label for="referencia" class="block text-sm font-medium text-gray-700 mb-2">
                  Referencia
                </label>
                <input
                  id="referencia"
                  v-model="formData.residencia!.referencia"
                  type="text"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
              
              <div>
                <label for="region" class="block text-sm font-medium text-gray-700 mb-2">
                  Región
                </label>
                <input
                  id="region"
                  v-model="formData.residencia!.region"
                  type="text"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
              
              <div>
                <label for="provincia" class="block text-sm font-medium text-gray-700 mb-2">
                  Provincia
                </label>
                <input
                  id="provincia"
                  v-model="formData.residencia!.provincia"
                  type="text"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
              
              <div>
                <label for="distrito" class="block text-sm font-medium text-gray-700 mb-2">
                  Distrito
                </label>
                <input
                  id="distrito"
                  v-model="formData.residencia!.distrito"
                  type="text"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
            </div>
          </div>

          <!-- Step 4: Colegiación -->
          <div v-if="currentStep === 4" class="p-6">
            <div class="mb-6">
              <h2 class="text-lg font-medium text-gray-900">Información de Colegiación</h2>
              <p class="text-sm text-gray-600 mt-1">Datos de colegiación y certificación</p>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label for="fecha_colegiacion" class="block text-sm font-medium text-gray-700 mb-2">
                  Fecha de Colegiación
                </label>
                <input
                  id="fecha_colegiacion"
                  v-model="formData.colegiacion!.fecha_colegiacion"
                  type="date"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
              
              <div>
                <label for="codigo_colegiacion" class="block text-sm font-medium text-gray-700 mb-2">
                  Código de Colegiación
                </label>
                <input
                  id="codigo_colegiacion"
                  v-model="formData.colegiacion!.codigo_colegiacion"
                  type="text"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
              
              <div>
                <label for="fecha_colegiatura_regional" class="block text-sm font-medium text-gray-700 mb-2">
                  Fecha Colegiatura Regional
                </label>
                <input
                  id="fecha_colegiatura_regional"
                  v-model="formData.colegiacion!.fecha_colegiatura_regional"
                  type="date"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
              
              <div>
                <label for="codigo_colegiatura_regional" class="block text-sm font-medium text-gray-700 mb-2">
                  Código Colegiatura Regional
                </label>
                <input
                  id="codigo_colegiatura_regional"
                  v-model="formData.colegiacion!.codigo_colegiatura_regional"
                  type="text"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
            </div>
          </div>

          <!-- Step 5: Categorías de Hermano -->
          <div v-if="currentStep === 5" class="p-6">
            <div class="mb-6">
              <h2 class="text-lg font-medium text-gray-900">Categorías de Hermano</h2>
              <p class="text-sm text-gray-600 mt-1">Selecciona las categorías y asignaciones del hermano según su nivel de ingreso</p>
            </div>
            
            <HermanoCategoriasMultiples 
              v-model="categoriasData"
            />
            
            <!-- Información sobre el sistema de categorías múltiples -->
            <div class="mt-6 p-4 bg-blue-50 border border-blue-200 rounded-md">
              <div class="flex">
                <div class="flex-shrink-0">
                  <svg class="h-5 w-5 text-blue-400" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd" />
                  </svg>
                </div>
                <div class="ml-3">
                  <h3 class="text-sm font-medium text-blue-800">Sistema de Categorías Múltiples</h3>
                  <div class="mt-2 text-sm text-blue-700">
                    <p>Este sistema permite registrar hermanos con múltiples categorías simultáneas según su nivel de ingreso:</p>
                    <ul class="list-disc list-inside mt-2 space-y-1">
                      <li><strong>Categoría Base:</strong> Obligatoria (Aspirante, Hermano Mayor, Hermano Menor, etc.)</li>
                      <li><strong>Cuadrillas Cargadores:</strong> Opcional para hermanos con responsabilidades de carga</li>
                      <li><strong>Cuadrillas Banda:</strong> Opcional para hermanos músicos con instrumento específico</li>
                      <li><strong>Otras Categorías:</strong> Roles administrativos y especializaciones adicionales</li>
                    </ul>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Navigation Buttons -->
          <div class="px-6 py-4 bg-gray-50 border-t flex flex-col sm:flex-row justify-between space-y-3 sm:space-y-0">
            <button
              v-if="currentStep > 1"
              type="button"
              @click="previousStep"
              class="w-full sm:w-auto inline-flex items-center justify-center px-6 py-2 border border-gray-300 shadow-sm text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 transition-colors"
            >
              <svg class="-ml-1 mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
              </svg>
              Anterior
            </button>
            <div v-else class="hidden sm:block"></div>
            
            <div class="flex flex-col sm:flex-row space-y-2 sm:space-y-0 sm:space-x-3">
              <button
                type="button"
                @click="$router.push('/colegiados')"
                class="w-full sm:w-auto inline-flex items-center justify-center px-6 py-2 border border-gray-300 shadow-sm text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 transition-colors"
              >
                Cancelar
              </button>
              
              <button
                v-if="currentStep < steps.length"
                type="button"
                @click="nextStep"
                :disabled="!canProceedToNextStep"
                class="w-full sm:w-auto inline-flex items-center justify-center px-6 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
              >
                Siguiente
                <svg class="ml-2 -mr-1 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                </svg>
              </button>
              
              <button
                v-else
                type="submit"
                :disabled="loading || !canProceedToNextStep"
                class="w-full sm:w-auto inline-flex items-center justify-center px-6 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-green-600 hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
              >
                <svg v-if="loading" class="animate-spin -ml-1 mr-2 h-4 w-4" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                <span v-if="loading" class="flex items-center justify-center">
                  Creando...
                </span>
                <span v-else class="flex items-center justify-center">
                  <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6" />
                  </svg>
                  Crear Hermano
                </span>
              </button>
            </div>
          </div>
        </div>
      </form>
      
      <!-- Error Message -->
      <div v-if="error" class="mt-4 bg-red-50 border border-red-200 rounded-md p-4">
        <div class="flex">
          <svg class="h-5 w-5 text-red-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          <div class="ml-3">
            <h3 class="text-sm font-medium text-red-800">Error al crear hermano</h3>
            <p class="text-sm text-red-700 mt-1">{{ error }}</p>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { CrearColegiadoRequest } from '~/shared/types/colegiado'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Composables
const { createColegiado, loading, error } = useColegiados()
const router = useRouter()

// Estado del formulario
const currentStep = ref(1)
const steps = [
  { id: 1, title: 'Acceso', description: 'Email y contraseña' },
  { id: 2, title: 'Personal', description: 'Información personal' },
  { id: 3, title: 'Residencia', description: 'Dirección y ubicación' },
  { id: 4, title: 'Colegiación', description: 'Datos de colegiación' },
  { id: 5, title: 'Categorías', description: 'Categorías de hermano' }
]

const formData = ref<CrearColegiadoRequest>({
  email: '',
  nombres: '',
  apellidos: '',
  dni: '',
  codigo: '',
  sexo: undefined,
  fecha_nacimiento: '',
  telefono: '',
  celular: '',
  categoria_hermano: 'aspirante',
  cuadrilla_hermano: '',
  instrumento_hermano: '',
  rol_hermano: '',
  residencia: {
    direccion: '',
    referencia: '',
    region: '',
    provincia: '',
    distrito: ''
  },
  colegiacion: {
    fecha_colegiacion: '',
    codigo_colegiacion: '',
    fecha_colegiatura_regional: '',
    codigo_colegiatura_regional: ''
  }
})

// Estado para el selector de categorías múltiples
const categoriasData = ref<any[]>([])

// Estado de errores
const errors = ref<Record<string, string>>({})

// Validaciones por paso
const validateStep = (step: number): boolean => {
  errors.value = {}
  
  switch (step) {
    case 1:
      if (!formData.value.email) errors.value.email = 'El email es requerido'
      else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(formData.value.email)) {
        errors.value.email = 'El formato del email no es válido'
      }
      
      return !!(formData.value.email && Object.keys(errors.value).length === 0)
      
    case 2:
      if (!formData.value.nombres) errors.value.nombres = 'Los nombres son requeridos'
      if (!formData.value.apellidos) errors.value.apellidos = 'Los apellidos son requeridos'
      
      if (!formData.value.dni) errors.value.dni = 'El DNI es requerido'
      else if (!/^\d{8}$/.test(formData.value.dni)) {
        errors.value.dni = 'El DNI debe tener 8 dígitos'
      }
      
      return !!(formData.value.nombres && formData.value.apellidos && formData.value.dni && Object.keys(errors.value).length === 0)
      
    case 3:
    case 4:
      return true
      
    case 5:
      // Validar categorías de hermano - ahora con sistema múltiple
      // La categoría base es obligatoria
      const categoriaBase = categoriasData.value.find(cat => cat.tipo === 'base')
      if (!categoriaBase || !categoriaBase.categoria_id) {
        errors.value.categoria_base = 'La categoría base es obligatoria'
        return false
      }
      
      // Validar que si hay cuadrillas banda, tengan instrumento asignado
      const cuadrillasBanda = categoriasData.value.filter(cat => cat.tipo === 'cuadrilla_banda')
      for (const cuadrilla of cuadrillasBanda) {
        if (cuadrilla.cuadrilla_id && !cuadrilla.instrumento_id) {
          errors.value.cuadrillas_banda = 'Las cuadrillas de banda requieren un instrumento asignado'
          return false
        }
      }
      
      return true
      
    default:
      return false
  }
}

const canProceedToNextStep = computed(() => {
  return validateStep(currentStep.value)
})

// Generar username automáticamente
const generatedUsername = computed(() => {
  if (!formData.value.nombres || !formData.value.apellidos) {
    return ''
  }
  
  const firstLetter = formData.value.nombres.charAt(0).toLowerCase()
  const firstLastName = formData.value.apellidos.split(' ')[0].toLowerCase()
  
  return firstLetter + firstLastName
})

// Navegación entre pasos
const nextStep = () => {
  if (currentStep.value < steps.length && canProceedToNextStep.value) {
    currentStep.value++
  }
}

const previousStep = () => {
  if (currentStep.value > 1) {
    currentStep.value--
  }
}

// Envío del formulario
const submitForm = async () => {
  if (!canProceedToNextStep.value) return
  
  // Limpiar campos vacíos opcionales
  const cleanedData = { ...formData.value }
  
  // Limpiar residencia si está vacía
  if (!cleanedData.residencia?.direccion && !cleanedData.residencia?.region) {
    delete cleanedData.residencia
  }
  
  // Limpiar colegiación si está vacía
  if (!cleanedData.colegiacion?.fecha_colegiacion && !cleanedData.colegiacion?.codigo_colegiacion) {
    delete cleanedData.colegiacion
  }
  
  // Actualizar datos de categorías desde el selector múltiple
  if (categoriasData.value && categoriasData.value.length > 0) {
    // Buscar categoría base (obligatoria)
    const categoriaBase = categoriasData.value.find(cat => cat.tipo === 'base')
    
    if (categoriaBase) {
      cleanedData.categoria_hermano = categoriaBase.categoria_id
      
      // Si la categoría base tiene cuadrilla e instrumento, asignarlos
      if (categoriaBase.cuadrilla_id) {
        cleanedData.cuadrilla_hermano = categoriaBase.cuadrilla_id
      }
      if (categoriaBase.instrumento_id) {
        cleanedData.instrumento_hermano = categoriaBase.instrumento_id
      }
      if (categoriaBase.rol_id) {
        cleanedData.rol_hermano = categoriaBase.rol_id
      }
    } else {
      // Fallback: si no hay categoría base, usar "aspirante" por defecto
      cleanedData.categoria_hermano = 'aspirante'
    }
    
    // Agregar las categorías múltiples como datos adicionales
    (cleanedData as any).categorias_multiples = categoriasData.value
  } else {
    // Fallback: si no hay categorías, usar "aspirante" por defecto
    cleanedData.categoria_hermano = 'aspirante'
    cleanedData.cuadrilla_hermano = ''
    cleanedData.instrumento_hermano = ''
    cleanedData.rol_hermano = ''
  }
  
  // Limpiar campos de categorías vacíos
  if (!cleanedData.cuadrilla_hermano) {
    delete cleanedData.cuadrilla_hermano
  }
  if (!cleanedData.instrumento_hermano) {
    delete cleanedData.instrumento_hermano
  }
  if (!cleanedData.rol_hermano) {
    delete cleanedData.rol_hermano
  }
  
  const success = await createColegiado(cleanedData)
  
  if (success) {
    await router.push('/colegiados')
  }
}
</script>