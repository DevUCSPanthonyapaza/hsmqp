<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center items-center min-h-screen">
      <div class="text-center">
        <div class="animate-spin rounded-full h-16 w-16 border-b-2 border-purple-600 mx-auto mb-4"></div>
        <p class="text-gray-600">Cargando solicitud...</p>
      </div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="flex justify-center items-center min-h-screen">
      <div class="text-center max-w-md">
        <svg class="w-16 h-16 text-red-500 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
        </svg>
        <h3 class="text-lg font-semibold text-gray-900 mb-2">Error al cargar solicitud</h3>
        <p class="text-gray-600 mb-4">{{ error }}</p>
        <button 
          @click="obtenerSolicitud(id)"
          class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors"
        >
          Reintentar
        </button>
      </div>
    </div>

    <!-- Content -->
    <div v-else-if="solicitudActual">
      <!-- Header -->
      <div class="bg-white border-b border-gray-200 shadow-sm">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between py-6 gap-4">
            <!-- Navegación y Título -->
            <div class="flex items-center space-x-4">
              <NuxtLink 
                to="/egresos/solicitudes"
                class="p-2 hover:bg-purple-50 rounded-lg transition-colors group"
              >
                <svg class="w-5 h-5 text-purple-600 group-hover:text-purple-700" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
                </svg>
              </NuxtLink>
              <div>
                <div class="flex items-center space-x-3">
                  <h1 class="text-2xl font-bold text-gray-900">
                    {{ solicitudActual.codigo }}
                  </h1>
                  <span 
                    :class="[
                      'px-3 py-1 text-sm font-semibold rounded-full border',
                      getEstadoClass(solicitudActual.estado)
                    ]"
                  >
                    {{ getEstadoTexto(solicitudActual.estado) }}
                  </span>
                </div>
                <p class="text-sm text-gray-600 mt-1">
                  {{ modoEdicion ? formData.proveedor_nombre : solicitudActual.proveedor_nombre || 'Proveedor no especificado' }}
                </p>
              </div>
            </div>
            
            <!-- Acciones -->
            <div class="flex flex-wrap gap-3">
              <!-- Botón Editar - Visible para todos -->
              <button
                v-if="puedeEditar && !modoEdicion"
                @click="activarModoEdicion"
                :disabled="loading"
                class="px-4 py-2 border border-purple-600 text-purple-600 rounded-lg font-semibold hover:bg-purple-600 hover:text-white transition-all duration-200 flex items-center shadow-sm hover:shadow-md disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/>
                </svg>
                Editar
              </button>

              <!-- Botón Aprobar - Solo para Mayordomo/Superadmin -->
              <button
                v-if="puedeAprobar && (solicitudActual.estado === 'pendiente' || solicitudActual.estado === 'en_revision') && !modoEdicion"
                @click="handleAprobar"
                :disabled="loading"
                class="px-4 py-2 bg-gradient-to-r from-purple-600 to-purple-700 text-white rounded-lg font-semibold hover:from-purple-700 hover:to-purple-800 transition-all duration-200 flex items-center shadow-lg hover:shadow-xl disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                </svg>
                Aprobar
              </button>

              <button
                @click="imprimirSolicitud"
                class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg font-semibold hover:bg-gray-50 transition-all duration-200 flex items-center shadow-sm hover:shadow-md no-print"
              >
                <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"/>
                </svg>
                Imprimir
              </button>
            </div>
          </div>
        </div>
      </div>

      <!-- Contenido Principal -->
      <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <!-- Tarjetas de Estado -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
          <!-- Estado -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 text-center hover:shadow-md transition-shadow">
            <div class="w-12 h-12 bg-purple-100 rounded-full flex items-center justify-center mx-auto mb-3">
              <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
              </svg>
            </div>
            <div class="text-sm text-gray-500 mb-2">Estado Actual</div>
            <span 
              :class="[
                'px-4 py-2 text-sm font-semibold rounded-full border',
                getEstadoClass(solicitudActual.estado)
              ]"
            >
              {{ getEstadoTexto(solicitudActual.estado) }}
            </span>
          </div>
          
          <!-- Monto -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 text-center hover:shadow-md transition-shadow">
            <div class="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center mx-auto mb-3">
              <svg class="w-6 h-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"/>
              </svg>
            </div>
            <div class="text-sm text-gray-500 mb-2">Monto Solicitado</div>
            <div class="text-2xl font-bold text-purple-600">
              {{ getSimboloMoneda(modoEdicion ? formData.moneda : solicitudActual.moneda) }} 
              {{ formatMonto(modoEdicion ? formData.monto_total : solicitudActual.monto_total) }}
            </div>
            <div v-if="(modoEdicion ? formData.moneda : solicitudActual.moneda) !== 'PEN' && (modoEdicion ? formData.tipo_cambio : solicitudActual.tipo_cambio)" 
                 class="text-sm text-gray-500 mt-1">
              S/ {{ formatMonto(Number(modoEdicion ? formData.monto_total : solicitudActual.monto_total) * Number(modoEdicion ? formData.tipo_cambio : solicitudActual.tipo_cambio)) }}
            </div>
          </div>
          
          <!-- Solicitante -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 text-center hover:shadow-md transition-shadow">
            <div class="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center mx-auto mb-3">
              <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
              </svg>
            </div>
            <div class="text-sm text-gray-500 mb-2">Solicitado por</div>
            <div class="font-semibold text-gray-900">{{ solicitudActual.solicitante_nombre || 'N/A' }}</div>
            <div class="text-sm text-gray-500 mt-1">{{ formatFecha(solicitudActual.created_at) }}</div>
          </div>
        </div>

        <!-- Panel Principal con Tabs -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
          <!-- Navegación de Tabs -->
          <div class="border-b border-gray-200">
            <nav class="flex overflow-x-auto">
              <button
                v-for="tab in tabs"
                :key="tab.id"
                @click="tabActiva = tab.id"
                :class="[
                  'px-6 py-4 text-sm font-semibold border-b-2 transition-all duration-200 whitespace-nowrap flex items-center',
                  tabActiva === tab.id
                    ? 'border-purple-600 text-purple-600 bg-purple-50'
                    : 'border-transparent text-gray-500 hover:text-gray-700 hover:bg-gray-50'
                ]"
              >
                <svg class="w-4 h-4 mr-2" :class="tabActiva === tab.id ? 'text-purple-600' : 'text-gray-400'" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path :d="tab.icono" stroke-linecap="round" stroke-linejoin="round" stroke-width="2"/>
                </svg>
                {{ tab.nombre }}
              </button>
            </nav>
          </div>

          <!-- Contenido de Tabs -->
          <div class="p-6">
            <!-- Información General -->
            <div v-if="tabActiva === 'general'" class="space-y-6">
              <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
                <!-- Información del Proveedor -->
                <div class="space-y-4">
                  <div class="flex items-center space-x-2">
                    <div class="w-8 h-8 bg-purple-100 rounded-lg flex items-center justify-center">
                      <svg class="w-4 h-4 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/>
                      </svg>
                    </div>
                    <h3 class="text-lg font-semibold text-gray-900">Información del Proveedor</h3>
                  </div>
                  
                  <div class="space-y-3">
                    <div class="flex justify-between items-center py-2 border-b border-gray-100">
                      <span class="text-sm font-medium text-gray-500">Nombre</span>
                      <span v-if="!modoEdicion" class="text-sm font-semibold text-gray-900">{{ solicitudActual.proveedor_nombre || 'N/A' }}</span>
                      <input
                        v-else
                        v-model="formData.proveedor_nombre"
                        type="text"
                        class="text-sm border border-gray-300 rounded px-2 py-1 focus:ring-2 focus:ring-purple-500 focus:border-purple-500 w-64"
                        placeholder="Nombre del proveedor"
                      >
                    </div>
            
                  </div>
                </div>
                
                <!-- Información del Gasto -->
                <div class="space-y-4">
                  <div class="flex items-center space-x-2">
                    <div class="w-8 h-8 bg-green-100 rounded-lg flex items-center justify-center">
                      <svg class="w-4 h-4 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/>
                      </svg>
                    </div>
                    <h3 class="text-lg font-semibold text-gray-900">Información del Gasto</h3>
                  </div>
                  
                  <div class="space-y-3">
                    <div class="flex justify-between items-center py-2 border-b border-gray-100">
                      <span class="text-sm font-medium text-gray-500">Tipo de Gasto</span>
                      <span v-if="!modoEdicion" class="text-sm font-semibold text-gray-900">{{ getTipoGastoTexto(solicitudActual.tipo_gasto) }}</span>
                      <select
                        v-else
                        v-model="formData.tipo_gasto"
                        class="text-sm border border-gray-300 rounded px-2 py-1 focus:ring-2 focus:ring-purple-500 focus:border-purple-500 w-64"
                      >
                        <option value="Corriente">Gasto Corriente</option>
                        <option value="Capital">Gasto de Capital</option>
                        <option value="Extraordinario">Gasto Extraordinario</option>
                        <option value="Formacion">Formación y Capacitación</option>
                        <option value="Comunicacion">Comunicación y Difusión</option>
                        <option value="Festividades">Festividades y Liturgias</option>
                      </select>
                    </div>
                    <div class="flex justify-between items-center py-2 border-b border-gray-100">
                      <span class="text-sm font-medium text-gray-500">Moneda</span>
                      <span v-if="!modoEdicion" class="text-sm font-semibold text-gray-900">
                        {{ solicitudActual.moneda }}
                        <span v-if="solicitudActual.moneda !== 'PEN' && solicitudActual.tipo_cambio" class="text-xs text-gray-500 ml-1">
                          (TC: {{ formatMonto(solicitudActual.tipo_cambio) }})
                        </span>
                      </span>
                      <select
                        v-else
                        v-model="formData.moneda"
                        @change="onMonedaChange"
                        class="text-sm border border-gray-300 rounded px-2 py-1 focus:ring-2 focus:ring-purple-500 focus:border-purple-500 w-64"
                      >
                        <option value="PEN">S/ - Soles</option>
                        <option value="USD">$ - Dólares</option>
                        <option value="EUR">€ - Euros</option>
                      </select>
                    </div>
                    <div class="flex justify-between items-center py-2 border-b border-gray-100">
                      <span class="text-sm font-medium text-gray-500">Método de Pago</span>
                      <span v-if="!modoEdicion" class="text-sm font-semibold text-gray-900">{{ solicitudActual.metodo_pago || 'N/A' }}</span>
                      <select
                        v-else
                        v-model="formData.metodo_pago"
                        class="text-sm border border-gray-300 rounded px-2 py-1 focus:ring-2 focus:ring-purple-500 focus:border-purple-500 w-64"
                      >
                        <option value="transferencia">Transferencia</option>
                        <option value="efectivo">Efectivo</option>
                        <option value="cheque">Cheque</option>
                        <option value="tarjeta">Tarjeta</option>
                      </select>
                    </div>
                    <div class="flex justify-between items-center py-2 border-b border-gray-100">
                      <span class="text-sm font-medium text-gray-500">Urgencia</span>
                      <span v-if="!modoEdicion" 
                        :class="[
                          'px-3 py-1 text-xs font-semibold rounded-full',
                          getUrgenciaClass(solicitudActual.urgencia)
                        ]"
                      >
                        {{ getUrgenciaTexto(solicitudActual.urgencia) }}
                      </span>
                      <select
                        v-else
                        v-model="formData.urgencia"
                        class="text-sm border border-gray-300 rounded px-2 py-1 focus:ring-2 focus:ring-purple-500 focus:border-purple-500 w-64"
                      >
                        <option value="normal">Normal</option>
                        <option value="media">Media</option>
                        <option value="alta">Alta</option>
                      </select>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Descripción -->
              <div class="bg-purple-50 rounded-lg border border-purple-200 p-4">
                <div class="flex items-center space-x-2 mb-3">
                  <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h7"/>
                  </svg>
                  <h4 class="text-sm font-semibold text-purple-600">Descripción del Gasto</h4>
                </div>
                <p v-if="!modoEdicion" class="text-purple-700 leading-relaxed">{{ solicitudActual.descripcion || 'Sin descripción' }}</p>
                <textarea
                  v-else
                  v-model="formData.descripcion"
                  rows="3"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white resize-none"
                  placeholder="Describe el gasto..."
                ></textarea>
              </div>

              <!-- Monto Total -->
              <div v-if="modoEdicion" class="bg-white border border-gray-200 rounded-lg p-4">
                <div class="flex items-center space-x-2 mb-3">
                  <svg class="w-5 h-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"/>
                  </svg>
                  <h4 class="text-sm font-semibold text-gray-900">Monto Total</h4>
                </div>
                <div class="flex items-center space-x-4">
                  <div class="flex-1">
                    <label class="block text-sm font-medium text-gray-700 mb-1">Monto</label>
                    <input
                      v-model="formData.monto_total"
                      type="number"
                      step="0.01"
                      min="0"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                      placeholder="0.00"
                    >
                  </div>
                  <div v-if="formData.moneda !== 'PEN'" class="flex-1">
                    <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Cambio</label>
                    <input
                      v-model="formData.tipo_cambio"
                      type="number"
                      step="0.0001"
                      min="0"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                      placeholder="3.750"
                    >
                  </div>
                </div>
              </div>
            </div>

            <!-- Justificación -->
            <div v-if="tabActiva === 'justificacion'" class="space-y-6">
              <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">
                <!-- Justificación Principal -->
                <div class="space-y-4">
                  <div class="flex items-center space-x-2">
                    <div class="w-8 h-8 bg-blue-100 rounded-lg flex items-center justify-center">
                      <svg class="w-4 h-4 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                      </svg>
                    </div>
                    <h3 class="text-lg font-semibold text-gray-900">Justificación del Gasto</h3>
                  </div>
                  
                  <div class="p-4 bg-blue-50 rounded-lg border border-blue-200">
                    <p v-if="!modoEdicion" class="text-blue-700 leading-relaxed">{{ solicitudActual.justificacion || 'Sin justificación' }}</p>
                    <textarea
                      v-else
                      v-model="formData.justificacion"
                      rows="4"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white resize-none"
                      placeholder="Explica la justificación de este gasto..."
                    ></textarea>
                  </div>
                </div>

                <!-- Información Adicional -->
                <div class="space-y-4">
                  <div class="flex items-center space-x-2">
                    <div class="w-8 h-8 bg-orange-100 rounded-lg flex items-center justify-center">
                      <svg class="w-4 h-4 text-orange-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                      </svg>
                    </div>
                    <h3 class="text-lg font-semibold text-gray-900">Información Adicional</h3>
                  </div>
                  
                  <div class="space-y-3">
                    <div class="flex justify-between items-center py-2 border-b border-gray-100">
                      <span class="text-sm font-medium text-gray-500">Urgencia</span>
                      <span v-if="!modoEdicion" 
                        :class="[
                          'px-3 py-1 text-xs font-semibold rounded-full',
                          getUrgenciaClass(solicitudActual.urgencia)
                        ]"
                      >
                        {{ getUrgenciaTexto(solicitudActual.urgencia) }}
                      </span>
                      <select
                        v-else
                        v-model="formData.urgencia"
                        class="text-sm border border-gray-300 rounded px-2 py-1 focus:ring-2 focus:ring-purple-500 focus:border-purple-500 w-64"
                      >
                        <option value="normal">Normal</option>
                        <option value="media">Media</option>
                        <option value="alta">Alta</option>
                      </select>
                    </div>
                    <div class="flex justify-between items-center py-2 border-b border-gray-100">
                      <span class="text-sm font-medium text-gray-500">Fecha Requerida</span>
                      <span v-if="!modoEdicion" class="text-sm font-semibold text-gray-900">{{ formatFecha(solicitudActual.fecha_requerida) || 'N/A' }}</span>
                      <input
                        v-else
                        v-model="formData.fecha_requerida"
                        type="date"
                        class="text-sm border border-gray-300 rounded px-2 py-1 focus:ring-2 focus:ring-purple-500 focus:border-purple-500 w-64"
                      >
                    </div>
                    <div v-if="solicitudActual.fecha_requerida" class="flex justify-between items-center py-2 border-b border-gray-100">
                      <span class="text-sm font-medium text-gray-500">Días Restantes</span>
                      <span class="text-sm font-semibold" :class="getDiasRestantesClass(solicitudActual.fecha_requerida)">
                        {{ getDiasRestantes(solicitudActual.fecha_requerida) }}
                      </span>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Documentos Adjuntos -->
              <div v-if="solicitudActual.documentos && solicitudActual.documentos.length > 0" class="space-y-4">
                <div class="flex items-center space-x-2">
                  <div class="w-8 h-8 bg-gray-100 rounded-lg flex items-center justify-center">
                    <svg class="w-4 h-4 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 13h6m-3-3v6m-9 1V7a2 2 0 012-2h6l2 2h6a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2z"/>
                    </svg>
                  </div>
                  <h3 class="text-lg font-semibold text-gray-900">Documentos Adjuntos</h3>
                </div>
                
                <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
                  <a 
                    v-for="(documento, index) in solicitudActual.documentos"
                    :key="index"
                    :href="documento.ruta_archivo"
                    target="_blank"
                    class="flex items-center justify-between p-3 bg-gray-50 rounded-lg border border-gray-200 hover:border-purple-300 hover:bg-purple-50 transition-colors group"
                  >
                    <div class="flex items-center min-w-0 flex-1">
                      <svg class="w-5 h-5 text-gray-400 group-hover:text-purple-600 mr-3 flex-shrink-0 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                      </svg>
                      <div class="min-w-0 flex-1">
                        <p class="text-sm font-medium text-gray-700 truncate group-hover:text-purple-700">
                          {{ documento.nombre_archivo }}
                        </p>
                        <p v-if="documento.tamano_bytes" class="text-xs text-gray-500">
                          {{ formatBytes(documento.tamano_bytes) }}
                        </p>
                      </div>
                    </div>
                    <svg class="w-5 h-5 text-purple-600 ml-3 flex-shrink-0 opacity-0 group-hover:opacity-100 transition-opacity" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4"/>
                    </svg>
                  </a>
                </div>
              </div>
            </div>

            <!-- Historial -->
            <div v-if="tabActiva === 'historial'" class="space-y-4">
              <div class="flex items-center space-x-2 mb-6">
                <div class="w-8 h-8 bg-yellow-100 rounded-lg flex items-center justify-center">
                  <svg class="w-4 h-4 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                  </svg>
                </div>
                <h3 class="text-lg font-semibold text-gray-900">Historial de la Solicitud</h3>
              </div>
              
              <div v-if="solicitudActual.fecha_aprobacion || solicitudActual.fecha_rechazo" class="space-y-4">
                <div 
                  v-if="solicitudActual.fecha_aprobacion"
                  class="flex items-start space-x-4 p-4 bg-white border border-green-200 rounded-lg"
                >
                  <div class="w-3 h-3 rounded-full mt-2 flex-shrink-0 bg-green-500"></div>
                  <div class="flex-1 min-w-0">
                    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-2">
                      <span class="font-semibold text-gray-900">Solicitud Aprobada</span>
                      <span class="text-sm text-gray-500 whitespace-nowrap">{{ formatFechaHora(solicitudActual.fecha_aprobacion) }}</span>
                    </div>
                    <div v-if="solicitudActual.aprobado_por_nombre" class="text-sm text-gray-600 mt-1">
                      Por: {{ solicitudActual.aprobado_por_nombre }}
                    </div>
                  </div>
                </div>

                <div 
                  v-if="solicitudActual.fecha_rechazo"
                  class="flex items-start space-x-4 p-4 bg-white border border-red-200 rounded-lg"
                >
                  <div class="w-3 h-3 rounded-full mt-2 flex-shrink-0 bg-red-500"></div>
                  <div class="flex-1 min-w-0">
                    <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-2">
                      <span class="font-semibold text-gray-900">Solicitud Rechazada</span>
                      <span class="text-sm text-gray-500 whitespace-nowrap">{{ formatFechaHora(solicitudActual.fecha_rechazo) }}</span>
                    </div>
                    <div v-if="solicitudActual.rechazado_por_nombre" class="text-sm text-gray-600 mt-1">
                      Por: {{ solicitudActual.rechazado_por_nombre }}
                    </div>
                    <div v-if="solicitudActual.motivo_rechazo" class="text-sm text-gray-600 mt-2 p-2 bg-red-50 rounded">
                      {{ solicitudActual.motivo_rechazo }}
                    </div>
                  </div>
                </div>
              </div>

              <div v-else class="text-center py-12">
                <svg class="w-16 h-16 text-gray-300 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
                <p class="text-gray-500">No hay eventos en el historial</p>
              </div>
            </div>
          </div>
        </div>

        <!-- Panel de Revisión (solo para mayordomo) -->
        <div 
          v-if="puedeAprobar && !modoEdicion"
          class="mt-8 bg-gradient-to-r from-purple-50 to-blue-50 rounded-xl border border-purple-200 p-6"
        >
          <div class="flex items-center space-x-3 mb-4">
            <div class="w-10 h-10 bg-white rounded-lg border border-purple-200 flex items-center justify-center">
              <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"/>
              </svg>
            </div>
            <div>
              <h3 class="text-lg font-semibold text-gray-900">Acción de Revisión</h3>
              <p class="text-sm text-gray-600">Toma una decisión sobre esta solicitud</p>
            </div>
          </div>
          
          <div class="space-y-4">
            <div>
              <label class="block text-sm font-semibold text-gray-700 mb-2">
                Comentarios (Opcional)
              </label>
              <textarea
                v-model="comentariosRevision"
                rows="3"
                placeholder="Agrega comentarios sobre tu decisión que serán visibles en el historial..."
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white resize-none transition-colors"
              ></textarea>
            </div>
            
            <div class="flex flex-col sm:flex-row gap-3">
              <button
                @click="handleAprobar"
                :disabled="loading"
                class="flex-1 px-6 py-3 bg-gradient-to-r from-purple-600 to-purple-700 text-white rounded-lg font-semibold hover:from-purple-700 hover:to-purple-800 transition-all duration-200 flex items-center justify-center shadow-lg hover:shadow-xl disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                </svg>
                Aprobar Solicitud
              </button>
              
              <button
                @click="handleRechazar"
                :disabled="loading"
                class="flex-1 px-6 py-3 bg-red-500 text-white rounded-lg font-semibold hover:bg-red-600 transition-all duration-200 flex items-center justify-center shadow-lg hover:shadow-xl disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                </svg>
                Rechazar Solicitud
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Estado cuando no hay solicitud -->
    <div v-else class="flex justify-center items-center min-h-screen">
      <div class="text-center">
        <p class="text-gray-600">No se pudo cargar la solicitud</p>
      </div>
    </div>

    <!-- Botones Flotantes para Edición -->
    <div v-if="modoEdicion" class="fixed bottom-6 right-6 flex flex-col space-y-3 z-50">
      <button
        @click="guardarCambios"
        :disabled="loading || !formValido"
        class="px-6 py-3 bg-green-500 text-white rounded-lg font-semibold hover:bg-green-600 transition-all duration-200 flex items-center shadow-lg hover:shadow-xl disabled:opacity-50 disabled:cursor-not-allowed"
      >
        <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
        </svg>
        Guardar Cambios
      </button>
      
      <button
        @click="cancelarEdicion"
        :disabled="loading"
        class="px-6 py-3 bg-gray-500 text-white rounded-lg font-semibold hover:bg-gray-600 transition-all duration-200 flex items-center shadow-lg hover:shadow-xl disabled:opacity-50 disabled:cursor-not-allowed"
      >
        <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
        </svg>
        Cancelar
      </button>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { useSolicitudesEgreso } from '~/composables/useSolicitudesEgreso'
