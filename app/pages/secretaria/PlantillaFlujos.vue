<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white border-b border-gray-200 shadow-sm">
      <div class="px-6 py-4">
        <div class="flex justify-between items-center">
          <div>
            <!-- Breadcrumbs -->
            <nav class="flex mb-2" aria-label="Breadcrumb">
              <ol class="flex items-center space-x-2 text-sm">
                <li>
                  <a href="/secretaria" class="text-purple-600 hover:text-purple-800 flex items-center gap-1">
                    <i class="pi pi-home"></i>
                    <span>Dashboard</span>
                  </a>
                </li>
                <li>
                  <i class="pi pi-chevron-right text-gray-300 mx-2"></i>
                </li>
            
              </ol>
            </nav>
            <h1 class="text-2xl font-bold text-gray-800 flex items-center gap-3">
              <i class="pi pi-cog text-purple-600"></i>
              Configuración del Sistema
            </h1>
            <p class="text-gray-600">Administre los flujos de trabajo, documentos y configuraciones generales del sistema</p>
          </div>
          <div class="flex items-center gap-3">
            <div class="text-sm text-gray-500">
              Última actualización: {{ lastUpdate }}
            </div>
            <button 
              @click="saveAllChanges"
              :disabled="!hasChanges"
              :class="[
                'px-4 py-2 rounded-lg font-medium transition-all duration-200 flex items-center gap-2',
                hasChanges 
                  ? 'bg-purple-600 hover:bg-purple-700 text-white shadow-md' 
                  : 'bg-gray-300 text-gray-500 cursor-not-allowed'
              ]"
            >
              <i class="pi pi-save"></i>
              <span>{{ hasChanges ? 'Guardar Cambios' : 'Sin Cambios' }}</span>
            </button>
          </div>
        </div>
      </div>
    </div>

    <div class="flex">
      <!-- Main Content -->
      <div class="flex-1 p-6">
        <!-- Loading State -->
        <div v-if="loading" class="flex items-center justify-center py-12">
          <div class="text-center">
            <i class="pi pi-spin pi-spinner text-4xl text-purple-600 mb-4"></i>
            <p class="text-gray-600">Cargando datos...</p>
          </div>
        </div>

        <!-- Error State -->
        <div v-else-if="error" class="mb-6 p-4 bg-red-50 border border-red-200 rounded-lg flex items-center gap-3">
          <i class="pi pi-exclamation-triangle text-red-500 text-lg"></i>
          <span class="text-red-700">{{ error.message || 'Error cargando datos del sistema' }}</span>
          <button @click="cargarDatos" class="ml-auto text-red-600 hover:text-red-800">
            <i class="pi pi-refresh"></i> Reintentar
          </button>
        </div>

        <div v-else class="max-w-6xl mx-auto">
          <!-- Alertas -->
          <div 
            v-if="saveSuccess"
            class="mb-6 p-4 bg-green-50 border border-green-200 rounded-lg flex items-center gap-3 animate-fade-in"
          >
            <i class="pi pi-check-circle text-green-500 text-lg"></i>
            <span class="text-green-700">Configuración guardada exitosamente</span>
            <button @click="saveSuccess = false" class="ml-auto text-green-600 hover:text-green-800">
              <i class="pi pi-times"></i>
            </button>
          </div>

          <!-- Tabs Mejoradas -->
          <div class="mb-8">
            <div class="border-b border-gray-200">
              <nav class="flex space-x-8">
                <button 
                  v-for="tab in tabs" 
                  :key="tab.id"
                  @click="activeTab = tab.id"
                  :class="[
                    'py-4 px-1 border-b-2 font-medium text-sm transition-colors relative flex items-center gap-2',
                    activeTab === tab.id
                      ? 'border-purple-600 text-purple-600' 
                      : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
                  ]"
                >
                  <i :class="tab.icon"></i>
                  <span>{{ tab.name }}</span>
                  <span 
                    v-if="tab.hasChanges" 
                    class="absolute -top-1 -right-2 w-2 h-2 bg-purple-500 rounded-full"
                  ></span>
                </button>
              </nav>
            </div>
          </div>

          <!-- Tipos de Flujo Mejorado -->
          <div v-if="activeTab === 'flows'" class="space-y-6">
            <!-- Encabezado y Estadísticas -->
            <div class="flex justify-between items-center">
              <div>
                <h3 class="text-lg font-semibold text-gray-800 flex items-center gap-2">
                  <i class="pi pi-sitemap text-purple-600"></i>
                  TIPOS DE FLUJO
                </h3>
                <p class="text-gray-600 text-sm">Configure los procesos de trabajo de la hermandad</p>
              </div>
              <button 
                @click="showFlowModal = true" 
                class="bg-purple-600 hover:bg-purple-700 text-white px-4 py-2 rounded-lg flex items-center gap-2 transition-colors shadow-md hover-lift"
              >
                <i class="pi pi-plus"></i>
                <span>Nuevo Tipo de Flujo</span>
              </button>
            </div>

            <!-- Estadísticas Rápidas -->
            <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Total Flujos</p>
                    <p class="text-2xl font-bold text-gray-800">{{ flowTypes.length }}</p>
                  </div>
                  <div class="w-10 h-10 bg-purple-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-sitemap text-purple-600"></i>
                  </div>
                </div>
              </div>
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Activos</p>
                    <p class="text-2xl font-bold text-green-600">{{ activeFlowsCount }}</p>
                  </div>
                  <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-check-circle text-green-600"></i>
                  </div>
                </div>
              </div>
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Inactivos</p>
                    <p class="text-2xl font-bold text-gray-400">{{ inactiveFlowsCount }}</p>
                  </div>
                  <div class="w-10 h-10 bg-gray-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-pause text-gray-400"></i>
                  </div>
                </div>
              </div>
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Documentos Totales</p>
                    <p class="text-2xl font-bold text-blue-600">{{ totalDocuments }}</p>
                  </div>
                  <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-file text-blue-600"></i>
                  </div>
                </div>
              </div>
            </div>

            <!-- Grid de Flujos -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
              <div 
                v-for="flow in flowTypes" 
                :key="flow.id"
                :class="[
                  'rounded-xl border p-6 transition-all duration-200 hover-lift cursor-pointer',
                  flow.active 
                    ? 'border-green-200 bg-white hover:shadow-lg' 
                    : 'border-gray-200 bg-gray-50 hover:shadow-md'
                ]"
                @click="editFlow(flow)"
              >
                <div class="flex justify-between items-start mb-4">
                  <div class="flex-1">
                    <div class="flex items-center gap-2 mb-2">
                      <span class="text-xl">{{ flow.icon }}</span>
                      <h4 class="text-lg font-semibold text-gray-800">{{ flow.name }}</h4>
                      <span 
                        v-if="flow.active"
                        class="px-2 py-1 bg-green-100 text-green-800 text-xs rounded-full font-medium"
                      >
                        Activo
                      </span>
                      <span 
                        v-else
                        class="px-2 py-1 bg-gray-100 text-gray-600 text-xs rounded-full font-medium"
                      >
                        Inactivo
                      </span>
                    </div>
                    <p class="text-gray-600 text-sm">{{ flow.description }}</p>
                  </div>
                  <div class="flex gap-1" @click.stop>
                    <button 
                      @click="editFlow(flow)" 
                      class="text-purple-600 hover:text-purple-800 p-1 rounded hover:bg-purple-50 transition-colors"
                      title="Editar flujo"
                    >
                      <i class="pi pi-pencil"></i>
                    </button>
                    <button 
                      @click="toggleFlowStatus(flow)" 
                      :class="[
                        'p-1 rounded transition-colors',
                        flow.active 
                          ? 'text-orange-600 hover:text-orange-800 hover:bg-orange-50' 
                          : 'text-green-600 hover:text-green-800 hover:bg-green-50'
                      ]"
                      :title="flow.active ? 'Desactivar flujo' : 'Activar flujo'"
                    >
                      <i :class="flow.active ? 'pi pi-pause' : 'pi pi-play'"></i>
                    </button>
                    <button 
                      @click="deleteFlow(flow.id)" 
                      class="text-red-600 hover:text-red-800 p-1 rounded hover:bg-red-50 transition-colors"
                      title="Eliminar flujo"
                    >Eliminar
                      <i class="pi pi-trash"></i>
                    </button>
                  </div>
                </div>
                
                <div class="space-y-2 text-sm text-gray-600 mb-4">
                  <div class="flex justify-between">
                    <span class="flex items-center gap-1">
                      <i class="pi pi-file text-gray-400"></i>
                      Documentos:
                    </span>
                    <span class="font-medium">{{ flow.documents.length }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="flex items-center gap-1">
                      <i class="pi pi-users text-gray-400"></i>
                      Aprobación:
                    </span>
                    <span class="font-medium">{{ flow.approval.join(' + ') }}</span>
                  </div>
                </div>

                <div class="pt-4 border-t border-gray-200">
                  <h5 class="text-sm font-medium text-gray-700 mb-3 flex items-center gap-2">
                    <i class="pi pi-list text-gray-400"></i>
                    Secuencia del Proceso
                  </h5>
                  <div class="space-y-2">
                    <div 
                      v-for="(step, index) in flow.sequence" 
                      :key="index"
                      class="flex items-center gap-3 text-sm"
                    >
                      <span 
                        :class="[
                          'w-6 h-6 rounded-full text-xs flex items-center justify-center font-medium flex-shrink-0',
                          getRoleColor(step.role)
                        ]"
                      >
                        {{ index + 1 }}
                      </span>
                      <div class="flex-1 min-w-0">
                        <p class="text-gray-800 font-medium truncate">{{ step.name }}</p>
                        <p class="text-xs text-gray-500">{{ step.role }}</p>
                      </div>
                      <span 
                        class="text-xs px-2 py-1 rounded-full flex-shrink-0"
                        :class="getRoleBadgeClass(step.role)"
                      >
                        {{ step.role }}
                      </span>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Estado vacío -->
            <div 
              v-if="flowTypes.length === 0"
              class="text-center py-12 bg-white rounded-xl border border-gray-200"
            >
              <i class="pi pi-sitemap text-4xl text-gray-300 mb-4"></i>
              <h3 class="text-lg font-medium text-gray-700 mb-2">No hay tipos de flujo configurados</h3>
              <p class="text-gray-500 mb-4">Comience creando su primer flujo de trabajo</p>
              <button 
                @click="showFlowModal = true" 
                class="bg-purple-600 hover:bg-purple-700 text-white px-4 py-2 rounded-lg inline-flex items-center gap-2 hover-lift"
              >
                <i class="pi pi-plus"></i>
                <span>Crear Primer Flujo</span>
              </button>
            </div>
          </div>

          <!-- Tipos de Documento COMPLETO -->
          <div v-if="activeTab === 'documents'" class="space-y-6">
            <div class="flex justify-between items-center">
              <div>
                <h3 class="text-lg font-semibold text-gray-800 flex items-center gap-2">
                  <i class="pi pi-file text-blue-600"></i>
                  TIPOS DE DOCUMENTO
                </h3>
                <p class="text-gray-600 text-sm">Gestione los formatos de documentos del sistema</p>
              </div>
              <button 
                @click="showDocumentModal = true" 
                class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg flex items-center gap-2 transition-colors shadow-md hover-lift"
              >
                <i class="pi pi-plus"></i>
                <span>Nuevo Tipo de Documento</span>
              </button>
            </div>

            <!-- Estadísticas Documentos -->
            <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Total Documentos</p>
                    <p class="text-2xl font-bold text-gray-800">{{ documentTypes.length }}</p>
                  </div>
                  <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-file text-blue-600"></i>
                  </div>
                </div>
              </div>
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Con Anexos</p>
                    <p class="text-2xl font-bold text-green-600">{{ documentsWithAttachments }}</p>
                  </div>
                  <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-paperclip text-green-600"></i>
                  </div>
                </div>
              </div>
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Campos Personalizados</p>
                    <p class="text-2xl font-bold text-purple-600">{{ totalCustomFields }}</p>
                  </div>
                  <div class="w-10 h-10 bg-purple-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-tag text-purple-600"></i>
                  </div>
                </div>
              </div>
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Por Flujo</p>
                    <p class="text-2xl font-bold text-orange-600">{{ uniqueFlowsWithDocuments }}</p>
                  </div>
                  <div class="w-10 h-10 bg-orange-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-sitemap text-orange-600"></i>
                  </div>
                </div>
              </div>
            </div>

            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
              <div 
                v-for="doc in documentTypes" 
                :key="doc.id"
                class="bg-white rounded-xl border border-gray-200 p-6 hover:shadow-lg transition-all duration-200 hover-lift cursor-pointer"
                @click="editDocument(doc)"
              >
                <div class="flex justify-between items-start mb-4">
                  <div class="flex-1">
                    <div class="flex items-center gap-2 mb-2">
                      <span class="text-xl">{{ doc.icon }}</span>
                      <h4 class="text-lg font-semibold text-gray-800">{{ doc.name }}</h4>
                    </div>
                    <p class="text-gray-600 text-sm">{{ doc.description }}</p>
                  </div>
                  <div class="flex gap-1" @click.stop>
                    <button 
                      @click="editDocument(doc)" 
                      class="text-blue-600 hover:text-blue-800 p-1 rounded hover:bg-blue-50 transition-colors"
                      title="Editar documento"
                    >
                      <i class="pi pi-pencil"></i>
                    </button>
                    <button 
                      @click="deleteDocument(doc.id)" 
                      class="text-red-600 hover:text-red-800 p-1 rounded hover:bg-red-50 transition-colors"
                      title="Eliminar documento"
                    > eliminar
                      <i class="pi pi-trash"></i>
                    </button>
                  </div>
                </div>

                <div class="space-y-4">
                  <div>
                    <span class="text-sm font-medium text-gray-700 flex items-center gap-1 mb-2">
                      <i class="pi pi-sitemap"></i>
                      Flujo Asociado
                    </span>
                    <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-purple-100 text-purple-800">
                      {{ doc.flowType }}
                    </span>
                  </div>
                  
                  <div>
                    <span class="text-sm font-medium text-gray-700 flex items-center gap-1 mb-2">
                      <i class="pi pi-paperclip"></i>
                      Anexos Requeridos
                    </span>
                    <div class="space-y-2">
                      <div 
                        v-for="attachment in doc.anexos_configuracion" 
                        :key="attachment.id"
                        class="flex items-center justify-between text-sm"
                      >
                        <div class="flex items-center gap-2">
                          <span class="w-2 h-2 rounded-full" :class="attachment.required ? 'bg-red-500' : 'bg-gray-400'"></span>
                          <span>{{ attachment.name }}</span>
                        </div>
                        <span :class="[
                          'text-xs px-2 py-1 rounded',
                          attachment.required ? 'bg-red-100 text-red-800' : 'bg-gray-100 text-gray-600'
                        ]">
                          {{ attachment.required ? 'Requerido' : 'Opcional' }}
                        </span>
                      </div>
                    </div>
                  </div>

                  <div>
                    <span class="text-sm font-medium text-gray-700 flex items-center gap-1 mb-2">
                      <i class="pi pi-tags"></i>
                      Campos Definidos
                    </span>
                    <div class="flex flex-wrap gap-1">
                      <span 
                        v-for="field in doc.fields" 
                        :key="field"
                        class="inline-block bg-blue-100 text-blue-800 text-xs px-2 py-1 rounded"
                      >
                        {{ field }}
                      </span>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Estado vacío documentos -->
            <div 
              v-if="documentTypes.length === 0"
              class="text-center py-12 bg-white rounded-xl border border-gray-200"
            >
              <i class="pi pi-file text-4xl text-gray-300 mb-4"></i>
              <h3 class="text-lg font-medium text-gray-700 mb-2">No hay tipos de documento configurados</h3>
              <p class="text-gray-500 mb-4">Comience creando su primer tipo de documento</p>
              <button 
                @click="showDocumentModal = true" 
                class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg inline-flex items-center gap-2 hover-lift"
              >
                <i class="pi pi-plus"></i>
                <span>Crear Primer Documento</span>
              </button>
            </div>
          </div>

          <!-- Campos Personalizados COMPLETO -->
          <div v-if="activeTab === 'fields'" class="space-y-6">
            <div class="flex justify-between items-center">
              <div>
                <h3 class="text-lg font-semibold text-gray-800 flex items-center gap-2">
                  <i class="pi pi-tags text-green-600"></i>
                  CAMPOS PERSONALIZADOS
                </h3>
                <p class="text-gray-600 text-sm">Administre los campos personalizados del sistema</p>
              </div>
              <button 
                @click="showFieldModal = true" 
                class="bg-green-600 hover:bg-green-700 text-white px-4 py-2 rounded-lg flex items-center gap-2 transition-colors shadow-md hover-lift"
              >
                <i class="pi pi-plus"></i>
                <span>Nuevo Campo</span>
              </button>
            </div>

            <!-- Estadísticas Campos -->
            <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Total Campos</p>
                    <p class="text-2xl font-bold text-gray-800">{{ customFields.length }}</p>
                  </div>
                  <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-tags text-green-600"></i>
                  </div>
                </div>
              </div>
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Campos Requeridos</p>
                    <p class="text-2xl font-bold text-red-600">{{ requiredFieldsCount }}</p>
                  </div>
                  <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-asterisk text-red-600"></i>
                  </div>
                </div>
              </div>
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Tipos Diferentes</p>
                    <p class="text-2xl font-bold text-purple-600">{{ uniqueFieldTypes.length }}</p>
                  </div>
                  <div class="w-10 h-10 bg-purple-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-list text-purple-600"></i>
                  </div>
                </div>
              </div>
              <div class="bg-white rounded-lg border border-gray-200 p-4 hover-lift">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-sm text-gray-600">Más Usado</p>
                    <p class="text-2xl font-bold text-blue-600">{{ mostUsedField }}</p>
                  </div>
                  <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
                    <i class="pi pi-star text-blue-600"></i>
                  </div>
                </div>
              </div>
            </div>

            <div class="bg-white rounded-xl border border-gray-200 overflow-hidden">
              <table class="min-w-full divide-y divide-gray-200">
                <thead class="bg-gray-50">
                  <tr>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Nombre del Campo
                    </th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Tipo
                    </th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Requerido
                    </th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Documentos
                    </th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Acciones
                    </th>
                  </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                  <tr 
                    v-for="field in customFields" 
                    :key="field.id"
                    class="hover:bg-gray-50 transition-colors cursor-pointer"
                    @click="editField(field)"
                  >
                    <td class="px-6 py-4 whitespace-nowrap">
                      <div class="flex items-center gap-3">
                        <div class="w-8 h-8 bg-green-100 rounded-lg flex items-center justify-center">
                          <i class="pi pi-tag text-green-600 text-sm"></i>
                        </div>
                        <div>
                          <div class="text-sm font-medium text-gray-900">{{ field.name }}</div>
                          <div class="text-sm text-gray-500">{{ field.label }}</div>
                        </div>
                      </div>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap">
                      <span :class="[
                        'inline-flex items-center px-3 py-1 rounded-full text-xs font-medium',
                        getFieldTypeClass(field.type)
                      ]">
                        <i :class="getFieldTypeIcon(field.type)" class="mr-1"></i>
                        {{ field.type }}
                      </span>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap">
                      <span v-if="field.required" class="inline-flex items-center px-3 py-1 rounded-full text-xs font-medium bg-red-100 text-red-800">
                        <i class="pi pi-asterisk mr-1"></i>
                        Sí
                      </span>
                      <span v-else class="inline-flex items-center px-3 py-1 rounded-full text-xs font-medium bg-gray-100 text-gray-600">
                        No
                      </span>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap">
                      <div class="text-sm text-gray-900">{{ field.usedIn.length }}</div>
                      <div class="text-xs text-gray-500">
                        {{ field.usedIn.slice(0, 2).join(', ') }}{{ field.usedIn.length > 2 ? '...' : '' }}
                      </div>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm font-medium" @click.stop>
                      <button @click="editField(field)" class="text-green-600 hover:text-green-900 mr-3">Editar</button>
                      <button @click="deleteField(field.id)" class="text-red-600 hover:text-red-900">Eliminar</button>
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>

            <!-- Estado vacío campos -->
            <div 
              v-if="customFields.length === 0"
              class="text-center py-12 bg-white rounded-xl border border-gray-200"
            >
              <i class="pi pi-tags text-4xl text-gray-300 mb-4"></i>
              <h3 class="text-lg font-medium text-gray-700 mb-2">No hay campos personalizados</h3>
              <p class="text-gray-500 mb-4">Comience creando su primer campo personalizado</p>
              <button 
                @click="showFieldModal = true" 
                class="bg-green-600 hover:bg-green-700 text-white px-4 py-2 rounded-lg inline-flex items-center gap-2 hover-lift"
              >
                <i class="pi pi-plus"></i>
                <span>Crear Primer Campo</span>
              </button>
            </div>
          </div>
        </div> <!-- Cierra v-else -->
      </div> <!-- Cierra flex-1 p-6 -->
    </div> <!-- Cierra flex principal -->

    <!-- Modal para Tipo de Flujo -->
    <FlowModal 
      :show="showFlowModal"
      :editingFlow="editingFlow"
      :flowForm="flowForm"
      :availableRoles="availableRoles"
      :formSubmitted="formSubmitted"
      @close="closeFlowModal"
      @save="saveFlow"
      @add-step="addStep"
      @remove-step="removeStep"
    />

    <!-- Modal para Tipo de Documento -->
    <DocumentModal 
      :show="showDocumentModal"
      :editingDocument="editingDocument"
      :documentForm="documentForm"
      :flowTypes="flowTypes"
      :customFields="customFields"
      :formSubmitted="documentFormSubmitted"
      @close="closeDocumentModal"
      @save="saveDocument"
      @add-attachment="addAttachment"
      @remove-attachment="removeAttachment"
      @add-field="addField"
      @remove-field="removeField"
      @open-field-modal="showFieldModal = true"
    />

    <!-- Modal para Campo Personalizado -->
    <FieldModal 
      :show="showFieldModal"
      :editingField="editingField"
      :fieldForm="fieldForm"
      :documentTypes="documentTypes"
      :formSubmitted="fieldFormSubmitted"
      @close="closeFieldModal"
      @save="saveField"
    />

    <div class="fixed bottom-4 right-4 flex gap-2">
      <button @click="openExampleFlowModal" class="bg-purple-600 text-white p-3 rounded-lg shadow-lg">
        <i class="pi pi-sitemap"></i>
      </button>
      <button @click="openExampleDocumentModal" class="bg-blue-600 text-white p-3 rounded-lg shadow-lg">
        <i class="pi pi-file"></i>
      </button>
      <button @click="openExampleFieldModal" class="bg-green-600 text-white p-3 rounded-lg shadow-lg">
        <i class="pi pi-tag"></i>
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import FlowModal from '~/components/secretaria/Activos/FlowModal.vue'
import DocumentModal from '~/components/secretaria/Activos/DocumentModal.vue'
import FieldModal from '~/components/secretaria/Activos/FieldModal.vue'
// Import toast
import { useToast } from '~/composables/useToast';

