<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between py-6">
          <div class="flex items-center space-x-4">
            <button 
              @click="goBackToSearch"
              class="inline-flex items-center text-sm font-medium text-gray-500 hover:text-gray-700"
            >
              <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
              </svg>
              Volver a Colegiados
            </button>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">Editar Hermano</h1>
              <p v-if="currentHermano" class="text-sm text-gray-600 mt-1">
                {{ formatFullName(currentHermano) }}
              </p>
            </div>
          </div>
          
          <div class="flex space-x-3">
            <button 
              @click="handleCancel"
              type="button"
              class="inline-flex items-center px-4 py-2 border border-gray-300 shadow-sm text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              Cancelar
            </button>
            <button 
              @click="handleSubmit"
              :disabled="loading || isSubmitting"
              type="button"
              class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <svg v-if="isSubmitting" class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              {{ isSubmitting ? 'Guardando...' : 'Guardar Cambios' }}
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Progress Bar -->
    <div class="bg-white border-b">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex space-x-8 overflow-x-auto">
          <button 
            v-for="(step, index) in steps" 
            :key="step.id"
            @click="currentStep = index"
            :class="[
              'flex-shrink-0 py-4 px-1 border-b-2 font-medium text-sm whitespace-nowrap',
              currentStep === index
                ? 'border-blue-500 text-blue-600'
                : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
            ]"
          >
            <span class="flex items-center">
              <span :class="[
                'flex-shrink-0 w-6 h-6 rounded-full flex items-center justify-center text-xs mr-2',
                currentStep === index
                  ? 'bg-blue-500 text-white'
                  : 'bg-gray-300 text-gray-600'
              ]">
                {{ index + 1 }}
              </span>
              {{ step.title }}
            </span>
          </button>
        </div>
      </div>
    </div>

    <!-- Content -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Alertas -->
      <div v-if="successMessage" class="mb-6 p-4 bg-green-50 border border-green-200 rounded-md">
        <div class="flex">
          <svg class="w-5 h-5 text-green-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          <div class="ml-3">
            <p class="text-sm font-medium text-green-800">{{ successMessage }}</p>
          </div>
        </div>
      </div>
      
      <div v-if="errors.general" class="mb-6 p-4 bg-red-50 border border-red-200 rounded-md">
        <div class="flex">
          <svg class="w-5 h-5 text-red-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          <div class="ml-3">
            <p class="text-sm font-medium text-red-800">{{ errors.general }}</p>
          </div>
        </div>
      </div>

      <!-- Loading State -->
      <div v-if="loading" class="bg-white rounded-lg shadow-sm border p-6">
        <div class="animate-pulse space-y-4">
          <div class="h-4 bg-gray-200 rounded w-1/4"></div>
          <div class="space-y-2">
            <div class="h-4 bg-gray-200 rounded"></div>
            <div class="h-4 bg-gray-200 rounded w-5/6"></div>
          </div>
        </div>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-md p-4">
        <div class="flex">
          <svg class="h-5 w-5 text-red-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          <div class="ml-3">
            <h3 class="text-sm font-medium text-red-800">Error al cargar colegiado</h3>
            <p class="text-sm text-red-700 mt-1">{{ error }}</p>
          </div>
        </div>
      </div>

      <!-- Form -->
      <div v-else-if="currentHermano" class="bg-white rounded-lg shadow-sm border">
        <!-- Step 1: Información Personal -->
        <div v-show="currentStep === 0" class="p-6">
          <div class="mb-6">
            <h2 class="text-lg font-medium text-gray-900">Información Personal</h2>
            <p class="text-sm text-gray-600 mt-1">Datos personales del hermano</p>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Nombres *</label>
              <input 
                v-model="formData.nombres"
                type="text" 
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Apellidos *</label>
              <input 
                v-model="formData.apellidos"
                type="text" 
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">DNI *</label>
              <input 
                v-model="formData.dni"
                type="text" 
                maxlength="8"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Código</label>
              <input 
                v-model="formData.codigo"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Sexo</label>
              <select 
                v-model="formData.sexo"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Seleccionar</option>
                <option value="M">Masculino</option>
                <option value="F">Femenino</option>
                <option value="Otro">Otro</option>
              </select>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Fecha de Nacimiento</label>
              <input 
                v-model="formData.fecha_nacimiento"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Teléfono</label>
              <input 
                v-model="formData.telefono"
                type="tel"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Celular</label>
              <input 
                v-model="formData.celular"
                type="tel"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Grupo Sanguíneo</label>
              <select 
                v-model="formData.grupo_sanguineo"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Seleccionar</option>
                <option value="A+">A+</option>
                <option value="A-">A-</option>
                <option value="B+">B+</option>
                <option value="B-">B-</option>
                <option value="AB+">AB+</option>
                <option value="AB-">AB-</option>
                <option value="O+">O+</option>
                <option value="O-">O-</option>
              </select>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Estado Civil</label>
              <select 
                v-model="formData.estado_civil"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Seleccionar</option>
                <option value="Soltero">Soltero</option>
                <option value="Casado">Casado</option>
                <option value="Viudo">Viudo</option>
                <option value="Divorciado">Divorciado</option>
                <option value="Conviviente">Conviviente</option>
              </select>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Licencia de Conducir</label>
              <input 
                v-model="formData.licencia_conducir"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                placeholder="Número de licencia"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Régimen de Pensión</label>
              <select 
                v-model="formData.regimen_pension"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Seleccionar</option>
                <option value="ONP">ONP</option>
                <option value="AFP">AFP</option>
                <option value="Ninguno">Ninguno</option>
              </select>
            </div>
            
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">Lugar de Nacimiento</label>
              <input 
                v-model="formData.lugar_nacimiento"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                placeholder="Ciudad o lugar de nacimiento"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Región de Nacimiento</label>
              <input 
                v-model="formData.region_nacimiento"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Provincia de Nacimiento</label>
              <input 
                v-model="formData.provincia_nacimiento"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Distrito de Nacimiento</label>
              <input 
                v-model="formData.distrito_nacimiento"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
          </div>
        </div>

        <!-- Step 2: Contacto -->
        <div v-show="currentStep === 1" class="p-6">
          <div class="mb-6">
            <h2 class="text-lg font-medium text-gray-900">Información de Contacto</h2>
            <p class="text-sm text-gray-600 mt-1">Datos de contacto y dirección</p>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">Email *</label>
              <input 
                v-model="formData.email"
                type="email"
                required
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                placeholder="correo@ejemplo.com"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Teléfono</label>
              <input 
                v-model="formData.telefono"
                type="tel"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Celular</label>
              <input 
                v-model="formData.celular"
                type="tel"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">Dirección</label>
              <textarea 
                v-model="formData.direccion"
                rows="3"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                placeholder="Dirección completa"
              ></textarea>
            </div>
          </div>
        </div>

        <!-- Step 3: Contacto de Emergencia -->
        <div v-show="currentStep === 2" class="p-6">
          <div class="mb-6">
            <h2 class="text-lg font-medium text-gray-900">Contacto de Emergencia</h2>
            <p class="text-sm text-gray-600 mt-1">Persona a contactar en caso de emergencia</p>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">Nombre Completo</label>
              <input 
                v-model="formData.contacto_emergencia_nombre"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Teléfono</label>
              <input 
                v-model="formData.telefono_emergencia"
                type="tel"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Parentesco</label>
              <input 
                v-model="formData.parentesco_emergencia"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                placeholder="Ej: Madre, Padre, Esposo/a, Hermano/a"
              >
            </div>
          </div>
        </div>

        <!-- Step 4: Información Laboral -->
        <div v-show="currentStep === 3" class="p-6">
          <div class="mb-6">
            <h2 class="text-lg font-medium text-gray-900">Información Laboral</h2>
            <p class="text-sm text-gray-600 mt-1">Datos del trabajo actual</p>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">Centro de Trabajo</label>
              <input 
                v-model="formData.centro_trabajo"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Cargo</label>
              <input 
                v-model="formData.cargo_trabajo"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Sector</label>
              <select 
                v-model="formData.sector_trabajo"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Seleccionar</option>
                <option value="publico">Público</option>
                <option value="privado">Privado</option>
                <option value="independiente">Independiente</option>
              </select>
            </div>
          </div>
        </div>

        <!-- Step 5: Estados del Hermano -->
        <div v-show="currentStep === 4" class="p-6">
          <div class="mb-6">
            <h2 class="text-lg font-medium text-gray-900">Estados del Hermano</h2>
            <p class="text-sm text-gray-600 mt-1">Configuración de estados administrativos del hermano</p>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="flex items-center">
              <input 
                v-model="formData.habilitado"
                type="checkbox"
                id="habilitado"
                class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
              >
              <label for="habilitado" class="ml-2 block text-sm text-gray-900">
                Habilitado
              </label>
            </div>
            
            <div class="flex items-center">
              <input 
                v-model="formData.vitalicio"
                type="checkbox"
                id="vitalicio"
                class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
              >
              <label for="vitalicio" class="ml-2 block text-sm text-gray-900">
                Vitalicio
              </label>
            </div>
            
            <div class="flex items-center">
              <input 
                v-model="formData.compromiso"
                type="checkbox"
                id="compromiso"
                class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
              >
              <label for="compromiso" class="ml-2 block text-sm text-gray-900">
                En Compromiso
              </label>
            </div>
            
            <div class="flex items-center">
              <input 
                v-model="formData.fallecido"
                type="checkbox"
                id="fallecido"
                class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
              >
              <label for="fallecido" class="ml-2 block text-sm text-gray-900">
                Fallecido
              </label>
            </div>
            
            <div class="flex items-center">
              <input 
                v-model="formData.incorrecto"
                type="checkbox"
                id="incorrecto"
                class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
              >
              <label for="incorrecto" class="ml-2 block text-sm text-gray-900">
                Suspendido
              </label>
            </div>
          </div>
          
          <div class="mt-6">
            <div class="p-4 bg-yellow-50 border border-yellow-200 rounded-lg">
              <div class="flex">
                <div class="flex-shrink-0">
                  <svg class="h-5 w-5 text-yellow-400" viewBox="0 0 20 20" fill="currentColor">
                    <path fill-rule="evenodd" d="M8.257 3.099c.765-1.36 2.722-1.36 3.486 0l5.58 9.92c.75 1.334-.213 2.98-1.742 2.98H4.42c-1.53 0-2.493-1.646-1.743-2.98l5.58-9.92zM11 13a1 1 0 11-2 0 1 1 0 012 0zm-1-8a1 1 0 00-1 1v3a1 1 0 002 0V6a1 1 0 00-1-1z" clip-rule="evenodd" />
                  </svg>
                </div>
                <div class="ml-3">
                  <p class="text-sm text-yellow-800">
                    <strong>Importante:</strong> Los cambios en los estados del hermano afectan directamente sus permisos y capacidades.
                  </p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Navigation -->
        <div class="px-6 py-4 bg-gray-50 border-t flex justify-between">
          <button 
            @click="previousStep"
            :disabled="currentStep === 0"
            type="button"
            class="inline-flex items-center px-4 py-2 border border-gray-300 shadow-sm text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
            </svg>
            Anterior
          </button>
          
          <div class="flex space-x-3">
            <button 
              v-if="currentStep < steps.length - 1"
              @click="nextStep"
              type="button"
              class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              Siguiente
              <svg class="ml-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
              </svg>
            </button>
            
            <button 
              v-if="currentStep === steps.length - 1"
              @click="handleSubmit"
              :disabled="isSubmitting"
              type="button"
              class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-green-600 hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <svg v-if="isSubmitting" class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              {{ isSubmitting ? 'Guardando...' : 'Guardar Cambios' }}
              <svg v-if="!isSubmitting" class="ml-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
              </svg>
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { ColegiadoFormRequest } from '~/shared/types/colegiado'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Composables
const route = useRoute()
const router = useRouter()

