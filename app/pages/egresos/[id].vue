<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white border-b border-gray-200 shadow-sm">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-4">
          <div class="flex items-center space-x-4">
            <NuxtLink 
              to="/egresos"
              class="p-2 hover:bg-purple-50 rounded-lg transition-colors text-purple-600"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
              </svg>
            </NuxtLink>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">
                {{ modoEdicion ? 'Editar' : 'Egreso' }} #{{ egreso?.idegreso }}
              </h1>
              <p class="text-sm text-gray-600">
                {{ egreso?.proveedor?.razon_social }} - {{ formatFecha(egreso?.fecha) }}
                <span v-if="modoEdicion" class="text-purple-600 font-medium">(Modo Edición)</span>
              </p>
            </div>
          </div>
          
          <div class="flex items-center space-x-3">
            <!-- Estados de carga -->
            <div v-if="loading" class="flex items-center text-gray-500">
              <svg class="animate-spin -ml-1 mr-2 h-4 w-4 text-purple-600" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              Cargando...
            </div>

            <!-- Botones en modo lectura -->
            <template v-if="!modoEdicion && !loading">
              <button
                v-if="saldoPendiente > 0"
                @click="mostrarModalPago = true"
                :disabled="saving"
                class="px-4 py-2 bg-purple-600 text-white rounded-lg font-medium hover:bg-purple-700 transition-colors flex items-center shadow-sm disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"/>
                </svg>
                Registrar Pago
              </button>
              
              <button
                v-if="esAdmin"
                @click="activarEdicion"
                :disabled="saving"
                class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors flex items-center shadow-sm disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/>
                </svg>
                Editar
              </button>

              <button
                @click="imprimirComprobante"
                :disabled="imprimiendo"
                class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors flex items-center shadow-sm disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg v-if="!imprimiendo" class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"/>
                </svg>
                <svg v-if="imprimiendo" class="animate-spin -ml-1 mr-2 h-4 w-4 text-gray-600" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                {{ imprimiendo ? 'Imprimiendo...' : 'Imprimir Ticket' }}
              </button>

              <button
                @click="descargarPDF"
                :disabled="generandoPDF"
                class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors flex items-center shadow-sm disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg v-if="!generandoPDF" class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4"/>
                </svg>
                <svg v-if="generandoPDF" class="animate-spin -ml-1 mr-2 h-4 w-4 text-gray-600" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                {{ generandoPDF ? 'Generando...' : 'Descargar PDF' }}
              </button>
            </template>

            <!-- Botones en modo edición -->
            <template v-else-if="!loading">
              <button
                @click="cancelarEdicion"
                :disabled="saving"
                class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors shadow-sm disabled:opacity-50 disabled:cursor-not-allowed"
              >
                Cancelar
              </button>
              
              <button
                @click="guardarCambios"
                :disabled="saving || !formularioValido"
                class="px-4 py-2 bg-green-600 text-white rounded-lg font-medium hover:bg-green-700 transition-colors flex items-center shadow-sm disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg v-if="saving" class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                <svg v-else class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                </svg>
                {{ saving ? 'Guardando...' : 'Guardar Cambios' }}
              </button>
            </template>
          </div>
        </div>
      </div>
    </div>

    <!-- Contenido Principal -->
    <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Estados de error -->
      <div v-if="error" class="mb-6 bg-red-50 border border-red-200 rounded-lg p-4">
        <div class="flex items-center">
          <svg class="w-5 h-5 text-red-400 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
          </svg>
          <span class="text-red-800 font-medium">{{ error }}</span>
        </div>
      </div>

      <!-- Estados y Resumen -->
      <div v-if="!loading && egreso" class="grid grid-cols-1 md:grid-cols-5 gap-6 mb-8">
        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 text-center">
          <div class="text-sm text-gray-500 mb-1">Estado</div>
          <span 
            :class="[
              'px-3 py-1 text-sm font-medium rounded-full',
              getEstadoClass(egresoEstado)
            ]"
          >
            {{ getEstadoTexto(egresoEstado) }}
          </span>
        </div>
        
        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 text-center">
          <div class="text-sm text-gray-500 mb-1">Estado de Pago</div>
          <span 
            :class="[
              'px-3 py-1 text-sm font-medium rounded-full',
              getEstadoPagoClass(estadoPago)
            ]"
          >
            {{ getEstadoPagoTexto(estadoPago) }}
          </span>
        </div>

        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 text-center">
          <div class="text-sm text-gray-500 mb-1">Monto Total</div>
          <div class="text-2xl font-bold text-purple-600">
            {{ getSimboloMoneda(egreso.moneda) }} {{ formatNumber(egreso.total) }}
          </div>
        </div>
        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 text-center">
          <div class="text-sm text-gray-500 mb-1">Pendiente por Pagar</div>
          <div class="text-2xl font-bold text-orange-600">
            {{ getSimboloMoneda(egreso.moneda) }} {{ formatNumber(saldoPendiente) }}
          </div>
        </div>

        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 text-center">
          <div class="text-sm text-gray-500 mb-1">Documento</div>
          <div class="font-medium text-gray-900">{{ egreso.tipo_documento }} {{ egreso.serie }}-{{ egreso.numero }}</div>
          <div class="text-sm text-gray-500">{{ formatFecha(egreso.fecha) }}</div>
        </div>
      </div>

      <!-- Loading State -->
      <div v-if="loading" class="flex justify-center items-center py-12">
        <div class="text-center">
          <svg class="animate-spin mx-auto h-12 w-12 text-purple-600" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
          </svg>
          <p class="mt-4 text-gray-600">Cargando información del egreso...</p>
        </div>
      </div>

      <!-- Información Detallada -->
      <div v-else-if="egreso" class="bg-white rounded-lg shadow-sm border border-gray-200 overflow-hidden">
        <!-- Tabs -->
        <div class="border-b border-gray-200">
          <nav class="flex -mb-px overflow-x-auto">
            <button
              v-for="tab in tabs"
              :key="tab.id"
              @click="tabActiva = tab.id"
              :class="[
                'px-6 py-4 text-sm font-medium border-b-2 transition-colors whitespace-nowrap',
                tabActiva === tab.id
                  ? 'border-purple-600 text-purple-600'
                  : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
              ]"
            >
              {{ tab.nombre }}
            </button>
          </nav>
        </div>

        <!-- Contenido de Tabs -->
        <div class="p-6">
          <!-- Información General -->
          <div v-if="tabActiva === 'general'">
            <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
              <!-- Información del Proveedor -->
              <div>
                <h3 class="text-lg font-semibold text-gray-900 mb-4 flex items-center">
                  <svg class="w-5 h-5 mr-2 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/>
                  </svg>
                  Información del Proveedor
                </h3>
                <div class="space-y-4">
                  <!-- Razón Social -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Razón Social
                    </label>
                    <div v-if="modoEdicion" class="relative">
                      <input
                        v-model="datosEdicion.proveedor.razon_social"
                        type="text"
                        class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
                        placeholder="Razón social del proveedor"
                      >
                    </div>
                    <div v-else class="p-3 bg-gray-50 rounded-lg border border-gray-200">
                      <div class="font-medium text-gray-900">{{ egreso.proveedor?.razon_social }}</div>
                    </div>
                  </div>

                  <!-- RUC y Contacto -->
                  <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        RUC
                      </label>
                      <div v-if="modoEdicion" class="relative">
                        <input
                          v-model="datosEdicion.proveedor.numero_documento"
                          type="text"
                          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
                          placeholder="RUC del proveedor"
                        >
                      </div>
                      <div v-else class="p-3 bg-gray-50 rounded-lg border border-gray-200">
                        <div class="font-medium text-gray-900">{{ egreso.proveedor?.numero_documento }}</div>
                      </div>
                    </div>
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Tipo Documento
                      </label>
                      <div class="p-3 bg-gray-50 rounded-lg border border-gray-200">
                        <div class="font-medium text-gray-900">{{ egreso.proveedor?.tipo_documento }}</div>
                      </div>
                    </div>
                  </div>

                  <!-- Dirección y Contacto -->
                  <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Dirección
                      </label>
                      <input
                        v-if="modoEdicion"
                        v-model="datosEdicion.proveedor.direccion"
                        type="text"
                        class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
                        placeholder="Dirección del proveedor"
                      >
                      <div v-else class="p-3 bg-gray-50 rounded-lg border border-gray-200">
                        <div class="font-medium text-gray-900">{{ egreso.proveedor?.direccion || 'No especificado' }}</div>
                      </div>
                    </div>
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Teléfono
                      </label>
                      <input
                        v-if="modoEdicion"
                        v-model="datosEdicion.proveedor.telefono"
                        type="text"
                        class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
                        placeholder="Teléfono del proveedor"
                      >
                      <div v-else class="p-3 bg-gray-50 rounded-lg border border-gray-200">
                        <div class="font-medium text-gray-900">{{ egreso.proveedor?.telefono || 'No especificado' }}</div>
                      </div>
                    </div>
                  </div>

                  <!-- Correo -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Correo Electrónico
                    </label>
                    <input
                      v-if="modoEdicion"
                      v-model="datosEdicion.proveedor.correo"
                      type="email"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
                      placeholder="correo@proveedor.com"
                    >
                    <div v-else class="p-3 bg-gray-50 rounded-lg border border-gray-200">
                      <div class="font-medium text-gray-900">{{ egreso.proveedor?.correo || 'No especificado' }}</div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Información del Documento -->
              <div>
                <h3 class="text-lg font-semibold text-gray-900 mb-4 flex items-center">
                  <svg class="w-5 h-5 mr-2 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                  </svg>
                  Documento y Pago
                </h3>
                <div class="space-y-4">
                  <!-- Tipo y Número de Documento -->
                  <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Tipo Documento
                      </label>
                      <div v-if="modoEdicion" class="relative">
                        <input
                          v-model="datosEdicion.tipo_documento"
                          type="text"
                          :class="[
                            'w-full px-3 py-2 border rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors pr-10',
                            estadosValidacion.tipo_documento === 'error' ? 'border-red-300' : 
                            estadosValidacion.tipo_documento === 'correcto' ? 'border-green-300' : 'border-gray-300'
                          ]"
                          placeholder="Tipo de documento"
                          @blur="validarCampoRequerido('tipo_documento')"
                        >
                        <div v-if="estadosValidacion.tipo_documento" class="absolute right-3 top-1/2 transform -translate-y-1/2">
                          <svg v-if="estadosValidacion.tipo_documento === 'correcto'" class="w-5 h-5 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                          </svg>
                          <svg v-else-if="estadosValidacion.tipo_documento === 'error'" class="w-5 h-5 text-red-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                          </svg>
                        </div>
                      </div>
                      <div v-else class="p-3 bg-gray-50 rounded-lg border border-gray-200">
                        <div class="font-medium text-gray-900">{{ egreso.tipo_documento }}</div>
                      </div>
                    </div>
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Número
                      </label>
                      <div class="flex space-x-2">
                        <template v-if="modoEdicion">
                          <div class="flex-1 relative">
                            <input
                              v-model="datosEdicion.serie"
                              type="text"
                              :class="[
                                'w-full px-3 py-2 border rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors pr-10',
                                estadosValidacion.serie === 'error' ? 'border-red-300' : 
                                estadosValidacion.serie === 'correcto' ? 'border-green-300' : 'border-gray-300'
                              ]"
                              placeholder="Serie"
                              @blur="validarCampoRequerido('serie')"
                              @input="validarDuplicadoSerieNumero"
                            >
                            <div v-if="estadosValidacion.serie" class="absolute right-3 top-1/2 transform -translate-y-1/2">
                              <svg v-if="estadosValidacion.serie === 'correcto'" class="w-5 h-5 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                              </svg>
                              <svg v-else-if="estadosValidacion.serie === 'error'" class="w-5 h-5 text-red-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                              </svg>
                            </div>
                          </div>
                          <span class="self-center text-gray-500">-</span>
                          <div class="flex-1 relative">
                            <input
                              v-model="datosEdicion.numero"
                              type="text"
                              :class="[
                                'w-full px-3 py-2 border rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors pr-10',
                                estadosValidacion.numero === 'error' ? 'border-red-300' : 
                                estadosValidacion.numero === 'correcto' ? 'border-green-300' : 'border-gray-300'
                              ]"
                              placeholder="Número"
                              @blur="validarCampoRequerido('numero')"
                              @input="validarDuplicadoSerieNumero"
                            >
                            <div v-if="estadosValidacion.numero" class="absolute right-3 top-1/2 transform -translate-y-1/2">
                              <svg v-if="estadosValidacion.numero === 'correcto'" class="w-5 h-5 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                              </svg>
                              <svg v-else-if="estadosValidacion.numero === 'error'" class="w-5 h-5 text-red-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                              </svg>
                            </div>
                          </div>
                        </template>
                        <div v-else class="p-3 bg-gray-50 rounded-lg border border-gray-200 flex-1">
                          <div class="font-medium text-gray-900">
                            {{ egreso.serie }}-{{ egreso.numero }}
                          </div>
                        </div>
                      </div>
                      <div v-if="estadosValidacion.duplicado === 'error'" class="text-red-500 text-sm mt-1 flex items-center">
                        <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                        </svg>
                        Ya existe un egreso con esta serie y número
                      </div>
                      <div v-else-if="estadosValidacion.duplicado === 'correcto'" class="text-green-500 text-sm mt-1 flex items-center">
                        <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                        </svg>
                        Serie y número disponibles
                      </div>
                    </div>
                  </div>

                  <!-- Fechas -->
                  <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Fecha Emisión
                      </label>
                      <div v-if="modoEdicion" class="relative">
                        <input
                          v-model="datosEdicion.fecha"
                          type="date"
                          :class="[
                            'w-full px-3 py-2 border rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors pr-10',
                            estadosValidacion.fecha === 'error' ? 'border-red-300' : 
                            estadosValidacion.fecha === 'correcto' ? 'border-green-300' : 'border-gray-300'
                          ]"
                          @blur="validarCampoRequerido('fecha')"
                        >
                        <div v-if="estadosValidacion.fecha" class="absolute right-3 top-1/2 transform -translate-y-1/2">
                          <svg v-if="estadosValidacion.fecha === 'correcto'" class="w-5 h-5 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                          </svg>
                          <svg v-else-if="estadosValidacion.fecha === 'error'" class="w-5 h-5 text-red-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                          </svg>
                        </div>
                      </div>
                      <div v-else class="p-3 bg-gray-50 rounded-lg border border-gray-200">
                        <div class="font-medium text-gray-900">{{ formatFecha(egreso.fecha) }}</div>
                      </div>
                    </div>
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Moneda
                      </label>
                      <select
                        v-if="modoEdicion"
                        v-model="datosEdicion.moneda"
                        class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
                      >
                        <option value="PEN">Soles (PEN)</option>
                        <option value="USD">Dólares (USD)</option>
                        <option value="EUR">Euros (EUR)</option>
                      </select>
                      <div v-else class="p-3 bg-gray-50 rounded-lg border border-gray-200">
                        <div class="font-medium text-gray-900">{{ egreso.moneda }}</div>
                      </div>
                    </div>
                  </div>

                  <!-- Orden de Compra y Observaciones -->
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Orden de Compra
                    </label>
                    <input
                      v-if="modoEdicion"
                      v-model="datosEdicion.orden_compra"
                      type="text"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
                      placeholder="Número de orden de compra"
                    >
                    <div v-else class="p-3 bg-gray-50 rounded-lg border border-gray-200">
                      <div class="font-medium text-gray-900">{{ egreso.orden_compra || 'No especificado' }}</div>
                    </div>
                  </div>

                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Observaciones
                    </label>
                    <textarea
                      v-if="modoEdicion"
                      v-model="datosEdicion.observaciones"
                      rows="3"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors resize-none"
                      placeholder="Observaciones adicionales"
                    ></textarea>
                    <div v-else class="p-3 bg-gray-50 rounded-lg border border-gray-200">
                      <p class="text-gray-700">{{ egreso.observaciones || 'Sin observaciones' }}</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Totales -->
            <div class="mt-8 grid grid-cols-1 md:grid-cols-3 gap-6">
              <div class="bg-blue-50 rounded-lg p-4 border border-blue-200">
                <div class="text-sm text-blue-600 mb-1">Subtotal</div>
                <div class="text-2xl font-bold text-blue-700">
                  {{ getSimboloMoneda(egreso.moneda) }} {{ formatNumber(egreso.subtotal) }}
                </div>
              </div>
              <div class="bg-green-50 rounded-lg p-4 border border-green-200">
                <div class="text-sm text-green-600 mb-1">IGV</div>
                <div class="text-2xl font-bold text-green-700">
                  {{ getSimboloMoneda(egreso.moneda) }} {{ formatNumber(egreso.igv) }}
                </div>
              </div>
              <div class="bg-purple-50 rounded-lg p-4 border border-purple-200">
                <div class="text-sm text-purple-600 mb-1">Total</div>
                <div class="text-2xl font-bold text-purple-700">
                  {{ getSimboloMoneda(egreso.moneda) }} {{ formatNumber(egreso.total) }}
                </div>
              </div>
            </div>
          </div>

          <!-- Detalle de Items -->
          <div v-if="tabActiva === 'items'">
            <div class="flex justify-between items-center mb-4">
              <h3 class="text-lg font-semibold text-gray-900 flex items-center">
                <svg class="w-5 h-5 mr-2 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01"/>
                </svg>
                Detalle de Items
              </h3>
              <button
                v-if="modoEdicion"
                @click="agregarItem"
                class="px-4 py-2 bg-purple-600 text-white rounded-lg text-sm font-medium hover:bg-purple-700 transition-colors flex items-center shadow-sm"
              >
                <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
                </svg>
                Agregar Item
              </button>
            </div>
            
            <!-- Items en modo visualización -->
            <div v-if="!modoEdicion" class="border border-gray-200 rounded-lg overflow-hidden mb-6">
              <div class="grid grid-cols-12 gap-4 px-4 py-3 bg-gray-50 text-sm font-medium text-gray-700">
                <div class="col-span-6">Descripción</div>
                <div class="col-span-2 text-right">Cantidad</div>
                <div class="col-span-2 text-right">P. Unitario</div>
                <div class="col-span-2 text-right">Total</div>
              </div>
              
              <div 
                v-for="detalle in egreso.detalles"
                :key="detalle.iddetalle"
                class="grid grid-cols-12 gap-4 px-4 py-3 border-b border-gray-200 last:border-b-0 items-center hover:bg-gray-50 transition-colors"
              >
                <!-- Descripción -->
                <div class="col-span-6">
                  <div class="text-sm text-gray-900">{{ detalle.descripcion }}</div>
                </div>

                <!-- Cantidad -->
                <div class="col-span-2 text-right">
                  <div class="text-sm text-gray-600">{{ detalle.cantidad }}</div>
                </div>

                <!-- Precio Unitario -->
                <div class="col-span-2 text-right">
                  <div class="text-sm text-gray-600">
                    {{ getSimboloMoneda(egreso.moneda) }} {{ formatNumber(detalle.precio) }}
                  </div>
                </div>

                <!-- Total -->
                <div class="col-span-2 text-right">
                  <div class="text-sm font-medium text-gray-900">
                    {{ getSimboloMoneda(egreso.moneda) }} {{ formatNumber(detalle.total) }}
                  </div>
                </div>
              </div>
            </div>

            <!-- Items en modo edición -->
            <div v-else class="border border-gray-200 rounded-lg overflow-hidden mb-6">
              <div class="grid grid-cols-12 gap-4 px-4 py-3 bg-gray-50 text-sm font-medium text-gray-700">
                <div class="col-span-5">Descripción</div>
                <div class="col-span-2 text-right">Cantidad</div>
                <div class="col-span-2 text-right">P. Unitario</div>
                <div class="col-span-2 text-right">Subtotal</div>
                <div class="col-span-1">Acciones</div>
              </div>
              
              <div 
                v-for="(item, index) in datosEdicion.items"
                :key="index"
                class="grid grid-cols-12 gap-4 px-4 py-3 border-b border-gray-200 last:border-b-0 items-center hover:bg-gray-50 transition-colors"
              >
                <!-- Descripción -->
                <div class="col-span-5">
                  <input
                    v-model="item.descripcion"
                    type="text"
                    class="w-full px-2 py-1 border border-gray-300 rounded focus:ring-1 focus:ring-purple-500 focus:border-purple-500 bg-white text-sm transition-colors"
                    placeholder="Descripción del item"
                    @input="actualizarItem(index)"
                  >
                </div>

                <!-- Cantidad -->
                <div class="col-span-2">
                  <input
                    v-model="item.cantidad"
                    type="number"
                    min="1"
                    step="1"
                    class="w-full px-2 py-1 border border-gray-300 rounded focus:ring-1 focus:ring-purple-500 focus:border-purple-500 bg-white text-sm text-right transition-colors"
                    @input="actualizarItem(index)"
                  >
                </div>

                <!-- Precio Unitario -->
                <div class="col-span-2">
                  <div class="relative">
                    <span class="absolute left-2 top-1/2 -translate-y-1/2 text-gray-500 text-sm">
                      {{ getSimboloMoneda(datosEdicion.moneda) }}
                    </span>
                    <input
                      v-model="item.precioUnitario"
                      type="number"
                      step="0.01"
                      min="0"
                      class="w-full pl-6 pr-2 py-1 border border-gray-300 rounded focus:ring-1 focus:ring-purple-500 focus:border-purple-500 bg-white text-sm text-right transition-colors"
                      @input="actualizarItem(index)"
                    >
                  </div>
                </div>

                <!-- Subtotal -->
                <div class="col-span-2 text-right">
                  <div class="text-sm font-medium text-gray-900">
                    {{ getSimboloMoneda(datosEdicion.moneda) }} {{ formatNumber(calcularSubtotalItem(item)) }}
                  </div>
                </div>

                <!-- Eliminar -->
                <div class="col-span-1 text-center">
                  <button
                    @click="eliminarItem(index)"
                    class="p-1 text-red-500 hover:text-red-700 transition-colors"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/>
                    </svg>
                  </button>
                </div>
              </div>
            </div>

            <!-- Configuración de IGV -->
            <div v-if="modoEdicion" class="mb-6">
              <h4 class="text-sm font-semibold text-gray-500 mb-3">Configuración de Impuestos</h4>
              <div class="bg-gray-50 rounded-lg p-4 border border-gray-200">
                <div class="flex flex-col md:flex-row md:items-center justify-between gap-4">
                  <div>
                    <div class="flex flex-col sm:flex-row sm:items-center space-y-2 sm:space-y-0 sm:space-x-4">
                      <div class="flex items-center space-x-2">
                        <input
                          type="radio"
                          id="igv-incluido"
                          v-model="datosEdicion.configuracionIGV"
                          value="incluido"
                          class="w-4 h-4 text-purple-600 border-gray-300 focus:ring-purple-500"
                        >
                        <label for="igv-incluido" class="text-sm text-gray-700">
                          IGV Incluido
                        </label>
                      </div>
                      <div class="flex items-center space-x-2">
                        <input
                          type="radio"
                          id="igv-adicional"
                          v-model="datosEdicion.configuracionIGV"
                          value="adicional"
                          class="w-4 h-4 text-purple-600 border-gray-300 focus:ring-purple-500"
                        >
                        <label for="igv-adicional" class="text-sm text-gray-700">
                          IGV Adicional
                        </label>
                      </div>
                      <div class="flex items-center space-x-2">
                        <input
                          type="radio"
                          id="sin-igv"
                          v-model="datosEdicion.configuracionIGV"
                          value="sin"
                          class="w-4 h-4 text-purple-600 border-gray-300 focus:ring-purple-500"
                        >
                        <label for="sin-igv" class="text-sm text-gray-700">
                          Sin IGV
                        </label>
                      </div>
                    </div>
                    <div class="text-sm text-gray-600 mt-2">
                      {{ datosEdicion.configuracionIGV !== 'sin' ? `IGV ${datosEdicion.porcentajeIGV}%` : 'Sin impuestos aplicados' }}
                    </div>
                  </div>
                  <div class="text-right">
                    <div class="text-sm text-gray-600">Base Imponible</div>
                    <div class="font-medium text-gray-900">
                      {{ getSimboloMoneda(datosEdicion.moneda) }} {{ formatNumber(calcularBaseImponible()) }}
                    </div>
                  </div>
                </div>

                <!-- Porcentaje IGV -->
                <div v-if="datosEdicion.configuracionIGV !== 'sin'" class="mt-3 flex items-center space-x-3">
                  <label class="text-sm font-medium text-gray-700">Porcentaje IGV:</label>
                  <div class="flex items-center space-x-2">
                    <input
                      v-model="datosEdicion.porcentajeIGV"
                      type="number"
                      min="0"
                      max="100"
                      step="0.1"
                      class="w-20 px-2 py-1 border border-gray-300 rounded focus:ring-1 focus:ring-purple-500 focus:border-purple-500 bg-white text-sm transition-colors"
                    >
                    <span class="text-sm text-gray-600">%</span>
                  </div>
                </div>
              </div>
            </div>

            <!-- Totales en modo edición -->
            <div v-if="modoEdicion" class="bg-gray-50 rounded-lg p-6 border border-gray-200">
              <div class="max-w-sm ml-auto space-y-3">
                <div class="flex justify-between items-center text-sm">
                  <span class="text-gray-600">Subtotal:</span>
                  <div class="text-right">
                    <span class="font-medium text-gray-900">
                      {{ getSimboloMoneda(datosEdicion.moneda) }} {{ formatNumber(calcularSubtotal()) }}
                    </span>
                  </div>
                </div>

                <div 
                  v-if="datosEdicion.configuracionIGV !== 'sin'"
                  class="flex justify-between items-center text-sm"
                >
                  <span class="text-gray-600">
                    IGV ({{ datosEdicion.porcentajeIGV }}%):
                    <span v-if="datosEdicion.configuracionIGV === 'incluido'" class="text-xs text-gray-500">(Incluido)</span>
                  </span>
                  <div class="text-right">
                    <span class="font-medium text-gray-900">
                      {{ getSimboloMoneda(datosEdicion.moneda) }} {{ formatNumber(calcularIGV()) }}
                    </span>
                  </div>
                </div>

                <div class="flex justify-between items-center text-lg border-t border-gray-300 pt-3">
                  <span class="font-semibold text-gray-900">TOTAL:</span>
                  <div class="text-right">
                    <span class="font-bold text-purple-600 text-xl">
                      {{ getSimboloMoneda(datosEdicion.moneda) }} {{ formatNumber(calcularTotal()) }}
                    </span>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Pagos -->
          <div v-if="tabActiva === 'pagos'">
            <div class="flex justify-between items-center mb-4">
              <h3 class="text-lg font-semibold text-gray-900 flex items-center">
                <svg class="w-5 h-5 mr-2 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
                Registro de Pagos
              </h3>
              <button
                @click="mostrarModalPago = true"
                :disabled="saving || saldoPendiente <= 0"
                class="px-4 py-2 bg-purple-600 text-white rounded-lg text-sm font-medium hover:bg-purple-700 transition-colors flex items-center shadow-sm disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
                </svg>
                Registrar Pago
              </button>
            </div>

            <!-- Resumen de Pagos -->
            <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-6">
              <div class="bg-blue-50 rounded-lg p-4 border border-blue-200">
                <div class="text-sm text-blue-600 mb-1">Monto Total</div>
                <div class="text-2xl font-bold text-blue-700">
                  {{ getSimboloMoneda(egreso.moneda) }} {{ formatNumber(egreso.total) }}
                </div>
                <div class="text-sm text-blue-600 mb-1">Pendiente</div>
              </div>
              
              <div class="bg-green-50 rounded-lg p-4 border border-green-200">
                <div class="text-sm text-green-600 mb-1">Total Pagado</div>
                <div class="text-2xl font-bold text-green-700">
                  {{ getSimboloMoneda(egreso.moneda) }} {{ formatNumber(totalPagado) }}
                </div>
              </div>
              <div class="bg-orange-50 rounded-lg p-4 border border-orange-200">
                <div class="text-sm text-orange-600 mb-1">Saldo Pendiente</div>
                <div class="text-2xl font-bold text-orange-700">
                  {{ getSimboloMoneda(egreso.moneda) }} {{ formatNumber(saldoPendiente) }}
                </div>
              </div>
            </div>

            <!-- Lista de Pagos -->
            <div v-if="egreso.pagos && egreso.pagos.length > 0" class="border border-gray-200 rounded-lg overflow-hidden">
              <div class="grid grid-cols-12 gap-4 px-4 py-3 bg-gray-50 text-sm font-medium text-gray-700">
                <div class="col-span-2">Fecha</div>
                <div class="col-span-2">Método</div>
                <div class="col-span-2 text-right">Monto</div>
                <div class="col-span-3">Referencia</div>
                <div class="col-span-3">Observaciones</div>
              </div>
              
              <div 
                v-for="pago in egreso.pagos"
                :key="pago.idpago"
                class="grid grid-cols-12 gap-4 px-4 py-3 border-b border-gray-200 last:border-b-0 items-center hover:bg-gray-50 transition-colors"
              >
                <div class="col-span-2 text-sm text-gray-900">
                  {{ formatFecha(pago.fecha) }}
                </div>
                <div class="col-span-2 text-sm text-gray-600">
                  {{ pago.metodo_pago }}
                </div>
                <div class="col-span-2 text-right">
                  <div class="text-sm font-medium text-gray-900">
                    {{ getSimboloMoneda(pago.moneda) }} {{ formatNumber(pago.monto) }}
                  </div>
                </div>
                <div class="col-span-3 text-sm text-gray-600">
                  {{ pago.referencia_bancaria || 'N/A' }}
                </div>
                <div class="col-span-3 text-sm text-gray-600">
                  {{ pago.observaciones || 'Sin observaciones' }}
                </div>
              </div>
            </div>
            <div v-else class="text-center py-8 text-gray-500">
              <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"/>
              </svg>
              <p class="mt-2">No se han registrado pagos para este egreso.</p>
            </div>
          </div>

          <!-- Historial -->
          <div v-if="tabActiva === 'historial'">
            <h3 class="text-lg font-semibold text-gray-900 mb-4 flex items-center">
              <svg class="w-5 h-5 mr-2 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
              </svg>
              Historial de Cambios
            </h3>
            
            <div class="space-y-4">
              <div 
                v-for="evento in historial"
                :key="evento.id"
                class="flex items-start space-x-4 p-4 bg-gray-50 rounded-lg border border-gray-200 hover:bg-gray-100 transition-colors"
              >
                <div class="flex-shrink-0">
                  <div 
                    :class="[
                      'w-3 h-3 rounded-full mt-1',
                      getColorEvento(evento.tipo)
                    ]"
                  ></div>
                </div>
                <div class="flex-1">
                  <div class="flex flex-col md:flex-row md:justify-between md:items-start gap-2">
                    <div>
                      <h4 class="font-medium text-gray-900">{{ evento.descripcion }}</h4>
                      <p class="text-sm text-gray-600 mt-1">{{ evento.comentario }}</p>
                    </div>
                    <div class="text-right text-sm text-gray-500">
                      <div>{{ formatFechaHora(evento.fecha) }}</div>
                      <div class="font-medium">{{ evento.usuario }}</div>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <div v-if="historial.length === 0" class="text-center py-8 text-gray-500">
              <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
              </svg>
              <p class="mt-2">No hay historial registrado para este egreso.</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Estado vacío -->
      <div v-else-if="!loading" class="text-center py-12">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
        </svg>
        <h3 class="mt-2 text-sm font-medium text-gray-900">Egreso no encontrado</h3>
        <p class="mt-1 text-sm text-gray-500">El egreso solicitado no existe o no se pudo cargar.</p>
        <div class="mt-6">
          <NuxtLink to="/egresos" class="inline-flex items-center px-4 py-2 border border-transparent shadow-sm text-sm font-medium rounded-md text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500">
            Volver a Egresos
          </NuxtLink>
        </div>
      </div>
    </div>

    <!-- Modal de Registro de Pago -->
    <div v-if="mostrarModalPago" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-lg shadow-xl max-w-md w-full max-h-[90vh] overflow-y-auto">
        <div class="p-6">
          <div class="flex justify-between items-center mb-4">
            <h3 class="text-lg font-semibold text-gray-900">Registrar Pago</h3>
            <button 
              @click="cerrarModalPago"
              class="text-gray-400 hover:text-gray-600 transition-colors"
            >
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
              </svg>
            </button>
          </div>

          <div class="space-y-4">
            <!-- Información del Egreso -->
            <div class="bg-gray-50 rounded-lg p-4">
              <h4 class="font-medium text-gray-900 mb-2">Información del Egreso</h4>
              <div class="grid grid-cols-2 gap-2 text-sm">
                <div class="text-gray-600">Proveedor:</div>
                <div class="font-medium">{{ egreso?.proveedor?.razon_social }}</div>
                <div class="text-gray-600">Total:</div>
                <div class="font-medium">{{ getSimboloMoneda(egreso?.moneda) }} {{ formatNumber(egreso?.total) }}</div>
                <div class="text-gray-600">Saldo Pendiente:</div>
                <div class="font-medium text-orange-600">{{ getSimboloMoneda(egreso?.moneda) }} {{ formatNumber(saldoPendiente) }}</div>
              </div>
            </div>

            <!-- Formulario de Pago -->
            <div class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Monto a Pagar <span class="text-red-500">*</span>
                </label>
                <div class="relative">
                  <span class="absolute left-3 top-1/2 -translate-y-1/2 text-gray-500">
                    {{ getSimboloMoneda(egreso?.moneda) }}
                  </span>
                  <input
                    v-model="nuevoPago.monto"
                    type="number"
                    step="0.01"
                    min="0.01"
                    :max="saldoPendiente"
                    class="w-full pl-10 pr-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
                    placeholder="0.00"
                  >
                </div>
                <div class="text-sm text-gray-500 mt-1">
                  Máximo: {{ getSimboloMoneda(egreso?.moneda) }} {{ formatNumber(saldoPendiente) }}
                </div>
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Fecha de Pago <span class="text-red-500">*</span>
                </label>
                <input
                  v-model="nuevoPago.fecha"
                  type="date"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
                >
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Método de Pago <span class="text-red-500">*</span>
                </label>
                <select
                  v-model="nuevoPago.metodo_pago"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
                >
                  <option value="transferencia">Transferencia Bancaria</option>
                  <option value="efectivo">Efectivo</option>
                  <option value="cheque">Cheque</option>
                  <option value="tarjeta">Tarjeta de Crédito/Débito</option>
                  <option value="yape">Yape/Plin</option>
                  <option value="otros">Otros</option>
                </select>
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Referencia Bancaria
                </label>
                <input
                  v-model="nuevoPago.referencia_bancaria"
                  type="text"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors"
                  placeholder="Número de operación, cheque, etc."
                >
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Observaciones
                </label>
                <textarea
                  v-model="nuevoPago.observaciones"
                  rows="3"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors resize-none"
                  placeholder="Observaciones adicionales del pago"
                ></textarea>
              </div>
            </div>

            <!-- Errores -->
            <div v-if="erroresPago.length" class="bg-red-50 border border-red-200 rounded-lg p-4">
              <div class="flex items-center">
                <svg class="w-5 h-5 text-red-400 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
                <span class="text-red-800 font-medium">Errores en el formulario:</span>
              </div>
              <ul class="mt-2 text-red-700 text-sm list-disc list-inside">
                <li v-for="error in erroresPago" :key="error">{{ error }}</li>
              </ul>
            </div>

            <!-- Botones -->
            <div class="flex justify-end space-x-3 pt-4">
              <button
                @click="cerrarModalPago"
                :disabled="guardandoPago"
                class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors shadow-sm disabled:opacity-50"
              >
                Cancelar
              </button>
              <button
                @click="confirmarPago"
                :disabled="guardandoPago"
                class="px-4 py-2 bg-purple-600 text-white rounded-lg font-medium hover:bg-purple-700 transition-colors flex items-center shadow-sm disabled:opacity-50"
              >
                <svg v-if="guardandoPago" class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                {{ guardandoPago ? 'Registrando...' : 'Registrar Pago' }}
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { useTicketeraEngine } from '~/composables/useTicketeraEngine'