import { useSecretariaCampos } from '~/composables/useSecretariaCampos'

const toast = useToast();
// Composables
const { 
  obtenerFlujosActivos, 
  crearFlujo, 
  actualizarFlujo, 
  eliminarFlujo,
  cambiarEstadoFlujo
} = useSecretariaFlujos()

const {
  obtenerDocumentosTipos,
  obtenerDocumentoTipoPorId,
  actualizarDocumentoTipo,
  crearDocumentoTipo, 
  eliminarDocumentoTipo,
} = useSecretariaDocumentosTipos()

const {
  obtenerCampos,
  obtenerCampoPorId,
  crearCampo,
  actualizarCampo,
  eliminarCampo,
  obtenerCamposPorTipo,
} = useSecretariaCampos()

const {
  obtenerConfiguracion,
  actualizarConfiguracion,
  obtenerValorConfiguracion,
  validarConfiguracion,
} = useSecretariaConfiguracion()

const loading = ref (false)
const error = ref (null)

// Estado de las pestañas
const activeTab = ref('flows')
const tabs = [
  { id: 'flows', name: 'Tipos de Flujo', icon: 'pi pi-sitemap', hasChanges: false },
  { id: 'documents', name: 'Tipos de Documento', icon: 'pi pi-file', hasChanges: false },
  { id: 'fields', name: 'Campos Personalizados', icon: 'pi pi-tags', hasChanges: false }
]

