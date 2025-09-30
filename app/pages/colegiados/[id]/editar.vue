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
              <h1 class="text-2xl font-bold text-gray-900">Editar Colegiado</h1>
              <p v-if="currentColegiado" class="text-sm text-gray-600 mt-1">
                {{ formatFullName(currentColegiado) }}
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
      <div v-else-if="currentColegiado" class="bg-white rounded-lg shadow-sm border">
        <!-- Step 1: Datos de Acceso -->
        <div v-show="currentStep === 0" class="p-6">
          <div class="mb-6">
            <h2 class="text-lg font-medium text-gray-900">Datos de Acceso</h2>
            <p class="text-sm text-gray-600 mt-1">Información de autenticación del colegiado</p>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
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
              <label class="block text-sm font-medium text-gray-700 mb-2">Nueva Contraseña</label>
              <input 
                v-model="formData.password"
                type="password"
                autocomplete="new-password"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                placeholder="Dejar vacío para mantener actual"
              >
              <p class="text-xs text-gray-500 mt-1">Solo completar si desea cambiar la contraseña</p>
            </div>
          </div>
        </div>

        <!-- Step 2: Información Personal -->
        <div v-show="currentStep === 1" class="p-6">
          <div class="mb-6">
            <h2 class="text-lg font-medium text-gray-900">Información Personal</h2>
            <p class="text-sm text-gray-600 mt-1">Datos personales del colegiado</p>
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
              <label class="block text-sm font-medium text-gray-700 mb-2">DNI</label>
              <input 
                v-model="formData.dni"
                type="text" 
                maxlength="8"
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

        <!-- Step 3: Residencia -->
        <div v-show="currentStep === 2" class="p-6">
          <div class="mb-6">
            <h2 class="text-lg font-medium text-gray-900">Información de Residencia</h2>
            <p class="text-sm text-gray-600 mt-1">Dirección y ubicación del colegiado</p>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">Dirección</label>
              <textarea 
                v-model="formData.residencia!.direccion"
                rows="3"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                placeholder="Dirección completa"
              ></textarea>
            </div>
            
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">Referencia</label>
              <input 
                v-model="formData.residencia!.referencia"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                placeholder="Punto de referencia"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Región</label>
              <input 
                v-model="formData.residencia!.region"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Provincia</label>
              <input 
                v-model="formData.residencia!.provincia"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Distrito</label>
              <input 
                v-model="formData.residencia!.distrito"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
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
                v-model="formData.trabajo!.centro_trabajo"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Cargo</label>
              <input 
                v-model="formData.trabajo!.cargo"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Sector</label>
              <select 
                v-model="formData.trabajo!.sector"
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

        <!-- Step 5: Colegiación -->
        <div v-show="currentStep === 4" class="p-6">
          <div class="mb-6">
            <h2 class="text-lg font-medium text-gray-900">Información de Colegiación</h2>
            <p class="text-sm text-gray-600 mt-1">Datos específicos de la colegiación</p>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Fecha de Colegiación</label>
              <input 
                v-model="formData.colegiacion!.fecha_colegiacion"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Código de Colegiación</label>
              <input 
                v-model="formData.colegiacion!.codigo_colegiacion"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
          </div>
        </div>

        <!-- Step 6: Estados del Colegiado -->
        <div v-show="currentStep === 5" class="p-6">
          <div class="mb-6">
            <h2 class="text-lg font-medium text-gray-900">Estados del Colegiado</h2>
            <p class="text-sm text-gray-600 mt-1">Configuración de estados administrativos del colegiado</p>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="flex items-center">
              <input 
                v-model="formData.activo"
                type="checkbox"
                id="activo"
                class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
              >
              <label for="activo" class="ml-2 block text-sm text-gray-900">
                Colegiado Activo
              </label>
            </div>
            
            <div class="flex items-center">
              <input 
                v-model="formData.habilitado"
                type="checkbox"
                id="habilitado"
                class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
              >
              <label for="habilitado" class="ml-2 block text-sm text-gray-900">
                Habilitado para Ejercer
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
                v-model="formData.vitalicio"
                type="checkbox"
                id="vitalicio"
                class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
              >
              <label for="vitalicio" class="ml-2 block text-sm text-gray-900">
                Colegiado Vitalicio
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
                v-model="formData.suspendido"
                type="checkbox"
                id="suspendido"
                class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
              >
              <label for="suspendido" class="ml-2 block text-sm text-gray-900">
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
                    <strong>Importante:</strong> Los cambios en los estados del colegiado afectan directamente sus permisos y capacidad para ejercer la profesión.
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
const { currentColegiado, loading, error, getColegiado, updateColegiado, formatFullName } = useColegiados()

