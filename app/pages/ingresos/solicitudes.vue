<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-purple-100 to-indigo-100 p-4 sm:p-6 lg:p-8">
    <!-- Header -->
    <div class="bg-white border-b border-gray-200 shadow-sm">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between py-6 gap-4">
          <!-- Título y Breadcrumb -->
          <div class="flex items-center space-x-4">
            <NuxtLink 
              to="/"
              class="p-2 hover:bg-purple-50 rounded-lg transition-colors group relative"
              data-tooltip="Volver al Inicio"
            >
              <svg class="w-5 h-5 text-purple-600 group-hover:text-purple-700" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
              </svg>
            </NuxtLink>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">Gestión de Solicitudes</h1>
              <p class="text-sm text-gray-600">Revisa y aprueba todas las solicitudes de la hermandad</p>
            </div>
          </div>
          
          <!-- Botón Nueva Solicitud -->
          <div class="flex gap-3">
            <NuxtLink
              to="/egresos/solicitudes/crear"
              class="px-4 py-2 bg-purple-600 text-white rounded-lg font-medium hover:bg-purple-700 transition-colors flex items-center justify-center shadow-sm hover:shadow-md"
            >
              <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
              </svg>
              Nueva Solicitud Egreso
            </NuxtLink>
          </div>
        </div>
        
        <!-- Pestañas -->
        <div class="flex space-x-8 border-b border-gray-200">
          <button
            @click="pestañaActiva = 'ingresos'"
            :class="[
              'py-4 px-1 border-b-2 font-medium text-sm transition-colors',
              pestañaActiva === 'ingresos'
                ? 'border-blue-500 text-blue-600'
                : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
            ]"
          >
            <div class="flex items-center gap-2">
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/>
              </svg>
              Solicitudes de Ingresos
              <span class="bg-blue-100 text-blue-800 text-xs px-2 py-1 rounded-full">
                {{ estadisticasIngresos.pendientes }}
              </span>
            </div>
          </button>
          <button
            @click="pestañaActiva = 'egresos'"
            :class="[
              'py-4 px-1 border-b-2 font-medium text-sm transition-colors',
              pestañaActiva === 'egresos'
                ? 'border-purple-500 text-purple-600'
                : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
            ]"
          >
            <div class="flex items-center gap-2">
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 9V7a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2m2 4h10a2 2 0 002-2v-6a2 2 0 00-2-2H9a2 2 0 00-2 2v6a2 2 0 002 2zm7-5a2 2 0 11-4 0 2 2 0 014 0z"/>
              </svg>
              Solicitudes de Egresos
              <span class="bg-purple-100 text-purple-800 text-xs px-2 py-1 rounded-full">
                {{ estadisticasEgresos.pendientes }}
              </span>
            </div>
          </button>
        </div>
      </div>
    </div>

    <!-- Contenido de Pestañas -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Pestaña Ingresos -->
      <div v-if="pestañaActiva === 'ingresos'">
        <!-- Panel de Filtros -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6 mb-8">
          <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
              <select
                v-model="filtrosIngresos.estado"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              >
                <option value="">Todos</option>
                <option value="pendiente">Pendientes</option>
                <option value="aprobado">Aprobados</option>
                <option value="rechazado">Rechazados</option>
              </select>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Tipo</label>
              <select
                v-model="filtrosIngresos.tipo"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              >
                <option value="">Todos</option>
                <option value="individual">Individual</option>
                <option value="grupo">Grupal</option>
              </select>
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Fecha Inicio</label>
              <input
                v-model="filtrosIngresos.fechaInicio"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              />
            </div>
            
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Fecha Fin</label>
              <input
                v-model="filtrosIngresos.fechaFin"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              />
            </div>
          </div>
          
          <div class="flex justify-end gap-3 mt-4">
            <button
              @click="limpiarFiltrosIngresos"
              class="text-gray-700 font-semibold py-2 px-4 rounded-lg hover:bg-gray-100 transition-colors"
            >
              Limpiar
            </button>
            <button
              @click="cargarSolicitudesIngresos"
              class="bg-blue-600 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded-lg shadow-md transition-colors flex items-center gap-2"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 4a1 1 0 011-1h16a1 1 0 011 1v2.586a1 1 0 01-.293.707l-6.414 6.414a1 1 0 00-.293.707V17l-4 4v-6.586a1 1 0 00-.293-.707L3.293 7.207A1 1 0 013 6.5V4z"></path>
              </svg>
              Filtrar
            </button>
          </div>
        </div>

        <!-- Estadísticas Rápidas -->
        <div class="grid grid-cols-1 sm:grid-cols-3 gap-6 mb-8">
          <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
            <div class="flex items-center justify-between">
              <h3 class="text-sm font-medium text-gray-600 uppercase">Pendientes</h3>
              <div class="w-10 h-10 bg-yellow-100 rounded-lg flex items-center justify-center">
                <svg class="w-5 h-5 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                </svg>
              </div>
            </div>
            <p class="text-2xl font-bold text-gray-900 mt-2">{{ estadisticasIngresos.pendientes }}</p>
            <p class="text-sm text-gray-500 mt-1">Esperando revisión</p>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
            <div class="flex items-center justify-between">
              <h3 class="text-sm font-medium text-gray-600 uppercase">Aprobadas</h3>
              <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
                <svg class="w-5 h-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                </svg>
              </div>
            </div>
            <p class="text-2xl font-bold text-gray-900 mt-2">{{ estadisticasIngresos.aprobadas }}</p>
            <p class="text-sm text-gray-500 mt-1">Este mes</p>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
            <div class="flex items-center justify-between">
              <h3 class="text-sm font-medium text-gray-600 uppercase">Rechazadas</h3>
              <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
                <svg class="w-5 h-5 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                </svg>
              </div>
            </div>
            <p class="text-2xl font-bold text-gray-900 mt-2">{{ estadisticasIngresos.rechazadas }}</p>
            <p class="text-sm text-gray-500 mt-1">Este mes</p>
          </div>
        </div>

        <!-- Lista de Solicitudes de Ingresos -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden">
          <!-- Loading state -->
          <div v-if="loadingIngresos" class="p-8 text-center">
            <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600 mx-auto mb-2"></div>
            <p class="text-gray-600">Cargando solicitudes...</p>
          </div>

          <!-- Empty state -->
          <div v-else-if="solicitudesIngresosFiltradas.length === 0" class="p-8 text-center">
            <svg class="w-12 h-12 mx-auto mb-4 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
            </svg>
            <h3 class="text-lg font-medium text-gray-900 mb-2">No hay solicitudes</h3>
            <p class="text-gray-600 mb-4">No se encontraron solicitudes con los filtros aplicados</p>
          </div>

          <!-- Lista con datos -->
          <div v-else class="divide-y divide-gray-200">
            <div 
              v-for="solicitud in solicitudesIngresosFiltradas" 
              :key="solicitud.id"
              class="p-6 hover:bg-gray-50 transition-colors"
            >
              <div class="flex items-start justify-between">
                <div class="flex-1">
                  <!-- Header de la solicitud -->
                  <div class="flex items-center gap-3 mb-3">
                    <div class="flex items-center gap-2">
                      <div 
                        class="w-3 h-3 rounded-full"
                        :class="{
                          'bg-yellow-500': solicitud.estado === 'pendiente',
                          'bg-green-500': solicitud.estado === 'aprobado',
                          'bg-red-500': solicitud.estado === 'rechazado'
                        }"
                      ></div>
                      <span class="text-sm font-medium text-gray-900">
                        {{ solicitud.tipo === 'individual' ? 'Solicitud Individual' : 'Solicitud Grupal' }}
                      </span>
                    </div>
                    <span 
                      class="px-2 py-1 text-xs font-semibold rounded-full"
                      :class="{
                        'text-yellow-800 bg-yellow-100': solicitud.estado === 'pendiente',
                        'text-green-800 bg-green-100': solicitud.estado === 'aprobado',
                        'text-red-800 bg-red-100': solicitud.estado === 'rechazado'
                      }"
                    >
                      {{ solicitud.estado }}
                    </span>
                    <span class="text-sm text-gray-500">
                      {{ formatearFecha(solicitud.fecha_solicitud) }}
                    </span>
                  </div>

                  <!-- Información del solicitante -->
                  <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mb-4">
                    <div>
                      <h4 class="text-sm font-medium text-gray-700 mb-2">Información del Solicitante</h4>
                      <div class="space-y-1 text-sm">
                        <p><span class="font-medium">Solicitante:</span> {{ solicitud.solicitante_nombre }}</p>
                        <p><span class="font-medium">Documento:</span> {{ solicitud.solicitante_documento }}</p>
                        <p><span class="font-medium">Tipo de Operación:</span> {{ solicitud.tipo_operacion }}</p>
                      </div>
                    </div>

                    <div>
                      <h4 class="text-sm font-medium text-gray-700 mb-2">Detalles de la Solicitud</h4>
                      <div class="space-y-1 text-sm">
                        <p><span class="font-medium">Justificación:</span> {{ solicitud.justificacion }}</p>
                        <p><span class="font-medium">Monto:</span> {{ formatearMoneda(solicitud.monto_total) }}</p>
                        <p v-if="solicitud.hermanos_afectados" class="text-blue-600 font-medium">
                          {{ solicitud.hermanos_afectados.length }} hermano(s) afectado(s)
                        </p>
                      </div>
                    </div>
                  </div>

                  <!-- Lista de hermanos (para solicitudes grupales) -->
                  <div v-if="solicitud.tipo === 'grupo' && solicitud.hermanos_afectados" class="mb-4">
                    <h4 class="text-sm font-medium text-gray-700 mb-2">Hermanos Incluidos</h4>
                    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-2">
                      <div 
                        v-for="hermano in solicitud.hermanos_afectados.slice(0, 6)" 
                        :key="hermano.id"
                        class="bg-gray-50 rounded-lg p-2 text-sm"
                      >
                        <p class="font-medium">{{ hermano.nombre }}</p>
                        <p class="text-gray-600 text-xs">{{ hermano.documento }}</p>
                      </div>
                      <div v-if="solicitud.hermanos_afectados.length > 6" class="bg-gray-50 rounded-lg p-2 text-sm text-center">
                        <p class="text-gray-600">+{{ solicitud.hermanos_afectados.length - 6 }} más</p>
                      </div>
                    </div>
                  </div>

                  <!-- Comentarios de aprobación/rechazo -->
                  <div v-if="solicitud.estado !== 'pendiente'" class="bg-blue-50 border border-blue-200 rounded-lg p-3">
                    <div class="flex items-start gap-2">
                      <svg class="w-4 h-4 text-blue-600 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                      </svg>
                      <div>
                        <p class="text-sm font-medium text-blue-900">
                          {{ solicitud.estado === 'aprobado' ? 'Aprobado por' : 'Rechazado por' }}: 
                          {{ solicitud.revisor_nombre }}
                        </p>
                        <p v-if="solicitud.comentarios_revisor" class="text-sm text-blue-700 mt-1">
                          {{ solicitud.comentarios_revisor }}
                        </p>
                        <p class="text-xs text-blue-600 mt-1">
                          {{ formatearFecha(solicitud.fecha_revision) }}
                        </p>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- Acciones -->
                <div class="ml-6 flex flex-col gap-2" v-if="solicitud.estado === 'pendiente'">
                  <button
                    @click="aprobarSolicitudIngresoHandler(solicitud)"
                    class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm font-medium flex items-center gap-2"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                    </svg>
                    Aprobar
                  </button>
                  <button
                    @click="rechazarSolicitudIngresoHandler(solicitud)"
                    class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm font-medium flex items-center gap-2"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                    Rechazar
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Pestaña Egresos -->
      <div v-if="pestañaActiva === 'egresos'">
        <!-- Panel de Filtros y Vista -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 mb-8">
          <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-4">
            <div class="flex items-center space-x-3">
              <span class="text-sm font-semibold text-gray-700">Filtrar por:</span>
            </div>
            
            <div class="flex flex-wrap gap-3">
              <!-- Filtro Estado -->
              <div class="relative">
                <select 
                  v-model="filtrosEgresos.estado" 
                  class="pl-4 pr-10 py-2 border border-gray-300 rounded-lg bg-white focus:ring-2 focus:ring-purple-500 focus:border-purple-500 appearance-none cursor-pointer"
                >
                  <option value="todos">Todos los estados</option>
                  <option value="borrador">Borrador</option>
                  <option value="pendiente">Pendientes</option>
                  <option value="en_revision">En Revisión</option>
                  <option value="aprobado">Aprobados</option>
                  <option value="rechazado">Rechazados</option>
                  <option value="convertido">Convertidos</option>
                </select>
                <div class="absolute inset-y-0 right-0 flex items-center pr-2 pointer-events-none">
                  <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"/>
                  </svg>
                </div>
              </div>
              
              <!-- Filtro Tipo Gasto -->
              <div class="relative">
                <select 
                  v-model="filtrosEgresos.tipo_gasto" 
                  class="pl-4 pr-10 py-2 border border-gray-300 rounded-lg bg-white focus:ring-2 focus:ring-purple-500 focus:border-purple-500 appearance-none cursor-pointer"
                >
                  <option value="todos">Todos los tipos</option>
                  <option value="corriente">Gasto Corriente</option>
                  <option value="capital">Gasto de Capital</option>
                  <option value="extraordinario">Gasto Extraordinario</option>
                  <option value="formacion">Formación</option>
                  <option value="comunicacion">Comunicación</option>
                </select>
                <div class="absolute inset-y-0 right-0 flex items-center pr-2 pointer-events-none">
                  <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"/>
                  </svg>
                </div>
              </div>
              
              <!-- Filtro Urgencia -->
              <div class="relative">
                <select 
                  v-model="filtrosEgresos.urgencia" 
                  class="pl-4 pr-10 py-2 border border-gray-300 rounded-lg bg-white focus:ring-2 focus:ring-purple-500 focus:border-purple-500 appearance-none cursor-pointer"
                >
                  <option value="todos">Todas las urgencias</option>
                  <option value="normal">Normal</option>
                  <option value="media">Media</option>
                  <option value="alta">Alta</option>
                </select>
                <div class="absolute inset-y-0 right-0 flex items-center pr-2 pointer-events-none">
                  <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"/>
                  </svg>
                </div>
              </div>
              
              <!-- Selector de Vista -->
              <div class="relative flex items-center space-x-2 bg-gray-50 rounded-lg p-1">
                <button
                  @click="vistaActiva = 'tablero'"
                  :class="[
                    'px-3 py-2 rounded-md text-sm font-medium transition-colors',
                    vistaActiva === 'tablero' 
                      ? 'bg-white text-purple-600 shadow-sm' 
                      : 'text-gray-600 hover:text-gray-900'
                  ]"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 17V7m0 10a2 2 0 01-2 2H5a2 2 0 01-2-2V7a2 2 0 012-2h2a2 2 0 012 2m0 10a2 2 0 002 2h2a2 2 0 002-2M9 7a2 2 0 012-2h2a2 2 0 012 2m0 10V7m0 10a2 2 0 002 2h2a2 2 0 002-2V7a2 2 0 00-2-2h-2a2 2 0 00-2 2"/>
                  </svg>
                </button>
                <button
                  @click="vistaActiva = 'lista'"
                  :class="[
                    'px-3 py-2 rounded-md text-sm font-medium transition-colors',
                    vistaActiva === 'lista' 
                      ? 'bg-white text-purple-600 shadow-sm' 
                      : 'text-gray-600 hover:text-gray-900'
                  ]"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 10h16M4 14h16M4 18h16"/>
                  </svg>
                </button>
              </div>
              
              <!-- Contador -->
              <div class="flex items-center px-3 py-2 bg-purple-50 rounded-lg border border-purple-200">
                <span class="text-sm font-medium text-purple-700">{{ solicitudesEgresosFiltradas.length }} solicitudes</span>
              </div>
            </div>
          </div>
        </div>

        <!-- Estadísticas Egresos -->
        <div class="grid grid-cols-1 sm:grid-cols-4 gap-6 mb-8">
          <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
            <div class="flex items-center justify-between">
              <h3 class="text-sm font-medium text-gray-600 uppercase">Pendientes</h3>
              <div class="w-10 h-10 bg-yellow-100 rounded-lg flex items-center justify-center">
                <svg class="w-5 h-5 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                </svg>
              </div>
            </div>
            <p class="text-2xl font-bold text-gray-900 mt-2">{{ estadisticasEgresos.pendientes }}</p>
            <p class="text-sm text-gray-500 mt-1">Esperando revisión</p>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
            <div class="flex items-center justify-between">
              <h3 class="text-sm font-medium text-gray-600 uppercase">En Revisión</h3>
              <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
                <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path>
                </svg>
              </div>
            </div>
            <p class="text-2xl font-bold text-gray-900 mt-2">{{ estadisticasEgresos.en_revision }}</p>
            <p class="text-sm text-gray-500 mt-1">En evaluación</p>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
            <div class="flex items-center justify-between">
              <h3 class="text-sm font-medium text-gray-600 uppercase">Aprobadas</h3>
              <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
                <svg class="w-5 h-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                </svg>
              </div>
            </div>
            <p class="text-2xl font-bold text-gray-900 mt-2">{{ estadisticasEgresos.aprobadas }}</p>
            <p class="text-sm text-gray-500 mt-1">Este mes</p>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
            <div class="flex items-center justify-between">
              <h3 class="text-sm font-medium text-gray-600 uppercase">Rechazadas</h3>
              <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
                <svg class="w-5 h-5 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                </svg>
              </div>
            </div>
            <p class="text-2xl font-bold text-gray-900 mt-2">{{ estadisticasEgresos.rechazadas }}</p>
            <p class="text-sm text-gray-500 mt-1">Este mes</p>
          </div>
        </div>

        <!-- Vista de Tablero Kanban -->
        <div v-if="vistaActiva === 'tablero' && !loadingEgresos && !errorEgresos" class="overflow-x-auto pb-6">
          <div class="flex space-x-6 min-w-max">
            <!-- Columna Borrador -->
            <div class="w-80 flex-shrink-0">
              <div class="bg-gray-50 rounded-t-lg p-4 border-b border-gray-200">
                <div class="flex items-center justify-between">
                  <div class="flex items-center space-x-2">
                    <div class="w-3 h-3 bg-gray-400 rounded-full"></div>
                    <h3 class="font-semibold text-gray-700">Borrador</h3>
                  </div>
                  <span class="bg-gray-200 text-gray-700 text-xs font-medium px-2 py-1 rounded-full">
                    {{ getSolicitudesPorEstado('borrador').length }}
                  </span>
                </div>
                <p class="text-xs text-gray-500 mt-1">Solicitudes en preparación</p>
              </div>
              <div 
                class="bg-gray-50 rounded-b-lg p-4 h-[calc(100vh-300px)] overflow-y-auto space-y-4"
                @drop="onDrop($event, 'borrador')"
                @dragover.prevent
                @dragenter.prevent
              >
                <div
                  v-for="solicitud in getSolicitudesPorEstado('borrador')"
                  :key="solicitud.id"
                  class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 cursor-move hover:shadow-md transition-all duration-200"
                  draggable="true"
                  @dragstart="onDragStart($event, solicitud)"
                >
                  <TarjetaSolicitud
                    :solicitud="solicitud" 
                    :es-mayordomo="esMayordomo"
                    @aprobar="handleAprobarEgreso"
                    @rechazar="handleRechazarEgreso"
                  />
                </div>
                <div 
                  v-if="getSolicitudesPorEstado('borrador').length === 0"
                  class="text-center py-8 text-gray-400"
                >
                  <svg class="w-12 h-12 mx-auto mb-2 opacity-50" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                  </svg>
                  <p class="text-sm">No hay solicitudes en borrador</p>
                </div>
              </div>
            </div>

            <!-- Columna Pendiente -->
            <div class="w-80 flex-shrink-0">
              <div class="bg-yellow-50 rounded-t-lg p-4 border-b border-yellow-200">
                <div class="flex items-center justify-between">
                  <div class="flex items-center space-x-2">
                    <div class="w-3 h-3 bg-yellow-400 rounded-full"></div>
                    <h3 class="font-semibold text-gray-700">Pendiente</h3>
                  </div>
                  <span class="bg-yellow-200 text-yellow-800 text-xs font-medium px-2 py-1 rounded-full">
                    {{ getSolicitudesPorEstado('pendiente').length }}
                  </span>
                </div>
                <p class="text-xs text-gray-500 mt-1">Esperando revisión inicial</p>
              </div>
              <div 
                class="bg-yellow-50 rounded-b-lg p-4 h-[calc(100vh-300px)] overflow-y-auto space-y-4"
                @drop="onDrop($event, 'pendiente')"
                @dragover.prevent
                @dragenter.prevent
              >
                <div
                  v-for="solicitud in getSolicitudesPorEstado('pendiente')"
                  :key="solicitud.id"
                  class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 cursor-move hover:shadow-md transition-all duration-200"
                  draggable="true"
                  @dragstart="onDragStart($event, solicitud)"
                >
                  <TarjetaSolicitud 
                    :solicitud="solicitud" 
                    :es-mayordomo="esMayordomo"
                    @aprobar="handleAprobarEgreso"
                    @rechazar="handleRechazarEgreso"
                  />
                </div>
                <div 
                  v-if="getSolicitudesPorEstado('pendiente').length === 0"
                  class="text-center py-8 text-gray-400"
                >
                  <svg class="w-12 h-12 mx-auto mb-2 opacity-50" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                  </svg>
                  <p class="text-sm">No hay solicitudes pendientes</p>
                </div>
              </div>
            </div>

            <!-- Columna En Revisión -->
            <div class="w-80 flex-shrink-0">
              <div class="bg-blue-50 rounded-t-lg p-4 border-b border-blue-200">
                <div class="flex items-center justify-between">
                  <div class="flex items-center space-x-2">
                    <div class="w-3 h-3 bg-blue-400 rounded-full"></div>
                    <h3 class="font-semibold text-gray-700">En Revisión</h3>
                  </div>
                  <span class="bg-blue-200 text-blue-800 text-xs font-medium px-2 py-1 rounded-full">
                    {{ getSolicitudesPorEstado('en_revision').length }}
                  </span>
                </div>
                <p class="text-xs text-gray-500 mt-1">En proceso de evaluación</p>
              </div>
              <div 
                class="bg-blue-50 rounded-b-lg p-4 h-[calc(100vh-300px)] overflow-y-auto space-y-4"
                @drop="onDrop($event, 'en_revision')"
                @dragover.prevent
                @dragenter.prevent
              >
                <div
                  v-for="solicitud in getSolicitudesPorEstado('en_revision')"
                  :key="solicitud.id"
                  class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 cursor-move hover:shadow-md transition-all duration-200"
                  draggable="true"
                  @dragstart="onDragStart($event, solicitud)"
                >
                  <TarjetaSolicitud 
                    :solicitud="solicitud" 
                    :es-mayordomo="esMayordomo"
                    @aprobar="handleAprobarEgreso"
                    @rechazar="handleRechazarEgreso"
                  />
                </div>
                <div 
                  v-if="getSolicitudesPorEstado('en_revision').length === 0"
                  class="text-center py-8 text-gray-400"
                >
                  <svg class="w-12 h-12 mx-auto mb-2 opacity-50" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"/>
                  </svg>
                  <p class="text-sm">No hay solicitudes en revisión</p>
                </div>
              </div>
            </div>

            <!-- Columna Aprobado -->
            <div class="w-80 flex-shrink-0">
              <div class="bg-green-50 rounded-t-lg p-4 border-b border-green-200">
                <div class="flex items-center justify-between">
                  <div class="flex items-center space-x-2">
                    <div class="w-3 h-3 bg-green-400 rounded-full"></div>
                    <h3 class="font-semibold text-gray-700">Aprobado</h3>
                  </div>
                  <span class="bg-green-200 text-green-800 text-xs font-medium px-2 py-1 rounded-full">
                    {{ getSolicitudesPorEstado('aprobado').length }}
                  </span>
                </div>
                <p class="text-xs text-gray-500 mt-1">Listas para procesar</p>
              </div>
              <div 
                class="bg-green-50 rounded-b-lg p-4 h-[calc(100vh-300px)] overflow-y-auto space-y-4"
                @drop="onDrop($event, 'aprobado')"
                @dragover.prevent
                @dragenter.prevent
              >
                <div
                  v-for="solicitud in getSolicitudesPorEstado('aprobado')"
                  :key="solicitud.id"
                  class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 cursor-move hover:shadow-md transition-all duration-200"
                  draggable="true"
                  @dragstart="onDragStart($event, solicitud)"
                >
                  <TarjetaSolicitud 
                    :solicitud="solicitud" 
                    :es-mayordomo="esMayordomo"
                    @aprobar="handleAprobarEgreso"
                    @rechazar="handleRechazarEgreso"
                  />
                </div>
                <div 
                  v-if="getSolicitudesPorEstado('aprobado').length === 0"
                  class="text-center py-8 text-gray-400"
                >
                  <svg class="w-12 h-12 mx-auto mb-2 opacity-50" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                  </svg>
                  <p class="text-sm">No hay solicitudes aprobadas</p>
                </div>
              </div>
            </div>

            <!-- Columna Rechazado -->
            <div class="w-80 flex-shrink-0">
              <div class="bg-red-50 rounded-t-lg p-4 border-b border-red-200">
                <div class="flex items-center justify-between">
                  <div class="flex items-center space-x-2">
                    <div class="w-3 h-3 bg-red-400 rounded-full"></div>
                    <h3 class="font-semibold text-gray-700">Rechazado</h3>
                  </div>
                  <span class="bg-red-200 text-red-800 text-xs font-medium px-2 py-1 rounded-full">
                    {{ getSolicitudesPorEstado('rechazado').length }}
                  </span>
                </div>
                <p class="text-xs text-gray-500 mt-1">Solicitudes no aprobadas</p>
              </div>
              <div 
                class="bg-red-50 rounded-b-lg p-4 h-[calc(100vh-300px)] overflow-y-auto space-y-4"
                @drop="onDrop($event, 'rechazado')"
                @dragover.prevent
                @dragenter.prevent
              >
                <div
                  v-for="solicitud in getSolicitudesPorEstado('rechazado')"
                  :key="solicitud.id"
                  class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 cursor-move hover:shadow-md transition-all duration-200"
                  draggable="true"
                  @dragstart="onDragStart($event, solicitud)"
                >
                  <TarjetaSolicitud
                    :solicitud="solicitud" 
                    :es-mayordomo="esMayordomo"
                    @aprobar="handleAprobarEgreso"
                    @rechazar="handleRechazarEgreso"
                  />
                </div>
                <div 
                  v-if="getSolicitudesPorEstado('rechazado').length === 0"
                  class="text-center py-8 text-gray-400"
                >
                  <svg class="w-12 h-12 mx-auto mb-2 opacity-50" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                  </svg>
                  <p class="text-sm">No hay solicitudes rechazadas</p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Vista de Lista -->
        <div v-else-if="vistaActiva === 'lista' && !loadingEgresos && !errorEgresos" class="space-y-4">
          <div 
            v-for="solicitud in solicitudesEgresosFiltradas"
            :key="solicitud.id"
            class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover:shadow-lg transition-all duration-200 hover:border-purple-300"
          >
            <TarjetaSolicitud
              :solicitud="solicitud" 
              :es-mayordomo="esMayordomo"
              @aprobar="handleAprobarEgreso"
              @rechazar="handleRechazarEgreso"
            />
          </div>
        </div>

        <!-- Estados de carga y error -->
        <div v-if="loadingEgresos" class="flex justify-center items-center py-16 bg-white rounded-xl border border-gray-200">
          <div class="text-center">
            <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600 mx-auto mb-4"></div>
            <p class="text-gray-600">Cargando solicitudes...</p>
          </div>
        </div>
        
        <div v-else-if="errorEgresos" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
          <svg class="w-12 h-12 text-red-500 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
          </svg>
          <h3 class="text-lg font-semibold text-red-900 mb-2">Error al cargar solicitudes</h3>
          <p class="text-red-700 mb-4">{{ errorEgresos }}</p>
          <button 
            @click="cargarSolicitudesEgresos()"
            class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors"
          >
            Reintentar
          </button>
        </div>
        
        <!-- Estado Vacío -->
        <div 
          v-if="!loadingEgresos && !errorEgresos && solicitudesEgresosFiltradas.length === 0"
          class="text-center py-16 bg-white rounded-xl border border-gray-200"
        >
          <div class="w-24 h-24 bg-purple-100 rounded-full flex items-center justify-center mx-auto mb-4">
            <svg class="w-12 h-12 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
            </svg>
          </div>
          <h3 class="text-lg font-semibold text-gray-900 mb-2">No se encontraron solicitudes</h3>
          <p class="text-gray-600 mb-6 max-w-md mx-auto">
            No hay solicitudes de egresos registradas en este momento
          </p>
          <NuxtLink
            to="/egresos/solicitudes/crear"
            class="inline-flex items-center px-6 py-3 bg-purple-600 text-white rounded-lg font-semibold hover:bg-purple-700 transition-colors shadow-sm hover:shadow-md"
          >
            <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
            </svg>
            Crear Primera Solicitud
          </NuxtLink>
        </div>
      </div>
    </div>

    <!-- Modal de Aprobación/Rechazo -->
    <div v-if="mostrarModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-lg max-w-md w-full">
        <div class="p-6">
          <h3 class="text-lg font-semibold mb-4">
            {{ accionModal === 'aprobar' ? 'Aprobar Solicitud' : 'Rechazar Solicitud' }}
          </h3>
          
          <div class="mb-4">
            <p class="text-sm text-gray-600 mb-2">
              {{ accionModal === 'aprobar' 
                ? '¿Está seguro de aprobar esta solicitud?' 
                : '¿Está seguro de rechazar esta solicitud?' }}
            </p>
            
            <div v-if="accionModal === 'rechazar'" class="mt-4">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Comentarios (opcional)
              </label>
              <textarea
                v-model="comentariosRechazo"
                rows="3"
                placeholder="Explique el motivo del rechazo..."
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-transparent resize-none"
              ></textarea>
            </div>
          </div>
          
          <div class="flex justify-end gap-3">
            <button
              @click="cerrarModal"
              class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
            >
              Cancelar
            </button>
            <button
              @click="confirmarAccion"
              class="px-4 py-2 text-white rounded-lg transition-colors flex items-center gap-2"
              :class="accionModal === 'aprobar' 
                ? 'bg-green-600 hover:bg-green-700' 
                : 'bg-red-600 hover:bg-red-700'"
            >
              {{ accionModal === 'aprobar' ? 'Aprobar' : 'Rechazar' }}
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
// Importaciones
import { ref, reactive, onMounted, computed, watch } from 'vue'
import { useSolicitudesEgreso } from '~/composables/useSolicitudesEgreso'
import { useSolicitudesIngreso } from '~/composables/useSolicitudesIngreso'
import { useAuth } from '~/composables/useAuth'
import TarjetaSolicitud from '~/components/egresos/TarjetaSolicitud.vue'