// Estados modales
const showFlowModal = ref(false)
const showDocumentModal = ref(false)
const showFieldModal = ref(false)
const editingFlow = ref(null)
const editingDocument = ref(null)
const editingField = ref(null)
const saveSuccess = ref(false)
const formSubmitted = ref(false)
const documentFormSubmitted = ref(false)
const fieldFormSubmitted = ref(false)

// Forms
const flowForm = reactive({
  name: '',
  description: '',
  icon: '',
  active: true,
  sequence: []
})

const documentForm = reactive({
  name: '',
  description: '',
  icon: '',
  flowType: '',
  anexos_configuracion: [],
  fields: []
})

const fieldForm = reactive({
  name: '',
  label: '',
  type: 'text',
  required: false,
  usedIn: []
})

// Datos de ejemplo COMPLETOS según el contrato
const flowTypes = ref([])
const documentTypes = ref([])
const customFields = ref([])

const generalConfig = reactive({
  notifications: {
    email: true,
    reminders: true,
    delays: true
  },
  timeLimits: {
    maxStepTime: 7,
    reminderBeforeDue: 2
  },
  roles: [
    { id: 1, name: 'Mayordomo', description: 'Administrador principal', users: 1 },
    { id: 2, name: 'Secretaria', description: 'Gestión documental', users: 2 },
    { id: 3, name: 'Tesorero', description: 'Gestión financiera', users: 1 },
    { id: 4, name: 'Hermano', description: 'Miembro de la hermandad', users: 150 }
  ],
  reports: {
    autoGenerate: true,
    frequency: 'semanal',
    schedule: '09:00'
  }
})

