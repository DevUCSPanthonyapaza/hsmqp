<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b">
      <div class="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between py-6">
          <div class="flex items-center space-x-4">
            <NuxtLink 
              to="/hermanos" 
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
    <div class="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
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
          <!-- Step 1: Datos Básicos y Acceso -->
          <div v-if="currentStep === 1" class="p-6">
            <div class="mb-6">
              <h2 class="text-lg font-medium text-gray-900">Datos Básicos y Acceso</h2>
              <p class="text-sm text-gray-600 mt-1">Información básica y credenciales de acceso</p>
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
                    errors.email ? 'border-red-500 focus:ring-red-500 focus:border-red-500' : 
                    validationStatus.email?.available === false ? 'border-red-500 focus:ring-red-500 focus:border-red-500' :
                    validationStatus.email?.available === true ? 'border-green-500 focus:ring-green-500 focus:border-green-500' :
                    'border-gray-300 focus:ring-blue-500 focus:border-blue-500'
                  ]"
                  placeholder="correo@ejemplo.com"
                >
                <div class="mt-1 flex items-center">
                  <div v-if="validationStatus.email?.checking" class="flex items-center text-sm text-gray-500">
                    <svg class="animate-spin -ml-1 mr-1 h-3 w-3" fill="none" viewBox="0 0 24 24">
                      <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                      <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                    </svg>
                    Verificando disponibilidad...
                  </div>
                  <div v-else-if="validationStatus.email?.available === true" class="flex items-center text-sm text-green-600">
                    <svg class="mr-1 h-3 w-3" fill="currentColor" viewBox="0 0 20 20">
                      <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                    </svg>
                    Email disponible
                  </div>
                </div>
                <p v-if="errors.email" class="mt-1 text-sm text-red-600">{{ errors.email }}</p>
              </div>

              <div>
                <label for="codigo" class="block text-sm font-medium text-gray-700 mb-2">
                  Código de Hermano <span class="text-red-500">*</span>
                </label>
                <input
                  id="codigo"
                  v-model="formData.codigo"
                  type="text"
                  required
                  :class="[
                    'block w-full px-3 py-2 border rounded-md shadow-sm focus:outline-none',
                    validationStatus.codigo?.available === false ? 'border-red-500 focus:ring-red-500 focus:border-red-500' :
                    validationStatus.codigo?.available === true ? 'border-green-500 focus:ring-green-500 focus:border-green-500' :
                    'border-gray-300 focus:ring-blue-500 focus:border-blue-500'
                  ]"
                  placeholder="Código de hermano"
                >
                <div class="mt-1 flex items-center">
                  <div v-if="validationStatus.codigo?.checking" class="flex items-center text-sm text-gray-500">
                    <svg class="animate-spin -ml-1 mr-1 h-3 w-3" fill="none" viewBox="0 0 24 24">
                      <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                      <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                    </svg>
                    Verificando disponibilidad...
                  </div>
                  <div v-else-if="validationStatus.codigo?.available === true" class="flex items-center text-sm text-green-600">
                    <svg class="mr-1 h-3 w-3" fill="currentColor" viewBox="0 0 20 20">
                      <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                    </svg>
                    Código disponible
                  </div>
                </div>
              </div>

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
                  placeholder="Nombres completos"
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
                  placeholder="Apellidos completos"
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
                  required
                  maxlength="8"
                  :class="[
                    'block w-full px-3 py-2 border rounded-md shadow-sm focus:outline-none',
                    errors.dni ? 'border-red-500 focus:ring-red-500 focus:border-red-500' : 
                    validationStatus.dni?.available === false ? 'border-red-500 focus:ring-red-500 focus:border-red-500' :
                    validationStatus.dni?.available === true ? 'border-green-500 focus:ring-green-500 focus:border-green-500' :
                    'border-gray-300 focus:ring-blue-500 focus:border-blue-500'
                  ]"
                  placeholder="12345678"
                >
                <div class="mt-1 flex items-center">
                  <div v-if="validationStatus.dni?.checking" class="flex items-center text-sm text-gray-500">
                    <svg class="animate-spin -ml-1 mr-1 h-3 w-3" fill="none" viewBox="0 0 24 24">
                      <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                      <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                    </svg>
                    Verificando disponibilidad...
                  </div>
                  <div v-else-if="validationStatus.dni?.available === true" class="flex items-center text-sm text-green-600">
                    <svg class="mr-1 h-3 w-3" fill="currentColor" viewBox="0 0 20 20">
                      <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                    </svg>
                    DNI disponible
                  </div>
                </div>
                <p v-if="errors.dni" class="mt-1 text-sm text-red-600">{{ errors.dni }}</p>
              </div>
            </div>
            
            <!-- Vista previa de credenciales -->
            <div v-if="generatedUsername" class="mt-6 p-4 bg-blue-50 border border-blue-200 rounded-md">
              <div class="flex">
                <div class="flex-shrink-0">
                  <svg class="h-5 w-5 text-blue-400" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd" />
                  </svg>
                </div>
                <div class="ml-3">
                  <h3 class="text-sm font-medium text-blue-800">Credenciales Generadas</h3>
                  <div class="mt-2 text-sm text-blue-700">
                    <p><strong>Usuario:</strong> {{ generatedUsername }}</p>
                    <p><strong>Contraseña:</strong> {{ formData.dni }} (se puede cambiar después)</p>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Step 2: Información Personal -->
          <div v-if="currentStep === 2" class="p-6">
            <div class="mb-6">
              <h2 class="text-lg font-medium text-gray-900">Información Personal</h2>
              <p class="text-sm text-gray-600 mt-1">Datos personales adicionales</p>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label for="sexo" class="block text-sm font-medium text-gray-700 mb-2">
                  Sexo
                </label>
                <select
                  id="sexo"
                  v-model="formData.sexo"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="">Seleccionar...</option>
                  <option value="M">Masculino</option>
                  <option value="F">Femenino</option>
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
                  :placeholder="getPhonePlaceholder('telefono')"
                  @input="handlePhoneInput('telefono', $event)"
                >
                <p v-if="phoneErrors.telefono" class="mt-1 text-sm text-red-600">{{ phoneErrors.telefono }}</p>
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
                  :placeholder="getPhonePlaceholder('celular')"
                  @input="handlePhoneInput('celular', $event)"
                >
                <p v-if="phoneErrors.celular" class="mt-1 text-sm text-red-600">{{ phoneErrors.celular }}</p>
              </div>
            </div>
          </div>

          <!-- Step 3: Información de Residencia -->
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

          <!-- Step 4: Documentos y Foto de Perfil -->
          <div v-if="currentStep === 4" class="p-6">
            <div class="mb-6">
              <h2 class="text-lg font-medium text-gray-900">Documentos y Foto de Perfil</h2>
              <p class="text-sm text-gray-600 mt-1">Documentos requeridos y foto de perfil</p>
            </div>
            
            <div class="space-y-6">
              <!-- Foto de Perfil -->
              <div>
                <h3 class="text-md font-medium text-gray-800 mb-4">Foto de Perfil</h3>
                <div class="border border-gray-300 rounded-lg p-4">
                  <div class="flex items-center justify-between mb-3">
                    <div>
                      <h4 class="text-sm font-medium text-gray-900">Foto de Perfil</h4>
                      <p class="text-xs text-gray-500">Formatos: JPG, PNG (máx. 2MB)</p>
                    </div>
                    <span class="text-red-500 text-sm">*</span>
                  </div>
                  
                  <div class="flex items-center space-x-4">
                    <input
                      id="file-foto-perfil"
                      type="file"
                      accept=".jpg,.jpeg,.png"
                      @change="handlePhotoChange"
                      class="hidden"
                    >
                    
                    <label
                      for="file-foto-perfil"
                      class="inline-flex items-center px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 cursor-pointer"
                    >
                      <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                      </svg>
                      Seleccionar foto
                    </label>
                    
                    <div v-if="fotoPerfil" class="flex items-center space-x-2">
                      <svg class="h-4 w-4 text-green-500" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                      </svg>
                      <span class="text-sm text-gray-600">{{ fotoPerfil.name }}</span>
                      <button
                        @click="removePhoto"
                        type="button"
                        class="text-red-500 hover:text-red-700"
                      >
                        <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                        </svg>
                      </button>
                    </div>
                  </div>
                  
                  <p v-if="errors.fotoPerfil" class="mt-2 text-sm text-red-600">{{ errors.fotoPerfil }}</p>
                </div>
              </div>
              
              <!-- Documentos Requeridos -->
              <div>
                <h3 class="text-md font-medium text-gray-800 mb-4">Documentos Requeridos</h3>
                <div class="space-y-4">
                  <!-- Certificado de Bautizo -->
                  <div class="border border-gray-300 rounded-lg p-4">
                    <div class="flex items-center justify-between mb-3">
                      <div>
                        <h4 class="text-sm font-medium text-gray-900">Certificado de Bautizo</h4>
                        <p class="text-xs text-gray-500">Formatos: PDF, JPG, PNG (máx. 5MB)</p>
                      </div>
                      <span class="text-red-500 text-sm">*</span>
                    </div>
                    
                    <div class="flex items-center space-x-4">
                      <input
                        id="file-bautizo"
                        type="file"
                        accept=".pdf,.jpg,.jpeg,.png"
                        @change="(e) => handleDocumentChange(e, 'bautizo')"
                        class="hidden"
                      >
                      
                      <label
                        for="file-bautizo"
                        class="inline-flex items-center px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 cursor-pointer"
                      >
                        <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
                        </svg>
                        Seleccionar archivo
                      </label>
                      
                      <div v-if="documentos.bautizo" class="flex items-center space-x-2">
                        <svg class="h-4 w-4 text-green-500" fill="currentColor" viewBox="0 0 20 20">
                          <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                        </svg>
                        <span class="text-sm text-gray-600">{{ documentos.bautizo.name }}</span>
                        <button
                          @click="removeDocument('bautizo')"
                          type="button"
                          class="text-red-500 hover:text-red-700"
                        >
                          <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                          </svg>
                        </button>
                      </div>
                    </div>
                    
                    <p v-if="errors.bautizo" class="mt-2 text-sm text-red-600">{{ errors.bautizo }}</p>
                  </div>

                  <!-- Certificado de Primera Comunión -->
                  <div class="border border-gray-300 rounded-lg p-4">
                    <div class="flex items-center justify-between mb-3">
                      <div>
                        <h4 class="text-sm font-medium text-gray-900">Certificado de Primera Comunión</h4>
                        <p class="text-xs text-gray-500">Formatos: PDF, JPG, PNG (máx. 5MB)</p>
                      </div>
                      <span class="text-red-500 text-sm">*</span>
                    </div>
                    
                    <div class="flex items-center space-x-4">
                      <input
                        id="file-primera-comunion"
                        type="file"
                        accept=".pdf,.jpg,.jpeg,.png"
                        @change="(e) => handleDocumentChange(e, 'primera_comunion')"
                        class="hidden"
                      >
                      
                      <label
                        for="file-primera-comunion"
                        class="inline-flex items-center px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 cursor-pointer"
                      >
                        <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
                        </svg>
                        Seleccionar archivo
                      </label>
                      
                      <div v-if="documentos.primera_comunion" class="flex items-center space-x-2">
                        <svg class="h-4 w-4 text-green-500" fill="currentColor" viewBox="0 0 20 20">
                          <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                        </svg>
                        <span class="text-sm text-gray-600">{{ documentos.primera_comunion.name }}</span>
                        <button
                          @click="removeDocument('primera_comunion')"
                          type="button"
                          class="text-red-500 hover:text-red-700"
                        >
                          <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                          </svg>
                        </button>
                      </div>
                    </div>
                    
                    <p v-if="errors.primera_comunion" class="mt-2 text-sm text-red-600">{{ errors.primera_comunion }}</p>
                  </div>

                  <!-- Certificado de Confirmación -->
                  <div class="border border-gray-300 rounded-lg p-4">
                    <div class="flex items-center justify-between mb-3">
                      <div>
                        <h4 class="text-sm font-medium text-gray-900">Certificado de Confirmación</h4>
                        <p class="text-xs text-gray-500">Formatos: PDF, JPG, PNG (máx. 5MB)</p>
                      </div>
                      <span class="text-red-500 text-sm">*</span>
                    </div>
                    
                    <div class="flex items-center space-x-4">
                      <input
                        id="file-confirmacion"
                        type="file"
                        accept=".pdf,.jpg,.jpeg,.png"
                        @change="(e) => handleDocumentChange(e, 'confirmacion')"
                        class="hidden"
                      >
                      
                      <label
                        for="file-confirmacion"
                        class="inline-flex items-center px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 cursor-pointer"
                      >
                        <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
                        </svg>
                        Seleccionar archivo
                      </label>
                      
                      <div v-if="documentos.confirmacion" class="flex items-center space-x-2">
                        <svg class="h-4 w-4 text-green-500" fill="currentColor" viewBox="0 0 20 20">
                          <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                        </svg>
                        <span class="text-sm text-gray-600">{{ documentos.confirmacion.name }}</span>
                        <button
                          @click="removeDocument('confirmacion')"
                          type="button"
                          class="text-red-500 hover:text-red-700"
                        >
                          <svg class="h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
                          </svg>
                        </button>
                      </div>
                    </div>
                    
                    <p v-if="errors.confirmacion" class="mt-2 text-sm text-red-600">{{ errors.confirmacion }}</p>
                  </div>
                </div>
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
            
            <!-- Información sobre el sistema de categorías múltiples 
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
             -->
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
                @click="$router.push('/hermanos')"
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
      
      <!-- Modal de recorte de imagen -->
      <ImageCropper
        :show-modal="showImageCropper"
        :image-file="tempImageFile"
        @crop-complete="handleCropComplete"
        @close="closeCropModal"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import type { CrearColegiadoRequest } from '~/shared/types/colegiado'
