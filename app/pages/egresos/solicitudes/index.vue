<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-purple-100 to-indigo-100 p-4 sm:p-6 lg:p-8">
    <!-- Header -->
    <div class="bg-white border-b border-gray-200 shadow-sm">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between py-6 gap-4">
          <!-- Título y Breadcrumb -->
          <div class="flex items-center space-x-4">
            <NuxtLink 
              to="/egresos"
              class="p-2 hover:bg-purple-50 rounded-lg transition-colors group relative"
              data-tooltip="Volver a Egresos"
            >
              <svg class="w-5 h-5 text-purple-600 group-hover:text-purple-700" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
              </svg>
            </NuxtLink>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">Solicitudes de Egresos</h1>
              <p class="text-sm text-gray-600">Revisa y aprueba las solicitudes de gastos de la hermandad</p>
            </div>
          </div>
          
          <!-- Búsqueda y Filtros Rápidos -->
          <div class="flex flex-col sm:flex-row gap-3">
            <div class="relative flex-1 sm:max-w-xs">
              <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                </svg>
              </div>
              <input
                v-model="filtroBusqueda"
                type="text"
                placeholder="Buscar solicitudes..."
                class="block w-full pl-10 pr-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white placeholder-gray-500"
                data-tooltip="Buscar por proveedor, código o solicitante"
              >
            </div>
            
            <NuxtLink
              to="/egresos/solicitudes/crear"
              class="px-4 py-2 bg-purple-600 text-white rounded-lg font-medium hover:bg-purple-700 transition-colors flex items-center justify-center shadow-sm hover:shadow-md relative"
              data-tooltip="Crear nueva solicitud de egreso"
            >
              <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
              </svg>
              Nueva Solicitud
            </NuxtLink>
          </div>
        </div>
      </div>
    </div>

    <!-- Contenido Principal -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Panel de Filtros y Vista -->
      <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 mb-8">
        <div class="flex flex-col lg:flex-row lg:items-center lg:justify-between gap-4">
          <div class="flex items-center space-x-3">
            <span class="text-sm font-semibold text-gray-700">Filtrar por:</span>
          </div>
          
          <div class="flex flex-wrap gap-3">
            <!-- Filtro Estado -->
            <div class="relative" data-tooltip="Filtrar por estado de solicitud">
              <select 
                v-model="filtroEstado" 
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
            <div class="relative" data-tooltip="Filtrar por tipo de gasto">
              <select 
                v-model="filtroTipoGasto" 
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
            <div class="relative" data-tooltip="Filtrar por nivel de urgencia">
              <select 
                v-model="filtroUrgencia" 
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
            <div class="relative flex items-center space-x-2 bg-gray-50 rounded-lg p-1" data-tooltip="Cambiar entre vista de tablero y lista">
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
            <div class="flex items-center px-3 py-2 bg-purple-50 rounded-lg border border-purple-200" data-tooltip="Total de solicitudes filtradas">
              <span class="text-sm font-medium text-purple-700">{{ solicitudesFiltradas.length }} solicitudes</span>
            </div>
          </div>
        </div>
      </div>

      <!-- Vista de Tablero Kanban -->
      <div v-if="vistaActiva === 'tablero' && !loading && !error" class="overflow-x-auto pb-6">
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
                data-tooltip="Arrastra para cambiar estado"
              >
                <TarjetaSolicitud 
                  :solicitud="solicitud" 
                  :es-mayordomo="esMayordomo"
                  @aprobar="handleAprobar"
                  @rechazar="handleRechazar"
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
                data-tooltip="Arrastra para cambiar estado"
              >
                <TarjetaSolicitud 
                  :solicitud="solicitud" 
                  :es-mayordomo="esMayordomo"
                  @aprobar="handleAprobar"
                  @rechazar="handleRechazar"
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
                data-tooltip="Arrastra para cambiar estado"
              >
                <TarjetaSolicitud 
                  :solicitud="solicitud" 
                  :es-mayordomo="esMayordomo"
                  @aprobar="handleAprobar"
                  @rechazar="handleRechazar"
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
                data-tooltip="Arrastra para cambiar estado"
              >
                <TarjetaSolicitud 
                  :solicitud="solicitud" 
                  :es-mayordomo="esMayordomo"
                  @aprobar="handleAprobar"
                  @rechazar="handleRechazar"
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
                data-tooltip="Arrastra para cambiar estado"
              >
                <TarjetaSolicitud 
                  :solicitud="solicitud" 
                  :es-mayordomo="esMayordomo"
                  @aprobar="handleAprobar"
                  @rechazar="handleRechazar"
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

      <!-- Vista de Lista (para móviles y alternativa) -->
      <div v-else-if="vistaActiva === 'lista' && !loading && !error" class="space-y-4">
        <div 
          v-for="solicitud in solicitudesFiltradas"
          :key="solicitud.id"
          class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover:shadow-lg transition-all duration-200 hover:border-purple-300"
        >
          <TarjetaSolicitud 
            :solicitud="solicitud" 
            :es-mayordomo="esMayordomo"
            @aprobar="handleAprobar"
            @rechazar="handleRechazar"
          />
        </div>
      </div>

      <!-- Estados de carga y error -->
      <div v-if="loading" class="flex justify-center items-center py-16 bg-white rounded-xl border border-gray-200">
        <div class="text-center">
          <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600 mx-auto mb-4"></div>
          <p class="text-gray-600">Cargando solicitudes...</p>
        </div>
      </div>
      
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <svg class="w-12 h-12 text-red-500 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
        </svg>
        <h3 class="text-lg font-semibold text-red-900 mb-2">Error al cargar solicitudes</h3>
        <p class="text-red-700 mb-4">{{ error }}</p>
        <button 
          @click="listarSolicitudes()"
          class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors"
        >
          Reintentar
        </button>
      </div>
      
      <!-- Estado Vacío -->
      <div 
        v-if="!loading && !error && solicitudesFiltradas.length === 0"
        class="text-center py-16 bg-white rounded-xl border border-gray-200"
      >
        <div class="w-24 h-24 bg-purple-100 rounded-full flex items-center justify-center mx-auto mb-4">
          <svg class="w-12 h-12 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
          </svg>
        </div>
        <h3 class="text-lg font-semibold text-gray-900 mb-2">No se encontraron solicitudes</h3>
        <p class="text-gray-600 mb-6 max-w-md mx-auto">
          {{ filtroBusqueda || filtroEstado !== 'todos' || filtroTipoGasto !== 'todos' || filtroUrgencia !== 'todos'
              ? 'Intenta ajustar los filtros para ver más resultados' 
              : 'No hay solicitudes de egresos registradas en este momento' }}
        </p>
        <NuxtLink
          v-if="!filtroBusqueda && filtroEstado === 'todos' && filtroTipoGasto === 'todos' && filtroUrgencia === 'todos'"
          to="/egresos/solicitudes/crear"
          class="inline-flex items-center px-6 py-3 bg-purple-600 text-white rounded-lg font-semibold hover:bg-purple-700 transition-colors shadow-sm hover:shadow-md"
        >
          <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
          </svg>
          Crear Primera Solicitud
        </NuxtLink>
        <button
          v-else
          @click="handleLimpiarFiltros"
          class="inline-flex items-center px-6 py-3 border border-gray-300 text-gray-700 rounded-lg font-semibold hover:bg-gray-50 transition-colors"
        >
          <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
          </svg>
          Limpiar Filtros
        </button>
      </div>
    </div>

    <!-- Tooltip Container -->
    <div id="tooltip-container" class="fixed z-50"></div>
  </div>