// En PlantillaFlujos.vue - Corrige estas computed properties
const documentsWithAttachments = computed(() => {
  if (!Array.isArray(documentTypes.value)) return 0
  return documentTypes.value.filter(doc => 
    doc.anexos_configuracion && doc.anexos_configuracion.length > 0
  ).length
})

const totalCustomFields = computed(() => {
  if (!Array.isArray(documentTypes.value)) return 0
  return documentTypes.value.reduce((total, doc) => 
    total + (Array.isArray(doc.fields) ? doc.fields.length : 0), 0
  )
})

const uniqueFlowsWithDocuments = computed(() => {
  if (!Array.isArray(documentTypes.value)) return 0
  return new Set(documentTypes.value.map(doc => doc.flowType).filter(Boolean)).size
})

const requiredFieldsCount = computed(() => {
  if (!Array.isArray(customFields.value)) return 0
  return customFields.value.filter(field => field.required).length
})

const uniqueFieldTypes = computed(() => {
  if (!Array.isArray(customFields.value)) return new Set()
  return new Set(customFields.value.map(field => field.type))
})

const mostUsedField = computed(() => {
  if (!Array.isArray(customFields.value)) return ''
  const usage = {}
  customFields.value.forEach(field => {
    if (field.name && Array.isArray(field.usedIn)) {
      usage[field.name] = field.usedIn.length
    }
  })
  return Object.keys(usage).reduce((a, b) => usage[a] > usage[b] ? a : b, 'Ninguno')
})