import PhotoCropper from '~/components/PhotoCropper.vue'
import DocumentUploader from '~/components/DocumentUploader.vue'
import ImageCropper from '~/components/ImageCropper.vue'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Composables
const { createColegiado, loading, error } = useColegiados()
const { 
  formatPhoneInput, 
  validatePhone, 
  getPhonePlaceholder, 
  getPhoneErrorMessage,
  cleanPhoneForSubmit 
} = usePhoneFormatter()
const router = useRouter()

// Estado del formulario - Nueva estructura con 5 pasos
const currentStep = ref(1)
const steps = [
  { id: 1, title: 'Datos Básicos y Acceso', description: 'Información básica y credenciales' },
  { id: 2, title: 'Información Personal', description: 'Datos personales adicionales' },
  { id: 3, title: 'Información de Residencia', description: 'Dirección y ubicación' },
  { id: 4, title: 'Documentos y Foto de Perfil', description: 'Documentos requeridos y foto' },
  { id: 5, title: 'Categorías de Hermano', description: 'Categorías y asignaciones' }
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
  }
})

// Nuevos campos para documentos y foto de perfil
const documentos = ref({
  bautizo: null as File | null,
  primera_comunion: null as File | null,
  confirmacion: null as File | null
})

const fotoPerfil = ref<File | null>(null)