const {user: usuarioActual, hasRole} = useAuth()
const esAdmin = computed(() => hasRole('Superadministrador') || hasRole('CONTADOR'))

// Configuración de ruta
const route = useRoute()
const id = route.params.id as string

// Estado
const tabActiva = ref('general')
const modoEdicion = ref(false)
const loading = ref(false)
const saving = ref(false)
const error = ref('')
const datosOriginales = ref<any>(null)
const datosBackup = ref<any>(null)
const mostrarModalPago = ref(false)
const guardandoPago = ref(false)
const imprimiendo = ref(false)
const generandoPDF = ref(false)

// Tabs
const tabs = [
  { id: 'general', nombre: 'Información General' },
  { id: 'items', nombre: 'Detalle de Items' },
  { id: 'pagos', nombre: 'Pagos' },
  { id: 'historial', nombre: 'Historial' }
]

// Datos reactivos
const egreso = ref<any>(null)
const historial = ref<any[]>([])

// Estados de validación visual
const estadosValidacion = ref<Record<string, 'correcto' | 'error' | ''>>({})
const erroresPago = ref<string[]>([])

// Datos para edición
const datosEdicion = ref({
  tipo_documento: '',
  serie: '',
  numero: '',
  fecha: '',
  orden_compra: '',
  observaciones: '',
  moneda: 'PEN',
  idproveedor: '',
  proveedor: {
    idproveedor: '',
    razon_social: '',
    numero_documento: '',
    tipo_documento: '',
    direccion: '',
    telefono: '',
    correo: ''
  },
  configuracionIGV: 'adicional',
  porcentajeIGV: 18,
  items: [] as any[]
})