// Método de debug completo
const debugEstructuraCompleta = () => {
  if (flowTypes.value.length > 0) {
    const primerFlujoBackend = flowTypes.value[0];
    console.log('=== ESTRUCTURA COMPLETA PRIMER FLUJO ===');
    console.log('ID:', primerFlujoBackend.id);
    console.log('Nombre:', primerFlujoBackend.name);
    console.log('Descripción:', primerFlujoBackend.description);
    console.log('Icono:', primerFlujoBackend.icon);
    console.log('Activo:', primerFlujoBackend.active);
    console.log('Aprobación:', primerFlujoBackend.approval);
    console.log('Documentos:', primerFlujoBackend.documents);
    console.log('Secuencia:', primerFlujoBackend.sequence);
    console.log('=== FIN ESTRUCTURA ===');
  }
}

// Llama esto después de cargarDatos
onMounted(async () => {
  await cargarDatos();
  debugEstructuraCompleta();
});
const isCargandoDatos = ref(false)


// En PlantillaFlujos.vue - Método cargarDatos mejorado
const cargarDatos = async () => {
  if (isCargandoDatos.value) return;
  
  isCargandoDatos.value = true;
  loading.value = true;
  error.value = null;

  try {
    // 1. Cargar flujos CON DATOS REALES
    const flujos = await obtenerFlujosActivos();
    console.log('🔍 FLUJOS CARGADOS - ESTRUCTURA REAL:', flujos);
    
    // Usar EXACTAMENTE lo que viene del backend
    flowTypes.value = flujos.map(flujo => ({
      id: flujo.id,
      icon: flujo.icon || '📋',
      name: flujo.name,
      description: flujo.description,
      approval: flujo.approval || [], // Puede estar vacío
      active: flujo.active === true,
      documents: flujo.documents || [], // Puede estar vacío
      sequence: flujo.sequence || [], // Puede estar vacío - ESTO ES LO IMPORTANTE
      // Mantener campos adicionales para debug
      _debug: {
        tieneSequence: !!flujo.sequence,
        sequenceLength: flujo.sequence?.length || 0,
        tieneAprobadores: flujo.approval?.length > 0
      }
    }));

    // 2. Cargar documentos tipos CON DATOS REALES
    const docs = await obtenerDocumentosTipos();
    console.log('🔍 DOCUMENTOS CARGADOS - ESTRUCTURA REAL:', docs);
    documentTypes.value = docs;

    // 3. Cargar campos personalizados
    const campos = await obtenerCampos();
    console.log('🔍 CAMPOS CARGADOS:', campos.length);
    customFields.value = campos;

  } catch (err) {
    console.error('❌ Error general cargando datos:', err);
    error.value = err;
  } finally {
    loading.value = false;
    isCargandoDatos.value = false;
  }
}

