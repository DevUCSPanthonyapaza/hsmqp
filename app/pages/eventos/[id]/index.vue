<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-amber-50">
    <!-- Header Mejorado -->
    <header class="bg-white shadow-sm border-b border-purple-100 sticky top-0 z-10">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between py-4">
          <div class="flex items-center gap-4">
            <button 
              @click="navigateTo('/eventos')"
              class="text-purple-700 hover:text-purple-900 transition-all flex items-center gap-2 font-medium bg-purple-50 hover:bg-purple-100 px-4 py-2 rounded-lg"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
              </svg>
              Volver a Eventos
            </button>
          </div>
          
         <!-- BOTÓN EDITAR AÑADIDO AQUÍ -->
      <div class="flex items-center gap-3">
        <button
          v-if="puedeEditar"
          @click="editarEvento"
          class="flex items-center gap-2 px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors"
        >
          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/>
          </svg>
          Editar Evento
        </button>
      </div>
        </div>
      </div>
    </header>

    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Loading State -->
      <div v-if="loading" class="flex justify-center items-center py-20">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600"></div>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <div class="text-red-600 text-lg font-semibold mb-2">Error al cargar el evento</div>
        <p class="text-red-500 mb-4">{{ error }}</p>
        <button 
          @click="loadEventData"
          class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg transition-colors"
        >
          Reintentar
        </button>
      </div>

      <!-- Event Data -->
      <div v-else-if="event" class="space-y-8">
        <!-- Encabezado del Evento Mejorado -->
        <div class="bg-gradient-to-br from-purple-600 via-purple-700 to-purple-800 rounded-2xl shadow-xl text-white overflow-hidden mb-8 relative">
          <div class="absolute inset-0 bg-[radial-gradient(ellipse_at_top_right,_var(--tw-gradient-stops))] from-white/20 via-transparent to-transparent"></div>

          <div class="p-6 md:p-8">
            <div class="flex flex-col md:flex-row justify-between items-start md:items-center gap-6">
              <div class="flex-1">
                <div class="inline-flex items-center gap-2 bg-white/20 backdrop-blur-sm px-3 py-1 rounded-full text-sm mb-4">
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                  </svg>
                  <span>{{ formatDate(event.date) }}</span>
                </div>
                <h1 class="text-2xl md:text-3xl font-bold mb-2">{{ event.title }}</h1>
                <p class="text-purple-100 text-base md:text-lg max-w-3xl">{{ event.description }}</p>
              </div>
              <div class="flex items-center gap-3 bg-white/15 backdrop-blur-sm rounded-xl p-4">
                <div class="text-center">
                  <div class="text-xl md:text-2xl font-bold">{{ event.attendees || 0 }}</div>
                  <div class="text-xs md:text-sm text-purple-200">Asistentes</div>
                </div>
                <div class="h-10 w-px bg-purple-300"></div>
                <div class="text-center">
                  <div class="text-xl md:text-2xl font-bold">{{ event.capacity }}</div>
                  <div class="text-xs md:text-sm text-purple-200">Capacidad</div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
          <!-- Información Principal -->
          <div class="lg:col-span-2 space-y-6">
            <!-- Detalles del Evento Mejorado -->
            <div class="bg-white rounded-xl shadow-sm border border-purple-100 overflow-hidden">
              <div class="bg-gradient-to-br from-purple-600 to-purple-700 px-6 py-4">
                <h2 class="text-lg md:text-xl font-bold text-white flex items-center gap-2">
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                  </svg>
                  Detalles del Evento
                </h2>
              </div>
              <div class="p-6">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                  <div class="space-y-4">
                    <div class="flex items-start gap-3">
                      <div class="bg-purple-50 p-2 rounded-lg">
                        <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                        </svg>
                      </div>
                      <div>
                        <h3 class="font-semibold text-gray-900">Ubicación</h3>
                        <p class="text-gray-600">{{ event.location }}</p>
                        <p class="text-sm text-purple-600 mt-1 flex items-center gap-1">
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 20l-5.447-2.724A1 1 0 013 16.382V5.618a1 1 0 011.447-.894L9 7m0 13l6-3m-6 3V7m6 10l4.553 2.276A1 1 0 0021 18.382V7.618a1 1 0 00-.553-.894L15 4m0 13V4m0 0L9 7"/>
                          </svg>
                          {{ event.locationType }}
                        </p>
                      </div>
                    </div>

                    <div class="flex items-start gap-3">
                      <div class="bg-amber-50 p-2 rounded-lg">
                        <svg class="w-5 h-5 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                        </svg>
                      </div>
                      <div>
                        <h3 class="font-semibold text-gray-900">Horario</h3>
                        <p class="text-gray-600">{{ formatTime(event.startTime) }} - {{ formatTime(event.endTime) }}</p>
                        <p class="text-sm text-amber-600 mt-1">
                          Duración: {{ calculateDuration(event.startTime, event.endTime) }}
                        </p>
                      </div>
                    </div>
                  </div>

                  <div class="space-y-4">
                    <div class="flex items-start gap-3">
                      <div class="bg-blue-50 p-2 rounded-lg">
                        <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                        </svg>
                      </div>
                      <div>
                        <h3 class="font-semibold text-gray-900">Organizador</h3>
                        <p class="text-gray-600 uppercase">{{ event.organizer.name }}</p>
                        <p class="text-sm text-blue-600 mt-1">{{ event.organizer.role }}</p>
                      </div>
                    </div>

                    <div class="flex items-start gap-3">
                      <div class="bg-green-50 p-2 rounded-lg">
                        <svg class="w-5 h-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"/>
                        </svg>
                      </div>
                      <div>
                        <h3 class="font-semibold text-gray-900">Estado</h3>
                        <div class="inline-flex items-center gap-2 px-3 py-1 rounded-full text-sm font-medium"
                          :class="{
                            'bg-green-100 text-green-800': event.status === 'confirmed',
                            'bg-yellow-100 text-yellow-800': event.status === 'pending',
                            'bg-red-100 text-red-800': event.status === 'cancelled'
                          }">
                          <div class="w-2 h-2 rounded-full" 
                            :class="{
                              'bg-green-500': event.status === 'confirmed',
                              'bg-yellow-500': event.status === 'pending',
                              'bg-red-500': event.status === 'cancelled'
                            }"></div>
                          {{ getStatusText(event.status) }}
                        </div>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- Descripción Extendida -->
                <div class="mt-6 pt-6 border-t border-gray-100">
                  <h3 class="font-semibold text-gray-900 mb-3">Descripción Completa</h3>
                  <p class="text-gray-700 leading-relaxed">{{ event.fullDescription }}</p>
                </div>
              </div>
            </div>

            <!-- Asistentes Confirmados con Filtros -->
            <div class="bg-white rounded-xl shadow-sm border border-purple-100 overflow-hidden">
              <div class="bg-gradient-to-br from-amber-500 to-amber-600 px-6 py-4">
                <div class="flex flex-col md:flex-row justify-between items-start md:items-center gap-4">
                  <h2 class="text-lg md:text-xl font-bold text-white flex items-center gap-2">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m13.5-9a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z"/>
                    </svg>
                    Asistentes Confirmados ({{ filteredAttendees.length }})
                  </h2>
                  
                  <!-- Filtros Rápidos -->
                  <div class="flex flex-wrap gap-2">
                    <button 
                      v-for="filter in filters" 
                      :key="filter.id"
                      @click="toggleFilter(filter.id)"
                      class="px-3 py-1 rounded-full text-sm font-medium transition-all"
                      :class="activeFilters.includes(filter.id) 
                        ? 'bg-white text-amber-700 shadow-sm' 
                        : 'bg-white/20 text-white hover:bg-white/30'"
                    >
                      {{ filter.nombre }}
                    </button>
                  </div>
                </div>
              </div>
              
              <div class="p-6">
                <!-- Estadísticas Rápidas -->
                <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-6">
                  <div class="bg-purple-50 p-3 rounded-lg text-center">
                    <div class="text-lg font-bold text-purple-700">{{ event.attendees || 0 }}</div>
                    <div class="text-xs text-purple-600">Total</div>
                  </div>
                  <div class="bg-blue-50 p-3 rounded-lg text-center">
                    <div class="text-lg font-bold text-blue-700">{{ countByRole('Cargador') }}</div>
                    <div class="text-xs text-blue-600">Cargadores</div>
                  </div>
                  <div class="bg-green-50 p-3 rounded-lg text-center">
                    <div class="text-lg font-bold text-green-700">{{ countByRole('Saumador') }}</div>
                    <div class="text-xs text-green-600">Saumadores</div>
                  </div>
                  <div class="bg-amber-50 p-3 rounded-lg text-center">
                    <div class="text-lg font-bold text-amber-700">{{ countByRole('Cantora') }}</div>
                    <div class="text-xs text-amber-600">Cantoras</div>
                  </div>
                </div>
                
                <!-- Lista de Asistentes -->
                <div v-if="filteredAttendees.length > 0" class="space-y-3">
                  <div v-for="attendee in filteredAttendees" :key="attendee.id" 
                    class="flex items-center gap-4 p-4 bg-gray-50 rounded-lg hover:bg-gray-100 transition-colors">
                    <div class="w-10 h-10 bg-gradient-to-r from-purple-400 to-purple-600 rounded-full flex items-center justify-center text-white font-bold text-sm">
                      {{ getInitials(attendee.name) }}
                    </div>
                    <div class="flex-1 min-w-0">
                      <h3 class="font-semibold text-gray-900 truncate">{{ attendee.name }} {{ attendee.apellidos }}</h3>
                      <div class="flex flex-wrap gap-2 mt-1">
                        <span class="text-xs bg-purple-100 text-purple-700 px-2 py-1 rounded">{{ attendee.role }}</span>
                        <span class="text-xs bg-blue-100 text-blue-700 px-2 py-1 rounded">DNI: {{ attendee.dni }}</span>
                        <span class="text-xs bg-green-100 text-green-700 px-2 py-1 rounded">Código: {{ attendee.codigo }}</span>
                      </div>
                    </div>
                    <div class="text-right hidden sm:block">
                      <div class="text-xs text-gray-500">Confirmado el</div>
                      <div class="text-sm font-medium text-gray-900">{{ formatShortDate(attendee.confirmedAt) }}</div>
                    </div>

                    <button 
                      @click="confirmDeleteAttendee(attendee.id, `${attendee.name} ${attendee.apellidos}`)"
                      class=" text-red-600 hover:bg-red-50 rounded-lg"
                      title="Eliminar asistencia"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/>
                      </svg>
                    </button>
                  </div>
                </div>
                <div v-else class="text-center py-8">
                  <div class="text-4xl mb-4">👥</div>
                  <h3 class="text-lg font-semibold text-gray-900 mb-2">No hay asistentes que coincidan con los filtros</h3>
                  <p class="text-gray-600">Intenta con otros criterios de búsqueda.</p>
                </div>
              </div>
            </div>
          </div>

          <!-- Panel Lateral Mejorado -->
          <div class="space-y-6">
            <!-- Información Adicional Mejorada -->
            <div class="bg-white rounded-xl shadow-sm border border-purple-100 overflow-hidden">
              <div class="bg-gradient-to-br from-purple-600 to-purple-700 px-6 py-4">
                <h2 class="text-lg md:text-xl font-bold text-white">Información del Evento</h2>
              </div>
              <div class="p-6 space-y-4">
                <div>
                  <h3 class="font-semibold text-gray-900 mb-2">Código del Evento</h3>
                  <div class="bg-purple-50 p-3 rounded-lg font-mono text-purple-800 text-sm">{{ event.code }}</div>
                </div>
                
                <div>
                  <h3 class="font-semibold text-gray-900 mb-2">Categoría</h3>
                  <div class="inline-flex items-center gap-2 bg-purple-100 text-purple-800 px-3 py-1 rounded-full text-sm font-medium">
                    {{ event.category }}
                  </div>
                </div>
                
                <div>
                  <h3 class="font-semibold text-gray-900 mb-2">Requisitos</h3>
                  <ul class="space-y-2">
                    <li v-for="requirement in event.requirements" :key="requirement" 
                      class="flex items-center gap-2 text-sm text-gray-700">
                      <svg class="w-4 h-4 text-green-500 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                      </svg>
                      {{ requirement }}
                    </li>
                  </ul>
                </div>
              </div>
            </div>

            <!-- Estadísticas Mejoradas -->
            <div class="bg-white rounded-xl shadow-sm border border-purple-100 overflow-hidden">
              <div class="bg-gradient-to-r from-blue-500 to-blue-600 px-6 py-4">
                <h2 class="text-lg md:text-xl font-bold text-white">Estadísticas</h2>
              </div>
              <div class="p-6 space-y-4">
                <div class="flex justify-between items-center">
                  <span class="text-gray-700 text-sm">Capacidad utilizada</span>
                  <span class="font-semibold text-gray-900">{{ calculateCapacityPercentage() }}%</span>
                </div>
                <div class="w-full bg-gray-200 rounded-full h-2">
                  <div 
                    class="bg-blue-500 h-2 rounded-full transition-all duration-500" 
                    :style="{ width: calculateCapacityPercentage() + '%' }"
                  ></div>
                </div>
                
                <div class="grid grid-cols-2 gap-4 pt-2">
                  <div class="text-center p-3 bg-blue-50 rounded-lg">
                    <div class="text-lg font-bold text-blue-700">{{ event.attendees || 0 }}</div>
                    <div class="text-xs text-blue-600">Confirmados</div>
                  </div>
                  <div class="text-center p-3 bg-purple-50 rounded-lg">
                    <div class="text-lg font-bold text-purple-700">{{ event.capacity - (event.attendees || 0) }}</div>
                    <div class="text-xs text-purple-600">Disponibles</div>
                  </div>
                </div>
                
                <!-- Gráfico de roles -->
                <div class="pt-4 border-t border-gray-100">
                  <h3 class="font-semibold text-gray-900 mb-3 text-sm">Distribución por roles</h3>
                  <div class="space-y-2">
                    <div v-for="role in getRoleDistribution()" :key="role.name" class="flex items-center justify-between">
                      <span class="text-xs text-gray-600">{{ role.name }}</span>
                      <div class="flex items-center gap-2">
                        <div class="w-16 bg-gray-200 rounded-full h-1.5">
                          <div 
                            class="h-1.5 rounded-full bg-purple-500" 
                            :style="{ width: role.percentage + '%' }"
                          ></div>
                        </div>
                        <span class="text-xs font-medium text-gray-700 w-6 text-right">{{ role.count }}</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Acciones Rápidas -->
            <div class="bg-white rounded-xl shadow-sm border border-purple-100 overflow-hidden">
              <div class="bg-gradient-to-r from-green-500 to-green-600 px-6 py-4">
                <h2 class="text-lg md:text-xl font-bold text-white">Acciones Rápidas</h2>
              </div>
              <div class="p-6 space-y-3">
                <button 
                  @click="openShareModal"
                  class="w-full flex items-center justify-center gap-2 bg-amber-500 hover:bg-amber-600 text-white py-2 px-4 rounded-lg font-medium transition-all text-sm"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8.684 13.342C8.886 12.938 9 12.482 9 12c0-.482-.114-.938-.316-1.342m0 2.684a3 3 0 110-2.684m0 2.684l6.632 3.316m-6.632-6l6.632-3.316m0 0a3 3 0 105.367-2.684 3 3 0 00-5.367 2.684zm0 9.316a3 3 0 105.368 2.684 3 3 0 00-5.368-2.684z"/>
                  </svg>
                  Compartir Evento
                </button>
                
                <!-- Botón de Exportar Mejorado -->
                <div class="relative">
                  <button 
                    @click="mostrarOpcionesExport = !mostrarOpcionesExport"
                    class="w-full flex items-center justify-center gap-2 bg-purple-500 hover:bg-purple-600 text-white py-2 px-4 rounded-lg font-medium transition-all text-sm"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                    </svg>
                    Exportar Lista
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"/>
                    </svg>
                  </button>

                  <!-- Dropdown de opciones de exportación -->
                  <div 
                    v-if="mostrarOpcionesExport" 
                    class="absolute bottom-full left-0 mb-2 w-full bg-white rounded-lg shadow-lg border border-gray-200 z-10"
                  >
                    <div class="py-1">
                      <button
                        @click="exportarAsistentes('excel')"
                        class="flex items-center gap-2 w-full px-4 py-2 text-sm text-gray-700 hover:bg-gray-100 transition-colors"
                      >
                        <svg class="w-4 h-4 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                        </svg>
                        Exportar a Excel
                      </button>
                      <button
                        @click="exportarAsistentes('pdf')"
                        class="flex items-center gap-2 w-full px-4 py-2 text-sm text-gray-700 hover:bg-gray-100 transition-colors"
                      >
                        <svg class="w-4 h-4 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                        </svg>
                        Exportar a PDF
                      </button>
                    </div>
                  </div>
                </div>

                <!-- Overlay para cerrar el dropdown -->
                <div 
                  v-if="mostrarOpcionesExport" 
                  class="fixed inset-0 z-0" 
                  @click="mostrarOpcionesExport = false"
                ></div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Estado cuando no hay evento -->
      <div v-else-if="!loading && !error" class="text-center py-16">
        <div class="max-w-md mx-auto">
          <div class="w-24 h-24 bg-gradient-to-r from-purple-100 to-purple-200 rounded-full flex items-center justify-center mx-auto mb-6">
            <svg class="w-10 h-10 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.172 16.172a4 4 0 015.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
            </svg>
          </div>
          <h3 class="text-2xl font-bold text-gray-900 mb-3">Evento no encontrado</h3>
          <p class="text-gray-600 mb-6">El evento que buscas no existe o no tienes permisos para verlo.</p>
          <button 
            @click="navigateTo('/eventos')"
            class="bg-purple-600 hover:bg-purple-700 text-white px-6 py-3 rounded-lg font-medium transition-colors"
          >
            Volver a Eventos
          </button>
        </div>
      </div>
    </main>

    <!-- Botón Flotante para Registrar Asistencia -->
    <button
      @click="openQRScanner"
      class="fixed bottom-6 right-6 z-40 w-14 h-14 bg-gradient-to-r from-purple-600 to-purple-700 hover:from-purple-700 hover:to-purple-800 text-white rounded-full shadow-lg flex items-center justify-center transition-all duration-300 hover:scale-110 hover:shadow-xl"
      title="Registrar Asistencia"
    >
      <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
      </svg>
    </button>

    <!-- Modal QR Scanner con Cámara Real -->
    <div v-if="showQRScanner" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-xl max-w-md w-full p-6">
        <div class="flex justify-between items-center mb-4">
          <h3 class="text-lg font-semibold">Registrar Asistencia</h3>
          <button @click="closeQRScanner" class="text-gray-500 hover:text-gray-700">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
            </svg>
          </button>
        </div>
        
        <!-- Pestañas de método de registro -->
        <div class="flex border-b border-gray-200 mb-4">
          <button
            @click="activeTab = 'qr'"
            class="flex-1 py-2 px-4 text-center font-medium transition-colors"
            :class="activeTab === 'qr' 
              ? 'border-b-2 border-purple-500 text-purple-600' 
              : 'text-gray-500 hover:text-gray-700'"
          >
            <svg class="w-5 h-5 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v1m6 11h2m-6 0h-2v4m0-11v3m0 0h.01M12 12h4.01M16 20h4M4 12h4m12 0h.01M5 8h2a1 1 0 001-1V5a1 1 0 00-1-1H5a1 1 0 00-1 1v2a1 1 0 001 1zm12 0h2a1 1 0 001-1V5a1 1 0 00-1-1h-2a1 1 0 00-1 1v2a1 1 0 001 1zM5 20h2a1 1 0 001-1v-2a1 1 0 00-1-1H5a1 1 0 00-1 1v2a1 1 0 001 1z"/>
            </svg>
            Escanear QR
          </button>
          <button
            @click="activeTab = 'codigo'"
            class="flex-1 py-2 px-4 text-center font-medium transition-colors"
            :class="activeTab === 'codigo' 
              ? 'border-b-2 border-blue-500 text-blue-600' 
              : 'text-gray-500 hover:text-gray-700'"
          >
            <svg class="w-5 h-5 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 20l4-16m4 4l4 4-4 4M6 16l-4-4 4-4"/>
            </svg>
            Por Código
          </button>
          <button
            @click="activeTab = 'dni'"
            class="flex-1 py-2 px-4 text-center font-medium transition-colors"
            :class="activeTab === 'dni' 
              ? 'border-b-2 border-green-500 text-green-600' 
              : 'text-gray-500 hover:text-gray-700'"
          >
            <svg class="w-5 h-5 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
            </svg>
            Por DNI
          </button>
        </div>
        
        <!-- Estado del escaneo -->
        <div class="mb-4">
          <div v-if="scanStatus === 'ready'" class="bg-blue-50 border border-blue-200 rounded-lg p-4 text-center">
            <div class="text-4xl mb-2">📱</div>
            <p class="text-sm text-blue-700 font-medium">Listo para registrar</p>
            <p class="text-xs text-blue-600 mt-1" v-if="activeTab === 'qr'">Apunte la cámara al código QR del hermano</p>
            <p class="text-xs text-blue-600 mt-1" v-else-if="activeTab === 'codigo'">Ingrese el código del hermano</p>
            <p class="text-xs text-blue-600 mt-1" v-else>Ingrese el DNI del hermano</p>
          </div>
          
          <div v-if="scanStatus === 'scanning'" class="bg-yellow-50 border border-yellow-200 rounded-lg p-4 text-center">
            <div class="animate-pulse text-4xl mb-2">🔍</div>
            <p class="text-sm text-yellow-700 font-medium">Verificando...</p>
            <p class="text-xs text-yellow-600 mt-1">Procesando información del hermano</p>
          </div>
          
          <div v-if="scanStatus === 'success'" class="bg-green-50 border border-green-200 rounded-lg p-4">
            <div class="flex items-center gap-3">
              <div class="text-2xl">✅</div>
              <div>
                <p class="text-sm text-green-700 font-medium">Asistencia registrada</p>
                <p class="text-xs text-green-600 mt-1">{{ scanResult.hermano }}</p>
                <p class="text-xs text-green-500">{{ formatTime(new Date().toISOString()) }}</p>
              </div>
            </div>
          </div>
          
          <div v-if="scanStatus === 'error'" class="bg-red-50 border border-red-200 rounded-lg p-4">
            <div class="flex items-center gap-3">
              <div class="text-2xl">❌</div>
              <div>
                <p class="text-sm text-red-700 font-medium">{{ scanError }}</p>
                <p class="text-xs text-red-600 mt-1">Intente nuevamente</p>
              </div>
            </div>
          </div>
          
          <div v-if="scanStatus === 'duplicate'" class="bg-orange-50 border border-orange-200 rounded-lg p-4">
            <div class="flex items-center gap-3">
              <div class="text-2xl">⚠️</div>
              <div>
                <p class="text-sm text-orange-700 font-medium">Asistencia ya registrada</p>
                <p class="text-xs text-orange-600 mt-1">{{ scanResult.hermano }}</p>
                <p class="text-xs text-orange-500">Registrado: {{ formatTime(scanResult.fecha_registro) }}</p>
              </div>
            </div>
          </div>

          <div v-if="scanStatus === 'camera_error'" class="bg-red-50 border border-red-200 rounded-lg p-4">
            <div class="flex items-center gap-3">
              <div class="text-2xl">📷</div>
              <div>
                <p class="text-sm text-red-700 font-medium">Error de cámara</p>
                <p class="text-xs text-red-600 mt-1">{{ scanError }}</p>
                <p class="text-xs text-red-500">Use otro método de registro</p>
              </div>
            </div>
          </div>

          <div v-if="scanStatus === 'permission_denied'" class="bg-red-50 border border-red-200 rounded-lg p-4">
            <div class="flex items-center gap-3">
              <div class="text-2xl">🔒</div>
              <div>
                <p class="text-sm text-red-700 font-medium">Permiso de cámara denegado</p>
                <p class="text-xs text-red-600 mt-1">Por favor permita el acceso a la cámara en la configuración de su navegador</p>
              </div>
            </div>
          </div>

          <!-- Información del Hermano Verificado -->
          <div v-if="scanStatus === 'hermano_verificado'" class="bg-purple-50 border border-purple-200 rounded-lg p-4">
            <div class="flex items-center gap-3 mb-3">
              <div class="text-2xl">👤</div>
              <div>
                <p class="text-sm text-purple-700 font-medium">Hermano Verificado</p>
                <p class="text-xs text-purple-600">Verifique los datos antes de registrar</p>
              </div>
            </div>
            
            <div class="space-y-3">
              <div class="flex items-center gap-3">
                <div class="w-12 h-12 bg-purple-100 rounded-full flex items-center justify-center overflow-hidden">
                  <img 
                    v-if="hermanoVerificado.foto_perfil" 
                    :src="hermanoVerificado.foto_perfil" 
                    :alt="hermanoVerificado.nombre_completo"
                    class="w-full h-full object-cover"
                  >
                  <span v-else class="text-purple-600 font-bold text-sm">
                    {{ getInitials(hermanoVerificado.nombre_completo) }}
                  </span>
                </div>
                <div class="flex-1">
                  <h4 class="font-semibold text-gray-900 text-sm">{{ hermanoVerificado.nombre_completo }}</h4>
                  <p class="text-xs text-gray-600">Código: {{ hermanoVerificado.codigo }}</p>
                </div>
              </div>
              
              <div class="grid grid-cols-2 gap-2 text-xs">
                <div>
                  <span class="text-gray-500">DNI:</span>
                  <p class="font-medium">{{ hermanoVerificado.dni }}</p>
                </div>
                <div>
                  <span class="text-gray-500">Categoría:</span>
                  <p class="font-medium">{{ hermanoVerificado.categoria }}</p>
                </div>
              </div>
              
              <div class="flex justify-between items-center">
                <span class="text-xs text-gray-500">Estado:</span>
                <span 
                  class="px-2 py-1 rounded-full text-xs font-medium"
                  :class="getEstadoClass(hermanoVerificado.estado)"
                >
                  {{ hermanoVerificado.estado_display }}
                </span>
              </div>
            </div>
          </div>

          <!-- Estado no permitido -->
          <div v-if="scanStatus === 'estado_no_permitido'" class="bg-red-50 border border-red-200 rounded-lg p-4">
            <div class="flex items-center gap-3">
              <div class="text-2xl">🚫</div>
              <div>
                <p class="text-sm text-red-700 font-medium">Estado no permitido</p>
                <p class="text-xs text-red-600 mt-1">{{ scanError }}</p>
                <p class="text-xs text-red-500">El hermano no puede registrar asistencia</p>
              </div>
            </div>
          </div>
        </div>

        <!-- Contenido por pestaña -->
        <!-- Pestaña QR -->
        <div v-if="activeTab === 'qr'" class="space-y-4">
          <!-- Área de escaneo con cámara real -->
          <div class="bg-gray-100 rounded-lg p-4 text-center mb-4">
            <!-- CORRECCIÓN: Usar un ID único para el escáner QR -->
            <div id="qr-reader-container" class="w-full h-64 mb-4 rounded-lg overflow-hidden bg-black relative">
              <div v-if="!cameraActive" class="absolute inset-0 flex items-center justify-center text-white">
                <div class="text-center">
                  <div class="text-4xl mb-2">📷</div>
                  <p class="text-sm">Iniciando cámara...</p>
                  <p class="text-xs mt-1">Solicitando permisos</p>
                </div>
              </div>
            </div>
            
            <!-- Controles de cámara -->
            <div class="flex justify-center gap-2 mb-4">
              <button 
                v-if="cameraActive"
                @click="switchCamera"
                class="px-3 py-1 bg-gray-600 hover:bg-gray-700 text-white rounded text-xs font-medium transition-colors"
              >
                Cambiar Cámara
              </button>
              <button 
                v-if="cameraActive"
                @click="toggleFlash"
                class="px-3 py-1 bg-yellow-600 hover:bg-yellow-700 text-white rounded text-xs font-medium transition-colors"
              >
                {{ flashOn ? 'Apagar Flash' : 'Encender Flash' }}
              </button>
            </div>
          </div>

          <!-- Entrada manual para respaldo -->
          <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-2">
              O ingresar código QR manualmente:
            </label>
            <div class="flex gap-2">
              <input
                v-model="manualQRCode"
                type="text"
                placeholder="HERMANO-12345"
                class="flex-1 px-3 py-2 border border-gray-300 rounded-lg text-sm"
                @keyup.enter="scanQRCode(manualQRCode)"
              >
              <button
                @click="scanQRCode(manualQRCode)"
                :disabled="!manualQRCode"
                class="px-4 py-2 bg-blue-500 hover:bg-blue-600 disabled:bg-gray-300 text-white rounded-lg text-sm font-medium transition-colors"
              >
                Registrar
              </button>
            </div>
          </div>
        </div>

        <!-- Pestaña Código -->
        <div v-if="activeTab === 'codigo'" class="space-y-4">
          <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
            <div class="flex items-center gap-3 mb-3">
              <div class="text-2xl">🔢</div>
              <div>
                <p class="text-sm text-blue-700 font-medium">Registro por Código</p>
                <p class="text-xs text-blue-600">Ingrese el código único del hermano</p>
              </div>
            </div>
            
            <div class="space-y-3">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Código del Hermano:
                </label>
                <input
                  v-model="codigoHermano"
                  type="text"
                  placeholder="Ej: HERMANO-001"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm"
                  @keyup.enter="buscarPorCodigo"
                >
              </div>
              
              <button
                @click="buscarPorCodigo"
                :disabled="!codigoHermano"
                class="w-full bg-blue-500 hover:bg-blue-600 disabled:bg-gray-300 text-white py-2 px-4 rounded-lg font-medium transition-colors"
              >
                <svg class="w-4 h-4 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                </svg>
                Buscar Hermano
              </button>
            </div>
          </div>
        </div>

        <!-- Pestaña DNI -->
        <div v-if="activeTab === 'dni'" class="space-y-4">
          <div class="bg-green-50 border border-green-200 rounded-lg p-4">
            <div class="flex items-center gap-3 mb-3">
              <div class="text-2xl">🆔</div>
              <div>
                <p class="text-sm text-green-700 font-medium">Registro por DNI</p>
                <p class="text-xs text-green-600">Ingrese el DNI del hermano</p>
              </div>
            </div>
            
            <div class="space-y-3">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  DNI del Hermano:
                </label>
                <input
                  v-model="dniHermano"
                  type="text"
                  placeholder="Ej: 12345678"
                  maxlength="8"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg text-sm"
                  @keyup.enter="buscarPorDNI"
                >
              </div>
              
              <button
                @click="buscarPorDNI"
                :disabled="!dniHermano || dniHermano.length < 8"
                class="w-full bg-green-500 hover:bg-green-600 disabled:bg-gray-300 text-white py-2 px-4 rounded-lg font-medium transition-colors"
              >
                <svg class="w-4 h-4 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                </svg>
                Buscar por DNI
              </button>
            </div>
          </div>
        </div>

        <!-- Botón para confirmar registro después de verificación -->
        <div v-if="scanStatus === 'hermano_verificado'" class="mb-4">
          <button
            @click="confirmarRegistroAsistencia"
            class="w-full bg-green-500 hover:bg-green-600 text-white py-2 px-4 rounded-lg font-medium transition-all"
          >
            <svg class="w-4 h-4 inline mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
            </svg>
            Confirmar Asistencia
          </button>
        </div>

        <div class="space-y-3">
          <button 
            @click="closeQRScanner"
            class="w-full bg-gray-500 hover:bg-gray-600 text-white py-2 px-4 rounded-lg font-medium transition-all"
          >
            Cerrar
          </button>
        </div>
      </div>
    </div>

    <!-- Modal para Compartir Evento -->
    <div v-if="showShareModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-xl max-w-md w-full p-6">
        <div class="flex justify-between items-center mb-4">
          <h3 class="text-lg font-semibold">Compartir Evento</h3>
          <button @click="closeShareModal" class="text-gray-500 hover:text-gray-700">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
            </svg>
          </button>
        </div>
        
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Enlace del evento:
            </label>
            <div class="flex gap-2">
              <input
                type="text"
                :value="eventLink"
                readonly
                class="flex-1 px-3 py-2 border border-gray-300 rounded-lg text-sm bg-gray-50"
                ref="linkInput"
              >
              <button
                @click="copyLink"
                class="px-4 py-2 bg-purple-500 hover:bg-purple-600 text-white rounded-lg text-sm font-medium transition-colors flex items-center gap-2"
              >
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 16H6a2 2 0 01-2-2V6a2 2 0 012-2h8a2 2 0 012 2v2m-6 12h8a2 2 0 002-2v-8a2 2 0 00-2-2h-8a2 2 0 00-2 2v8a2 2 0 002 2z"/>
                </svg>
                Copiar
              </button>
            </div>
          </div>
          
          <div v-if="copied" class="bg-green-50 border border-green-200 rounded-lg p-3">
            <div class="flex items-center gap-2">
              <svg class="w-4 h-4 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
              </svg>
              <span class="text-sm text-green-700 font-medium">Enlace copiado al portapapeles</span>
            </div>
          </div>
          
          <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
            <div class="flex items-center gap-3">
              <div class="text-2xl">📱</div>
              <div>
                <p class="text-sm text-blue-700 font-medium">Compartir en redes sociales</p>
                <p class="text-xs text-blue-600">Comparte este evento con otros hermanos</p>
              </div>
            </div>
          </div>
          
          <div class="flex justify-center gap-4 pt-2">
            <button
              @click="shareOnWhatsApp"
              class="flex items-center gap-2 px-4 py-2 bg-green-500 hover:bg-green-600 text-white rounded-lg text-sm font-medium transition-colors"
            >
              <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24">
                <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893 0-3.18-1.262-6.17-3.553-8.416"/>
              </svg>
              WhatsApp
            </button>
            
            <button
              @click="shareOnFacebook"
              class="flex items-center gap-2 px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white rounded-lg text-sm font-medium transition-colors"
            >
              <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24">
                <path d="M24 12.073c0-6.627-5.373-12-12-12s-12 5.373-12 12c0 5.99 4.388 10.954 10.125 11.854v-8.385H7.078v-3.47h3.047V9.43c0-3.007 1.792-4.669 4.533-4.669 1.312 0 2.686.235 2.686.235v2.953H15.83c-1.491 0-1.956.925-1.956 1.874v2.25h3.328l-.532 3.47h-2.796v8.385C19.612 23.027 24 18.062 24 12.073z"/>
              </svg>
              Facebook
            </button>
          </div>
        </div>
        
        <div class="mt-6">
          <button 
            @click="closeShareModal"
            class="w-full bg-gray-500 hover:bg-gray-600 text-white py-2 px-4 rounded-lg font-medium transition-all"
          >
            Cerrar
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
// Types
interface Organizer {
  name: string;
  role: string;
  contact?: string;
}