// Composables
const { user } = useAuth()
const {
  solicitudes: solicitudesEgreso,
  loading: loadingEgresos,
  error: errorEgresos,
  paginacion: paginacionEgresos,
  listarSolicitudes: listarSolicitudesEgreso,
  aprobarSolicitud: aprobarSolicitudEgreso,
  rechazarSolicitud: rechazarSolicitudEgreso,
  aplicarFiltros: aplicarFiltrosEgreso,
  limpiarFiltros: limpiarFiltrosEgreso,
  cambiarPagina: cambiarPaginaEgreso
} = useSolicitudesEgreso()

const {
  loading: loadingIngresos,
  error: errorIngresos,
  obtenerSolicitudes: obtenerSolicitudesIngreso,
  aprobarSolicitud: aprobarSolicitudIngreso,
  rechazarSolicitud: rechazarSolicitudIngreso,
  obtenerEstadisticas: obtenerEstadisticasIngreso
} = useSolicitudesIngreso()

// Estado de pestañas
const pestañaActiva = ref<'ingresos' | 'egresos'>('ingresos')

// Estado para Ingresos
const solicitudesIngresos = ref<any[]>([])
const estadisticasIngresos = ref({
  pendientes: 0,
  aprobadas: 0,
  rechazadas: 0
})

