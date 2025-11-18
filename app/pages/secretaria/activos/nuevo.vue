<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-orange-50 py-8">
    <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
      <!-- Header -->
      <div class="mb-8">
        <div class="flex items-center gap-2 text-sm text-gray-600 mb-4">
          <button @click="navigateTo('/secretaria')" class="hover:text-purple-600 transition-colors flex items-center gap-1">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
            </svg>
            Volver al Dashboard
          </button>
        </div>
        
        <div class="text-center">
          <div class="flex justify-center items-center gap-3 mb-4">
            <div class="w-12 h-12 bg-gradient-to-r from-purple-600 to-orange-500 rounded-full flex items-center justify-center text-white font-bold text-lg">
              ✝️
            </div>
            <h1 class="text-4xl font-bold text-gray-900">Nuevo Proceso</h1>
          </div>
          <p class="text-xl text-gray-600 max-w-2xl mx-auto">
            Inicia un nuevo trámite o proceso administrativo para la hermandad
          </p>
        </div>
      </div>

      <!-- Formulario de Nuevo Proceso -->
      <div class="bg-white rounded-2xl shadow-xl border border-gray-200 overflow-hidden">
        <!-- Progress Steps -->
        <div class="bg-gradient-to-r from-purple-600 to-orange-500 px-6 py-4">
          <div class="flex items-center justify-between">
            <div 
              v-for="(step, index) in progressSteps" 
              :key="index"
              class="flex items-center"
            >
              <div 
                :class="[
                  'w-8 h-8 rounded-full flex items-center justify-center text-sm font-bold border-2 transition-all',
                  currentStep >= index + 1 
                    ? 'bg-white text-purple-600 border-white' 
                    : 'bg-transparent text-white border-white border-opacity-50'
                ]"
              >
                {{ currentStep > index + 1 ? '✓' : index + 1 }}
              </div>
              <span 
                :class="[
                  'ml-2 text-sm font-medium transition-all',
                  currentStep >= index + 1 ? 'text-white' : 'text-white text-opacity-70'
                ]"
              >
                {{ step }}
              </span>
              <div 
                v-if="index < progressSteps.length - 1"
                :class="[
                  'w-8 h-0.5 mx-2 transition-all',
                  currentStep > index + 1 ? 'bg-white' : 'bg-white bg-opacity-50'
                ]"
              ></div>
            </div>
          </div>
        </div>

        <div class="p-6">
          <!-- Paso 1: Selección de Plantilla -->
          <div v-if="currentStep === 1" class="space-y-6">
            <div class="text-center mb-8">
              <h2 class="text-2xl font-bold text-gray-900 mb-2">Selecciona el Tipo de Proceso</h2>
              <p class="text-gray-600">Elige una plantilla base que se adapte a tu necesidad</p>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
              <div
                v-for="template in processTemplates"
                :key="template.id"
                @click="selectTemplate(template)"
                :class="[
                  'p-6 border-2 rounded-xl cursor-pointer transition-all hover:shadow-lg group',
                  selectedTemplate?.id === template.id
                    ? 'border-purple-500 bg-purple-50 shadow-md'
                    : 'border-gray-200 hover:border-purple-300'
                ]"
              >
                <div class="text-center">
                  <div class="text-3xl mb-3 group-hover:scale-110 transition-transform">
                    {{ template.icon }}
                  </div>
                  <h3 class="font-bold text-gray-900 text-lg mb-2">{{ template.name }}</h3>
                  <p class="text-sm text-gray-600 mb-3">{{ template.description }}</p>
                  
                  <div class="flex items-center justify-center gap-4 text-xs text-gray-500 mb-3">
                    <span class="flex items-center gap-1">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                      </svg>
                      {{ template.duration }}
                    </span>
                    <span class="flex items-center gap-1">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"/>
                      </svg>
                      {{ template.steps.length }} pasos
                    </span>
                  </div>

                  <div 
                    :class="[
                      'px-4 py-2 rounded-lg font-medium transition-colors',
                      selectedTemplate?.id === template.id
                        ? 'bg-purple-600 text-white'
                        : 'bg-gray-100 text-gray-700 group-hover:bg-purple-100 group-hover:text-purple-700'
                    ]"
                  >
                    {{ selectedTemplate?.id === template.id ? 'Seleccionado' : 'Seleccionar' }}
                  </div>
                </div>
              </div>
            </div>
          </div>