interface Attendee {
  id: string;
  name: string;
  role: string;
  dni: string;
  codigo: string;
  confirmedAt: string;
  colegiado_id?: string;
}

interface Event {
  id: string;
  title: string;
  description: string;
  fullDescription: string;
  date: string;
  startTime: string;
  endTime: string;
  location: string;
  locationType: string;
  organizer: Organizer;
  status: 'confirmed' | 'pending' | 'cancelled';
  category: string;
  capacity: number;
  attendees?: number;
  attendeesList?: Attendee[];
  code: string;
  requirements: string[];
}

interface Categoria {
  id: number
  nombre: string
}

interface RoleDistribution {
  name: string;
  count: number;
  percentage: number;
}

interface HermanoVerificado {
  id: string;
  nombre_completo: string;
  dni: string;
  codigo: string;
  categoria: string;
  estado: string;
  estado_display: string;
  foto_perfil?: string;
  descripcion_estado: string;
  estado_tipo: string;
}
const { user: usuarioActual, hasRole } = useAuth()
// Route and State
const route = useRoute();
const router = useRouter()
const eventId = route.params.id as string;

// Estado reactivo
const event = ref<Event | null>(null);
const loading = ref(true);
const error = ref<string | null>(null);
const eliminandoAsistencia = ref(false)