const filtrosIngresos = reactive({
  estado: 'pendiente',
  tipo: '',
  fechaInicio: '',
  fechaFin: ''
})

// Estado para Egresos
const filtrosEgresos = reactive({
  estado: 'todos',
  tipo_gasto: 'todos',
  urgencia: 'todos'
})

const vistaActiva = ref<'tablero' | 'lista'>('tablero')
const solicitudArrastrada = ref<any>(null)

// Estado del modal
const mostrarModal = ref(false)
const accionModal = ref<'aprobar' | 'rechazar'>('aprobar')
const solicitudSeleccionada = ref<any>(null)
const comentariosRechazo = ref('')

// Computed para filtrado
const solicitudesIngresosFiltradas = computed(() => {
  if (!solicitudesIngresos.value.length) return []

  return solicitudesIngresos.value.filter(solicitud => {
    // Filtro por estado
    if (filtrosIngresos.estado && solicitud.estado !== filtrosIngresos.estado) {
      return false
    }
    
    // Filtro por tipo
    if (filtrosIngresos.tipo && solicitud.tipo !== filtrosIngresos.tipo) {
      return false
    }
    
    // Filtro por fecha
    if (filtrosIngresos.fechaInicio || filtrosIngresos.fechaFin) {
      const fechaSolicitud = new Date(solicitud.fecha_solicitud)
      
      if (filtrosIngresos.fechaInicio) {
        const fechaInicio = new Date(filtrosIngresos.fechaInicio)
        if (fechaSolicitud < fechaInicio) return false
      }
      
      if (filtrosIngresos.fechaFin) {
        const fechaFin = new Date(filtrosIngresos.fechaFin)
        fechaFin.setHours(23, 59, 59, 999)
        if (fechaSolicitud > fechaFin) return false
      }
    }
    
    return true
  })
})