// Estado para el hermano actual
const currentHermano = ref<any>(null)
const loading = ref(false)
const error = ref<string | null>(null)

// Función para cargar hermano desde la API
const loadHermano = async (id: string) => {
  loading.value = true
  error.value = null
  try {
    const response = await $fetch(`/api/hermanos/${id}`)
    if (response.success && response.data) {
      currentHermano.value = response.data
      return response.data
    } else {
      error.value = 'No se pudo cargar el hermano'
      return null
    }
  } catch (err: any) {
    error.value = err.message || 'Error al cargar el hermano'
    console.error('Error loading hermano:', err)
    return null
  } finally {
    loading.value = false
  }
}

// Función para actualizar hermano
const updateHermano = async (id: string, data: any) => {
  try {
    const response = await $fetch(`/api/hermanos/${id}`, {
      method: 'PUT',
      body: data
    })
    return response
  } catch (err: any) {
    console.error('Error updating hermano:', err)
    throw err
  }
}

// Función para formatear nombre completo
const formatFullName = (hermano: any) => {
  if (!hermano) return ''
  return `${hermano.nombres || ''} ${hermano.apellidos || ''}`.trim()
}

// Función para regresar al buscador
const goBackToSearch = () => {
  router.push('/hermanos')
}

// Estado reactivo
const currentStep = ref(0)
const isSubmitting = ref(false)
const errors = ref<Record<string, string>>({})
const successMessage = ref<string | null>(null)