const { exportEventAttendeesToExcel, exportEventAttendeesToPDF } = useExport()
// Estado para controlar el dropdown de exportación
const mostrarOpcionesExport = ref(false)
const exportando = ref(false)

// Estados para el escaneo QR
const showQRScanner = ref(false)
const activeTab = ref<'qr' | 'codigo' | 'dni'>('qr')
const scanStatus = ref<'ready' | 'scanning' | 'success' | 'error' | 'duplicate' | 'camera_error' | 'permission_denied' | 'hermano_verificado' | 'estado_no_permitido'>('ready')
const scanResult = ref<any>(null)
const scanError = ref('')
const manualQRCode = ref('')
const codigoHermano = ref('')
const dniHermano = ref('')
const cameraActive = ref(false)
const flashOn = ref(false)
const currentCameraId = ref<string | null>(null)
const hermanoVerificado = ref<HermanoVerificado | null>(null)
const qrCodeEscaneado = ref<string>('')

// Estados para el modal de compartir
const showShareModal = ref(false)
const copied = ref(false)
const linkInput = ref<HTMLInputElement | null>(null)

// Referencia al escáner
let html5QrcodeScanner: any = null

// Filtros para la lista de asistentes
const activeFilters = ref<string[]>([]);

const filters = ref<Categoria[]>([])