// Funciones para manejar archivos
const handleDocumentChange = (event: Event, documentType: string) => {
  const target = event.target as HTMLInputElement
  const file = target.files?.[0]
  
  if (file) {
    // Validar tamaño del archivo (máx. 5MB)
    if (file.size > 5 * 1024 * 1024) {
      errors.value[documentType] = 'El archivo no puede ser mayor a 5MB'
      return
    }
    
    // Validar tipo de archivo
    const allowedTypes = ['application/pdf', 'image/jpeg', 'image/jpg', 'image/png']
    if (!allowedTypes.includes(file.type)) {
      errors.value[documentType] = 'Solo se permiten archivos PDF, JPG o PNG'
      return
    }
    
    // Limpiar error previo
    delete errors.value[documentType]
    
    // Asignar archivo
    documentos.value[documentType as keyof typeof documentos.value] = file
  }
}

const removeDocument = (documentType: string) => {
  documentos.value[documentType as keyof typeof documentos.value] = null
  delete errors.value[documentType]
}

// Estado para el modal de recorte de imagen
const showImageCropper = ref(false)
const tempImageFile = ref<File | null>(null)

const handlePhotoChange = (event: Event) => {
  const target = event.target as HTMLInputElement
  const file = target.files?.[0]
  
  if (file) {
    // Validar tamaño del archivo (máx. 10MB para procesamiento)
    if (file.size > 10 * 1024 * 1024) {
      errors.value.fotoPerfil = 'La foto no puede ser mayor a 10MB'
      return
    }
    
    // Validar tipo de archivo (solo imágenes)
    const allowedTypes = ['image/jpeg', 'image/jpg', 'image/png']
    if (!allowedTypes.includes(file.type)) {
      errors.value.fotoPerfil = 'Solo se permiten archivos JPG o PNG'
      return
    }
    
    // Limpiar error previo
    delete errors.value.fotoPerfil
    
    // Guardar archivo temporal y abrir modal de recorte
    tempImageFile.value = file
    showImageCropper.value = true
  }
  
  // Limpiar el input para permitir seleccionar el mismo archivo nuevamente
  target.value = ''
}