// Función para regresar al buscador manteniendo el estado
const goBackToSearch = () => {
  const searchParam = route.query.search as string
  if (searchParam) {
    router.push(`/colegiados?search=${encodeURIComponent(searchParam)}`)
  } else {
    router.push('/colegiados')
  }
}

// Estado reactivo
const currentStep = ref(0)
const isSubmitting = ref(false)
const errors = ref<Record<string, string>>({})
const successMessage = ref<string | null>(null)

// Pasos del formulario
const steps = [
  { id: 'access', title: 'Datos de Acceso' },
  { id: 'personal', title: 'Información Personal' },
  { id: 'residence', title: 'Residencia' },
  { id: 'work', title: 'Información Laboral' },
  { id: 'collegiation', title: 'Colegiación' },
  { id: 'states', title: 'Estados' }
]

// Funciones de navegación
const previousStep = () => {
  if (currentStep.value > 0) {
    currentStep.value--
  }
}

// Datos del formulario
const formData = ref<ColegiadoFormRequest>({
  // Datos de acceso
  email: '',
  username: '',
  password: '',
  
  // Información personal
  nombres: '',
  apellidos: '',
  dni: '',
  codigo: '',
  sexo: undefined,
  fecha_nacimiento: '',
  telefono: '',
  celular: '',
  grupo_sanguineo: undefined,
  estado_civil: undefined,
  licencia_conducir: '',
  regimen_pension: undefined,
  lugar_nacimiento: '',
  region_nacimiento: '',
  provincia_nacimiento: '',
  distrito_nacimiento: '',
  
  // Datos anidados
  residencia: {
    direccion: '',
    referencia: '',
    region: '',
    provincia: '',
    distrito: ''
  },
  
  trabajo: {
    centro_trabajo: '',
    cargo: '',
    sector: undefined,
    direccion: '',
    region: '',
    provincia: '',
    distrito: ''
  },
  
  colegiacion: {
    fecha_colegiacion: new Date(),
    codigo_colegiacion: ''
  },
  
  familia: [],
  estudios: [],
  deportes: []
})

// Cargar datos del colegiado
onMounted(async () => {
  const id = route.params.id as string
  if (id) {
    await getColegiado(id)
    if (currentColegiado.value) {
      populateForm()
    }
  }
})

// Poblar formulario con datos existentes
const populateForm = () => {
  if (!currentColegiado.value) return
  
  const colegiado = currentColegiado.value
  
  // Datos de acceso
  formData.value.email = colegiado.auth.email
  formData.value.username = colegiado.auth.username
  
  // Información personal
  formData.value.nombres = colegiado.data.nombres
  formData.value.apellidos = colegiado.data.apellidos
  formData.value.dni = colegiado.data.dni || ''
  formData.value.codigo = colegiado.data.codigo || ''
  formData.value.sexo = colegiado.data.sexo
  formData.value.fecha_nacimiento = colegiado.data.fecha_nacimiento ? 
    new Date(colegiado.data.fecha_nacimiento).toISOString().split('T')[0] : ''
  formData.value.telefono = colegiado.data.telefono || ''
  formData.value.celular = colegiado.data.celular || ''
  formData.value.grupo_sanguineo = colegiado.data.grupo_sanguineo
  formData.value.estado_civil = colegiado.data.estado_civil
  formData.value.licencia_conducir = colegiado.data.licencia_conducir || ''
  formData.value.regimen_pension = colegiado.data.regimen_pension
  formData.value.lugar_nacimiento = colegiado.data.lugar_nacimiento || ''
  formData.value.region_nacimiento = colegiado.data.region_nacimiento || ''
  formData.value.provincia_nacimiento = colegiado.data.provincia_nacimiento || ''
  formData.value.distrito_nacimiento = colegiado.data.distrito_nacimiento || ''
  
  // Estados del colegiado
  formData.value.activo = colegiado.auth.active
  formData.value.habilitado = colegiado.estado?.estado || false
  formData.value.compromiso = colegiado.estado?.compromiso || false
  formData.value.vitalicio = colegiado.estado?.vitalicio || false
  formData.value.fallecido = colegiado.estado?.fallecido || false
  formData.value.suspendido = false // Este campo no existe en ColegiadoEstado, se puede agregar si es necesario
  
  // Residencia
  if (colegiado.residencia && formData.value.residencia) {
    formData.value.residencia.direccion = colegiado.residencia.direccion || ''
    formData.value.residencia.referencia = colegiado.residencia.referencia || ''
    formData.value.residencia.region = colegiado.residencia.region || ''
    formData.value.residencia.provincia = colegiado.residencia.provincia || ''
    formData.value.residencia.distrito = colegiado.residencia.distrito || ''
  }
  
  // Trabajo
  if (colegiado.trabajo && formData.value.trabajo) {
    formData.value.trabajo.centro_trabajo = colegiado.trabajo.centro_trabajo || ''
    formData.value.trabajo.cargo = colegiado.trabajo.cargo || ''
    formData.value.trabajo.sector = colegiado.trabajo.sector
    formData.value.trabajo.direccion = colegiado.trabajo.direccion || ''
    formData.value.trabajo.region = colegiado.trabajo.region || ''
    formData.value.trabajo.provincia = colegiado.trabajo.provincia || ''
    formData.value.trabajo.distrito = colegiado.trabajo.distrito || ''
  }
  
  // Colegiación
  if (colegiado.colegiacion && formData.value.colegiacion) {
    formData.value.colegiacion.fecha_colegiacion = colegiado.colegiacion.fecha_colegiacion
    formData.value.colegiacion.codigo_colegiacion = colegiado.colegiacion.codigo_colegiacion
  }
  
  // Familia (crear copia mutable del array readonly)
  if (colegiado.familia) {
    formData.value.familia = [...colegiado.familia]
  }
  
  // Estudios
  if (colegiado.estudios) {
    formData.value.estudios = [...colegiado.estudios]
  }
  
  // Deportes
  if (colegiado.deportes) {
    formData.value.deportes = [...colegiado.deportes]
  }
}