// En las computed properties (después de puedeAvanzar)
const puedeEditar = computed(() => {
  if (!usuarioActual.value) return false
  
  // Solo secretaría puede editar y solo en estados específicos
  const rol = usuarioActual.value.role.name.toLowerCase()
  console.log(`🔍 Verificando permisos de edición para rol: ${rol}`)
  return rol === 'secretaria' || rol === 'superadministrador'
})

// En los métodos, reemplaza el método editarDocumento existente:
const editarEvento = async () => {

  if (!event.value || !puedeEditar.value) {
    alert('No tienes permisos para editar este evento en su estado actual')
    return
  }
  try {
    // Navegar a la página de edición
    await router.push(`/eventos/${event.value.id}/editar`)
  } catch (error: any) {
    console.error('❌ Error navegando a edición:', error)
    alert('❌ Error al intentar editar el evento: ' + error.message)
  }
}

// Estados permitidos para registro
const estadosPermitidos = ['HABILITADO', 'LICENCIA']

// Computed para el enlace del evento
const eventLink = computed(() => {
  return window.location.href;
});

// Cargar datos del evento
const loadEventData = async () => {
  loading.value = true;
  error.value = null;
  
  try {
    const response = await $fetch(`/api/eventos/${eventId}`);
    
    if (response.success) {
      event.value = response.data;
      console.log('Event data loaded:', event.value);
    } else {
      error.value = response.message || 'Error al cargar el evento';
    }
  } catch (err: any) {
    console.error('Error loading event:', err);
    error.value = err.message || 'Error de conexión al cargar el evento';
    event.value = {};
  } finally {
    loading.value = false;
  }
};