const handleCropComplete = (croppedFile: File) => {
  // Generar nombre único para el archivo
  const timestamp = Date.now()
  const randomString = Math.random().toString(36).substring(2, 8)
  const fileExtension = croppedFile.name.split('.').pop() || 'jpg'
  const uniqueFileName = `profile_${timestamp}_${randomString}.${fileExtension}`
  
  // Crear nuevo archivo con nombre único
  const uniqueFile = new File([croppedFile], uniqueFileName, {
    type: croppedFile.type,
    lastModified: croppedFile.lastModified
  })
  
  fotoPerfil.value = uniqueFile
  showImageCropper.value = false
  tempImageFile.value = null
}

const closeCropModal = () => {
  showImageCropper.value = false
  tempImageFile.value = null
}

const removePhoto = () => {
  fotoPerfil.value = null
  delete errors.value.fotoPerfil
}

// Estado para el selector de categorías múltiples
const categoriasData = ref<any[]>([])

// Estado de errores
const errors = ref<Record<string, string>>({})

// Estado de errores específicos para teléfonos
const phoneErrors = ref<Record<string, string>>({})

// Función para manejar entrada de teléfonos
const handlePhoneInput = (type: 'telefono' | 'celular', event: Event) => {
  const target = event.target as HTMLInputElement
  const value = target.value
  
  // Formatear el valor mientras se escribe
  const formatted = formatPhoneInput(value, type)
  formData.value[type] = formatted
  
  // Validar el teléfono
  const cleaned = cleanPhoneForSubmit(formatted)
  if (cleaned && !validatePhone(cleaned, type)) {
    phoneErrors.value[type] = getPhoneErrorMessage(type)
  } else {
    delete phoneErrors.value[type]
  }
}