// Validación por pasos
const validateStep = (step: number): boolean => {
  errors.value = {}
  
  switch (step) {
    case 0: // Datos de Acceso
      if (!formData.value.email) errors.value.email = 'El email es requerido'
      else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(formData.value.email)) {
        errors.value.email = 'El formato del email no es válido'
      }
      return !!(formData.value.email && Object.keys(errors.value).length === 0)
      
    case 1: // Información Personal
      if (!formData.value.nombres) errors.value.nombres = 'Los nombres son requeridos'
      if (!formData.value.apellidos) errors.value.apellidos = 'Los apellidos son requeridos'
      if (!formData.value.dni) errors.value.dni = 'El DNI es requerido'
      else if (!/^\d{8}$/.test(formData.value.dni)) {
        errors.value.dni = 'El DNI debe tener 8 dígitos'
      }
      if (!formData.value.codigo) errors.value.codigo = 'El código es requerido'
      return !!(formData.value.nombres && formData.value.apellidos && formData.value.dni && formData.value.codigo && Object.keys(errors.value).length === 0)
      
    case 2: // Residencia
      if (!formData.value.residencia?.direccion) errors.value.direccion = 'La dirección es requerida'
      if (!formData.value.residencia?.region) errors.value.region = 'La región es requerida'
      if (!formData.value.residencia?.provincia) errors.value.provincia = 'La provincia es requerida'
      if (!formData.value.residencia?.distrito) errors.value.distrito = 'El distrito es requerido'
      return !!(formData.value.residencia?.direccion && formData.value.residencia?.region && formData.value.residencia?.provincia && formData.value.residencia?.distrito && Object.keys(errors.value).length === 0)
      
    case 3: // Información Laboral
    case 4: // Colegiación
      if (!formData.value.colegiacion?.fecha_colegiacion) errors.value.fecha_colegiacion = 'La fecha de colegiación es requerida'
      if (!formData.value.colegiacion?.codigo_colegiacion) errors.value.codigo_colegiacion = 'El código de colegiación es requerido'
      return !!(formData.value.colegiacion?.fecha_colegiacion && formData.value.colegiacion?.codigo_colegiacion && Object.keys(errors.value).length === 0)
      
    case 5: // Estados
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
    return
  }
  
  isSubmitting.value = true
  errors.value = {}
  successMessage.value = null
  
  try {
    const id = route.params.id as string
    await updateColegiado(id, formData.value)
    
    successMessage.value = 'Colegiado actualizado exitosamente'
    setTimeout(() => {
      router.push('/colegiados')
    }, 1500)
  } catch (err) {
    console.error('Error al actualizar colegiado:', err)
    errors.value.general = 'Error al actualizar el colegiado. Por favor, inténtelo nuevamente.'
  } finally {
    isSubmitting.value = false
  }
}

const handleCancel = () => {
  router.push('/colegiados')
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