// Cargar datos de filtro para categorias
const loadCategoryFilterData = async () => {
  try {
    const res = await $fetch<any>('/api/hermanos/filtros')
    console.log('Category filter data loaded:', res);
    if (res?.success) {
      filters.value = res.data.categorias || []
      console.log('Filters set:', filters.value);
    }
  } catch (err: any) {
    console.error('Error loading category filters:', err);
  }
};

// Computed Properties
const calculateCapacityPercentage = () => {
  if (!event.value?.attendees) return 0;
  return Math.round((event.value.attendees / event.value.capacity) * 100);
};

// Asistentes filtrados
const filteredAttendees = computed(() => {
  if (!event.value?.attendeesList) return [];
  
  if (activeFilters.value.length === 0) {
    return event.value.attendeesList;
  }
  
  return event.value.attendeesList.filter(attendee => {
    return activeFilters.value.some(filterId => {
      const filter = filters.value.find(f => f.id === filterId);
      // Asumiendo que el role del attendee coincide con el nombre de la categoría
      console.log('Filtrando asistente:', attendee.name, 'con rol:', attendee.role, 'usando filtro:', filter);
      return filter ? attendee.role.includes(filter.nombre) : false;
    });
  });
});

// Método para exportar asistentes
const exportarAsistentes = async (formato: 'excel' | 'pdf') => {
  if (!event.value || !event.value.attendeesList || event.value.attendeesList.length === 0) {
    alert('No hay asistentes para exportar')
    return
  }

  exportando.value = true
  mostrarOpcionesExport.value = false

  try {
    const asistentesData = event.value.attendeesList.map(attendee => ({
      id: attendee.id,
      name: attendee.name,
      role: attendee.role,
      dni: attendee.dni,
      codigo: attendee.codigo,
      confirmedAt: attendee.confirmedAt,
      colegiado_id: attendee.colegiado_id,
      eventTitle: event.value?.title,
      eventDate: event.value?.date,
      eventLocation: event.value?.location
    }))

    const eventInfo = {
      title: event.value.title,
      description: event.value.description,
      date: event.value.date,
      startTime: event.value.startTime,
      endTime: event.value.endTime,
      location: event.value.location,
      locationType: event.value.locationType,
      organizer: event.value.organizer,
      capacity: event.value.capacity,
      code: event.value.code,
      category: event.value.category
    }

    const filename = `asistentes_${event.value.code}_${new Date().toISOString().split('T')[0]}`

    let success = false
    if (formato === 'excel') {
      success = exportEventAttendeesToExcel(asistentesData, eventInfo, filename)
    } else {
      success = exportEventAttendeesToPDF(asistentesData, eventInfo, filename)
    }

    if (!success) {
      alert('Error al exportar los datos. Intente nuevamente.')
    }
  } catch (error) {
    console.error('Error en exportación:', error)
    alert('Error al exportar los datos.')
  } finally {
    exportando.value = false
  }
}