<!-- Paso 2: Configuración del Flujo - REDISEÑADO -->
<div v-if="currentStep === 2" class="space-y-6">
  <div class="text-center mb-8">
    <h2 class="text-2xl font-bold text-gray-900 mb-2">Configuración del Flujo</h2>
    <p class="text-gray-600">Personaliza los pasos y documentos requeridos para este proceso</p>
  </div>

  <!-- Layout Principal - Tabs Horizontales -->
  <div class="bg-white rounded-xl border border-gray-200 overflow-hidden">
    <!-- Tabs de Navegación -->
    <div class="border-b border-gray-200">
      <nav class="flex overflow-x-auto">
        <button
          v-for="(step, index) in customSteps"
          :key="index"
          @click="pasoActivo = index"
          :class="[
            'flex-shrink-0 px-6 py-4 border-b-2 font-medium text-sm transition-colors',
            pasoActivo === index
              ? 'border-purple-600 text-purple-600 bg-purple-50'
              : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
          ]"
        >
          <div class="flex items-center gap-2">
            <div class="w-6 h-6 rounded-full flex items-center justify-center text-xs font-bold"
              :class="pasoActivo === index ? 'bg-purple-600 text-white' : 'bg-gray-200 text-gray-600'">
              {{ index + 1 }}
            </div>
            <span class="truncate max-w-32">{{ step.name || `Paso ${index + 1}` }}</span>
          </div>
        </button>
        
        <!-- Botón Agregar Paso -->
        <button
          @click="addStep"
          class="flex-shrink-0 px-4 py-4 text-gray-500 hover:text-purple-600 hover:bg-purple-50 transition-colors flex items-center gap-2"
        >
          <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
          </svg>
          <span class="text-sm font-medium">Agregar Paso</span>
        </button>
      </nav>
    </div>

    <!-- Contenido del Paso Activo -->
    <div class="p-6">
      <div class="grid grid-cols-1 xl:grid-cols-3 gap-8">
        <!-- Columna 1: Configuración del Paso -->
        <div class="xl:col-span-1 space-y-6">
          <div class="bg-gray-50 rounded-lg p-4">
            <h3 class="font-semibold text-gray-900 mb-4 flex items-center gap-2">
              <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"/>
              </svg>
              Configurar Paso {{ pasoActivo + 1 }}
            </h3>
            
            <div class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Nombre del Paso *
                </label>
                <input
                  v-model="customSteps[pasoActivo].name"
                  type="text"
                  placeholder="Ej: Revisión inicial"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Responsable *
                </label>
                <select
                  v-model="customSteps[pasoActivo].role"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
                  <option value="solicitante">Solicitante</option>
                  <option value="secretaria">Secretaria</option>
                  <option value="tesorero">Tesorero</option>
                  <option value="mayordomo">Mayordomo</option>
                  <option value="consejo">Consejo Directivo</option>
                </select>
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Duración estimada (días)
                </label>
                <input
                  v-model.number="customSteps[pasoActivo].duration"
                  type="number"
                  min="1"
                  max="30"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
              </div>

              <!-- Acciones del Paso -->
              <div class="flex gap-2 pt-2">
                <button
                  @click="moveStepUp(pasoActivo)"
                  :disabled="pasoActivo === 0"
                  :class="[
                    'flex-1 px-3 py-2 text-sm border rounded-lg transition-colors flex items-center justify-center gap-1',
                    pasoActivo === 0 
                      ? 'border-gray-200 text-gray-400 cursor-not-allowed' 
                      : 'border-gray-300 text-gray-700 hover:border-purple-300 hover:text-purple-700'
                  ]"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 15l7-7 7 7"/>
                  </svg>
                  Subir
                </button>
                
                <button
                  @click="moveStepDown(pasoActivo)"
                  :disabled="pasoActivo === customSteps.length - 1"
                  :class="[
                    'flex-1 px-3 py-2 text-sm border rounded-lg transition-colors flex items-center justify-center gap-1',
                    pasoActivo === customSteps.length - 1
                      ? 'border-gray-200 text-gray-400 cursor-not-allowed' 
                      : 'border-gray-300 text-gray-700 hover:border-purple-300 hover:text-purple-700'
                  ]"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"/>
                  </svg>
                  Bajar
                </button>
                
                <button
                  @click="removeStep(pasoActivo)"
                  :disabled="customSteps.length <= 1"
                  :class="[
                    'px-3 py-2 text-sm border rounded-lg transition-colors flex items-center justify-center',
                    customSteps.length <= 1
                      ? 'border-gray-200 text-gray-400 cursor-not-allowed' 
                      : 'border-red-300 text-red-700 hover:border-red-400 hover:bg-red-50'
                  ]"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/>
                  </svg>
                </button>
              </div>
            </div>
          </div>

          <!-- Vista Previa Rápida -->
          <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
            <h4 class="font-medium text-blue-900 text-sm mb-2 flex items-center gap-2">
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
              </svg>
              Resumen del Flujo
            </h4>
            <div class="space-y-2 text-sm text-blue-800">
              <div class="flex justify-between">
                <span>Total de pasos:</span>
                <span class="font-medium">{{ customSteps.length }}</span>
              </div>
              <div class="flex justify-between">
                <span>Duración estimada:</span>
                <span class="font-medium">{{ estimatedDuration }} días</span>
              </div>
              <div class="flex justify-between">
                <span>Paso actual:</span>
                <span class="font-medium">{{ pasoActivo + 1 }} de {{ customSteps.length }}</span>
              </div>
            </div>
          </div>
        </div>

        <!-- Columna 2: Documentos del Paso -->
        <div class="xl:col-span-2">
          <div class="bg-gray-50 rounded-lg p-6">
            <h3 class="font-semibold text-gray-900 mb-4 flex items-center gap-2">
              <svg class="w-5 h-5 text-orange-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
              </svg>
              Documentos Requeridos - Paso {{ pasoActivo + 1 }}
            </h3>

            <!-- Selector de Documentos -->
            <div class="mb-6">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Agregar documento del sistema:
              </label>
              <div class="flex gap-2">
                <select
                  v-model="customSteps[pasoActivo].documentoSeleccionado"
                  class="flex-1 px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
                  <option value="">Seleccionar documento...</option>
                  <option 
                    v-for="docTipo in documentosTiposDisponibles" 
                    :key="docTipo.id" 
                    :value="docTipo"
                  >
                    {{ docTipo.nombre }} - {{ docTipo.descripcion }}
                  </option>
                </select>
                <button
                  @click="agregarDocumentoAPaso(pasoActivo)"
                  :disabled="!customSteps[pasoActivo].documentoSeleccionado"
                  :class="[
                    'px-4 py-2 rounded-lg font-medium transition-colors flex items-center gap-2',
                    customSteps[pasoActivo].documentoSeleccionado
                      ? 'bg-purple-600 text-white hover:bg-purple-700'
                      : 'bg-gray-300 text-gray-500 cursor-not-allowed'
                  ]"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
                  </svg>
                  Agregar
                </button>
              </div>
              <p class="text-xs text-gray-500 mt-1">
                Selecciona documentos pre-configurados en el sistema para mantener consistencia
              </p>
            </div>

            <!-- Lista de Documentos Asignados -->
            <div>
              <h4 class="text-sm font-medium text-gray-700 mb-3">
                Documentos asignados a este paso:
                <span class="text-gray-500 font-normal">
                  ({{ (customSteps[pasoActivo].documentos || []).length }})
                </span>
              </h4>

              <div v-if="customSteps[pasoActivo].documentos && customSteps[pasoActivo].documentos.length > 0" 
                   class="space-y-2">
                <div
                  v-for="(doc, docIndex) in customSteps[pasoActivo].documentos"
                  :key="docIndex"
                  class="flex items-center justify-between p-3 bg-white border border-gray-200 rounded-lg hover:border-gray-300 transition-colors"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-blue-100 text-blue-600 rounded-lg flex items-center justify-center flex-shrink-0">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                      </svg>
                    </div>
                    <div>
                      <p class="font-medium text-gray-900 text-sm">{{ doc.nombre }}</p>
                      <div class="flex items-center gap-2 mt-1">
                        <span v-if="doc.obligatorio" 
                              class="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-red-100 text-red-800">
                          Obligatorio
                        </span>
                        <span v-else
                              class="inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-blue-100 text-blue-800">
                          Opcional
                        </span>
                        <span class="text-xs text-gray-500">{{ doc.tipo_archivo }}</span>
                      </div>
                      <p v-if="doc.descripcion" class="text-xs text-gray-600 mt-1">{{ doc.descripcion }}</p>
                    </div>
                  </div>
                  
                  <button
                    @click="removerDocumentoDePaso(pasoActivo, docIndex)"
                    class="p-1 text-red-500 hover:text-red-700 hover:bg-red-50 rounded transition-colors"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                    </svg>
                  </button>
                </div>
              </div>

              <!-- Estado Vacío -->
              <div v-else class="text-center py-8 border-2 border-dashed border-gray-300 rounded-lg">
                <svg class="w-12 h-12 text-gray-400 mx-auto mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                </svg>
                <p class="text-gray-500 text-sm">No hay documentos asignados a este paso</p>
                <p class="text-gray-400 text-xs mt-1">Agrega documentos usando el selector superior</p>
              </div>
            </div>
          </div>

          <!-- Información del Sistema -->
          <div class="mt-4 bg-yellow-50 border border-yellow-200 rounded-lg p-4">
            <div class="flex items-start gap-3">
              <svg class="w-5 h-5 text-yellow-600 mt-0.5 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
              </svg>
              <div>
                <p class="text-yellow-800 font-medium text-sm">Sistema de Documentos</p>
                <p class="text-yellow-700 text-sm mt-1">
                  Los documentos se cargan desde la configuración central del sistema. 
                  Esto asegura que todos los procesos usen los mismos nombres y requisitos,
                  manteniendo la consistencia en toda la organización.
                </p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

          <!-- Paso 3: Información del Proceso -->
          <div v-if="currentStep === 3" class="space-y-6">
            <div class="text-center mb-8">
              <h2 class="text-2xl font-bold text-gray-900 mb-2">Información del Proceso</h2>
              <p class="text-gray-600">Completa los detalles específicos del trámite</p>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
              <!-- Información General -->
              <div class="space-y-6">
                <h3 class="text-lg font-semibold text-gray-900">Información General</h3>
                
                <div class="space-y-4">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Nombre del Proceso *
                    </label>
                    <input
                      v-model="processForm.name"
                      type="text"
                      placeholder="Ej: Ingreso de Carlos Mendoza"
                      class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                    >
                  </div>

                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Descripción *
                    </label>
                    <textarea
                      v-model="processForm.description"
                      rows="4"
                      placeholder="Describe el propósito y detalles de este proceso..."
                      class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                    ></textarea>
                  </div>

                  <div class="grid grid-cols-2 gap-4">
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Prioridad *
                      </label>
                      <select
                        v-model="processForm.priority"
                        class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                      >
                        <option value="baja">🟢 Baja</option>
                        <option value="media">🟡 Media</option>
                        <option value="alta">🔴 Alta</option>
                        <option value="urgente">🚨 Urgente</option>
                      </select>
                    </div>

                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Categoría
                      </label>
                      <select
                        v-model="processForm.category"
                        class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                      >
                        <option value="administrativo">Administrativo</option>
                        <option value="financiero">Financiero</option>
                        <option value="operativo">Operativo</option>
                        <option value="ceremonial">Ceremonial</option>
                      </select>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Información Específica -->
              <div class="space-y-6">
                <h3 class="text-lg font-semibold text-gray-900">Información Específica</h3>
                
                <div class="space-y-4">
                  <!-- Campos dinámicos según el tipo de proceso -->
                  <div v-if="selectedTemplate?.id === 1" class="space-y-4">
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Nombre Completo *
                      </label>
                      <input
                        v-model="processForm.specificData.hermanoName"
                        type="text"
                        placeholder="Ej: Carlos Mendoza Ruiz"
                        class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                      >
                    </div>
                    
                    <div class="grid grid-cols-2 gap-4">
                      <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                          DNI *
                        </label>
                        <input
                          v-model="processForm.specificData.dni"
                          type="text"
                          placeholder="Ej: 71234567"
                          class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                        >
                      </div>
                      
                      <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                          Teléfono
                        </label>
                        <input
                          v-model="processForm.specificData.phone"
                          type="text"
                          placeholder="Ej: 987654321"
                          class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                        >
                      </div>
                    </div>
                    
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Cuadrilla *
                      </label>
                      <select
                        v-model="processForm.specificData.cuadrilla"
                        class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                      >
                        <option value="">Seleccionar cuadrilla</option>
                        <option value="CDR-01">CDR-01</option>
                        <option value="CDR-02">CDR-02</option>
                        <option value="CDR-03">CDR-03</option>
                        <option value="sahumadoras">Sahumadoras</option>
                        <option value="banda">Banda</option>
                        <option value="custodios">Custodios</option>
                      </select>
                    </div>
                  </div>

                  <!-- Más campos específicos para otros tipos de procesos... -->

                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Observaciones Iniciales
                    </label>
                    <textarea
                      v-model="processForm.observations"
                      rows="3"
                      placeholder="Agrega cualquier observación o comentario relevante..."
                      class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                    ></textarea>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Resumen Final -->
          <div v-if="currentStep === 4" class="space-y-6">
            <div class="text-center mb-8">
              <h2 class="text-2xl font-bold text-gray-900 mb-2">Resumen del Proceso</h2>
              <p class="text-gray-600">Revisa toda la información antes de crear el proceso</p>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
              <!-- Resumen General -->
              <div class="space-y-6">
                <h3 class="text-lg font-semibold text-gray-900">Detalles del Proceso</h3>
                
                <div class="bg-gray-50 rounded-xl p-6 space-y-4">
                  <div class="flex items-center justify-between">
                    <span class="text-gray-600">Tipo:</span>
                    <span class="font-medium">{{ selectedTemplate?.name }}</span>
                  </div>
                  <div class="flex items-center justify-between">
                    <span class="text-gray-600">Nombre:</span>
                    <span class="font-medium">{{ processForm.name }}</span>
                  </div>
                  <div class="flex items-center justify-between">
                    <span class="text-gray-600">Prioridad:</span>
                    <span class="font-medium capitalize">{{ processForm.priority }}</span>
                  </div>
                  <div class="flex items-center justify-between">
                    <span class="text-gray-600">Duración estimada:</span>
                    <span class="font-medium">{{ estimatedDuration }} días</span>
                  </div>
                </div>

                <div class="bg-blue-50 border border-blue-200 rounded-xl p-4">
                  <div class="flex items-start gap-3">
                    <svg class="w-5 h-5 text-blue-600 mt-0.5 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                    </svg>
                    <div>
                      <p class="text-blue-800 font-medium">Proceso listo para crear</p>
                      <p class="text-blue-600 text-sm mt-1">
                        Una vez creado, el proceso seguirá el flujo personalizado que has configurado.
                        Podrás hacer seguimiento desde el dashboard de procesos.
                      </p>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Vista Final del Flujo -->
              <div class="space-y-4">
                <h3 class="text-lg font-semibold text-gray-900">Flujo Personalizado</h3>
                
                <div class="bg-white border border-gray-200 rounded-xl p-4 space-y-3">
                  <div
                    v-for="(step, index) in customSteps"
                    :key="index"
                    class="flex items-center gap-3 p-3 bg-gray-50 rounded-lg"
                  >
                    <div class="w-8 h-8 rounded-full bg-gradient-to-r from-purple-600 to-orange-500 text-white flex items-center justify-center text-sm font-bold flex-shrink-0">
                      {{ index + 1 }}
                    </div>
                    <div class="flex-1">
                      <p class="font-medium text-gray-900">{{ step.name }}</p>
                      <p class="text-sm text-gray-600 capitalize">Responsable: {{ step.role }}</p>
                    </div>
                  </div>
                </div>

                <div class="bg-orange-50 border border-orange-200 rounded-xl p-4">
                  <div class="flex items-start gap-3">
                    <svg class="w-5 h-5 text-orange-600 mt-0.5 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"/>
                    </svg>
                    <div>
                      <p class="text-orange-800 font-medium">Documentos Requeridos</p>
                      <ul class="text-orange-600 text-sm mt-1 list-disc list-inside space-y-1">
                        <li v-for="(doc, index) in requiredDocuments" :key="index">
                          {{ doc.name }}
                        </li>
                      </ul>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Navegación -->
        <div class="flex flex-col sm:flex-row gap-3 justify-between px-6 py-4 bg-gray-50 border-t border-gray-200">
          <button
            @click="previousStep"
            v-if="currentStep > 1"
            class="px-6 py-3 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium flex items-center gap-2"
          >
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
            </svg>
            Anterior
          </button>
          <div v-else></div>

          <div class="flex gap-3">
            <button
              @click="navigateTo('/secretaria')"
              class="px-6 py-3 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium"
            >
              Cancelar
            </button>
            <button
              @click="nextStep"
              v-if="currentStep < 4"
              :class="[
                'px-6 py-3 rounded-lg font-semibold transition-colors flex items-center gap-2',
                canProceedToNextStep
                  ? 'bg-gradient-to-r from-purple-600 to-orange-500 hover:from-purple-700 hover:to-orange-600 text-white shadow-lg hover:shadow-xl'
                  : 'bg-gray-300 text-gray-500 cursor-not-allowed'
              ]"
            >
              Siguiente
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
              </svg>
            </button>
            <button
              @click="createProcess"
              v-else
              :disabled="!canCreateProcess || isCreating"
              :class="[
                'px-6 py-3 rounded-lg font-semibold transition-colors flex items-center gap-2',
                canCreateProcess && !isCreating
                  ? 'bg-gradient-to-r from-green-500 to-green-600 hover:from-green-600 hover:to-green-700 text-white shadow-lg hover:shadow-xl'
                  : 'bg-gray-300 text-gray-500 cursor-not-allowed'
              ]"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
              </svg>
              {{ isCreating ? 'Creando...' : 'Crear Proceso' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch, onMounted } from 'vue'

// Composables - IMPORTAR CORRECTAMENTE
const {
  obtenerFlujos,
  obtenerFlujosActivos,
  loading: loadingFlujos,
  error: errorFlujos
} = useSecretariaFlujos()

const {
  crearDocumento,
  loading: loadingDocumentos,
  error: errorDocumentos
} = useSecretariaDocumentos()

// Types
interface ProcessTemplate {
  id: number;
  name: string;
  description: string;
  icon: string;
  duration: string;
  steps: ProcessStep[];
  category: string;
}

interface ProcessStep {
  name: string;
  role: string;
  duration?: number;
  documentos?: DocumentoPaso[];
  documentoSeleccionado?: any; // Para el select
}

interface DocumentoPaso {
  id: string;
  nombre: string;
  descripcion?: string;
  obligatorio: boolean;
  tipo_archivo?: string;
  tamano_maximo?: number;
}

interface ProcessForm {
  name: string;
  description: string;
  priority: 'baja' | 'media' | 'alta' | 'urgente';
  category: string;
  documentoTipoId?: number;
  observations: string;
  specificData: {
    hermanoName?: string;
    dni?: string;
    phone?: string;
    cuadrilla?: string;
    producto?: string;
    presupuesto?: string;
    justificacion?: string;
    eventName?: string;
    eventDate?: string;
    lugar?: string;
    asistentes?: number;
    periodo?: string;
    tipoSolicitud?: string;
    detallesSolicitud?: string;
  };
}

interface RequiredDocument {
  name: string;
  mandatory: boolean;
}

// State
const documentosTiposDisponibles = ref<any[]>([]);

// State
const currentStep = ref(1);
const selectedTemplate = ref<ProcessTemplate | null>(null);
const customSteps = ref<ProcessStep[]>([]);
const requiredDocuments = ref<RequiredDocument[]>([]);
const isCreating = ref(false);
const documentosTipos = ref<DocumentoTipo[]>([]);
const processForm = ref<ProcessForm>({
  name: '',
  description: '',
  priority: 'media',
  category: 'administrativo',
  observations: '',
  specificData: {}
});

// Constants
const progressSteps = ['Plantilla', 'Flujo', 'Información', 'Resumen'];

const processTemplates = ref<ProcessTemplate[]>([])

// Cargar plantillas al montar
// En onMounted, agregar:
onMounted(async () => {
  try {
    console.log('🚀 Iniciando carga de datos...');
    
    await cargarPlantillas();
    console.log('✅ Plantillas cargadas');
    
    await cargarDocumentosTipos();
    console.log('✅ Tipos de documento cargados');
    
    await cargarDocumentosDisponibles();
    console.log('✅ Documentos disponibles cargados');
    
    // DEBUG: Verificar estado final
    console.log('🏁 Estado final - Documentos disponibles:', documentosTiposDisponibles.value.length);
    console.log('🏁 Estado final - Plantillas:', processTemplates.value.length);
    
  } catch (error) {
    console.error('💥 Error crítico en carga inicial:', error);
    // Mostrar error al usuario
    alert('Error al cargar los datos iniciales. Por favor, recarga la página.');
  }
});

// State adicional para el nuevo diseño
const pasoActivo = ref(0);

// Métodos actualizados
const addStep = () => {
  const nuevoPaso: ProcessStep = {
    name: `Paso ${customSteps.value.length + 1}`,
    role: 'secretaria',
    duration: 3,
    documentos: []
  };
  
  customSteps.value.push(nuevoPaso);
  pasoActivo.value = customSteps.value.length - 1; // Navegar al nuevo paso
};

const removeStep = (index: number) => {
  if (customSteps.value.length <= 1) return;
  
  customSteps.value.splice(index, 1);
  
  // Ajustar el paso activo si es necesario
  if (pasoActivo.value >= customSteps.value.length) {
    pasoActivo.value = customSteps.value.length - 1;
  }
};

const moveStepUp = (index: number) => {
  if (index > 0) {
    const step = customSteps.value[index];
    customSteps.value.splice(index, 1);
    customSteps.value.splice(index - 1, 0, step);
    pasoActivo.value = index - 1;
  }
};

const moveStepDown = (index: number) => {
  if (index < customSteps.value.length - 1) {
    const step = customSteps.value[index];
    customSteps.value.splice(index, 1);
    customSteps.value.splice(index + 1, 0, step);
    pasoActivo.value = index + 1;
  }
};

// Watcher para asegurar que pasoActivo sea válido
watch(customSteps, (newSteps) => {
  if (pasoActivo.value >= newSteps.length) {
    pasoActivo.value = Math.max(0, newSteps.length - 1);
  }
}, { deep: true });



const cargarDocumentosTipos = async () => {
  try {
    console.log('🔄 Cargando tipos de documento...');
    
    const response = await $fetch('/api/secretaria/documentos-tipos?activo=true');
    
    if (response.success && Array.isArray(response.data)) {
      documentosTipos.value = response.data.map((doc: any) => ({
        id: doc.id,
        name: doc.name || doc.nombre,
        description: doc.description || doc.descripcion,
        icon: doc.icon || doc.icono || '📄'
      }));
      
      console.log('✅ Tipos de documento cargados:', documentosTipos.value);
    } else {
      console.warn('⚠️ No se pudieron cargar tipos de documento');
      documentosTipos.value = [];
    }
  } catch (err) {
    console.error('❌ Error cargando tipos de documento:', err);
    documentosTipos.value = [];
  }
};

// Función para obtener documento_tipo_id basado en el template seleccionado
const obtenerDocumentoTipoId = (): number | null => {
  if (!selectedTemplate.value) return null;
  
  // Mapear templates a tipos de documento (ajusta según tu lógica de negocio)
  const mapeoTemplates: { [key: number]: string } = {
    1: 'ingreso_hermano',
    2: 'compra_equipos', 
    3: 'organizacion_evento',
    9999: 'proceso_personalizado'
  };
  
  const templateKey = mapeoTemplates[selectedTemplate.value.id];
  
  if (templateKey) {
    const documentoTipo = documentosTipos.value.find(doc => 
      doc.name.toLowerCase().includes(templateKey) ||
      doc.description.toLowerCase().includes(templateKey)
    );
    
    if (documentoTipo) {
      console.log('📄 Documento tipo encontrado:', documentoTipo);
      return documentoTipo.id;
    }
  }
  
  // Si no encuentra uno específico, usar el primero disponible
  if (documentosTipos.value.length > 0) {
    console.log('📄 Usando primer tipo de documento disponible:', documentosTipos.value[0]);
    return documentosTipos.value[0].id;
  }
  
  console.warn('⚠️ No hay tipos de documento disponibles');
  return null;
};

// Función para cargar plantillas desde la BD
const cargarPlantillas = async () => {
  try {
    console.log('🔄 Iniciando carga de plantillas...');
    
    const flujos = await obtenerFlujosActivos();
    
    console.log('📦 Flujos recibidos:', flujos);
    console.log('🔍 Tipo de flujos:', typeof flujos);
    console.log('🔍 Es array?', Array.isArray(flujos));
    
    // Validación robusta
    if (!flujos || !Array.isArray(flujos)) {
      console.warn('⚠️ No se recibió un array válido de flujos:', flujos);
      processTemplates.value = [];
      return;
    }
    
    if (flujos.length === 0) {
      console.log('ℹ️ No hay flujos activos en la BD');
      processTemplates.value = [];
    } else {
      // Mapear los flujos con validación
      processTemplates.value = flujos.map((flujo, index) => {
        console.log(`🔍 Procesando flujo ${index}:`, flujo);
        
        return {
          id: flujo.id || index + 1,
          name: flujo.name || flujo.nombre || `Flujo ${index + 1}`,
          description: flujo.description || flujo.descripcion || 'Sin descripción',
          icon: flujo.icon || flujo.icono || '📋',
          duration: `${flujo.pasos_cantidad || flujo.pasos?.length || 0} pasos`,
          category: 'administrativo',
          steps: Array.isArray(flujo.pasos) && flujo.pasos.length > 0
            ? flujo.pasos.map((paso: any, pasoIndex: number) => ({
                name: paso.name || `Paso ${pasoIndex + 1}`,
                role: paso.role || 'solicitante',
                duration: paso.dias_estimados || 2
              }))
            : [
                { name: 'Paso inicial', role: 'solicitante', duration: 2 },
                { name: 'Revisión', role: 'secretaria', duration: 3 }
              ]
        };
      });
      
      console.log('✅ Plantillas mapeadas exitosamente:', processTemplates.value);
    }

  } catch (err) {
    console.error('❌ Error cargando plantillas:', err);
    // Asegurar que siempre haya al menos el proceso personalizado
    processTemplates.value = [{
      id: 9999,
      name: 'Proceso Personalizado',
      description: 'Crea un flujo completamente personalizado según tus necesidades',
      icon: '⚙️',
      duration: 'Personalizado',
      category: 'administrativo',
      steps: [
        { name: 'Paso Inicial', role: 'solicitante', duration: 2 }
      ]
    }];
  }
};

// Computed - CORREGIDO (sin duplicados)
const loading = computed(() => loadingFlujos.value || loadingDocumentos.value)
const error = computed(() => errorFlujos.value || errorDocumentos.value)

const canProceedToNextStep = computed(() => {
  switch (currentStep.value) {
    case 1:
      return !!selectedTemplate.value;
    case 2:
      return customSteps.value.length > 0;
    case 3:
      return !!processForm.value.name?.trim() && !!processForm.value.description?.trim();
    default:
      return true;
  }
});

const canCreateProcess = computed(() => {
  return canProceedToNextStep.value && currentStep.value === 4;
});

const estimatedDuration = computed(() => {
  if (!customSteps.value.length) return 0;
  return customSteps.value.reduce((total, step) => total + (step.duration || 3), 0);
});

// Methods
const selectTemplate = (template: ProcessTemplate) => {
  selectedTemplate.value = template;
  console.log('📄 Plantilla seleccionada:', selectedTemplate.value);
  customSteps.value = JSON.parse(JSON.stringify(template.steps));
  console.log('🛠️ Pasos iniciales cargados:', customSteps.value);
  
  // Configurar documentos requeridos por defecto según el tipo
  requiredDocuments.value = getDefaultDocuments(template.id);
};

const getDefaultDocuments = (templateId: number): RequiredDocument[] => {
  const documents: { [key: number]: RequiredDocument[] } = {
    1: [
      { name: 'DNI escaneado', mandatory: true },
      { name: 'Foto tamaño carnet', mandatory: true },
      { name: 'Ficha de solicitud', mandatory: true },
      { name: 'Carta de recomendación', mandatory: false }
    ],
    2: [
      { name: 'Cotización 1', mandatory: true },
      { name: 'Cotización 2', mandatory: true },
      { name: 'Cotización 3', mandatory: false },
      { name: 'Especificaciones técnicas', mandatory: true }
    ],
    3: [
      { name: 'Planificación del evento', mandatory: true },
      { name: 'Presupuesto detallado', mandatory: true },
      { name: 'Lista de invitados', mandatory: false }
    ]
  };
  
  return documents[templateId] || [{ name: 'Documento principal', mandatory: true }];
};

// Métodos nuevos para el Paso 2
const agregarDocumentoAPaso = (stepIndex: number) => {
  const step = customSteps.value[stepIndex];
  const documento = step.documentoSeleccionado;
  
  if (!documento) return;
  
  // Inicializar array de documentos si no existe
  if (!step.documentos) {
    step.documentos = [];
  }
  
  // Verificar si ya existe
  const existe = step.documentos.some(doc => doc.id === documento.id);
  if (existe) {
    alert('Este documento ya está asignado al paso');
    step.documentoSeleccionado = null;
    return;
  }
  
  // Agregar documento al paso
  step.documentos.push({
    id: documento.id,
    nombre: documento.nombre,
    descripcion: documento.descripcion,
    obligatorio: true, // Por defecto obligatorio
    tipo_archivo: documento.tipo_archivo || 'pdf,jpg,png',
    tamano_maximo: documento.tamano_maximo || 10240
  });
  
  // Limpiar selección
  step.documentoSeleccionado = null;
};

const removerDocumentoDePaso = (stepIndex: number, docIndex: number) => {
  const step = customSteps.value[stepIndex];
  if (step.documentos) {
    step.documentos.splice(docIndex, 1);
  }
};

// Cargar documentos disponibles del sistema
// Cargar documentos disponibles del sistema - VERSIÓN CORREGIDA
const cargarDocumentosDisponibles = async () => {
  try {
    console.log('🔄 Cargando documentos disponibles...');
    
    const response = await $fetch('/api/secretaria/documentos-tipos?activo=true&incluir_anexos=true');
    
    console.log('📄 Respuesta documentos-tipos:', response);
    
    if (response.success && Array.isArray(response.data)) {
      // EXTRAER ANEXOS de cada tipo de documento
      documentosTiposDisponibles.value = response.data.flatMap((docTipo: any) => {
        const anexos = docTipo.anexos || docTipo.attachments || [];
        console.log(`📋 Tipo documento "${docTipo.nombre}" tiene ${anexos.length} anexos:`, anexos);
        
        return anexos.map((anexo: any) => ({
          id: anexo.id,
          nombre: anexo.nombre || anexo.name,
          descripcion: anexo.descripcion || anexo.description || '',
          tipo_archivo: anexo.tipo_archivo || anexo.tipo_archivo || 'pdf,jpg,png',
          tamano_maximo: anexo.tamano_maximo || anexo.tamano_maximo || 10240,
          documento_tipo: docTipo.nombre,
          obligatorio: anexo.obligatorio || anexo.mandatory || false
        }));
      });
      
      console.log('✅ Documentos disponibles cargados:', documentosTiposDisponibles.value);
    } else {
      console.warn('⚠️ No se pudieron cargar documentos disponibles, respuesta:', response);
      documentosTiposDisponibles.value = [];
    }
  } catch (err) {
    console.error('❌ Error cargando documentos disponibles:', err);
    // En caso de error, crear algunos documentos de ejemplo para testing
    documentosTiposDisponibles.value = [
      {
        id: 'doc-1',
        nombre: 'DNI Escaneado',
        descripcion: 'Documento Nacional de Identidad por ambos lados',
        tipo_archivo: 'pdf,jpg,png',
        tamano_maximo: 5120,
        documento_tipo: 'Identificación',
        obligatorio: true
      },
      {
        id: 'doc-2', 
        nombre: 'Foto Carnet',
        descripcion: 'Foto tamaño carnet fondo blanco',
        tipo_archivo: 'jpg,png',
        tamano_maximo: 2048,
        documento_tipo: 'Identificación',
        obligatorio: true
      },
      {
        id: 'doc-3',
        nombre: 'Carta de Recomendación',
        descripcion: 'Carta de recomendación de hermano patrocinador',
        tipo_archivo: 'pdf,doc,docx',
        tamano_maximo: 10240,
        documento_tipo: 'Referencias',
        obligatorio: false
      }
    ];
    console.log('📄 Usando documentos de ejemplo:', documentosTiposDisponibles.value);
  }
};


const addDocument = () => {
  requiredDocuments.value.push({
    name: 'Nuevo documento',
    mandatory: true
  });
};

const removeDocument = (index: number) => {
  requiredDocuments.value.splice(index, 1);
};

const nextStep = () => {
  if (canProceedToNextStep.value && currentStep.value < 4) {
    currentStep.value++;
  }
};

const previousStep = () => {
  if (currentStep.value > 1) {
    currentStep.value--;
  }
};

const createProcess = async () => {
  if (!canCreateProcess.value || isCreating.value) return;

  isCreating.value = true;
  console.log('Iniciando creación de proceso...', processForm.value, customSteps.value, requiredDocuments.value);
  
  try {
    // Obtener documento_tipo_id
    const documentoTipoId = obtenerDocumentoTipoId();
    
    if (!documentoTipoId) {
      throw new Error('No se pudo determinar el tipo de documento para este proceso');
    }

    // Preparar datos del documento CORREGIDOS
    const documentoData = {
      flujo_tipo_id: selectedTemplate.value?.id,
      documento_tipo_id: documentoTipoId, // ← ESTE ES EL CAMPO REQUERIDO
      titulo: processForm.value.name,
      descripcion: processForm.value.description,
      prioridad: processForm.value.priority,
      estado: 'borrador',
      paso_actual: 1,
      datos_formulario: {
        ...processForm.value.specificData,
        observations: processForm.value.observations,
        category: processForm.value.category,
        customSteps: customSteps.value,
        requiredDocuments: requiredDocuments.value
      },
      aprobadores: customSteps.value
        .filter(step => step.role && step.role !== 'solicitante')
        .map((step, index) => ({
          orden: index + 1,
          rol: step.role,
          nombre_paso: step.name
        }))
    }

    console.log('📤 Creando documento con datos:', documentoData);

    // Crear documento en la base de datos
    const nuevoDocumento = await crearDocumento(documentoData);

    console.log('✅ Documento creado exitosamente:', nuevoDocumento);

    // Mostrar éxito y redirigir
    alert('✅ Proceso creado exitosamente');
    navigateTo(`/secretaria/activos/${nuevoDocumento.id}`);

  } catch (error) {
    console.error('❌ Error al crear proceso:', error);
    
    // Mensaje de error más específico
    let mensajeError = 'Error al crear el proceso. Por favor, intenta nuevamente.';
    
    if (error.message?.includes('tipo de documento')) {
      mensajeError = 'Error: No se pudo determinar el tipo de documento. Contacta al administrador.';
    } else if (error.message?.includes('documento_tipo_id')) {
      mensajeError = 'Error: Falta información del tipo de documento. Contacta al administrador.';
    }
    
    alert(`❌ ${mensajeError}`);
  } finally {
    isCreating.value = false;
  }
};

// Watchers
watch(selectedTemplate, (newTemplate) => {
  if (newTemplate) {
    // Auto-completar nombre si está vacío
    if (!processForm.value.name.trim()) {
      processForm.value.name = `Nuevo ${newTemplate.name}`;
    }
  }
});
</script>

<style scoped>
/* Estilos personalizados para mejoras visuales */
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

/* Mejoras de hover para elementos interactivos */
.group:hover .group-hover\:scale-110 {
  transform: scale(1.1);
}

/* Transiciones suaves */
.transition-all {
  transition: all 0.3s ease;
}
</style>