import { useAuth } from '~/composables/useAuth'

// Configuración de ruta
const route = useRoute()
const router = useRouter()
const id = route.params.id as string

// Composables
const { user, initAuth } = useAuth()
const {
  solicitudActual,
  loading,
  error,
  obtenerSolicitud,
  actualizarSolicitud,
  aprobarSolicitud,
  rechazarSolicitud,
  convertirAEgreso
} = useSolicitudesEgreso()

// Estado local
const tabActiva = ref('general')
const comentariosRevision = ref('')
const modoEdicion = ref(false)

// Datos del formulario local para edición
const formData = ref({
  proveedor_nombre: '',
  categoria: '',
  tipo_gasto: '',
  moneda: 'PEN',
  metodo_pago: '',
  urgencia: 'normal',
  descripcion: '',
  justificacion: '',
  monto_total: 0,
  tipo_cambio: 1,
  fecha_requerida: ''
})

// Validación del formulario
const formValido = computed(() => {
  const data = formData.value
  return data.proveedor_nombre?.trim() && 
         data.categoria?.trim() && 
         data.tipo_gasto?.trim() && 
         data.moneda?.trim() && 
         data.metodo_pago?.trim() && 
         data.descripcion?.trim() && 
         data.monto_total > 0
})

// Computed para permisos
const esMayordomo = computed(() => {
  const roleName = user.value?.role?.name
  return roleName === 'Mayordomo' || roleName === 'Superadministrador'
})