// Métodos para el modal de compartir
const openShareModal = () => {
  showShareModal.value = true
  copied.value = false
}

const closeShareModal = () => {
  showShareModal.value = false
  copied.value = false
}

const copyLink = async () => {
  try {
    await navigator.clipboard.writeText(eventLink.value)
    copied.value = true
    
    // Resetear el estado después de 3 segundos
    setTimeout(() => {
      copied.value = false
    }, 3000)
  } catch (err) {
    console.error('Error al copiar el enlace:', err)
    // Fallback para navegadores que no soportan clipboard API
    if (linkInput.value) {
      linkInput.value.select()
      document.execCommand('copy')
      copied.value = true
      
      setTimeout(() => {
        copied.value = false
      }, 3000)
    }
  }
}

const shareOnWhatsApp = () => {
  const text = `Te invito al evento: ${event.value?.title}\n\n${eventLink.value}`
  const url = `https://wa.me/?text=${encodeURIComponent(text)}`
  window.open(url, '_blank')
}

const shareOnFacebook = () => {
  const url = `https://www.facebook.com/sharer/sharer.php?u=${encodeURIComponent(eventLink.value)}`
  window.open(url, '_blank')
}

// Métodos para el escaneo QR
const openQRScanner = async () => {
  showQRScanner.value = true
  activeTab.value = 'qr'
  scanStatus.value = 'ready'
  scanResult.value = null
  scanError.value = ''
  manualQRCode.value = ''
  codigoHermano.value = ''
  dniHermano.value = ''
  cameraActive.value = false
  hermanoVerificado.value = null
  qrCodeEscaneado.value = ''

  // Esperar a que el modal se renderice completamente
  await nextTick()
  await new Promise(resolve => setTimeout(resolve, 500))
  
  try {
    await initQRScanner()
  } catch (error) {
    console.error('Failed to open QR scanner:', error)
  }
}

const closeQRScanner = async () => {
  // Detener el escáner primero
  await stopQRScanner()
  
  // Luego cerrar el modal
  showQRScanner.value = false
  scanStatus.value = 'ready'
  hermanoVerificado.value = null
}

const stopQRScanner = async () => {
  if (html5QrcodeScanner) {
    try {
      await html5QrcodeScanner.stop()
      html5QrcodeScanner.clear()
    } catch (err) {
      console.log('Error stopping scanner:', err)
    } finally {
      html5QrcodeScanner = null
      cameraActive.value = false
    }
  }
}

const initQRScanner = async () => {
  try {
    // Verificar que el elemento existe en el DOM
    const qrReaderElement = document.getElementById('qr-reader-container')
    if (!qrReaderElement) {
      throw new Error('Elemento QR reader no disponible en el DOM')
    }

    console.log('Inicializando escáner QR...')

    // Importar la librería dinámicamente
    const { Html5Qrcode } = await import('html5-qrcode')
    
    // Crear instancia del escáner con el ID correcto
    html5QrcodeScanner = new Html5Qrcode('qr-reader-container')
    
    // Configuración del escáner
    const config = {
      fps: 10,
      qrbox: { width: 250, height: 250 },
      aspectRatio: 1.0,
      supportedScanTypes: [] // Escanear solo QR codes
    }

    // Obtener cámaras disponibles
    const cameras = await Html5Qrcode.getCameras()
    console.log('Cámaras disponibles:', cameras)
    
    if (cameras && cameras.length > 0) {
      // Usar cámara trasera si está disponible, sino la primera
      const rearCamera = cameras.find(cam => 
        cam.label.toLowerCase().includes('back') || 
        cam.label.toLowerCase().includes('rear') ||
        cam.label.toLowerCase().includes('environment') ||
        cam.id.includes('back')
      )
      
      const cameraId = rearCamera ? rearCamera.id : cameras[0].id
      currentCameraId.value = cameraId

      console.log('Usando cámara:', rearCamera?.label || cameras[0].label)

      // Iniciar escáner
      await html5QrcodeScanner.start(
        cameraId,
        config,
        onScanSuccess,
        onScanFailure
      )
      
      cameraActive.value = true
      scanStatus.value = 'ready'
      console.log('Escáner QR iniciado correctamente')
    } else {
      throw new Error('No se encontraron cámaras disponibles')
    }
  } catch (err: any) {
    console.error('Error starting QR scanner:', err)
    
    // Manejar diferentes tipos de errores
    if (err.message.includes('Permission') || err.message.includes('permiso')) {
      scanStatus.value = 'permission_denied'
      scanError.value = 'Permiso de cámara denegado. Por favor permita el acceso a la cámara en la configuración de su navegador.'
    } else if (err.message.includes('No se encontraron cámaras')) {
      scanStatus.value = 'camera_error'
      scanError.value = 'No se encontró ninguna cámara disponible en este dispositivo.'
    } else {
      scanStatus.value = 'camera_error'
      scanError.value = err.message || 'No se pudo acceder a la cámara. Use la entrada manual.'
    }
    
    cameraActive.value = false
  }
}