// Datos para nuevo pago
const nuevoPago = ref({
  monto: 0,
  fecha: new Date().toISOString().split('T')[0],
  metodo_pago: 'transferencia',
  referencia_bancaria: '',
  observaciones: ''
})

// Usar el engine de ticketera
const ticketeraEngine = useTicketeraEngine()
const { 
  descargarPDF: descargarPDFEngine,
  generarTextoTermica,
  formatearNumero: formatearNumeroEngine,
  getSimboloMoneda: getSimboloMonedaEngine
} = ticketeraEngine

// Computed
const totalPagado = computed(() => {
  return egreso.value?.pagos?.reduce((sum: number, pago: any) => sum + parseFloat(pago.monto || 0), 0) || 0
})

const saldoPendiente = computed(() => {
  return (egreso.value?.total || 0) - totalPagado.value
})

const estadoPago = computed(() => {
  if (totalPagado.value === 0) return 'pendiente'
  if (totalPagado.value >= egreso.value?.total) return 'pagado'
  return 'parcial'
})

const egresoEstado = computed(() => {
  return 'activo'
})

const formularioValido = computed(() => {
  // Solo validamos duplicados críticos
  return estadosValidacion.value.duplicado !== 'error'
})

// Métodos de validación
const validarCampoRequerido = (campo: string) => {
  const valor = datosEdicion.value[campo as keyof typeof datosEdicion.value]
  
  if (!valor || valor.toString().trim() === '') {
    estadosValidacion.value[campo] = 'error'
  } else {
    estadosValidacion.value[campo] = 'correcto'
  }
}

