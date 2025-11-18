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
          
          <div class="flex items-center gap-4">
            <div class="flex items-center gap-2 bg-purple-50 px-4 py-2 rounded-lg">
              <div class="w-8 h-8 bg-purple-600 rounded-full flex items-center justify-center">
                <span class="text-white font-bold text-sm">HM</span>
              </div>
            </div>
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
        <div class="bg-gradient-to-br from-purple-500 via-purple-600 to-purple-800 rounded-2xl shadow-xl text-white overflow-hidden mb-8 relative">
          <div class="absolute inset-0 bg-[radial-gradient(ellipse_at_top_right,_var(--tw-gradient-stops))] from-white/30 via-transparent to-transparent"></div>

          <div class="p-6 md:p-8">
            <div class="flex flex-col md:flex-row justify-between items-start md:items-center gap-6">
              <div class="flex-1">
                <div class="text-gray-900 inline-flex items-center gap-2 bg-gray-200 bg-opacity-20 backdrop-blur-sm px-3 py-1 rounded-full text-sm mb-4">
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                  </svg>
                  <span>{{ formatDate(event.date) }}</span>
                </div>
                <h1 class="text-2xl md:text-3xl font-bold mb-2">{{ event.title }}</h1>
                <p class="text-purple-100 text-base md:text-lg max-w-3xl">{{ event.description }}</p>
              </div>
              <div class="flex items-center gap-3 bg-gray-200 bg-opacity-15 backdrop-blur-sm rounded-xl p-4">
                <div class="text-center">
                  <div class="text-xl md:text-2xl font-bold text-gray-900">{{ event.attendees || 0 }}</div>
                  <div class="text-xs md:text-sm text-purple-500">Asistentes</div>
                </div>
                <div class="h-10 w-px bg-purple-300"></div>
                <div class="text-center">
                  <div class="text-xl md:text-2xl font-bold text-gray-900">{{ event.capacity }}</div>
                  <div class="text-xs md:text-sm text-purple-500">Capacidad</div>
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
              <div class="bg-gradient-to-br from-purple-500 via-purple-600 to-purple-800 px-4 md:px-6 py-6 shadow-xl text-white overflow-hidden mb-8 relative">
                <div class="relative inset-0 bg-[radial-gradient(ellipse_at_top_right,_var(--tw-gradient-stops))] from-white/30 via-transparent to-transparent"></div>

                <h2 class="text-lg md:text-xl font-bold text-white flex items-center gap-2">
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                  </svg>
                  Detalles del Evento
                </h2>
              </div>
              <div class="p-4 md:p-6">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-4 md:gap-6">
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
                        <p class="text-gray-600">{{ event.organizer.name }}</p>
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
              <div class="bg-gradient-to-br from-yellow-500 via-yellow-500 to-yellow-400 px-4 md:px-6 py-6 shadow-xl text-white overflow-hidden mb-8 relative">
                <div class="relative inset-0 bg-[radial-gradient(ellipse_at_top_right,_var(--tw-gradient-stops))] from-white/30 via-transparent to-transparent"></div>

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
                      class="px-3 py-1 rounded-full text-sm bg-gray-200 font-medium transition-all"
                      :class="activeFilters.includes(filter.id) 
                        ? 'bg-white text-amber-700 shadow-sm' 
                        : 'bg-gray-100 bg-opacity-20 text-black hover:bg-opacity-30'"
                    >
                      {{ filter.label }}
                    </button>
                  </div>
                </div>
              </div>
              
              <div class="p-4 md:p-6">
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
                    class="flex items-center gap-4 p-3 bg-gray-50 rounded-lg hover:bg-gray-100 transition-colors">
                    <div class="w-10 h-10 bg-gradient-to-r from-purple-400 to-purple-600 rounded-full flex items-center justify-center text-white font-bold text-sm">
                      {{ getInitials(attendee.name) }}
                    </div>
                    <div class="flex-1 min-w-0">
                      <h3 class="font-semibold text-gray-900 truncate">{{ attendee.name }}</h3>
                      <p class="text-sm text-gray-600 truncate">{{ attendee.role }}</p>
                    </div>
                    <div class="text-right hidden sm:block">
                      <div class="text-xs text-gray-500">Confirmado el</div>
                      <div class="text-sm font-medium text-gray-900">{{ formatShortDate(attendee.confirmedAt) }}</div>
                    </div>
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
              <div class="bg-gradient-to-br from-purple-500 via-purple-600 to-purple-800 px-4 md:px-6 py-6 shadow-xl text-white overflow-hidden mb-8 relative">
                <div class="relative inset-0 bg-[radial-gradient(ellipse_at_top_right,_var(--tw-gradient-stops))] from-white/30 via-transparent to-transparent"></div>

                <h2 class="text-lg md:text-xl font-bold text-white">Información del Evento</h2>
              </div>
              <div class="p-4 md:p-6 space-y-4">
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
              <div class="bg-gradient-to-r from-blue-500 to-blue-600 px-4 md:px-6 py-4">
                <h2 class="text-lg md:text-xl font-bold text-white">Estadísticas</h2>
              </div>
              <div class="p-4 md:p-6 space-y-4">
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
            
            <!-- Acciones Rápidas Simplificadas -->
            <div class="bg-white rounded-xl shadow-sm border border-purple-100 overflow-hidden">
              <div class="bg-gradient-to-r from-green-500 to-green-600 px-4 md:px-6 py-4">
                <h2 class="text-lg md:text-xl font-bold text-white">Acciones Rápidas</h2>
              </div>
              <div class="p-4 md:p-6 space-y-3">
                <button 
                  @click="shareEvent"
                  class="w-full flex items-center justify-center gap-2 bg-amber-500 hover:bg-amber-600 text-white py-2 px-4 rounded-lg font-medium transition-all text-sm"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8.684 13.342C8.886 12.938 9 12.482 9 12c0-.482-.114-.938-.316-1.342m0 2.684a3 3 0 110-2.684m0 2.684l6.632 3.316m-6.632-6l6.632-3.316m0 0a3 3 0 105.367-2.684 3 3 0 00-5.367 2.684zm0 9.316a3 3 0 105.368 2.684 3 3 0 00-5.368-2.684z"/>
                  </svg>
                  Compartir Evento
                </button>
                
                <button 
                  @click="exportAttendees"
                  class="w-full flex items-center justify-center gap-2 bg-purple-500 hover:bg-purple-600 text-white py-2 px-4 rounded-lg font-medium transition-all text-sm"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                  </svg>
                  Exportar Lista
                </button>

                <!-- Escanear QR para asistencia -->
                <button 
                  @click="openQRScanner"
                  class="w-full flex items-center justify-center gap-2 bg-green-500 hover:bg-green-600 text-white py-2 px-4 rounded-lg font-medium transition-all text-sm"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v1m6 11h2m-6 0h-2v4m0-11v3m0 0h.01M12 12h4.01M16 20h4M4 12h4m12 0h.01M5 8h2a1 1 0 001-1V5a1 1 0 00-1-1H5a1 1 0 00-1 1v2a1 1 0 001 1zm12 0h2a1 1 0 001-1V5a1 1 0 00-1-1h-2a1 1 0 00-1 1v2a1 1 0 001 1zM5 20h2a1 1 0 001-1v-2a1 1 0 00-1-1H5a1 1 0 00-1 1v2a1 1 0 001 1z"/>
                  </svg>
                  Registrar Asistencia
                </button>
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
            
            <!-- Simulación de códigos QR para testing -->
            <div class="space-y-2">
              <p class="text-xs text-gray-500 mb-2">Códigos de prueba (si la cámara falla):</p>
              <div class="flex flex-wrap gap-2 justify-center">
                <button 
                  v-for="testCode in testQRCodes" 
                  :key="testCode.id"
                  @click="simulateQRScan(testCode.qrCode)"
                  class="px-3 py-1 bg-purple-100 hover:bg-purple-200 text-purple-700 rounded text-xs font-medium transition-colors"
                >
                  {{ testCode.name }}
                </button>
              </div>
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