// Pasos del formulario - simplificados
const steps = [
  { id: 'personal', title: 'Información Personal' },
  { id: 'contact', title: 'Contacto' },
  { id: 'emergency', title: 'Contacto de Emergencia' },
  { id: 'work', title: 'Información Laboral' },
  { id: 'states', title: 'Estados' }
]

// Funciones de navegación
const previousStep = () => {
  if (currentStep.value > 0) {
    currentStep.value--
  }
}

// Datos del formulario - simplificado para colegiado_data
const formData = ref<any>({
  // Información personal
  nombres: '',
  apellidos: '',
  dni: '',
  email: '',
  codigo: '',
  sexo: '',
  fecha_nacimiento: '',
  telefono: '',
  celular: '',
  grupo_sanguineo: '',
  estado_civil: '',
  profesion: '',
  ocupacion: '',
  licencia_conducir: '',
  regimen_pension: '',
  lugar_nacimiento: '',
  region_nacimiento: '',
  provincia_nacimiento: '',
  distrito_nacimiento: '',
  direccion: '',
  
  // Contacto de emergencia
  contacto_emergencia_nombre: '',
  telefono_emergencia: '',
  parentesco_emergencia: '',
  
  // Información laboral
  centro_trabajo: '',
  cargo_trabajo: '',
  sector_trabajo: '',
  
  // Estados
  habilitado: false,
  vitalicio: false,
  fallecido: false,
  incorrecto: false,
  compromiso: false,
  
  // Asignaciones
  cuadrillas: [],
  categorias: []
})