const validarDuplicadoSerieNumero = async () => {
  const { serie, numero } = datosEdicion.value
  
  // Si los valores son los mismos que los originales, marcar como correcto
  if (datosOriginales.value && 
      serie === datosOriginales.value.serie && 
      numero === datosOriginales.value.numero) {
    estadosValidacion.value.duplicado = 'correcto'
    console.log('No hay cambios en serie/número, son originales.')
    return
  }

  // Si alguno de los campos está vacío, no validar duplicado
  if (!serie || !numero) {
    estadosValidacion.value.duplicado = ''
    return
  }

  try {
    // Simular validación de duplicado
    const response = await $fetch('/api/egresos/validar-duplicado', {
      method: 'POST',
      body: {
        serie,
        numero,
        tipo_documento: datosEdicion.value.tipo_documento,
        excluir_id: id
      }
    })
    
    if (response.duplicado) {
      estadosValidacion.value.duplicado = 'error'
    } else {
      estadosValidacion.value.duplicado = 'correcto'
    }
  } catch (err) {
    console.error('Error validando duplicado:', err)
    // En caso de error, asumir que está correcto para no bloquear al usuario
    estadosValidacion.value.duplicado = 'correcto'
  }
}

const validarFormularioPago = (): boolean => {
  erroresPago.value = []

  if (!nuevoPago.value.monto || nuevoPago.value.monto <= 0) {
    erroresPago.value.push('El monto debe ser mayor a 0')
  }

  if (nuevoPago.value.monto > saldoPendiente.value) {
    erroresPago.value.push(`El monto no puede ser mayor al saldo pendiente (${getSimboloMoneda(egreso.value?.moneda)} ${formatNumber(saldoPendiente.value)})`)
  }

  if (!nuevoPago.value.fecha) {
    erroresPago.value.push('La fecha de pago es requerida')
  }

  if (!nuevoPago.value.metodo_pago) {
    erroresPago.value.push('El método de pago es requerido')
  }

  return erroresPago.value.length === 0
}