const solicitudesEgresosFiltradas = computed(() => {
  return solicitudesEgreso.value.filter(solicitud => {
    // Filtro por estado
    if (filtrosEgresos.estado !== 'todos' && solicitud.estado !== filtrosEgresos.estado) {
      return false
    }
    
    // Filtro por tipo de gasto
    if (filtrosEgresos.tipo_gasto !== 'todos' && solicitud.tipo_gasto !== filtrosEgresos.tipo_gasto) {
      return false
    }
    
    // Filtro por urgencia
    if (filtrosEgresos.urgencia !== 'todos' && solicitud.urgencia !== filtrosEgresos.urgencia) {
      return false
    }
    
    return true
  })
})

const estadisticasEgresos = computed(() => {
  const solicitudes = solicitudesEgreso.value
  return {
    pendientes: solicitudes.filter(s => s.estado === 'pendiente').length,
    en_revision: solicitudes.filter(s => s.estado === 'en_revision').length,
    aprobadas: solicitudes.filter(s => s.estado === 'aprobado').length,
    rechazadas: solicitudes.filter(s => s.estado === 'rechazado').length
  }
})

// Simulación de usuario (reemplaza con tu lógica real)
const esMayordomo = computed(() => String(user.value?.role_id) === '2')

// Watch para aplicar filtros en egresos
watch([() => filtrosEgresos.estado, () => filtrosEgresos.tipo_gasto, () => filtrosEgresos.urgencia], async () => {
  const filtros: any = {}
  
  if (filtrosEgresos.estado !== 'todos') {
    filtros.estado = filtrosEgresos.estado
  }
  
  if (filtrosEgresos.tipo_gasto !== 'todos') {
    filtros.tipo_gasto = filtrosEgresos.tipo_gasto
  }
  
  if (filtrosEgresos.urgencia !== 'todos') {
    filtros.urgencia = filtrosEgresos.urgencia
  }
  
  await aplicarFiltrosEgreso(filtros)
})