interface Filter {
  id: string;
  label: string;
  condition: (attendee: Attendee) => boolean;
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
}

// Route and State
const route = useRoute();
const eventId = route.params.id as string;

// Estado reactivo
const event = ref<Event | null>(null);
const loading = ref(true);
const error = ref<string | null>(null);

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

// Referencia al escáner
let html5QrcodeScanner: any = null

// Filtros para la lista de asistentes
const activeFilters = ref<string[]>([]);

const filters: Filter[] = [
  { id: 'cargadores', label: 'Cargadores', condition: (a) => a.role.includes('Cargador') },
  { id: 'saumadores', label: 'Saumadores', condition: (a) => a.role.includes('Saumador') },
  { id: 'cantoras', label: 'Cantoras', condition: (a) => a.role.includes('Cantora') },
  { id: 'diputados', label: 'Diputados', condition: (a) => a.role.includes('Diputado') },
  { id: 'recientes', label: 'Recientes', condition: (a) => {
    const confirmedDate = new Date(a.confirmedAt);
    const weekAgo = new Date();
    weekAgo.setDate(weekAgo.getDate() - 7);
    return confirmedDate > weekAgo;
  }}
];

// Códigos QR de prueba
const testQRCodes = [
  { id: 1, name: 'Hermano 1', qrCode: 'HERMANO-1' },
  { id: 2, name: 'Hermano 2', qrCode: 'HERMANO-2' },
  { id: 3, name: 'Hermano Duplicado', qrCode: 'HERMANO-1' }, // Para probar duplicados
  { id: 4, name: 'Hermano Inexistente', qrCode: 'HERMANO-999' },
  { id: 5, name: 'Hermano Suspendido', qrCode: 'HERMANO-3' }
]