// Métodos de cálculo
const calcularSubtotal = () => {
  return datosEdicion.value.items?.reduce((sum: number, item: any) => sum + (item.subtotal || 0), 0) || 0
}

const calcularBaseImponible = () => {
  if (datosEdicion.value.configuracionIGV === 'incluido') {
    return calcularSubtotal() / (1 + (datosEdicion.value.porcentajeIGV / 100))
  }
  return calcularSubtotal()
}

const calcularIGV = () => {
  if (datosEdicion.value.configuracionIGV === 'sin') return 0
  
  const subtotal = calcularSubtotal()
  const porcentaje = datosEdicion.value.porcentajeIGV
  
  if (datosEdicion.value.configuracionIGV === 'incluido') {
    return subtotal - calcularBaseImponible()
  }
  
  return subtotal * (porcentaje / 100)
}

const calcularTotal = () => {
  if (datosEdicion.value.configuracionIGV === 'incluido') {
    return calcularSubtotal()
  }
  return calcularSubtotal() + calcularIGV()
}

const calcularSubtotalItem = (item: any) => {
  return (item.cantidad || 0) * (item.precioUnitario || 0)
}

// Métodos de API
const cargarEgreso = async () => {
  loading.value = true
  error.value = ''
  
  try {
    const response = await $fetch(`/api/egresos/${id}`)
    
    if (response.success) {
      egreso.value = response.data
      await cargarHistorial()
    } else {
      error.value = response.message || 'Error al cargar el egreso'
    }
  } catch (err: any) {
    console.error('Error cargando egreso:', err)
    error.value = 'No se pudo cargar la información del egreso. Verifique su conexión.'
  } finally {
    loading.value = false
  }
  datosBackup.value = { ...egreso.value }
  console.log('Datos de respaldo:', datosBackup.value)
}