const debugCamposReales = () => {
  if (flujos.length > 0) {
    const primerFlujoOriginal = flujos[0];
    console.log('=== CAMPOS REALES DEL OBJETO FLUJO ===');
    console.log('Todos los campos:', Object.keys(primerFlujoOriginal));
    console.log('Valores importantes:');
    console.log('- nombre:', primerFlujoOriginal.nombre);
    console.log('- name:', primerFlujoOriginal.name); 
    console.log('- descripcion:', primerFlujoOriginal.descripcion);
    console.log('- description:', primerFlujoOriginal.description);
    console.log('- activo:', primerFlujoOriginal.activo);
    console.log('- active:', primerFlujoOriginal.active);
    console.log('- icono:', primerFlujoOriginal.icono);
    console.log('- icon:', primerFlujoOriginal.icon);
    console.log('=== FIN CAMPOS REALES ===');
  }
}
// Computed properties para estadísticas

const inactiveFlowsCount = computed(() => flowTypes.value.filter(flow => !flow.active).length)
const totalUsers = computed(() => generalConfig.roles.reduce((total, role) => total + role.users, 0))
const hasChanges = ref(false)
const activeFlowsCount = computed(() => {
  if (!flowTypes.value) return 0;
  return flowTypes.value.filter(flow => flow && flow.active).length;
});

const totalDocuments = computed(() => {
  if (!flowTypes.value) return 0;
  return flowTypes.value.reduce((total, flow) => {
    return total + (flow && Array.isArray(flow.documents) ? flow.documents.length : 0);
  }, 0);
});