// Estado de validaciones en tiempo real
const validationStatus = ref<Record<string, { checking: boolean, available: boolean | null }>>({
  email: { checking: false, available: null },
  dni: { checking: false, available: null },
  codigo: { checking: false, available: null }
})

// Función para validar datos únicos en tiempo real
const validateUniqueField = async (field: 'email' | 'dni' | 'codigo', value: string) => {
  if (!value || value.trim() === '') {
    validationStatus.value[field] = { checking: false, available: null }
    return
  }

  // Validaciones básicas antes de verificar unicidad
  if (field === 'email' && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value)) {
    return // No validar unicidad si el formato es inválido
  }
  
  if (field === 'dni' && !/^\d{8}$/.test(value)) {
    return // No validar unicidad si el DNI no tiene 8 dígitos
  }

  validationStatus.value[field].checking = true
  
  try {
    const response = await $fetch<{
      success: boolean
      available: boolean
      message: string
      field: string
    }>('/api/colegiados/validate', {
      method: 'POST',
      body: { field, value }
    })

    if (response.success) {
      validationStatus.value[field] = { 
        checking: false, 
        available: response.available 
      }
      
      if (!response.available) {
        errors.value[field] = response.message
      } else {
        delete errors.value[field]
      }
    }
  } catch (error) {
    console.error(`Error validating ${field}:`, error)
    validationStatus.value[field] = { checking: false, available: null }
  }
}