const cargarHistorial = async () => {
  try {
    historial.value = [
      {
        id: 1,
        tipo: 'creacion',
        descripcion: 'Egreso creado',
        fecha: egreso.value?.fecha || new Date().toISOString(),
        usuario: 'Sistema',
        comentario: 'Registro inicial del egreso'
      },
      {
        id: 2,
        tipo: 'edicion',
        descripcion: 'Egreso actualizado',
        fecha: new Date().toISOString(),
        usuario: 'Usuario Actual',
        comentario: 'Modificación de información del documento'
      }
    ]
  } catch (err) {
    console.error('Error cargando historial:', err)
  }
}

const guardarCambios = async () => {
  saving.value = true
  error.value = ''
  
  try {
    // Solo validamos duplicados críticos
    if (estadosValidacion.value.duplicado === 'error') {
      error.value = 'No se puede guardar porque existe un duplicado de serie/número'
      saving.value = false
      return
    }

    // Preparar datos para enviar - estructura simplificada
    const datosParaEnviar = {
      // Campos principales del egreso
      tipo_documento: datosEdicion.value.tipo_documento,
      serie: datosEdicion.value.serie,
      numero: datosEdicion.value.numero,
      fecha: datosEdicion.value.fecha,
      moneda: datosEdicion.value.moneda,
      orden_compra: datosEdicion.value.orden_compra || '',
      observaciones: datosEdicion.value.observaciones || '',
      
      // Campos de proveedor
      idproveedor: datosBackup.value.idproveedor,
      
      // Detalles de items - ASEGURAR VALORES POR DEFECTO
      detalles: datosEdicion.value.items.map(item => ({
        descripcion: item.descripcion || '',
        cantidad: parseFloat(item.cantidad) || 0,
        precio: parseFloat(item.precioUnitario) || 0,
        igv: 0,  // ← Valor por defecto explícito
        subtotal: parseFloat(item.subtotal) || 0,
        total: parseFloat(item.subtotal) || 0
      })),
      
      // Totales calculados - ASEGURAR QUE SON NÚMEROS
      subtotal: Number(calcularSubtotal()) || 0,
      igv: Number(calcularIGV()) || 0,
      total: Number(calcularTotal()) || 0
    }

    console.log('Enviando datos:', datosParaEnviar)

    const response = await $fetch(`/api/egresos/${id}`, {
      method: 'PUT',
      body: datosParaEnviar
    })
    
    if (response.success) {
      // Asegurar que los datos sean números
      if (response.data) {
        response.data.total = Number(response.data.total) || 0;
        response.data.subtotal = Number(response.data.subtotal) || 0;
        response.data.igv = Number(response.data.igv) || 0;
      }
      
      egreso.value = response.data
      modoEdicion.value = false
      datosOriginales.value = null
      estadosValidacion.value = {}
      await cargarHistorial()
      
      // Mostrar mensaje de éxito
      error.value = ''
    } else {
      error.value = response.message || 'Error al guardar los cambios'
      console.error('Error del servidor:', response)
    }
  } catch (err: any) {
    console.error('Error guardando cambios:', err)
    error.value = 'Error de conexión al guardar los cambios. Intente nuevamente.'
  } finally {
    saving.value = false
  }
}