// Métodos para Ingresos
const cargarSolicitudesIngresos = async () => {
  try {
    const response = await obtenerSolicitudesIngreso(filtrosIngresos)
    
    if (response.success) {
      solicitudesIngresos.value = response.data || []
      calcularEstadisticasIngresos()
    } else {
      throw new Error(response.message || 'Error al cargar solicitudes')
    }
  } catch (err) {
    console.error('Error al cargar solicitudes de ingresos:', err)
    errorIngresos.value = 'Error al cargar las solicitudes'
  }
}

const calcularEstadisticasIngresos = () => {
  if (!solicitudesIngresos.value.length) return
  
  estadisticasIngresos.value = {
    pendientes: solicitudesIngresos.value.filter(s => s.estado === 'pendiente').length,
    aprobadas: solicitudesIngresos.value.filter(s => s.estado === 'aprobado').length,
    rechazadas: solicitudesIngresos.value.filter(s => s.estado === 'rechazado').length
  }
}

const limpiarFiltrosIngresos = () => {
  Object.assign(filtrosIngresos, {
    estado: 'pendiente',
    tipo: '',
    fechaInicio: '',
    fechaFin: ''
  })
}

const aprobarSolicitudIngresoHandler = (solicitud: any) => {
  solicitudSeleccionada.value = solicitud
  accionModal.value = 'aprobar'
  mostrarModal.value = true
}