</template>

<script lang="ts" setup>
import { useSolicitudesEgreso } from '~/composables/useSolicitudesEgreso'
import { useAuth } from '~/composables/useAuth'
import TarjetaSolicitud from '~/components/egresos/TarjetaSolicitud.vue'

// Composables
const { user } = useAuth()
const {
  solicitudes,
  loading,
  error,
  paginacion,
  listarSolicitudes,
  aprobarSolicitud,
  rechazarSolicitud,
  aplicarFiltros,
  limpiarFiltros,
  cambiarPagina
} = useSolicitudesEgreso()

// Estado local
const filtroBusqueda = ref('')
const filtroEstado = ref('todos')
const filtroTipoGasto = ref('todos')
const filtroUrgencia = ref('todos')
const vistaActiva = ref<'tablero' | 'lista'>('tablero')
const solicitudArrastrada = ref<any>(null)

// Verificar si es mayordomo
const esMayordomo = computed(() => String(user.value?.role_id) === '2')

// Cargar solicitudes al montar
onMounted(async () => {
  await listarSolicitudes()
  inicializarTooltips()
})

// Watch para aplicar filtros cuando cambian
watch([filtroBusqueda, filtroEstado, filtroTipoGasto, filtroUrgencia], async () => {
  const filtros: any = {}
  
  if (filtroBusqueda.value) {
    filtros.search = filtroBusqueda.value
  }
  
  if (filtroEstado.value !== 'todos') {
    filtros.estado = filtroEstado.value
  }
  
  if (filtroTipoGasto.value !== 'todos') {
    filtros.tipo_gasto = filtroTipoGasto.value
  }
  
  if (filtroUrgencia.value !== 'todos') {
    filtros.urgencia = filtroUrgencia.value
  }
  
  await aplicarFiltros(filtros)
})