const esSuperadmin = computed(() => {
  const roleName = user.value?.role?.name
  return roleName === 'Superadministrador'
})

const puedeAprobar = computed(() => {
  return esMayordomo.value || esSuperadmin.value
})

const puedeEditar = computed(() => {
  if (!user.value || !solicitudActual.value) {
    console.log('No hay usuario o solicitud actual')
    return false
  }
  console.log('Verificando permisos de edición para usuario:', user.value)
  console.log('Estado de la solicitud:', solicitudActual.value)
  const estado = solicitudActual.value.estado
  const esCreador = solicitudActual.value.solicitante_id === user.value.id
  const estadoPermitido = estado === 'borrador' || estado === 'pendiente'
  
  return estadoPermitido && (esCreador || puedeAprobar.value)
})

watch(solicitudActual, (nuevaSolicitud) => {
  if (nuevaSolicitud && !modoEdicion.value) {
    // Solo actualizar formData si NO estamos en modo edición
    formData.value = {
      proveedor_nombre: nuevaSolicitud.proveedor_nombre || '',
      categoria: nuevaSolicitud.categoria || '',
      tipo_gasto: formData.value.tipo_gasto || '',
      moneda: nuevaSolicitud.moneda || 'PEN',
      metodo_pago: nuevaSolicitud.metodo_pago || '',
      urgencia: nuevaSolicitud.urgencia || 'normal',
      descripcion: nuevaSolicitud.descripcion || '',
      justificacion: nuevaSolicitud.justificacion || '',
      monto_total: nuevaSolicitud.monto_total || 0,
      tipo_cambio: nuevaSolicitud.tipo_cambio || 1,
      fecha_requerida: transformarFechaParaInput(formData.value.fecha_requerida) || ''
    }
  }
}, { immediate: true })