// Estados permitidos para registro
const estadosPermitidos = ['HABILITADO', 'LICENCIA']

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
    
    // Datos de ejemplo como fallback
    event.value = {
      id: eventId,
      title: 'Procesión del Señor de los Milagros - Recorrido Central',
      description: 'Procesión anual en honor al Señor de los Milagros por las calles del centro histórico.',
      fullDescription: 'La procesión del Señor de los Milagros es la manifestación de fe más importante de nuestra hermandad. Este año recorreremos las principales calles del centro histórico, partiendo desde nuestra sede hacia la Plaza de Armas, con paradas en los templos más significativos de la ciudad. Todos los hermanos están invitados a participar portando la sagrada imagen y acompañando en oración.',
      date: '2023-10-28',
      startTime: '15:00',
      endTime: '19:30',
      location: 'Sede Central de la Hermandad',
      locationType: 'Recorrido procesional',
      organizer: {
        name: 'Hermano Mayor Carlos Rodríguez',
        role: 'Hermano Mayor',
        contact: 'carlos.rodriguez@hermandad.com'
      },
      status: 'confirmed',
      category: 'Procesión',
      capacity: 200,
      attendees: 167,
      attendeesList: [
        {
          id: '1',
          name: 'María González',
          role: 'Cargadora',
          confirmedAt: '2023-10-15'
        },
        {
          id: '2',
          name: 'José López',
          role: 'Saumador',
          confirmedAt: '2023-10-16'
        },
        {
          id: '3',
          name: 'Ana Martínez',
          role: 'Cantora',
          confirmedAt: '2023-10-14'
        },
        {
          id: '4',
          name: 'Roberto Silva',
          role: 'Diputado de tramo',
          confirmedAt: '2023-10-17'
        },
        {
          id: '5',
          name: 'Luisa Fernández',
          role: 'Cargadora',
          confirmedAt: '2023-10-18'
        },
        {
          id: '6',
          name: 'Miguel Ángel Torres',
          role: 'Saumador',
          confirmedAt: '2023-10-12'
        },
        {
          id: '7',
          name: 'Carmen Ruiz',
          role: 'Cantora',
          confirmedAt: '2023-10-19'
        },
        {
          id: '8',
          name: 'Javier Mendoza',
          role: 'Diputado de tramo',
          confirmedAt: '2023-10-11'
        }
      ],
      code: 'PROC-2023-028',
      requirements: [
        'Túnica morada oficial',
        'Credencial de hermano',
        'Mascarilla (opcional)',
        'Agua para hidratación'
      ]
    };
  } finally {
    loading.value = false;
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
      const filter = filters.find(f => f.id === filterId);
      return filter ? filter.condition(attendee) : false;
    });
  });
});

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
      
      // Verificar si el estado del hermano permite registro
      if (estadosPermitidos.includes(hermanoVerificado.value.estado_tipo)) {
        scanStatus.value = 'hermano_verificado'
      } else {
        scanStatus.value = 'estado_no_permitido'
        scanError.value = `Hermano ${hermanoVerificado.value.estado_tipo.toLowerCase()}. ${hermanoVerificado.value.descripcion_estado}`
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
      // Verificar si el estado del hermano permite registro
      if (estadosPermitidos.includes(hermanoVerificado.value.estado_tipo)) {
        console.log('Estado permitido para registro', hermanoVerificado.value.estado)
        scanStatus.value = 'hermano_verificado'
      } else {
        scanStatus.value = 'estado_no_permitido'
        console.log('Estado no permitido:', hermanoVerificado.value.estado_tipo)
        scanError.value = `Hermano ${hermanoVerificado.value.estado_display.toLowerCase()}. ${hermanoVerificado.value.descripcion_estado}`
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
      
      // Verificar si el estado del hermano permite registro
      if (estadosPermitidos.includes(hermanoVerificado.value.estado_tipo)) {
        scanStatus.value = 'hermano_verificado'
      } else {
        scanStatus.value = 'estado_no_permitido'
        scanError.value = `Hermano ${hermanoVerificado.value.estado_tipo.toLowerCase()}. ${hermanoVerificado.value.descripcion_estado}`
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

const shareEvent = () => {
  if (!event.value) return;
  
  if (navigator.share) {
    navigator.share({
      title: event.value.title,
      text: event.value.description,
      url: window.location.href,
    });
  } else {
    navigator.clipboard.writeText(window.location.href);
    alert('Enlace copiado al portapapeles');
  }
};

const exportAttendees = async () => {
  if (!event.value?.attendeesList) return;
  
  try {
    const csvContent = "data:text/csv;charset=utf-8," 
      + "Nombre,Rol,Fecha de Confirmación\n"
      + event.value.attendeesList.map(a => `${a.name},${a.role},${a.confirmedAt}`).join("\n");
    
    const encodedUri = encodeURI(csvContent);
    const link = document.createElement("a");
    link.setAttribute("href", encodedUri);
    link.setAttribute("download", `asistentes_${event.value.code}.csv`);
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
  } catch (err) {
    console.error('Error exporting attendees:', err);
    alert('Error al exportar la lista de asistentes');
  }
};

// Lifecycle
onMounted(() => {
  loadEventData();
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
</style>