const confirmarPago = async () => {
  if (!validarFormularioPago()) {
    return
  }

  guardandoPago.value = true
  
  try {
    const pagoData = {
      ...nuevoPago.value,
      moneda: egreso.value.moneda
    }
    
    const response = await $fetch(`/api/egresos/${id}/pagos`, {
      method: 'POST',
      body: pagoData
    })
    
    if (response.success) {
      await cargarEgreso()
      cerrarModalPago()
    } else {
      error.value = response.message || 'Error al registrar el pago'
    }
  } catch (err: any) {
    console.error('Error registrando pago:', err)
    error.value = 'Error de conexión al registrar el pago. Intente nuevamente.'
  } finally {
    guardandoPago.value = false
  }
}

const cerrarModalPago = () => {
  mostrarModalPago.value = false
  nuevoPago.value = {
    monto: 0,
    fecha: new Date().toISOString().split('T')[0],
    metodo_pago: 'transferencia',
    referencia_bancaria: '',
    observaciones: ''
  }
  erroresPago.value = []
}

// Métodos de edición
const activarEdicion = () => {
  if (!egreso.value) {
    console.error('No se encontró el egreso')
    return
  }

  datosOriginales.value = JSON.parse(JSON.stringify(egreso.value))
  datosEdicion.value = {
    tipo_documento: egreso.value.tipo_documento,
    serie: egreso.value.serie,
    numero: egreso.value.numero,
    fecha: egreso.value.fecha.split('T')[0],
    orden_compra: egreso.value.orden_compra || '',
    observaciones: egreso.value.observaciones || '',
    moneda: egreso.value.moneda,
    proveedor: {
      razon_social: egreso.value.proveedor?.razon_social,
      numero_documento: egreso.value.proveedor?.numero_documento,
      tipo_documento: egreso.value.proveedor?.tipo_documento,
      direccion: egreso.value.proveedor?.direccion,
      telefono: egreso.value.proveedor?.telefono,
      correo: egreso.value.proveedor?.correo
    },
    configuracionIGV: 'adicional',
    porcentajeIGV: 18,
    items: egreso.value.detalles?.map((detalle: any) => ({
      descripcion: detalle.descripcion,
      cantidad: detalle.cantidad,
      precioUnitario: detalle.precio,
      subtotal: detalle.subtotal || (detalle.cantidad * detalle.precio)
    })) || []
  }
  
  modoEdicion.value = true
  estadosValidacion.value = {
    tipo_documento: 'correcto',
    serie: 'correcto',
    numero: 'correcto',
    fecha: 'correcto',
    duplicado: 'correcto'
  }
}

const cancelarEdicion = () => {
  if (datosOriginales.value) {
    egreso.value = datosOriginales.value
  }
  modoEdicion.value = false
  datosOriginales.value = null
  error.value = ''
  estadosValidacion.value = {}
}

const agregarItem = () => {
  datosEdicion.value.items.push({
    descripcion: '',
    cantidad: 1,
    precioUnitario: 0,
    subtotal: 0
  })
}

const eliminarItem = (index: number) => {
  datosEdicion.value.items.splice(index, 1)
  recalcularTotales()
}

const actualizarItem = (index: number) => {
  const item = datosEdicion.value.items[index]
  item.subtotal = calcularSubtotalItem(item)
  recalcularTotales()
}

const recalcularTotales = () => {
  // Los computed se actualizan automáticamente
}