// Computed
const solicitudesFiltradas = computed(() => solicitudes.value)

// Métodos
const getSolicitudesPorEstado = (estado: string) => {
  return solicitudesFiltradas.value.filter(s => s.estado === estado)
}

const onDragStart = (event: DragEvent, solicitud: any) => {
  solicitudArrastrada.value = solicitud
  event.dataTransfer!.effectAllowed = 'move'
}

const onDrop = async (event: DragEvent, nuevoEstado: string) => {
  if (!solicitudArrastrada.value || !esMayordomo) return
  
  const solicitudId = solicitudArrastrada.value.id
  
  try {
    if (nuevoEstado === 'aprobado') {
      await aprobarSolicitud(solicitudId, user.value!.id)
    } else if (nuevoEstado === 'rechazado') {
      const motivo = prompt('Ingresa el motivo del cambio:')
      if (!motivo) return
      await rechazarSolicitud(solicitudId, user.value!.id, motivo)
    }
    
    await listarSolicitudes()
  } catch (err: any) {
    alert('Error al cambiar estado: ' + (err.message || 'Error desconocido'))
  }
  
  solicitudArrastrada.value = null
}

const inicializarTooltips = () => {
  // Implementación básica de tooltips
  document.addEventListener('mouseover', (e) => {
    const target = e.target as HTMLElement
    const tooltipText = target.getAttribute('data-tooltip')
    
    if (tooltipText) {
      const tooltip = document.createElement('div')
      tooltip.className = 'absolute z-50 px-2 py-1 text-xs text-white bg-gray-900 rounded shadow-lg whitespace-nowrap'
      tooltip.textContent = tooltipText
      tooltip.id = 'dynamic-tooltip'
      
      const rect = target.getBoundingClientRect()
      tooltip.style.top = `${rect.top - 30}px`
      tooltip.style.left = `${rect.left + (rect.width / 2)}px`
      tooltip.style.transform = 'translateX(-50%)'
      
      document.getElementById('tooltip-container')!.appendChild(tooltip)
    }
  })
  
  document.addEventListener('mouseout', (e) => {
    const target = e.target as HTMLElement
    if (target.getAttribute('data-tooltip')) {
      const tooltip = document.getElementById('dynamic-tooltip')
      if (tooltip) tooltip.remove()
    }
  })
}