const rechazarSolicitudIngresoHandler = (solicitud: any) => {
  solicitudSeleccionada.value = solicitud
  accionModal.value = 'rechazar'
  comentariosRechazo.value = ''
  mostrarModal.value = true
}

// Métodos para Egresos
const cargarSolicitudesEgresos = async () => {
  await listarSolicitudesEgreso()
}

const getSolicitudesPorEstado = (estado: string) => {
  return solicitudesEgresosFiltradas.value.filter(s => s.estado === estado)
}

const onDragStart = (event: DragEvent, solicitud: any) => {
  solicitudArrastrada.value = solicitud
  event.dataTransfer!.effectAllowed = 'move'
}

const onDrop = async (event: DragEvent, nuevoEstado: string) => {
  if (!solicitudArrastrada.value || !esMayordomo.value) return
  
  const solicitudId = solicitudArrastrada.value.id
  
  try {
    if (nuevoEstado === 'aprobado') {
      await aprobarSolicitudEgreso(solicitudId, user.value!.id)
    } else if (nuevoEstado === 'rechazado') {
      const motivo = prompt('Ingresa el motivo del cambio:')
      if (!motivo) return
      await rechazarSolicitudEgreso(solicitudId, user.value!.id, motivo)
    }
    
    await listarSolicitudesEgreso()
  } catch (err: any) {
    alert('Error al cambiar estado: ' + (err.message || 'Error desconocido'))
  }
  
  solicitudArrastrada.value = null
}