const lastUpdate = computed(() => {
  return new Date().toLocaleDateString('es-ES', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
})

// Métodos de utilidad
const getRoleColor = (role) => {
  const colors = {
    'Mayordomo': 'bg-purple-100 text-purple-600',
    'Secretaria': 'bg-blue-100 text-blue-600',
    'Tesorero': 'bg-green-100 text-green-600',
    'Solicitante': 'bg-orange-100 text-orange-600'
  }
  return colors[role] || 'bg-gray-100 text-gray-600'
}

const getRoleBadgeClass = (role) => {
  const classes = {
    'Mayordomo': 'bg-purple-100 text-purple-800',
    'Secretaria': 'bg-blue-100 text-blue-800',
    'Tesorero': 'bg-green-100 text-green-800',
    'Solicitante': 'bg-orange-100 text-orange-800'
  }
  return classes[role] || 'bg-gray-100 text-gray-600'
}

const getFieldTypeClass = (type) => {
  const classes = {
    'text': 'bg-blue-100 text-blue-800',
    'number': 'bg-green-100 text-green-800',
    'currency': 'bg-yellow-100 text-yellow-800',
    'date': 'bg-purple-100 text-purple-800',
    'select': 'bg-indigo-100 text-indigo-800'
  }
  return classes[type] || 'bg-gray-100 text-gray-600'
}

const getFieldTypeIcon = (type) => {
  const icons = {
    'text': 'pi pi-font',
    'number': 'pi pi-hashtag',
    'currency': 'pi pi-dollar',
    'date': 'pi pi-calendar',
    'select': 'pi pi-list'
  }
  return icons[type] || 'pi pi-tag'
}

const getRoleColorClass = (role) => {
  const classes = {
    'Mayordomo': 'bg-purple-600',
    'Secretaria': 'bg-blue-600',
    'Tesorero': 'bg-green-600',
    'Hermano': 'bg-gray-600'
  }
  return classes[role] || 'bg-gray-600'
}

const getRoleIcon = (role) => {
  const icons = {
    'Mayordomo': 'pi pi-user',
    'Secretaria': 'pi pi-users',
    'Tesorero': 'pi pi-wallet',
    'Hermano': 'pi pi-user'
  }
  return icons[role] || 'pi pi-user'
}

// Métodos para flujos
const editFlow = (flow) => {
  editingFlow.value = flow
  flowForm.name = flow.name || ''
  flowForm.description = flow.description || ''
  flowForm.icon = flow.icon || '📋'
  flowForm.active = flow.active !== undefined ? flow.active : true
  flowForm.sequence = flow.sequence ? [...flow.sequence] : []
  showFlowModal.value = true
}

const toggleFlowStatus = async (flow) => {
  try {
    const nuevoEstado = !flow.active
    await cambiarEstadoFlujo(flow.id, nuevoEstado)
    flow.active = nuevoEstado
    showSaveSuccess()
  } catch (err) {
    console.error('Error cambiando estado del flujo:', err)
    alert('Error al cambiar el estado del flujo')
  }
}

const deleteFlow = async (id) => {
  console.log('🗑️ Intentando eliminar flujo ID:', id)
  
  if (confirm('¿Está seguro de eliminar este flujo? Esta acción eliminará todos los documentos asociados.')) {
    try {
      // Verificar si el flujo existe
      const flujoAEliminar = flowTypes.value.find(f => f.id === id)
      if (!flujoAEliminar) {
        alert('Flujo no encontrado')
        return
      }

      console.log('🔍 Flujo a eliminar:', flujoAEliminar)

      // Verificar si tiene documentos asociados
      if (flujoAEliminar.documents && flujoAEliminar.documents.length > 0) {
        if (!confirm(`Este flujo tiene ${flujoAEliminar.documents.length} documento(s) asociado(s). ¿Desea eliminarlo de todas formas?`)) {
          return
        }
      }

      // Llamar al endpoint de eliminación
      console.log('📡 Llamando API para eliminar flujo...')
      await eliminarFlujo(id)
      
      // Actualizar la lista local
      flowTypes.value = flowTypes.value.filter(flow => flow.id !== id)
      
      showSaveSuccess()
      console.log('✅ Flujo eliminado exitosamente')
      
    } catch (err) {
      console.error('❌ Error eliminando flujo:', err)
      alert('Error al eliminar el flujo: ' + (err.message || 'Error desconocido'))
    }
  }
}

const closeFlowModal = () => {
  showFlowModal.value = false
  editingFlow.value = null
  // Reset más robusto
  flowForm.name = ''
  flowForm.description = ''
  flowForm.icon = '📋'
  flowForm.active = true
  flowForm.sequence = []
}
// En tu PlantillaFlujos.vue - Método saveFlow corregido
const saveFlow = async (flowData) => {
  try {
    console.log('Datos recibidos del modal:', flowData);

    // VALIDACIÓN CRÍTICA
    if (!flowData) {
      console.error('Error: flowData es undefined');
      alert('Error: Datos del flujo no recibidos correctamente');
      return;
    }

    // Validación de campos requeridos
    if (!flowData.name || !flowData.name.trim()) {
      alert('El nombre del flujo es requerido');
      return;
    }

    // Validar secuencia
    if (!flowData.sequence || flowData.sequence.length === 0) {
      alert('Debe agregar al menos un paso a la secuencia');
      return;
    }

    // Preparar payload según la estructura esperada por el backend
    const flujoPayload = {
      nombre: flowData.name.trim(),
      descripcion: flowData.description?.trim() || '',
      icono: flowData.icon || '📋',
      activo: flowData.active ? 1 : 0,
      secuencia_pasos: flowData.sequence.map((step, index) => ({
        orden: index + 1,
        nombre: step.name.trim(),
        rol_responsable: step.role,
        duracion_estimada_dias: step.duracion_estimada_dias || 7
      })),
      documentos_requeridos: [],
      roles_aprobacion: [...new Set(flowData.sequence.map(step => step.role))]
    };

    console.log('Payload a enviar:', flujoPayload);

    let flujoGuardado;

    if (editingFlow.value) {
      // Actualizar flujo existente
      console.log('Actualizando flujo existente:', editingFlow.value.id);
      flujoGuardado = await actualizarFlujo(editingFlow.value.id, flujoPayload);
      console.log('Flujo actualizado:', flujoGuardado);
      
      // CORRECCIÓN: Usar splice para mantener la reactividad
      const index = flowTypes.value.findIndex(f => f.id === editingFlow.value.id);
      if (index !== -1) {
        // Crear NUEVO objeto para forzar la reactividad
        const updatedFlow = {
          id: editingFlow.value.id,
          icon: flujoPayload.icono,
          name: flujoPayload.nombre,
          description: flujoPayload.descripcion,
          approval: flujoPayload.roles_aprobacion,
          active: flujoPayload.activo === 1,
          documents: [],
          sequence: flujoPayload.secuencia_pasos.map(paso => ({
            name: paso.nombre,
            role: paso.rol_responsable,
            duracion_estimada_dias: paso.duracion_estimada_dias
          }))
        };
        
        // Reemplazar el elemento manteniendo la reactividad
        flowTypes.value.splice(index, 1, updatedFlow);
      }
    } else {
      // Crear nuevo flujo
      console.log('Creando nuevo flujo');
      flujoGuardado = await crearFlujo(flujoPayload);
      console.log('Nuevo flujo creado:', flujoGuardado);
      
      // Agregar el nuevo flujo a la lista
      if (flujoGuardado && flujoGuardado.id) {
        flowTypes.value.push({
          id: flujoGuardado.id,
          icon: flujoGuardado.icono || '📋',
          name: flujoGuardado.nombre,
          description: flujoGuardado.descripcion,
          approval: flujoGuardado.roles_aprobacion || [],
          active: flujoGuardado.activo === 1,
          documents: flujoGuardado.documentos_requeridos || [],
          sequence: Array.isArray(flujoGuardado.secuencia_pasos) 
            ? flujoGuardado.secuencia_pasos.map(paso => ({
                name: paso.nombre,
                role: paso.rol_responsable,
                duracion_estimada_dias: paso.duracion_estimada_dias
              }))
            : []
        });
      }
    }
    
    showSaveSuccess();
    closeFlowModal();
  } catch (err) {
    console.error('Error guardando flujo:', err);
    alert('Error al guardar el flujo: ' + (err.message || 'Error desconocido'));
  }
}

// En PlantillaFlujos.vue - método editDocument mejorado
const editDocument = (doc) => {
  console.log('✏️ Editando documento:', doc)
  console.log('📝 Campos del documento a editar:', doc.fields)
  
  editingDocument.value = doc
  
  // ✅ Asegurar que todos los campos existan
  documentForm.name = doc.name || ''
  documentForm.description = doc.description || ''
  documentForm.icon = doc.icon || '📄'
  documentForm.flowType = doc.flowType || ''
  documentForm.anexos_configuracion = Array.isArray(doc.anexos_configuracion) 
    ? doc.anexos_configuracion.map(att => ({
        id: att.id || Date.now(),
        name: att.name || '',
        required: att.required || false,
        descripcion: att.descripcion || ''
      }))
    : []
  documentForm.fields = Array.isArray(doc.fields) 
    ? [...doc.fields] 
    : []
  
  console.log('📋 Formulario preparado:', documentForm)
  showDocumentModal.value = true
}

const deleteDocument = async (id) => {
  console.log('🗑️ Intentando eliminar documento ID:', id)
  
  if (confirm('¿Está seguro de eliminar este tipo de documento? Esta acción no se puede deshacer.')) {
    try {
      // Verificar si el documento existe
      const docAEliminar = documentTypes.value.find(d => d.id === id)
      if (!docAEliminar) {
        alert('Tipo de documento no encontrado')
        return
      }

      console.log('🔍 Documento a eliminar:', docAEliminar)

      // Llamar al endpoint de eliminación
      console.log('📡 Llamando API para eliminar documento...')
      await eliminarDocumentoTipo(id)
      
      // Actualizar la lista local
      documentTypes.value = documentTypes.value.filter(doc => doc.id !== id)
      
      showSaveSuccess()
      console.log('✅ Tipo de documento eliminado exitosamente')
      
    } catch (err) {
      console.error('❌ Error eliminando documento tipo:', err)
      alert('Error al eliminar el tipo de documento: ' + (err.message || 'Error desconocido'))
    }
  }
}

const closeDocumentModal = () => {
  showDocumentModal.value = false
  editingDocument.value = null
  Object.keys(documentForm).forEach(key => {
    if (Array.isArray(documentForm[key])) {
      documentForm[key] = []
    } else {
      documentForm[key] = ''
    }
  })
}

// En PlantillaFlujos.vue - método saveDocument mejorado
const saveDocument = async (docData) => {
  try {
    console.log('💾 Guardando documento - Datos recibidos:', docData)

    // ✅ VALIDACIÓN CRÍTICA
    if (!docData) {
      console.error('❌ Error: docData es undefined')
      alert('Error: No se recibieron datos del formulario')
      return
    }

    // Validar campos requeridos
    if (!docData.name || !docData.name.trim()) {
      alert('El nombre del documento es requerido')
      return
    }

    if (!docData.description || !docData.description.trim()) {
      alert('La descripción es requerida')
      return
    }

    if (!docData.flowType) {
      alert('Debe seleccionar un flujo asociado')
      return
    }

    // ✅ CORREGIDO: Buscar por nombre del flujo
    const flujoSeleccionado = flowTypes.value.find(f => f.name === docData.flowType)
    
    if (!flujoSeleccionado) {
      alert('El flujo seleccionado no existe')
      return
    }

    console.log('✅ Flujo encontrado:', flujoSeleccionado)

    const documentoPayload = {
      codigo: docData.name.toLowerCase().replace(/\s+/g, '_'),
      nombre: docData.name.trim(),
      descripcion: docData.description.trim(),
      icono: docData.icon || '📄',
      flujo_tipo_id: flujoSeleccionado.id, // ✅ Usar ID del flujo
      campos_requeridos: docData.fields || [],
      anexos_configuracion: (docData.anexos_configuracion || []).map(att => ({
        nombre: att.name,
        required: att.required || false
      })),
      activo: true
    }

    console.log('📤 Payload documento:', documentoPayload)

    let resultado
    if (editingDocument.value) {
      console.log('🔄 Actualizando documento existente:', editingDocument.value.id)
      resultado = await actualizarDocumentoTipo(editingDocument.value.id, documentoPayload)
    } else {
      console.log('🆕 Creando nuevo documento', documentoPayload)
      resultado = await crearDocumentoTipo(documentoPayload)
    }
    
    console.log('✅ Resultado guardado:', resultado)
    
    // Recargar datos para sincronizar
    await cargarDatos()
    showSaveSuccess()
    closeDocumentModal()
    
  } catch (err) {
    console.error('❌ Error guardando documento tipo:', err)
    alert('Error al guardar el tipo de documento: ' + (err.message || 'Error desconocido'))
  }
}

// Métodos para campos
const editField = (field) => {
  editingField.value = field
  Object.assign(fieldForm, { ...field })
  showFieldModal.value = true
}

const deleteField = async (id) => {
  if (confirm('¿Está seguro de eliminar este campo?')) {
    try {
      await eliminarCampo(id)
      customFields.value = customFields.value.filter(field => field.id !== id)
      showSaveSuccess()
    } catch (err) {
      console.error('Error eliminando campo:', err)
      alert('Error al eliminar el campo personalizado')
    }
  }
}

const closeFieldModal = () => {
  showFieldModal.value = false
  editingField.value = null
  Object.keys(fieldForm).forEach(key => {
    if (Array.isArray(fieldForm[key])) {
      fieldForm[key] = []
    } else {
      fieldForm[key] = ''
    }
  })
  fieldForm.required = false
  fieldForm.type = 'text'
}

// MÉTODO CRÍTICO - saveField con composables
const saveField = async (fieldData) => {
  try {
    const campoPayload = {
      codigo: fieldData.name,
      nombre: fieldData.name,
      label: fieldData.label,
      tipo: fieldData.type,
      requerido: fieldData.required ? 1 : 0,
      opciones: null,
      validacion: null,
      valor_default: null,
      placeholder: null,
      descripcion: `Campo ${fieldData.label}`,
      orden_display: 0,
      activo: 1
    }
    console.log('Guardando campo - Payload:', campoPayload)
    if (editingField.value) {
      // Actualizar campo existente
      await actualizarCampo(editingField.value.id, campoPayload)
      const index = customFields.value.findIndex(f => f.id === editingField.value.id)
      if (index !== -1) {
        customFields.value[index] = { ...fieldData }
      }
    } else {
      // Crear nuevo campo
      const nuevoCampo = await crearCampo(campoPayload)
      customFields.value.push({
        ...fieldData,
        id: nuevoCampo.id,
        usedIn: fieldData.usedIn || []
      })
    }
    
    showSaveSuccess()
    closeFieldModal()
  } catch (err) {
    console.error('Error guardando campo:', err)
    alert('Error al guardar el campo personalizado')
  }
}

// Métodos auxiliares
const saveAllChanges = async () => {
  try {
    // Guardar configuración general
    await actualizarConfiguracion(generalConfig)
    showSaveSuccess()
  } catch (err) {
    console.error('Error guardando configuración:', err)
    alert('Error al guardar la configuración')
  }
}

const showSaveSuccess = () => {
  saveSuccess.value = true
  setTimeout(() => {
    saveSuccess.value = false
  }, 3000)
}

// Métodos para steps (necesarios para el modal de flujos)
const addStep = () => {
  flowForm.sequence.push({ name: '', role: '' })
}

const removeStep = (index) => {
  flowForm.sequence.splice(index, 1)
}

// Métodos para attachments (necesarios para el modal de documentos)
const addAttachment = () => {
  documentForm.anexos_configuracion.push({ id: Date.now(), name: '', required: false })
}

const removeAttachment = (index) => {
  documentForm.anexos_configuracion.splice(index, 1)
}

// Métodos para fields en documentos
const addField = () => {
  documentForm.fields.push('')
}

const removeField = (index) => {
  documentForm.fields.splice(index, 1)
}

// Roles disponibles para los flujos
const availableRoles = ['Mayordomo', 'Secretaria', 'Tesorero', 'Solicitante', 'Hermano']

// Métodos para los botones de ejemplo (opcionales)
const openExampleFlowModal = () => {
  showFlowModal.value = true
}

const openExampleDocumentModal = () => {
  showDocumentModal.value = true
}

const openExampleFieldModal = () => {
  showFieldModal.value = true
}
</script>

<style scoped>
.hover-lift:hover {
  transform: translateY(-2px);
  transition: transform 0.2s ease-in-out;
}

.animate-fade-in {
  animation: fadeIn 0.3s ease-in-out;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(-10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
</style>