const transformarFechaParaInput = (fechaApi: string) => {
  if (!fechaApi) return ''
  
  // Si es ISO string con timezone
  if (fechaApi.includes('T')) {
    return fechaApi.split('T')[0]
  }
  
  // Si es timestamp
  if (!isNaN(Number(fechaApi))) {
    return new Date(Number(fechaApi)).toISOString().split('T')[0]
  }
  
  // Si ya está en formato YYYY-MM-DD
  if (/^\d{4}-\d{2}-\d{2}$/.test(fechaApi)) {
    return fechaApi
  }
  
  return fechaApi // Dejar como está si no reconocemos el formato
}

// Tabs con iconos
const tabs = [
  { 
    id: 'general', 
    nombre: 'Información General',
    icono: 'M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4'
  },
  { 
    id: 'justificacion', 
    nombre: 'Justificación',
    icono: 'M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z'
  },
  { 
    id: 'historial', 
    nombre: 'Historial',
    icono: 'M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z'
  }
]

// Métodos
const activarModoEdicion = () => {
  modoEdicion.value = true
}

const cancelarEdicion = () => {
  modoEdicion.value = false
  // Restaurar datos originales desde la solicitud actual
  if (solicitudActual.value) {
    formData.value = {
      proveedor_nombre: solicitudActual.value.proveedor_nombre || '',
      categoria: solicitudActual.value.categoria || '',
      tipo_gasto: solicitudActual.value.tipo_gasto || '',
      moneda: solicitudActual.value.moneda || 'PEN',
      metodo_pago: solicitudActual.value.metodo_pago || '',
      urgencia: solicitudActual.value.urgencia || 'normal',
      descripcion: solicitudActual.value.descripcion || '',
      justificacion: solicitudActual.value.justificacion || '',
      monto_total: solicitudActual.value.monto_total || 0,
      tipo_cambio: solicitudActual.value.tipo_cambio || 1,
      fecha_requerida: solicitudActual.value.fecha_requerida || ''
    }
  }
}