const handleAprobarEgreso = async (id: string) => {
  if (!confirm('¿Estás seguro de aprobar esta solicitud?')) return
  
  try {
    await aprobarSolicitudEgreso(id, user.value!.id)
    await listarSolicitudesEgreso()
  } catch (err: any) {
    alert('Error al aprobar: ' + (err.message || 'Error desconocido'))
  }
}

const handleRechazarEgreso = async (id: string) => {
  const motivo = prompt('Ingresa el motivo del rechazo:')
  if (!motivo) return
  
  try {
    await rechazarSolicitudEgreso(id, user.value!.id, motivo)
    await listarSolicitudesEgreso()
  } catch (err: any) {
    alert('Error al rechazar: ' + (err.message || 'Error desconocido'))
  }
}

// Métodos del modal
const confirmarAccion = async () => {
  if (!solicitudSeleccionada.value) return
  
  try {
    if (pestañaActiva.value === 'ingresos') {
      if (accionModal.value === 'aprobar') {
        await aprobarSolicitudIngreso(solicitudSeleccionada.value.id, {
          aprobado_por: user.value!.id,
          comentarios: 'Solicitud aprobada'
        })
      } else {
        await rechazarSolicitudIngreso(solicitudSeleccionada.value.id, {
          rechazado_por: user.value!.id,
          motivo_rechazo: comentariosRechazo.value || 'Solicitud rechazada'
        })
      }
      await cargarSolicitudesIngresos()
    } else {
      if (accionModal.value === 'aprobar') {
        await aprobarSolicitudEgreso(solicitudSeleccionada.value.id, user.value!.id)
      } else {
        await rechazarSolicitudEgreso(solicitudSeleccionada.value.id, user.value!.id, comentariosRechazo.value || 'Solicitud rechazada')
      }
      await listarSolicitudesEgreso()
    }
    
    cerrarModal()
    
    // Mostrar notificación
    alert(`Solicitud ${accionModal.value === 'aprobar' ? 'aprobada' : 'rechazada'} correctamente`)
    
  } catch (err) {
    console.error('Error al procesar solicitud:', err)
    alert('Error al procesar la solicitud')
  }
}