// Cargar datos del hermano
onMounted(async () => {
  const id = route.params.id as string
  if (id) {
    const hermanoData = await loadHermano(id)
    if (hermanoData) {
      populateForm(hermanoData)
    }
  }
})

// Poblar formulario con datos existentes
const populateForm = (hermanoData: any) => {
  if (!hermanoData) return
  
  // Información personal
  formData.value.nombres = hermanoData.nombres || ''
  formData.value.apellidos = hermanoData.apellidos || ''
  formData.value.dni = hermanoData.dni || ''
  formData.value.email = hermanoData.email || ''
  formData.value.codigo = hermanoData.codigo || ''
  formData.value.sexo = hermanoData.sexo || ''
  formData.value.fecha_nacimiento = hermanoData.fecha_nacimiento ? 
    new Date(hermanoData.fecha_nacimiento).toISOString().split('T')[0] : ''
  formData.value.telefono = hermanoData.telefono || ''
  formData.value.celular = hermanoData.celular || ''
  formData.value.grupo_sanguineo = hermanoData.grupo_sanguineo || ''
  formData.value.estado_civil = hermanoData.estado_civil || ''
  formData.value.profesion = hermanoData.profesion || ''
  formData.value.ocupacion = hermanoData.ocupacion || ''
  formData.value.lugar_nacimiento = hermanoData.lugar_nacimiento || ''
  formData.value.region_nacimiento = hermanoData.region_nacimiento || ''
  formData.value.provincia_nacimiento = hermanoData.provincia_nacimiento || ''
  formData.value.distrito_nacimiento = hermanoData.distrito_nacimiento || ''
  formData.value.direccion = hermanoData.direccion || ''
  
  // Contacto de emergencia
  formData.value.contacto_emergencia_nombre = hermanoData.contacto_emergencia_nombre || ''
  formData.value.telefono_emergencia = hermanoData.telefono_emergencia || ''
  formData.value.parentesco_emergencia = hermanoData.parentesco_emergencia || ''
  
  // Información laboral
  formData.value.centro_trabajo = hermanoData.centro_trabajo || ''
  formData.value.cargo_trabajo = hermanoData.cargo_trabajo || ''
  formData.value.sector_trabajo = hermanoData.sector_trabajo || ''
  
  // Estados
  formData.value.habilitado = hermanoData.habilitado === 1
  formData.value.vitalicio = hermanoData.vitalicio === 1
  formData.value.fallecido = hermanoData.fallecido === 1
  formData.value.incorrecto = hermanoData.suspendido === 1
  formData.value.compromiso = hermanoData.compromiso === 1
  
  // Asignaciones
  if (hermanoData.cuadrillas && Array.isArray(hermanoData.cuadrillas)) {
    formData.value.cuadrillas = hermanoData.cuadrillas.map((c: any) => c.id)
  }
  if (hermanoData.categorias && Array.isArray(hermanoData.categorias)) {
    formData.value.categorias = hermanoData.categorias.map((c: any) => c.id)
  }
}