const handleAprobar = async (id: string) => {
  if (!confirm('¿Estás seguro de aprobar esta solicitud?')) return
  
  try {
    await aprobarSolicitud(id, user.value!.id)
    await listarSolicitudes()
  } catch (err: any) {
    alert('Error al aprobar: ' + (err.message || 'Error desconocido'))
  }
}

const handleRechazar = async (id: string) => {
  const motivo = prompt('Ingresa el motivo del rechazo:')
  if (!motivo) return
  
  try {
    await rechazarSolicitud(id, user.value!.id, motivo)
    await listarSolicitudes()
  } catch (err: any) {
    alert('Error al rechazar: ' + (err.message || 'Error desconocido'))
  }
}

const handleLimpiarFiltros = async () => {
  filtroBusqueda.value = ''
  filtroEstado.value = 'todos'
  filtroTipoGasto.value = 'todos'
  filtroUrgencia.value = 'todos'
  limpiarFiltros()
  await listarSolicitudes()
}

// Métodos de utilidad para formateo
const getSimboloMoneda = (moneda: string) => {
  switch (moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return moneda
  }
}

const formatFecha = (fecha: string) => {
  if (!fecha) return 'No especificada'
  try {
    return new Date(fecha).toLocaleDateString('es-ES', {
      day: '2-digit',
      month: '2-digit',
      year: 'numeric'
    })
  } catch {
    return 'Fecha inválida'
  }
}

const formatMonto = (monto: any) => {
  if (monto === null || monto === undefined) return '0.00'
  const numero = Number(monto)
  return isNaN(numero) ? '0.00' : numero.toFixed(2)
}

const getTipoGastoTexto = (tipo: string) => {
  const tipos: { [key: string]: string } = {
    corriente: 'Gasto Corriente',
    capital: 'Gasto de Capital',
    extraordinario: 'Gasto Extraordinario',
    formacion: 'Formación y Capacitación',
    comunicacion: 'Comunicación y Difusión',
    Festividades: 'Festividades y Liturgias'
  }
  return tipos[tipo] || tipo
}

const getEstadoClass = (estado: string) => {
  switch (estado) {
    case 'borrador': return 'bg-gray-50 text-gray-700 border-gray-200'
    case 'pendiente': return 'bg-yellow-50 text-yellow-700 border-yellow-200'
    case 'en_revision': return 'bg-blue-50 text-blue-700 border-blue-200'
    case 'aprobado': return 'bg-green-50 text-green-700 border-green-200'
    case 'rechazado': return 'bg-red-50 text-red-700 border-red-200'
    case 'convertido': return 'bg-purple-50 text-purple-700 border-purple-200'
    default: return 'bg-gray-50 text-gray-700 border-gray-200'
  }
}

const getEstadoTexto = (estado: string) => {
  const textos: { [key: string]: string } = {
    borrador: 'Borrador',
    pendiente: 'Pendiente',
    en_revision: 'En Revisión',
    aprobado: 'Aprobado',
    rechazado: 'Rechazado',
    convertido: 'Convertido'
  }
  return textos[estado] || estado
}

const getUrgenciaClass = (urgencia: string) => {
  switch (urgencia) {
    case 'alta': return 'bg-red-100 text-red-700'
    case 'media': return 'bg-orange-100 text-orange-700'
    case 'normal': return 'bg-green-100 text-green-700'
    default: return 'bg-gray-100 text-gray-700'
  }
}

const getDiasRestantes = (fechaRequerida: string) => {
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

const getDiasRestantesClass = (fechaRequerida: string) => {
  const hoy = new Date()
  const fecha = new Date(fechaRequerida)
  const diferencia = fecha.getTime() - hoy.getTime()
  const dias = Math.ceil(diferencia / (1000 * 3600 * 24))
  
  if (dias < 0) return 'text-red-600 font-medium'
  if (dias <= 3) return 'text-orange-600 font-medium'
  if (dias <= 7) return 'text-yellow-600'
  return 'text-green-600'
}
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