// Métodos para imprimir y descargar
const prepararDatosTicketera = () => {
  if (!egreso.value) return null

  const d = egreso.value
  
  return {
    // Información del documento
    tipoDocumento: d.tipo_documento?.toUpperCase() || 'FACTURA',
    serie: d.serie || '',
    numero: d.numero || '',
    fechaEmision: d.fecha || '',
    
    // Información del proveedor
    proveedorNombre: d.proveedor?.razon_social || 'PROVEEDOR NO ESPECIFICADO',
    proveedorDocumento: d.proveedor?.numero_documento || '',
    
    // Clasificación del gasto
    tipoGasto: d.tipo_gasto || '',
    categoria: d.categoria || '',
    
    // Información de pago
    metodoPago: 'EFECTIVO', // Por defecto, se puede ajustar según pagos registrados
    moneda: d.moneda || 'PEN',
    
    // Detalles del gasto
    detalles: (d.detalles || []).map((detalle: any) => ({
      concepto: detalle.descripcion || 'Concepto no especificado',
      cantidad: detalle.cantidad || 1,
      precio: detalle.precio || 0,
      total: (detalle.cantidad || 1) * (detalle.precio || 0)
    })),
    
    // Totales
    total: d.total || 0,
    totalSoles: d.total || 0,
    
    // Configuración de impuestos
    aplicaIGV: true,
    
    // Información adicional
    descripcion: d.observaciones || '',
    ordenCompra: d.orden_compra || '',
    
    // Empresa (datos fijos)
    empresa: 'HERMANDAD DEL SEÑOR DE LOS MILAGROS'
  }
}

const imprimirComprobante = async () => {
  if (!egreso.value || imprimiendo.value) return

  imprimiendo.value = true
  error.value = ''

  try {
    const datosTicketera = prepararDatosTicketera()
    
    if (!datosTicketera) {
      error.value = 'No se pudieron preparar los datos para imprimir'
      imprimiendo.value = false
      return
    }

    // Generar texto térmico con comandos ESC/POS
    const textoTermico = generarTextoTermica('egreso', datosTicketera)
    
    // Crear un blob con el texto térmico
    const blob = new Blob([textoTermico], { 
      type: 'text/plain;charset=utf-8' 
    })
    
    // Crear una URL para el blob
    const url = URL.createObjectURL(blob)
    
    // Intentar imprimir directamente si el navegador lo soporta
    if (window.navigator && 'usb' in navigator) {
      // Para navegadores modernos con API de impresión
      try {
        const printWindow = window.open(url, '_blank', 'width=400,height=600')
        if (printWindow) {
          printWindow.onload = () => {
            printWindow.print()
            printWindow.onafterprint = () => {
              printWindow.close()
              URL.revokeObjectURL(url)
            }
          }
        } else {
          // Si no se puede abrir ventana, descargar archivo
          descargarArchivoTxt(textoTermico, `ticket-egreso-${datosTicketera.serie}-${datosTicketera.numero}.txt`)
        }
      } catch (err) {
        console.warn('No se pudo abrir ventana de impresión:', err)
        // Método alternativo: descargar archivo
        descargarArchivoTxt(textoTermico, `ticket-egreso-${datosTicketera.serie}-${datosTicketera.numero}.txt`)
      }
    } else {
      // Método alternativo para navegadores sin API de impresión
      descargarArchivoTxt(textoTermico, `ticket-egreso-${datosTicketera.serie}-${datosTicketera.numero}.txt`)
    }
    
  } catch (err: any) {
    console.error('Error al imprimir:', err)
    error.value = 'Error al imprimir el ticket. Por favor, intenta descargar el archivo .txt y ábrelo con tu impresora térmica.'
  } finally {
    imprimiendo.value = false
  }
}

const descargarPDF = async () => {
  if (!egreso.value || generandoPDF.value) return

  generandoPDF.value = true
  error.value = ''

  try {
    const datosTicketera = prepararDatosTicketera()
    
    if (!datosTicketera) {
      error.value = 'No se pudieron preparar los datos para el PDF'
      generandoPDF.value = false
      return
    }

    await descargarPDFEngine(
      'egreso', 
      datosTicketera, 
      `ticket-egreso-${datosTicketera.serie}-${datosTicketera.numero}.pdf`,
      {
        ancho: 80,
        tamanioFuente: 8,
        incluirQR: true,
        textoPie: 'Comprobante de egreso generado electrónicamente'
      }
    )
  } catch (err: any) {
    console.error('Error al descargar el PDF:', err)
    error.value = 'Error al descargar el PDF. Por favor, intenta nuevamente.'
  } finally {
    generandoPDF.value = false
  }
}

// Helper para descargar archivo .txt
const descargarArchivoTxt = (contenido: string, nombreArchivo: string) => {
  const blob = new Blob([contenido], { type: 'text/plain;charset=utf-8' })
  const url = URL.createObjectURL(blob)
  const link = document.createElement('a')
  link.href = url
  link.download = nombreArchivo
  document.body.appendChild(link)
  link.click()
  document.body.removeChild(link)
  URL.revokeObjectURL(url)
}

// Resto de métodos helpers
const getSimboloMoneda = (moneda: string) => {
  return getSimboloMonedaEngine(moneda)
}

const formatNumber = (value: any) => {
  const num = Number(value);
  return isNaN(num) ? '0.00' : formatearNumeroEngine(num)
}

const formatFecha = (fecha: string) => {
  if (!fecha) return ''
  try {
    return new Date(fecha).toLocaleDateString('es-ES')
  } catch {
    return fecha
  }
}

const formatFechaHora = (fecha: string) => {
  if (!fecha) return ''
  try {
    return new Date(fecha).toLocaleString('es-ES', {
      day: '2-digit',
      month: '2-digit',
      year: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    })
  } catch {
    return fecha
  }
}

const getEstadoClass = (estado: string) => {
  switch (estado) {
    case 'pendiente': return 'bg-yellow-100 text-yellow-800'
    case 'activo': return 'bg-green-100 text-green-800'
    case 'anulado': return 'bg-red-100 text-red-800'
    default: return 'bg-gray-100 text-gray-800'
  }
}

const getEstadoTexto = (estado: string) => {
  const textos: { [key: string]: string } = {
    pendiente: 'Pendiente',
    activo: 'Activo',
    anulado: 'Anulado'
  }
  return textos[estado] || estado
}

const getEstadoPagoClass = (estado: string) => {
  switch (estado) {
    case 'pendiente': return 'bg-yellow-100 text-yellow-800'
    case 'parcial': return 'bg-blue-100 text-blue-800'
    case 'pagado': return 'bg-green-100 text-green-800'
    default: return 'bg-gray-100 text-gray-800'
  }
}

const getEstadoPagoTexto = (estado: string) => {
  const textos: { [key: string]: string } = {
    pendiente: 'Pendiente',
    parcial: 'Pago Parcial',
    pagado: 'Pagado'
  }
  return textos[estado] || estado
}

const getColorEvento = (tipo: string) => {
  switch (tipo) {
    case 'creacion': return 'bg-blue-500'
    case 'aprobacion': return 'bg-green-500'
    case 'rechazo': return 'bg-red-500'
    case 'pago': return 'bg-purple-500'
    case 'edicion': return 'bg-yellow-500'
    default: return 'bg-gray-500'
  }
}

// Inicialización
onMounted(() => {
  cargarEgreso()
  
  if (route.query.edit === 'true') {
    setTimeout(() => {
      if (egreso.value) {
        activarEdicion()
      }
    }, 500)
  }
})

// Watch para inicializar el monto del pago cuando se abre el modal
watch(mostrarModalPago, (nuevoValor) => {
  if (nuevoValor) {
    nuevoPago.value.monto = Math.min(saldoPendiente.value, saldoPendiente.value)
  }
})
</script>

<style scoped>
@media print {
  .no-print {
    display: none !important;
  }
}
</style>