const onScanSuccess = (decodedText: string, decodedResult: any) => {
  console.log('Código QR escaneado:', decodedText)
  
  // Detener el escáner temporalmente
  stopQRScanner().then(() => {
    verificarHermano(decodedText)
  }).catch(err => {
    console.error('Error stopping scanner:', err)
    verificarHermano(decodedText)
  })
}

const onScanFailure = (errorMessage: string) => {
  // Los errores de escaneo son normales, no los mostramos al usuario
  // Solo log para debugging
  if (!errorMessage.includes('No se encontró código QR')) {
    console.log('QR Scan error:', errorMessage)
  }
}

// Método para buscar por código
const buscarPorCodigo = async () => {
  if (!codigoHermano.value.trim()) {
    scanError.value = 'Ingrese un código válido'
    scanStatus.value = 'error'
    return
  }

  scanStatus.value = 'scanning'
  console.log('Buscando hermano por código:', codigoHermano.value)
  try {
    const response = await $fetch('/api/hermanos/scanqr', {
      method: 'POST',
      body: {
        codigo_qr: codigoHermano.value
      }
    })
    console.log('Respuesta de búsqueda por código:', response)
    if (response.success) {
      hermanoVerificado.value = response.data
      qrCodeEscaneado.value = codigoHermano.value
      const estadoActualHermano = hermanoVerificado.value.estado_tipo || 'NO_DEFINIDO'
      console.log('Hermano verificado:', hermanoVerificado.value, 'Estado:', estadoActualHermano)
     
      // Verificar si el estado del hermano permite registro
      if (estadosPermitidos.includes(estadoActualHermano)) {
        scanStatus.value = 'hermano_verificado'
      } else {
        scanStatus.value = 'estado_no_permitido'
        scanError.value = `Hermano ${estadoActualHermano.toLowerCase()}`
      }
    } else {
      scanStatus.value = 'error'
      scanError.value = response.message || 'Hermano no encontrado'
    }
  } catch (err: any) {
    console.error('Error buscando por código:', err)
    scanStatus.value = 'error'
    scanError.value = err.message || 'Error de conexión'
  }
}

// Método para buscar por DNI
const buscarPorDNI = async () => {
  if (!dniHermano.value.trim() || dniHermano.value.length < 8) {
    scanError.value = 'Ingrese un DNI válido (8 dígitos)'
    scanStatus.value = 'error'
    return
  }
  console.log('Buscando hermano por DNI:', dniHermano.value)
  scanStatus.value = 'scanning'
  
  try {
    const response = await $fetch('/api/hermanos/scanqr', {
      method: 'POST',
      body: {
        codigo_qr: dniHermano.value
      }
    })
    console.log('Respuesta de búsqueda por DNI:', response)
    if (response.success) {
      hermanoVerificado.value = response.data
      qrCodeEscaneado.value = hermanoVerificado.value.codigo
      console.log('Hermano verificado:', hermanoVerificado.value, hermanoVerificado.value.estado)
      
      const estadoActualHermano = hermanoVerificado.value.estado_tipo || 'NO_DEFINIDO'
      console.log('Estado actual del hermano:', estadoActualHermano)
      // Verificar si el estado del hermano permite registro
      if (estadosPermitidos.includes(estadoActualHermano)) {
        console.log('Estado permitido para registro', estadoActualHermano)
        scanStatus.value = 'hermano_verificado'
      } else {
        scanStatus.value = 'estado_no_permitido'
        console.log('Estado no permitido:', estadoActualHermano)
        scanError.value = `Hermano ${hermanoVerificado.value.estado_display.toLowerCase()}`
      }
    } else {
      scanStatus.value = 'error'
      scanError.value = response.message || 'Hermano no encontrado'
    }
  } catch (err: any) {
    console.error('Error buscando por DNI:', err)
    scanStatus.value = 'error'
    scanError.value = err.message || 'Error de conexión'
  }
}

const verificarHermano = async (qrCode: string) => {
  console.log('Iniciando verificación del hermano...')
  if (!qrCode.trim()) {
    scanError.value = 'Código QR vacío'
    scanStatus.value = 'error'
    return
  }
  console.log('Verificando hermano con código QR:', qrCode)
  scanStatus.value = 'scanning'
  qrCodeEscaneado.value = qrCode
  
  try {
    console.log('Enviando solicitud de verificación al servidor...')
    // Primero verificamos los datos del hermano
    const response = await $fetch('/api/hermanos/scanqr', {
      method: 'POST',
      body: {
        codigo_qr: qrCode
      }
    })
    console.log('Respuesta de verificación del hermano:', response)
    if (response.success) {
      hermanoVerificado.value = response.data
      const estadoActualHermano = hermanoVerificado.value.estado_tipo || 'NO_DEFINIDO'
      console.log('Hermano verificado:', hermanoVerificado.value, 'Estado:', estadoActualHermano)
      // Verificar si el estado del hermano permite registro
      if (estadosPermitidos.includes(estadoActualHermano)) {
        scanStatus.value = 'hermano_verificado'
        console.log('Estado permitido para registro')
      } else {
        scanStatus.value = 'estado_no_permitido'
        scanError.value = `Hermano ${estadoActualHermano.toLowerCase()}. ${hermanoVerificado.value.descripcion_estado}`
        console.log('Estado no permitido:', estadoActualHermano)
      }
    } else {
      scanStatus.value = 'error'
      scanError.value = response.message || 'Hermano no encontrado'
      
      // Re-iniciar cámara después de 3 segundos
      setTimeout(() => {
        if (showQRScanner.value && activeTab.value === 'qr') {
          initQRScanner()
        }
      }, 3000)
    }
  } catch (err: any) {
    console.error('Error verificando hermano:', err)
    scanStatus.value = 'error'
    scanError.value = err.message || 'Error de conexión'
    
    // Re-iniciar cámara después de 3 segundos
    setTimeout(() => {
      if (showQRScanner.value && activeTab.value === 'qr') {
        initQRScanner()
      }
    }, 3000)
  }
}

const confirmarRegistroAsistencia = async () => {
  if (!hermanoVerificado.value || !qrCodeEscaneado.value) {
    scanError.value = 'Datos del hermano no disponibles'
    scanStatus.value = 'error'
    return
  }

  scanStatus.value = 'scanning'
  
  try {
    const response = await $fetch('/api/eventos/asistencias/scan', {
      method: 'POST',
      body: {
        codigo_qr: qrCodeEscaneado.value,
        evento_id: eventId
      }
    })

    if (response.success) {
      if (response.data?.ya_registrado) {
        scanStatus.value = 'duplicate'
        scanResult.value = response.data
        
        // Re-iniciar cámara después de 3 segundos
        setTimeout(() => {
          if (showQRScanner.value && activeTab.value === 'qr') {
            initQRScanner()
          }
        }, 3000)
      } else {
        scanStatus.value = 'success'
        scanResult.value = response.data
        
        // Recargar datos del evento y re-iniciar cámara después de 2 segundos
        setTimeout(async () => {
          await loadEventData()
          if (showQRScanner.value && activeTab.value === 'qr') {
            initQRScanner()
          }
        }, 2000)
      }
    } else {
      scanStatus.value = 'error'
      scanError.value = response.message || 'Error al registrar asistencia'
      
      // Re-iniciar cámara después de 3 segundos
      setTimeout(() => {
        if (showQRScanner.value && activeTab.value === 'qr') {
          initQRScanner()
        }
      }, 3000)
    }
  } catch (err: any) {
    console.error('Error registrando asistencia:', err)
    scanStatus.value = 'error'
    scanError.value = err.message || 'Error de conexión'
    
    // Re-iniciar cámara después de 3 segundos
    setTimeout(() => {
      if (showQRScanner.value && activeTab.value === 'qr') {
        initQRScanner()
      }
    }, 3000)
  }
}

// MÉTODOS PARA ELIMINAR ASISTENTES - AGREGAR ESTAS FUNCIONES
const confirmDeleteAttendee = async (asistenciaId: string, nombreHermano: string) => {
  if (confirm(`¿Estás seguro de que deseas eliminar la asistencia de ${nombreHermano}? Esta acción no se puede deshacer.`)) {
    await deleteAttendee(asistenciaId, nombreHermano)
  }
}