// Watchers para validación en tiempo real con debounce
let emailTimeout: ReturnType<typeof setTimeout>
let dniTimeout: ReturnType<typeof setTimeout>
let codigoTimeout: ReturnType<typeof setTimeout>

watch(() => formData.value.email, (newValue) => {
  clearTimeout(emailTimeout)
  emailTimeout = setTimeout(() => {
    validateUniqueField('email', newValue)
  }, 800) // Debounce de 800ms
})

watch(() => formData.value.dni, (newValue) => {
  clearTimeout(dniTimeout)
  dniTimeout = setTimeout(() => {
    validateUniqueField('dni', newValue)
  }, 800)
})

watch(() => formData.value.codigo, (newValue) => {
  if (newValue && newValue.trim() !== '') {
    clearTimeout(codigoTimeout)
    codigoTimeout = setTimeout(() => {
      validateUniqueField('codigo', newValue)
    }, 800)
  } else {
    validationStatus.value.codigo = { checking: false, available: null }
    delete errors.value.codigo
  }
})

// Validaciones por paso - Actualizada para 5 pasos
const validateStep = (step: number): boolean => {
  errors.value = {}
  
  switch (step) {
    case 1:
      // Paso 1: Datos Básicos y Acceso (email, nombres, apellidos, dni, codigo)
      if (!formData.value.email) errors.value.email = 'El email es requerido'
      else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(formData.value.email)) {
        errors.value.email = 'El formato del email no es válido'
      }
      
      if (!formData.value.nombres) errors.value.nombres = 'Los nombres son requeridos'
      if (!formData.value.apellidos) errors.value.apellidos = 'Los apellidos son requeridos'
      
      if (!formData.value.dni) errors.value.dni = 'El DNI es requerido'
      else if (!/^\d{8}$/.test(formData.value.dni)) {
        errors.value.dni = 'El DNI debe tener 8 dígitos'
      }
      
      if (!formData.value.codigo) errors.value.codigo = 'El código de hermano es requerido'
      
      return !!(formData.value.email && formData.value.nombres && formData.value.apellidos && formData.value.dni && formData.value.codigo && Object.keys(errors.value).length === 0)
      
    case 2:
      // Paso 2: Información Personal (sexo, fecha_nacimiento, telefono, celular) - opcional
      return true
      
    case 3:
      // Paso 3: Información de Residencia - opcional
      return true
      
    case 4:
      // Paso 4: Documentos y Foto de Perfil - validar que al menos los documentos requeridos estén presentes
      let hasRequiredDocs = true
      
      if (!documentos.value.bautizo) {
        errors.value.bautizo = 'El certificado de bautizo es requerido'
        hasRequiredDocs = false
      }
      
      if (!documentos.value.primera_comunion) {
        errors.value.primera_comunion = 'El certificado de primera comunión es requerido'
        hasRequiredDocs = false
      }
      
      if (!documentos.value.confirmacion) {
        errors.value.confirmacion = 'El certificado de confirmación es requerido'
        hasRequiredDocs = false
      }
      
      return hasRequiredDocs
      
    case 5:
      // Paso 5: Validar categorías de hermano - sistema múltiple
      if (!categoriasData.value || categoriasData.value.length === 0) {
        errors.value.categoria_base = 'Debe asignar al menos una categoría al hermano'
        return false
      }
      
      // Validar que si hay cuadrillas banda, tengan instrumento asignado
      const cuadrillasBanda = categoriasData.value.filter(cat => cat.categoria_principal === 'cuadrilla_banda')
      for (const cuadrilla of cuadrillasBanda) {
        if (!cuadrilla.instrumento_id) {
          errors.value.cuadrillas_banda = 'Las cuadrillas de banda requieren un instrumento asignado'
          return false
        }
      }
      
      // Validar que si hay cuadrillas cargadores, tengan número y rol asignado
      const cuadrillasCargadores = categoriasData.value.filter(cat => cat.categoria_principal === 'cuadrilla_cargadores')
      for (const cuadrilla of cuadrillasCargadores) {
        if (!cuadrilla.numero_cuadrilla || !cuadrilla.rol_cuadrilla) {
          errors.value.cuadrillas_cargadores = 'Las cuadrillas de cargadores requieren número de cuadrilla y rol'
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
  if (!formData.value.nombres || !formData.value.apellidos) return ''
  
  const firstLetter = formData.value.nombres.charAt(0).toLowerCase() || ''
  const apellidosParts = formData.value.apellidos.split(' ')
  const firstLastName = apellidosParts.length > 0 ? apellidosParts[0]?.toLowerCase() || '' : ''
  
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

// Envío del formulario - Actualizado para manejar archivos
const submitForm = async () => {
  if (!canProceedToNextStep.value) return
  
  // Crear FormData para manejar archivos
  const formDataToSend = new FormData()
  
  // Limpiar campos vacíos opcionales
  const cleanedData = { ...formData.value }
  
  // Limpiar y formatear números de teléfono antes del envío
  if (cleanedData.telefono) {
    cleanedData.telefono = cleanPhoneForSubmit(cleanedData.telefono)
  }
  if (cleanedData.celular) {
    cleanedData.celular = cleanPhoneForSubmit(cleanedData.celular)
  }
  
  // Limpiar residencia si está vacía
  if (!cleanedData.residencia?.direccion && !cleanedData.residencia?.region) {
    delete cleanedData.residencia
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
  
  // Agregar datos básicos al FormData
  Object.keys(cleanedData).forEach(key => {
    const value = cleanedData[key as keyof typeof cleanedData]
    if (value !== undefined && value !== null) {
      if (typeof value === 'object') {
        formDataToSend.append(key, JSON.stringify(value))
      } else {
        formDataToSend.append(key, String(value))
      }
    }
  })
  
  // Agregar foto de perfil si existe
  if (fotoPerfil.value) {
    formDataToSend.append('foto_perfil', fotoPerfil.value)
  }
  
  // Agregar documentos si existen
  if (documentos.value.bautizo) {
    formDataToSend.append('documento_bautizo', documentos.value.bautizo)
  }
  if (documentos.value.primera_comunion) {
    formDataToSend.append('documento_primera_comunion', documentos.value.primera_comunion)
  }
  if (documentos.value.confirmacion) {
    formDataToSend.append('documento_confirmacion', documentos.value.confirmacion)
  }
  
  const success = await createColegiado(formDataToSend)
  
  if (success) {
    await router.push('/hermanos')
  }
}
</script>