const cerrarModal = () => {
  mostrarModal.value = false
  solicitudSeleccionada.value = null
  comentariosRechazo.value = ''
}

// Helpers
const formatearMoneda = (valor: number) => {
  return new Intl.NumberFormat('es-PE', { style: 'currency', currency: 'PEN' }).format(valor || 0)
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return 'N/A'
  const date = new Date(fecha)
  return date.toLocaleDateString('es-PE', { 
    day: '2-digit', 
    month: '2-digit', 
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

// Hook de ciclo de vida
onMounted(() => {
  cargarSolicitudesIngresos()
  cargarSolicitudesEgresos()
})
</script>

<style scoped>
.line-clamp-2 {
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

/* Mejoras de scroll para columnas */
.overflow-y-auto {
  scrollbar-width: thin;
  scrollbar-color: #c7d2fe #f0f4ff;
}

.overflow-y-auto::-webkit-scrollbar {
  width: 6px;
}

.overflow-y-auto::-webkit-scrollbar-track {
  background: #f0f4ff;
  border-radius: 3px;
}

.overflow-y-auto::-webkit-scrollbar-thumb {
  background: #c7d2fe;
  border-radius: 3px;
}

.overflow-y-auto::-webkit-scrollbar-thumb:hover {
  background: #a5b4fc;
}
</style>