const deleteAttendee = async (asistenciaId: string, nombreHermano: string) => {
  eliminandoAsistencia.value = true
  
  try {
    const response = await $fetch(`/api/eventos/asistencias/${asistenciaId}`, {
      method: 'DELETE'
    })
    
    if (response.success) {
      // Mostrar mensaje de éxito
      useToast().success('Asistencia eliminada', `La asistencia de ${nombreHermano} ha sido eliminada correctamente`)
      
      // Recargar los datos del evento para actualizar la lista
      await loadEventData()
    } else {
      useToast().error('Error al eliminar', response.message || 'No se pudo eliminar la asistencia')
    }
  } catch (error: any) {
    console.error('Error eliminando asistencia:', error)
    useToast().error('Error al eliminar', error.message || 'Error de conexión')
  } finally {
    eliminandoAsistencia.value = false
  }
}

const scanQRCode = (qrCode: string) => {
  verificarHermano(qrCode)
}

const simulateQRScan = (qrCode: string) => {
  verificarHermano(qrCode)
}

const switchCamera = async () => {
  await stopQRScanner()
  await initQRScanner()
}

const toggleFlash = () => {
  flashOn.value = !flashOn.value
  console.log('Flash toggled:', flashOn.value ? 'ON' : 'OFF')
}

const getEstadoClass = (estado: string) => {
  const estadoClasses: { [key: string]: string } = {
    'HABILITADO': 'bg-green-100 text-green-800',
    'LICENCIA': 'bg-blue-100 text-blue-800',
    'SUSPENDIDO': 'bg-yellow-100 text-yellow-800',
    'SEPARADO': 'bg-orange-100 text-orange-800',
    'INACTIVO': 'bg-gray-100 text-gray-800',
    'EXPULSADO': 'bg-red-100 text-red-800',
    'FALLECIDO': 'bg-gray-300 text-gray-600',
    'RETIRADO': 'bg-purple-100 text-purple-800'
  }
  return estadoClasses[estado] || 'bg-gray-100 text-gray-800'
}

// Métodos de utilidad
const formatDate = (dateString: string | null | undefined) => {
  if (!dateString) return 'Fecha no disponible';
  try {
    const date = new Date(dateString);
    return date.toLocaleDateString('es-ES', {
      weekday: 'long',
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    });
  } catch {
    return 'Fecha inválida';
  }
};

const formatShortDate = (dateString: string | null | undefined) => {
  if (!dateString) return 'N/A';
  try {
    const date = new Date(dateString);
    return date.toLocaleDateString('es-ES', {
      day: '2-digit',
      month: '2-digit',
      year: 'numeric'
    });
  } catch {
    return 'N/A';
  }
};

const formatTime = (timeString: string | null | undefined) => {
  if (!timeString) return '--:--';
  try {
    const [hours, minutes] = timeString.split(':');
    return `${hours || '00'}:${minutes || '00'}`;
  } catch {
    return '--:--';
  }
};

const calculateDuration = (startTime: string | null | undefined, endTime: string | null | undefined) => {
  if (!startTime || !endTime) return 'N/A';
  
  try {
    const [startHours, startMinutes] = startTime.split(':').map(Number);
    const [endHours, endMinutes] = endTime.split(':').map(Number);
    
    const startTotal = (startHours || 0) * 60 + (startMinutes || 0);
    const endTotal = (endHours || 0) * 60 + (endMinutes || 0);
    
    const durationMinutes = endTotal - startTotal;
    if (durationMinutes < 0) return 'N/A';
    
    const hours = Math.floor(durationMinutes / 60);
    const minutes = durationMinutes % 60;
    
    return `${hours}h ${minutes}m`;
  } catch {
    return 'N/A';
  }
};

const getStatusText = (status: string | null | undefined) => {
  if (!status) return 'Desconocido';
  
  const statusMap: Record<string, string> = {
    'confirmed': 'Confirmado',
    'pending': 'Pendiente',
    'cancelled': 'Cancelado'
  }
  return statusMap[status] || status;
};

const getInitials = (name: string | null | undefined) => {
  if (!name) return 'NN';
  
  return name
    .split(' ')
    .map(part => part[0])
    .join('')
    .toUpperCase()
    .substring(0, 2);
};

const toggleFilter = (filterId: string) => {
  const index = activeFilters.value.indexOf(filterId);
  if (index > -1) {
    activeFilters.value.splice(index, 1);
  } else {
    activeFilters.value.push(filterId);
  }
};

const countByRole = (role: string) => {
  if (!event.value?.attendeesList) return 0;
  return event.value.attendeesList.filter(a => a.role.includes(role)).length;
};

const getRoleDistribution = (): RoleDistribution[] => {
  if (!event.value?.attendeesList || event.value.attendeesList.length === 0) return [];
  
  const roleCounts: Record<string, number> = {};
  
  event.value.attendeesList.forEach(attendee => {
    const role = attendee.role;
    roleCounts[role] = (roleCounts[role] || 0) + 1;
  });
  
  return Object.entries(roleCounts).map(([name, count]) => ({
    name,
    count,
    percentage: Math.round((count / event.value!.attendeesList!.length) * 100)
  }));
};

// Lifecycle
onMounted(() => {
  loadEventData();
  loadCategoryFilterData();
});

// Limpiar el escáner cuando el componente se desmonte
onUnmounted(() => {
  stopQRScanner()
})
</script>

<style scoped>
/* Estilos adicionales para mejorar la experiencia visual */
.bg-gradient-to-r {
  background-size: 200% 200%;
}

/* Mejoras de hover para elementos interactivos */
button {
  transition: all 0.2s ease;
}

button:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

/* Responsividad mejorada */
@media (max-width: 768px) {
  .grid-cols-1 {
    grid-template-columns: 1fr;
  }
  
  .text-2xl {
    font-size: 1.5rem;
  }
  
  .text-3xl {
    font-size: 1.75rem;
  }
}

/* Animaciones suaves para transiciones */
.transition-all {
  transition: all 0.3s ease;
}

/* Mejora visual para elementos con bordes redondeados */
.rounded-xl {
  border-radius: 0.75rem;
}

/* Loading animation */
.animate-spin {
  animation: spin 1s linear infinite;
}

@keyframes spin {
  from {
    transform: rotate(0deg);
  }
  to {
    transform: rotate(360deg);
  }
}

/* Estilos para el contenedor del escáner QR */
#qr-reader-container {
  min-height: 256px;
  position: relative;
  width: 100%;
}

#qr-reader-container video {
  border-radius: 0.5rem;
  width: 100%;
  height: 100%;
  object-fit: cover;
}

/* Ocultar elementos del dashboard de html5-qrcode */
#qr-reader-container__dashboard {
  display: none !important;
}

#qr-reader-container__scan_region {
  position: relative;
}

/* Estilo personalizado para el cuadro de escaneo */
#qr-reader-container__scan_region::after {
  content: '';
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  width: 200px;
  height: 200px;
  border: 2px solid #ffffff;
  border-radius: 8px;
  box-shadow: 0 0 0 4000px rgba(0, 0, 0, 0.3);
  pointer-events: none;
}

/* Estilos para el botón flotante */
.floating-button {
  position: fixed;
  bottom: 1.5rem;
  right: 1.5rem;
  z-index: 40;
  width: 3.5rem;
  height: 3.5rem;
  background: linear-gradient(135deg, #7c3aed, #6d28d9);
  color: white;
  border-radius: 50%;
  box-shadow: 0 10px 25px rgba(124, 58, 237, 0.3);
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.3s ease;
  border: none;
  cursor: pointer;
}

.floating-button:hover {
  transform: scale(1.1);
  box-shadow: 0 15px 35px rgba(124, 58, 237, 0.4);
  background: linear-gradient(135deg, #6d28d9, #5b21b6);
}

.floating-button:active {
  transform: scale(0.95);
}
</style>