const guardarCambios = async () => {
  if (!formValido.value) {
    alert('Por favor complete todos los campos requeridos')
    return
  }

  try {
    console.log('Enviando datos:', formData.value)
    await actualizarSolicitud(id, formData.value)
    modoEdicion.value = false
    await obtenerSolicitud(id) // Recargar datos
  } catch (err: any) {
    console.error('Error al guardar:', err)
    alert('Error al guardar cambios: ' + (err.message || 'Error desconocido'))
  }
}

const onMonedaChange = () => {
  // Si se cambia a PEN, resetear tipo de cambio
  if (formData.value.moneda === 'PEN') {
    formData.value.tipo_cambio = 1
  }
}

const getSimboloMoneda = (moneda: string) => {
  switch (moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return moneda
  }
}

const formatMonto = (monto: any) => {
  if (monto === null || monto === undefined) return '0.00'
  const numero = Number(monto)
  return isNaN(numero) ? '0.00' : numero.toFixed(2)
}

const formatFecha = (fecha: string | undefined) => {
  if (!fecha) return ''
  return new Date(fecha).toLocaleDateString('es-ES', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric'
  })
}

const formatFechaHora = (fecha: string | undefined) => {
  if (!fecha) return ''
  return new Date(fecha).toLocaleString('es-ES', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

const formatBytes = (bytes: number | undefined) => {
  if (!bytes) return '0 Bytes'
  const k = 1024
  const sizes = ['Bytes', 'KB', 'MB', 'GB']
  const i = Math.floor(Math.log(bytes) / Math.log(k))
  return Math.round(bytes / Math.pow(k, i) * 100) / 100 + ' ' + sizes[i]
}

const getDiasRestantes = (fechaRequerida: string | undefined) => {
  if (!fechaRequerida) return 'Sin fecha'
  const hoy = new Date()
  const fecha = new Date(fechaRequerida)
  const diferencia = fecha.getTime() - hoy.getTime()
  const dias = Math.ceil(diferencia / (1000 * 3600 * 24))
  
  if (dias === 0) return 'Hoy'
  if (dias === 1) return '1 día'
  if (dias > 1) return `${dias} días`
  if (dias === -1) return 'Ayer'
  return `Hace ${Math.abs(dias)} días`
}

const getDiasRestantesClass = (fechaRequerida: string | undefined) => {
  if (!fechaRequerida) return 'text-gray-600'
  const hoy = new Date()
  const fecha = new Date(fechaRequerida)
  const diferencia = fecha.getTime() - hoy.getTime()
  const dias = Math.ceil(diferencia / (1000 * 3600 * 24))
  
  if (dias < 0) return 'text-red-600 font-semibold'
  if (dias <= 3) return 'text-orange-600 font-semibold'
  if (dias <= 7) return 'text-yellow-600'
  return 'text-green-600'
}

const getEstadoClass = (estado: string) => {
  switch (estado) {
    case 'borrador':
      return 'bg-gray-50 text-gray-700 border-gray-200'
    case 'pendiente': 
      return 'bg-yellow-50 text-yellow-700 border-yellow-200'
    case 'en_revision':
      return 'bg-blue-50 text-blue-700 border-blue-200'
    case 'aprobado': 
      return 'bg-green-50 text-green-700 border-green-200'
    case 'rechazado': 
      return 'bg-red-50 text-red-700 border-red-200'
    case 'convertido':
      return 'bg-purple-50 text-purple-700 border-purple-200'
    default: 
      return 'bg-gray-50 text-gray-700 border-gray-200'
  }
}

const getEstadoTexto = (estado: string) => {
  const textos: { [key: string]: string } = {
    borrador: 'Borrador',
    pendiente: 'Pendiente',
    en_revision: 'En Revisión',
    aprobado: 'Aprobado',
    rechazado: 'Rechazado',
    convertido: 'Convertido a Egreso'
  }
  return textos[estado] || estado
}

const getTipoGastoTexto = (tipo: string) => {
  const tipos: { [key: string]: string } = {
    corriente: 'Gasto Corriente',
    capital: 'Gasto de Capital',
    extraordinario: 'Gasto Extraordinario',
    formacion: 'Formación y Capacitación',
    comunicacion: 'Comunicación y Difusión'
  }
  return tipos[tipo] || tipo
}

const getUrgenciaClass = (urgencia: string) => {
  switch (urgencia) {
    case 'alta': return 'bg-red-100 text-red-700'
    case 'media': return 'bg-orange-100 text-orange-700'
    case 'normal': return 'bg-green-100 text-green-700'
    default: return 'bg-gray-100 text-gray-700'
  }
}

const getUrgenciaTexto = (urgencia: string) => {
  const textos: { [key: string]: string } = {
    alta: 'Alta Urgencia',
    media: 'Urgencia Media',
    normal: 'Urgencia Normal'
  }
  return textos[urgencia] || urgencia
}

const handleAprobar = async () => {
  if (!confirm('¿Estás seguro de aprobar esta solicitud?')) return
  
  try {
    await aprobarSolicitud(id, user.value!.id)
    await obtenerSolicitud(id) // Recargar
  } catch (err: any) {
    alert('Error al aprobar: ' + (err.message || 'Error desconocido'))
  }
}

const handleRechazar = async () => {
  const motivo = prompt('Ingresa el motivo del rechazo:')
  if (!motivo) return
  
  try {
    await rechazarSolicitud(id, user.value!.id, motivo)
    await obtenerSolicitud(id) // Recargar
  } catch (err: any) {
    alert('Error al rechazar: ' + (err.message || 'Error desconocido'))
  }
}

const handleConvertir = async () => {
  if (!confirm('¿Convertir esta solicitud a egreso formal?')) return
  
  try {
    const resultado = await convertirAEgreso(id, user.value!.id, {
      observaciones: comentariosRevision.value || 'Conversión desde solicitud aprobada'
    })
    
    alert(`Egreso creado exitosamente: ${resultado.numero_documento}`)
    router.push(`/egresos/${resultado.egreso_id}`)
  } catch (err: any) {
    alert('Error al convertir: ' + (err.message || 'Error desconocido'))
  }
}

const imprimirSolicitud = () => {
  window.print()
}

// Cargar solicitud y auth
onMounted(async () => {
  // Inicializar auth si es necesario
  if (!user.value) {
    await initAuth()
  }
  await obtenerSolicitud(id)
})
</script>

<style scoped>
@media print {
  .no-print {
    display: none !important;
  }
  
  .bg-gray-50 {
    background-color: white !important;
  }
  
  .shadow-sm, .shadow-md, .shadow-lg, .shadow-xl {
    box-shadow: none !important;
  }
  
  .border {
    border-color: #e5e7eb !important;
  }
}
</style>