// Validación por pasos
const validateStep = (step: number): boolean => {
  errors.value = {}
  
  switch (step) {
    case 0: // Información Personal
      if (!formData.value.nombres) errors.value.nombres = 'Los nombres son requeridos'
      if (!formData.value.apellidos) errors.value.apellidos = 'Los apellidos son requeridos'
      if (!formData.value.dni) errors.value.dni = 'El DNI es requerido'
      else if (!/^\d{8}$/.test(formData.value.dni)) {
        errors.value.dni = 'El DNI debe tener 8 dígitos'
      }
      if (!formData.value.codigo) errors.value.codigo = 'El código es requerido'
      return !!(formData.value.nombres && formData.value.apellidos && formData.value.dni && formData.value.codigo && Object.keys(errors.value).length === 0)
      
    case 1: // Contacto
      if (!formData.value.email) errors.value.email = 'El email es requerido'
      else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(formData.value.email)) {
        errors.value.email = 'El formato del email no es válido'
      }
      return !!(formData.value.email && Object.keys(errors.value).length === 0)
      
    case 2: // Contacto de Emergencia
    case 3: // Información Laboral
    case 4: // Estados
    default:
      return true
  }
}

// Navegación entre pasos
const nextStep = () => {
  if (validateStep(currentStep.value) && currentStep.value < steps.length - 1) {
    currentStep.value++
  }
}

const prevStep = () => {
  if (currentStep.value > 0) {
    currentStep.value--
  }
}

// Manejo del formulario
const handleSubmit = async () => {
  if (isSubmitting.value) return
  
  // Validar todos los pasos antes de enviar
  let allValid = true
  for (let i = 0; i < steps.length; i++) {
    if (!validateStep(i)) {
      allValid = false
      currentStep.value = i // Ir al primer paso con errores
      break
    }
  }
  
  if (!allValid) {
    errors.value.general = 'Por favor, complete todos los campos requeridos correctamente'
    window.scrollTo({ top: 0, behavior: 'smooth' })
    return
  }
  
  isSubmitting.value = true
  errors.value = {}
  successMessage.value = null
  
  try {
    const id = route.params.id as string
    const response: any = await updateHermano(id, formData.value)
    
    if (response.success) {
      successMessage.value = 'Hermano actualizado exitosamente'
      window.scrollTo({ top: 0, behavior: 'smooth' })
      setTimeout(() => {
        router.push('/hermanos')
      }, 1500)
    } else {
      errors.value.general = response.message || 'Error al actualizar el hermano'
      window.scrollTo({ top: 0, behavior: 'smooth' })
    }
  } catch (err: any) {
    console.error('Error al actualizar hermano:', err)
    errors.value.general = err.data?.message || 'Error al actualizar el hermano. Por favor, inténtelo nuevamente.'
    window.scrollTo({ top: 0, behavior: 'smooth' })
  } finally {
    isSubmitting.value = false
  }
}

const handleCancel = () => {
  router.push('/hermanos')
}

// Validación del formulario
const validateForm = (): boolean => {
  if (!formData.value.email) {
    alert('El email es requerido')
    currentStep.value = 0
    return false
  }
  
  if (!formData.value.nombres) {
    alert('Los nombres son requeridos')
    currentStep.value = 1
    return false
  }
  
  if (!formData.value.apellidos) {
    alert('Los apellidos son requeridos')
    currentStep.value = 1
    return false
  }
  
  return true
}
</script>