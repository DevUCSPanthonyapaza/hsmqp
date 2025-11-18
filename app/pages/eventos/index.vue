<template>
  <div class="min-h-screen bg-gradient-to-br from-gray-50 to-purple-50">
    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <!-- Header con botones de acción -->
      <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center mb-8 gap-4">
        <div>
          <h1 class="text-3xl font-bold text-gray-900">Dashboard de Eventos</h1>
          <p class="text-gray-600 mt-1">Gestiona y visualiza todos los eventos programados</p>
        </div>
        <div class="flex flex-wrap gap-3">
          <button 
            @click="navigateTo('/eventos/crear')"
            class="bg-purple-600 hover:bg-purple-700 text-white px-4 py-2.5 rounded-lg font-medium flex items-center gap-2 transition-colors"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"/>
            </svg>
            Nuevo Evento
          </button>
          <button 
            @click="navigateTo('/eventos/solicitudes')"
            class="bg-amber-500 hover:bg-amber-600 text-white px-4 py-2.5 rounded-lg font-medium flex items-center gap-2 transition-colors"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
            </svg>
            Ver Solicitudes
          </button>
          <button 
            @click="navigateTo('/eventos/salones')"
            class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2.5 rounded-lg font-medium flex items-center gap-2 transition-colors"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/>
            </svg>
            Ver Salones
          </button>
        </div>
      </div>

      <!-- Panel de Resumen -->
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-8">
        <div class="bg-white rounded-xl shadow-sm border border-purple-100 p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">Eventos este mes</p>
              <p class="text-2xl font-bold text-gray-900 mt-1">{{ summary.eventosEsteMes }}</p>
            </div>
            <div class="w-10 h-10 bg-purple-100 rounded-lg flex items-center justify-center">
              <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
              </svg>
            </div>
          </div>
          <p class="text-xs text-green-600 mt-2 flex items-center gap-1">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6"/>
            </svg>
            <span>+{{ summary.incrementoEventos }} desde la semana pasada</span>
          </p>
        </div>
        
        <div class="bg-white rounded-xl shadow-sm border border-purple-100 p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">Asistencias registradas</p>
              <p class="text-2xl font-bold text-gray-900 mt-1">{{ summary.totalAsistencias }}</p>
            </div>
            <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
              <svg class="w-5 h-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"/>
              </svg>
            </div>
          </div>
          <p class="text-xs text-gray-500 mt-2">Promedio: {{ summary.promedioAsistencia }} por evento</p>
        </div>
        
        <div class="bg-white rounded-xl shadow-sm border border-purple-100 p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">Salones ocupados</p>
              <p class="text-2xl font-bold text-gray-900 mt-1">{{ summary.salonesOcupados }}</p>
            </div>
            <div class="w-10 h-10 bg-amber-100 rounded-lg flex items-center justify-center">
              <svg class="w-5 h-5 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/>
              </svg>
            </div>
          </div>
          <p class="text-xs text-gray-500 mt-2">{{ summary.salonesDisponibles }} salones disponibles</p>
        </div>
        
        <div class="bg-white rounded-xl shadow-sm border border-purple-100 p-4">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-600">Solicitudes pendientes</p>
              <p class="text-2xl font-bold text-gray-900 mt-1">{{ summary.solicitudesPendientes }}</p>
            </div>
            <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
              <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
              </svg>
            </div>
          </div>
          <p class="text-xs text-amber-600 mt-2 flex items-center gap-1">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
            </svg>
            <span>Requieren atención</span>
          </p>
        </div>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <!-- Columna Izquierda -->
        <div class="lg:col-span-2 space-y-6">
          <!-- Búsqueda de Eventos -->
          <div class="bg-white rounded-xl shadow-sm border border-purple-100 overflow-hidden">
            <div class="px-6 py-4 border-b border-gray-200">
              <h2 class="text-xl font-semibold text-gray-900">
                {{ selectedDate ? `Eventos del ${formatFullDate(selectedDate)}` : 'Buscar Eventos' }}
              </h2>
            </div>
            <div class="p-6 space-y-4">
              <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                <div class="md:col-span-2">
                  <label class="block text-sm font-medium text-gray-700 mb-2">Buscar por nombre, lugar o responsable</label>
                  <div class="relative">
                    <input 
                      v-model="searchQuery"
                      type="text" 
                      placeholder="Ej: Conferencia del Papa, Salón San Agustín..." 
                      class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                      @input="performSearch"
                    >
                    <svg class="w-5 h-5 text-gray-400 absolute right-3 top-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                    </svg>
                  </div>
                </div>
                
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Tipo de evento</label>
                  <select 
                    v-model="selectedType"
                    class="w-full px-3 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                    @change="performSearch"
                  >
                    <option value="">Todos los tipos</option>
                    <option v-for="tipo in tiposEvento" :key="tipo.codigo_evento" :value="tipo.codigo_evento">
                      {{ tipo.tipo_evento }}
                    </option>
                  </select>
                </div>
              </div>
              
              <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">Estado</label>
                  <select 
                    v-model="selectedStatus"
                    class="w-full px-3 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                    @change="performSearch"
                  >
                    <option value="">Todos los estados</option>
                    <option value="programado">Programado</option>
                    <option value="pendiente">Pendiente</option>
                    <option value="cancelado">Cancelado</option>
                    <option value="completado">Completado</option>
                  </select>
                </div>
                
                <div class="flex items-end gap-2">
                  <button 
                    @click="clearFilters"
                    class="flex-1 bg-white hover:bg-gray-50 text-gray-700 py-3 px-4 rounded-lg font-medium border border-gray-300 hover:border-gray-400 transition-colors"
                  >
                    Limpiar Filtros
                  </button>
                  <button 
                    v-if="selectedDate"
                    @click="clearDate"
                    class="flex-1 bg-gray-100 hover:bg-gray-200 text-gray-700 py-3 px-4 rounded-lg font-medium transition-colors"
                  >
                    Ver Todos
                  </button>
                </div>
              </div>
            </div>

            <!-- Resultados de Búsqueda -->
            <div v-if="paginatedResults.length > 0" class="border-t border-gray-200">
              <div class="px-6 py-4 bg-gray-50 flex justify-between items-center">
                <h3 class="text-lg font-medium text-gray-900">
                  {{ selectedDate ? `Eventos del ${formatFullDate(selectedDate)}` : 'Resultados de búsqueda' }} 
                  ({{ filteredEvents.length }})
                </h3>
                <div class="text-sm text-gray-500">
                  Página {{ currentPage }} de {{ totalPages }}
                </div>
              </div>
              <div class="divide-y divide-gray-200">
                <div 
                  v-for="event in paginatedResults" 
                  :key="event.id" 
                  class="p-4 hover:bg-gray-50 transition-colors cursor-pointer"
                  @click="selectEvent(event)"
                >
                  <div class="flex items-start gap-4">
                    <div class="flex-shrink-0 w-12 h-12 rounded-lg flex flex-col items-center justify-center text-white font-bold text-sm"
                      :class="getEventTypeClass(event.codigo_tipo_evento)">
                      <span>{{ formatDay(event.fecha) }}</span>
                      <span class="text-xs">{{ formatMonth(event.fecha) }}</span>
                    </div>
                    <div class="flex-1 min-w-0">
                      <div class="flex items-start justify-between">
                        <div>
                          <h3 class="font-semibold text-gray-900">{{ event.asunto }}</h3>
                          <p class="text-sm text-gray-600 mt-1">{{ event.descripcion }}</p>
                        </div>
                        <span class="inline-flex items-center gap-1 px-2 py-1 rounded-full text-xs font-medium"
                          :class="getEventStatusClass(event)">
                          <span class="w-1.5 h-1.5 rounded-full" :class="getEventStatusDotClass(event)"></span>
                          {{ getEstadoTexto(event) }}
                        </span>
                      </div>
                      <div class="flex items-center gap-4 mt-3 text-sm text-gray-500">
                        <div class="flex items-center gap-1">
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                          </svg>
                          <span>{{ event.inicio }} - {{ event.finalizado }}</span>
                        </div>
                        <div class="flex items-center gap-1">
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                          </svg>
                          <span>{{ event.lugar }}</span>
                        </div>
                        <div class="flex items-center gap-1">
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"/>
                          </svg>
                          <span>{{ event.asistentes_confirmados || 0 }} asistencias</span>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Paginación -->
              <div v-if="totalPages > 1" class="px-6 py-4 border-t border-gray-200 bg-gray-50">
                <div class="flex justify-between items-center">
                  <button 
                    @click="previousPage"
                    :disabled="currentPage === 1"
                    class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed flex items-center gap-2"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
                    </svg>
                    Anterior
                  </button>
                  
                  <div class="flex gap-1">
                    <button 
                      v-for="page in visiblePages" 
                      :key="page"
                      @click="goToPage(page)"
                      class="w-8 h-8 text-sm font-medium rounded-lg transition-colors"
                      :class="page === currentPage 
                        ? 'bg-purple-600 text-white' 
                        : 'text-gray-700 hover:bg-gray-100'"
                    >
                      {{ page }}
                    </button>
                  </div>
                  
                  <button 
                    @click="nextPage"
                    :disabled="currentPage === totalPages"
                    class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed flex items-center gap-2"
                  >
                    Siguiente
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
                    </svg>
                  </button>
                </div>
              </div>
            </div>

            <!-- Sin resultados -->
            <div v-else-if="hasSearched || selectedDate" class="border-t border-gray-200">
              <div class="px-6 py-8 text-center">
                <div class="text-4xl mb-4">🔍</div>
                <h3 class="text-lg font-semibold text-gray-900 mb-2">No se encontraron eventos</h3>
                <p class="text-gray-600">Intenta con otros términos de búsqueda o selecciona otra fecha.</p>
              </div>
            </div>
          </div>

          <!-- Próximos Eventos -->
          <div class="bg-white rounded-xl shadow-sm border border-purple-100 overflow-hidden">
            <div class="px-6 py-4 border-b border-gray-200">
              <div class="flex justify-between items-center">
                <h2 class="text-xl font-semibold text-gray-900">
                  {{ selectedDate ? `Eventos del ${formatFullDate(selectedDate)}` : 'Próximos Eventos' }}
                </h2>
                <button 
                  @click="loadEventos"
                  class="text-purple-600 hover:text-purple-700 text-sm font-medium flex items-center gap-1"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
                  </svg>
                  Actualizar
                </button>
              </div>
            </div>
            <div class="divide-y divide-gray-200">
              <div 
                v-for="event in eventosProximos" 
                :key="event.id" 
                class="p-4 hover:bg-gray-50 transition-colors cursor-pointer"
                @click="selectEvent(event)"
              >
                <div class="flex items-start gap-4">
                  <div class="flex-shrink-0 w-12 h-12 rounded-lg flex flex-col items-center justify-center text-white font-bold text-sm"
                    :class="getEventTypeClass(event.codigo_tipo_evento)">
                    <span>{{ formatDay(event.fecha) }}</span>
                    <span class="text-xs">{{ formatMonth(event.fecha) }}</span>
                  </div>
                  <div class="flex-1 min-w-0">
                    <div class="flex items-start justify-between">
                      <div>
                        <h3 class="font-semibold text-gray-900">{{ event.asunto }}</h3>
                        <p class="text-sm text-gray-600 mt-1">{{ event.descripcion }}</p>
                      </div>
                      <span class="inline-flex items-center gap-1 px-2 py-1 rounded-full text-xs font-medium"
                        :class="getEventStatusClass(event)">
                        <span class="w-1.5 h-1.5 rounded-full" :class="getEventStatusDotClass(event)"></span>
                        {{ getEstadoTexto(event) }}
                      </span>
                    </div>
                    <div class="flex items-center gap-4 mt-3 text-sm text-gray-500">
                      <div class="flex items-center gap-1">
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                        </svg>
                        <span>{{ event.inicio }} - {{ event.finalizado }}</span>
                      </div>
                      <div class="flex items-center gap-1">
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                        </svg>
                        <span>{{ event.lugar }}</span>
                      </div>
                      <div class="flex items-center gap-1">
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"/>
                        </svg>
                        <span>{{ event.asistentes_confirmados || 0 }} asistencias</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Columna Derecha -->
        <div class="space-y-6">
          <!-- Calendario Reducido -->
          <div class="bg-white rounded-xl shadow-sm border border-purple-100 overflow-hidden">
            <div class="px-6 py-4 border-b border-gray-200 flex justify-between items-center">
              <h2 class="text-xl font-semibold text-gray-900">Calendario</h2>
              <div class="flex items-center gap-2">
                <button class="p-2 rounded-lg hover:bg-gray-100" @click="previousYear">
                  <svg class="w-5 h-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12.066 11.2a1 1 0 000 1.6l5.334 4A1 1 0 0019 16V8a1 1 0 00-1.6-.8l-5.333 4zM4.066 11.2a1 1 0 000 1.6l5.334 4A1 1 0 0011 16V8a1 1 0 00-1.6-.8l-5.334 4z"/>
                  </svg>
                </button>
                <button class="p-2 rounded-lg hover:bg-gray-100" @click="previousMonth">
                  <svg class="w-5 h-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
                  </svg>
                </button>
                <span class="font-medium text-gray-700 text-sm min-w-32 text-center">{{ currentMonthYear }}</span>
                <button class="p-2 rounded-lg hover:bg-gray-100" @click="nextMonth">
                  <svg class="w-5 h-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
                  </svg>
                </button>
                <button class="p-2 rounded-lg hover:bg-gray-100" @click="nextYear">
                  <svg class="w-5 h-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11.933 12.8a1 1 0 000-1.6L6.6 7.2A1 1 0 005 8v8a1 1 0 001.6.8l5.333-4zM19.933 12.8a1 1 0 000-1.6l-5.333-4A1 1 0 0013 8v8a1 1 0 001.6.8l5.333-4z"/>
                  </svg>
                </button>
              </div>
            </div>
            <div class="p-4">
              <!-- Días de la semana -->
              <div class="grid grid-cols-7 gap-1 mb-2">
                <div v-for="day in ['D', 'L', 'M', 'M', 'J', 'V', 'S']" 
                  :key="day" 
                  class="text-center text-xs font-medium text-gray-500 py-1">
                  {{ day }}
                </div>
              </div>
              
              <!-- Días del mes -->
              <div class="grid grid-cols-7 gap-1">
                <div 
                  v-for="day in compactCalendarDays" 
                  :key="day.date" 
                  class="h-8 border border-gray-200 rounded text-xs flex items-center justify-center relative cursor-pointer transition-all duration-200 group"
                  :class="getDayClass(day)"
                  @click="selectDay(day)"
                >
                  <span class="relative z-10">{{ day.day }}</span>
                  
                  <!-- Tooltip para mostrar información de eventos -->
                  <div v-if="day.hasEvent && day.events && day.events.length > 0" 
                    class="absolute bottom-full mb-2 left-1/2 transform -translate-x-1/2 hidden group-hover:block z-20">
                    <div class="bg-gray-900 text-white text-xs rounded-lg py-1 px-2 whitespace-nowrap">
                      <div v-for="event in day.events.slice(0, 2)" :key="event.id" class="flex items-center gap-1">
                        <span class="w-2 h-2 rounded-full" :style="{ backgroundColor: getEventTypeColor(event.codigo_tipo_evento) }"></span>
                        {{ event.asunto }}
                      </div>
                      <div v-if="day.events.length > 2" class="text-purple-300 text-xs mt-1">
                        +{{ day.events.length - 2 }} más
                      </div>
                    </div>
                  </div>
                  
                  <!-- Indicadores de eventos más visibles -->
                  <div v-if="day.hasEvent" class="absolute -top-1 -right-1 flex gap-0.5">
                    <span 
                      v-for="(color, index) in day.eventColors" 
                      :key="index"
                      class="w-2 h-2 rounded-full border border-white shadow-sm"
                      :style="{ backgroundColor: color }"
                    ></span>
                  </div>
                </div>
              </div>

              <!-- Leyenda del calendario mejorada -->
              <div class="mt-4 pt-4 border-t border-gray-200">
                <div class="grid grid-cols-2 gap-2 text-xs text-gray-600">
                  <div class="flex items-center gap-2">
                    <div class="w-3 h-3 rounded bg-gradient-to-br from-green-400 to-green-600 border border-green-600"></div>
                    <span>Disponible</span>
                  </div>
                  <div class="flex items-center gap-2">
                    <div class="w-3 h-3 rounded bg-gradient-to-br from-amber-400 to-amber-600 border border-amber-600"></div>
                    <span>Reservado</span>
                  </div>
                  <div class="flex items-center gap-2">
                    <div class="w-3 h-3 rounded bg-gradient-to-br from-red-400 to-red-600 border border-red-600"></div>
                    <span>Evento Hoy</span>
                  </div>
                  <div class="flex items-center gap-2">
                    <div class="w-3 h-3 rounded bg-purple-50 border border-purple-200"></div>
                    <span>Hoy</span>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Disponibilidad de Salones -->
          <div class="bg-white rounded-xl shadow-sm border border-purple-100 overflow-hidden">
            <div class="px-6 py-4 border-b border-gray-200">
              <h2 class="text-xl font-semibold text-gray-900">Disponibilidad de Salones</h2>
            </div>
            <div class="p-4 space-y-4">
              <div v-for="room in salonesDisponibles" :key="room.id" 
                class="border border-gray-200 rounded-lg p-4 hover:border-purple-300 transition-colors"
                :class="getSalonStatusClass(room)">
                <div class="flex items-start justify-between">
                  <div>
                    <h3 class="font-semibold text-gray-900">{{ room.nombre }}</h3>
                    <p class="text-sm text-gray-600 mt-1">Capacidad: {{ room.capacidad }} personas</p>
                    <p class="text-xs text-gray-500 mt-1">{{ room.ubicacion }}</p>
                  </div>
                  <span class="inline-flex items-center gap-1 px-2 py-1 rounded-full text-xs font-medium"
                    :class="getSalonBadgeClass(room)">
                    <span class="w-1.5 h-1.5 rounded-full" 
                      :class="getSalonDotClass(room)"></span>
                    {{ getSalonEstadoTexto(room) }}
                  </span>
                </div>
                
                <!-- Eventos programados -->
                <div v-if="room.eventos && room.eventos.length > 0" class="mt-3 space-y-2">
                  <div v-for="event in room.eventos.slice(0, 3)" :key="event.id" 
                    class="text-xs p-2 rounded border"
                    :class="getEventTypeClass(event.codigo_tipo_evento) + ' border-opacity-50 text-white'">
                    <div class="font-medium truncate">{{ event.asunto }}</div>
                    <div class="opacity-90">{{ formatDayMonth(event.fecha) }} - {{ event.inicio }}</div>
                  </div>
                </div>
                
                <div v-else class="mt-3 text-sm text-gray-500">
                  Sin eventos programados
                </div>
                
                <!-- Información de reservas -->
                <div class="mt-3 flex justify-between items-center text-xs text-gray-500">
                  <span>{{ room.reservasCount || 0 }} reserva(s) este mes</span>
                  <span class="font-medium" :class="getSalonCapacityClass(room)">
                    {{ getSalonCapacityText(room) }}
                  </span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup lang="ts">
// Types actualizados para coincidir con el backend
interface CalendarDay {
  date: string;
  day: number;
  isToday: boolean;
  hasEvent: boolean;
  isCurrentMonth: boolean;
  isSelected: boolean;
  eventColors: string[];
  events?: Evento[];
  dayStatus?: 'available' | 'reserved' | 'event-today' | 'past';
}

interface Evento {
  id: string;
  asunto: string;
  descripcion: string;
  fecha: string;
  inicio: string;
  finalizado: string;
  lugar: string;
  asistentes_confirmados: number;
  codigo_tipo_evento: string;
  tipo_evento: string;
  estado: string;
  salon_id?: string;
  organizado_por?: string;
  salon_nombre?: string;
}

interface Salon {
  id: string;
  nombre: string;
  descripcion: string;
  capacidad: number;
  ubicacion: string;
  equipamiento: string;
  estado: string;
  eventos?: Evento[];
  reservasCount?: number;
  disponibilidad?: 'disponible' | 'ocupado' | 'parcial' | 'mantenimiento';
  eventosHoy?: number;
  eventosProximos?: number;
}

interface TipoEvento {
  id: string;
  codigo_evento: string;
  tipo_evento: string;
  descripcion: string;
  estado: string;
}

// Estado reactivo
const searchQuery = ref('');
const selectedType = ref('');
const selectedStatus = ref('');
const hasSearched = ref(false);
const currentDate = ref(new Date());
const selectedDate = ref<string | null>(null);

// Paginación
const currentPage = ref(1);
const pageSize = ref(3);

// Datos desde el backend
const eventos = ref<Evento[]>([]);
const salones = ref<Salon[]>([]);
const tiposEvento = ref<TipoEvento[]>([]);
const summary = ref({
  eventosEsteMes: 0,
  incrementoEventos: 2,
  totalAsistencias: 0,
  promedioAsistencia: 0,
  salonesOcupados: 0,
  salonesDisponibles: 0,
  solicitudesPendientes: 0
});

// Función para verificar si un evento ya pasó
const isEventoPasado = (evento: Evento): boolean => {
  const hoy = new Date();
  const fechaEvento = new Date(evento.fecha);
  
  if (fechaEvento < hoy) {
    return true;
  }
  
  if (fechaEvento.toDateString() === hoy.toDateString()) {
    const [hora, minuto] = evento.finalizado.split(':').map(Number);
    const horaFinalizacion = new Date();
    horaFinalizacion.setHours(hora, minuto, 0, 0);
    
    return hoy > horaFinalizacion;
  }
  
  return false;
};

// Función para verificar si un evento es hoy
const isEventoHoy = (evento: Evento): boolean => {
  const hoy = new Date();
  const fechaEvento = new Date(evento.fecha);
  return fechaEvento.toDateString() === hoy.toDateString();
};

// Eventos filtrados
const filteredEvents = computed(() => {
  let filtered = eventos.value;
  
  if (selectedDate.value) {
    filtered = filtered.filter(evento => 
      areDatesEqual(evento.fecha, selectedDate.value!)
    );
  }
  
  if (searchQuery.value) {
    filtered = filtered.filter(evento => 
      evento.asunto.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
      evento.lugar.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
      evento.descripcion.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
      (evento.salon_nombre && evento.salon_nombre.toLowerCase().includes(searchQuery.value.toLowerCase()))
    );
  }
  
  if (selectedType.value) {
    filtered = filtered.filter(evento => evento.codigo_tipo_evento === selectedType.value);
  }
  
  if (selectedStatus.value) {
    filtered = filtered.filter(evento => evento.estado === selectedStatus.value);
  }
  
  return filtered;
});

// Resultados paginados
const paginatedResults = computed(() => {
  const startIndex = (currentPage.value - 1) * pageSize.value;
  const endIndex = startIndex + pageSize.value;
  return filteredEvents.value.slice(startIndex, endIndex);
});

// Total de páginas
const totalPages = computed(() => {
  return Math.ceil(filteredEvents.value.length / pageSize.value);
});

// Páginas visibles en la paginación
const visiblePages = computed(() => {
  const pages = [];
  const maxVisible = 5;
  let start = Math.max(1, currentPage.value - Math.floor(maxVisible / 2));
  let end = Math.min(totalPages.value, start + maxVisible - 1);
  
  if (end - start + 1 < maxVisible) {
    start = Math.max(1, end - maxVisible + 1);
  }
  
  for (let i = start; i <= end; i++) {
    pages.push(i);
  }
  
  return pages;
});

// Próximos eventos
const eventosProximos = computed(() => {
  if (selectedDate.value) {
    return eventos.value
      .filter(evento => evento.fecha === selectedDate.value)
      .sort((a, b) => a.inicio.localeCompare(b.inicio));
  } else {
    const hoy = new Date();
    return eventos.value
      .filter(evento => new Date(evento.fecha) >= hoy && evento.estado === 'programado')
      .sort((a, b) => new Date(a.fecha).getTime() - new Date(b.fecha).getTime())
      .slice(0, 5);
  }
});

// Calendario compacto
const compactCalendarDays = ref<CalendarDay[]>([]);

// Salones disponibles con estado dinámico
const salonesDisponibles = computed(() => 
  salones.value.map(salon => {
    const hoy = new Date();
    const inicioMes = new Date(hoy.getFullYear(), hoy.getMonth(), 1);
    const finMes = new Date(hoy.getFullYear(), hoy.getMonth() + 1, 0);
    // Eventos del salón
    const eventosSalon = eventos.value.filter(evento => 
      evento.lugar === salon.id && 
      new Date(evento.fecha) >= hoy && 
      evento.estado === 'programado'
    );
    // Eventos de hoy
    const eventosHoy = eventosSalon.filter(evento => isEventoHoy(evento));
    
    // Reservas este mes
    const reservasCount = eventos.value.filter(evento => 
      evento.salon_id === salon.id && 
      new Date(evento.fecha) >= inicioMes && 
      new Date(evento.fecha) <= finMes
    ).length;
    
    // Determinar disponibilidad
    let disponibilidad: Salon['disponibilidad'] = 'disponible';
    if (eventosHoy.length > 0) {
      disponibilidad = 'ocupado';
    } else if (eventosSalon.length > 0) {
      disponibilidad = 'parcial';
    }
    
    return {
      ...salon,
      eventos: eventosSalon.slice(0, 3), // Mostrar solo 3 eventos
      eventosHoy: eventosHoy.length,
      eventosProximos: eventosSalon.length,
      reservasCount,
      disponibilidad
    };
  })
);

// Computed
const currentMonthYear = computed(() => {
  return currentDate.value.toLocaleDateString('es-ES', { 
    month: 'long', 
    year: 'numeric' 
  });
});

// Funciones de paginación
const previousPage = () => {
  if (currentPage.value > 1) {
    currentPage.value--;
  }
};

const nextPage = () => {
  if (currentPage.value < totalPages.value) {
    currentPage.value++;
  }
};

const goToPage = (page: number) => {
  currentPage.value = page;
};

// Funciones principales
const loadEventos = async () => {
  try {
    const response = await $fetch('/api/eventos');
    console.log('Respuesta de eventos:', response);
    if (response.success) {
      eventos.value = response.data;
      calcularResumen();
      generateCompactCalendar();
    }
  } catch (error) {
    console.error('Error al cargar eventos:', error);
    calcularResumen();
    generateCompactCalendar();
  }
};

const loadSalones = async () => {
  try {
    const response = await $fetch('/api/eventos/salones');
    if (response.success) {
      salones.value = response.data;
      calcularResumen();
    }
  } catch (error) {
    console.error('Error al cargar salones:', error);
    calcularResumen();
  }
};

const loadTiposEvento = async () => {
  try {
    const response = await $fetch('/api/eventos/tipos');
    if (response.success) {
      tiposEvento.value = response.data;
    }
  } catch (error) {
    console.error('Error al cargar tipos de evento:', error);
  }
};

const calcularResumen = () => {
  const hoy = new Date();
  const inicioMes = new Date(hoy.getFullYear(), hoy.getMonth(), 1);
  const finMes = new Date(hoy.getFullYear(), hoy.getMonth() + 1, 0);
  
  const eventosEsteMes = eventos.value.filter(evento => {
    const fechaEvento = new Date(evento.fecha);
    return fechaEvento >= inicioMes && fechaEvento <= finMes && evento.estado === 'programado';
  }).length;

  const totalAsistencias = eventos.value.reduce((total, evento) => 
    total + (evento.asistentes_confirmados || 0), 0
  );

  const salonesOcupados = salonesDisponibles.value.filter(salon => 
    salon.disponibilidad === 'ocupado'
  ).length;
  
  summary.value = {
    ...summary.value,
    eventosEsteMes,
    totalAsistencias,
    promedioAsistencia: eventos.value.length > 0 ? Math.round(totalAsistencias / eventos.value.length) : 0,
    salonesOcupados,
    salonesDisponibles: salones.value.length - salonesOcupados
  };
};

const performSearch = () => {
  hasSearched.value = true;
  currentPage.value = 1;
};

const clearFilters = () => {
  searchQuery.value = '';
  selectedType.value = '';
  selectedStatus.value = '';
  hasSearched.value = false;
  currentPage.value = 1;
};

const clearDate = () => {
  selectedDate.value = null;
  hasSearched.value = false;
  currentPage.value = 1;
};

const selectEvent = (evento: Evento) => {
  navigateTo(`/eventos/${evento.id}`);
};

const selectDay = (day: CalendarDay) => {
  if (day.isCurrentMonth) {
    selectedDate.value = day.date;
    hasSearched.value = true;
    currentPage.value = 1;
    generateCompactCalendar();
  }
};

// Funciones del calendario
const previousYear = () => {
  currentDate.value = new Date(
    currentDate.value.getFullYear() - 1,
    currentDate.value.getMonth(),
    1
  );
  generateCompactCalendar();
};

const nextYear = () => {
  currentDate.value = new Date(
    currentDate.value.getFullYear() + 1,
    currentDate.value.getMonth(),
    1
  );
  generateCompactCalendar();
};

const previousMonth = () => {
  currentDate.value = new Date(
    currentDate.value.getFullYear(),
    currentDate.value.getMonth() - 1,
    1
  );
  generateCompactCalendar();
};

const nextMonth = () => {
  currentDate.value = new Date(
    currentDate.value.getFullYear(),
    currentDate.value.getMonth() + 1,
    1
  );
  generateCompactCalendar();
};

const generateCompactCalendar = () => {
  const year = currentDate.value.getFullYear();
  const month = currentDate.value.getMonth();
  
  const firstDay = new Date(year, month, 1);
  const lastDay = new Date(year, month + 1, 0);
  
  const prevMonthLastDay = new Date(year, month, 0).getDate();
  const firstDayOfWeek = firstDay.getDay();
  
  const days: CalendarDay[] = [];
  const hoy = new Date();
  
  // Días del mes anterior
  for (let i = firstDayOfWeek - 1; i >= 0; i--) {
    const day = prevMonthLastDay - i;
    const prevMonth = month - 1;
    const prevYear = prevMonth < 0 ? year - 1 : year;
    const actualMonth = prevMonth < 0 ? 11 : prevMonth;
    
    const dateStr = `${prevYear}-${(actualMonth + 1).toString().padStart(2, '0')}-${day.toString().padStart(2, '0')}`;
    const dayEvents = getEventsForDate(dateStr);
    const dayDate = new Date(dateStr);
    
    days.push({
      date: dateStr,
      day: day,
      isToday: false,
      hasEvent: dayEvents.length > 0,
      isCurrentMonth: false,
      isSelected: selectedDate.value === dateStr,
      eventColors: [...new Set(dayEvents.map(event => getEventTypeColor(event.codigo_tipo_evento)))],
      events: dayEvents,
      dayStatus: getDayStatus(dayDate, dayEvents)
    });
  }
  
  // Días del mes actual
  for (let day = 1; day <= lastDay.getDate(); day++) {
    const dateStr = `${year}-${(month + 1).toString().padStart(2, '0')}-${day.toString().padStart(2, '0')}`;
    const dayEvents = getEventsForDate(dateStr);
    const hasEvent = dayEvents.length > 0;
    const eventColors = [...new Set(dayEvents.map(event => getEventTypeColor(event.codigo_tipo_evento)))];
    const dayDate = new Date(dateStr);
    
    const isToday = hoy.getDate() === day && 
                   hoy.getMonth() === month && 
                   hoy.getFullYear() === year;
    
    const isSelected = selectedDate.value === dateStr;
    
    days.push({
      date: dateStr,
      day: day,
      isToday: isToday,
      hasEvent: hasEvent,
      isCurrentMonth: true,
      isSelected: isSelected,
      eventColors: eventColors,
      events: dayEvents,
      dayStatus: getDayStatus(dayDate, dayEvents)
    });
  }
  
  // Días del siguiente mes
  const totalCells = 42;
  const nextMonthDays = totalCells - days.length;
  
  for (let day = 1; day <= nextMonthDays; day++) {
    const nextMonth = month + 1;
    const nextYear = nextMonth > 11 ? year + 1 : year;
    const actualMonth = nextMonth > 11 ? 0 : nextMonth;
    
    const dateStr = `${nextYear}-${(actualMonth + 1).toString().padStart(2, '0')}-${day.toString().padStart(2, '0')}`;
    const dayEvents = getEventsForDate(dateStr);
    const dayDate = new Date(dateStr);
    
    days.push({
      date: dateStr,
      day: day,
      isToday: false,
      hasEvent: dayEvents.length > 0,
      isCurrentMonth: false,
      isSelected: false,
      eventColors: [...new Set(dayEvents.map(event => getEventTypeColor(event.codigo_tipo_evento)))],
      events: dayEvents,
      dayStatus: getDayStatus(dayDate, dayEvents)
    });
  }
  
  compactCalendarDays.value = days;
};

// Función para determinar el estado del día
const getDayStatus = (date: Date, events: Evento[]): CalendarDay['dayStatus'] => {
  const hoy = new Date();
  
  // Si es hoy y tiene eventos
  if (date.toDateString() === hoy.toDateString() && events.length > 0) {
    return 'event-today';
  }
  
  // Si tiene eventos (futuros)
  if (events.length > 0 && date >= hoy) {
    return 'reserved';
  }
  
  // Si es pasado
  if (date < hoy) {
    return 'past';
  }
  
  // Disponible
  return 'available';
};

// Función para obtener clases CSS del día del calendario
const getDayClass = (day: CalendarDay) => {
  const baseClasses = 'h-8 border border-gray-200 rounded text-xs flex items-center justify-center relative cursor-pointer transition-all duration-200 group';
  
  if (day.isSelected) {
    return `${baseClasses} border-2 border-purple-600 bg-purple-100 text-purple-900 font-bold`;
  }
  
  if (day.isToday) {
    return `${baseClasses} bg-purple-50 border-purple-200 text-purple-700 font-medium`;
  }
  
  if (!day.isCurrentMonth) {
    return `${baseClasses} text-gray-400 bg-gray-50`;
  }
  
  // Estados dinámicos basados en eventos
  switch (day.dayStatus) {
    case 'event-today':
      return `${baseClasses} bg-gradient-to-br from-red-400 to-red-600 text-white border-red-600 shadow-md font-bold`;
    case 'reserved':
      return `${baseClasses} bg-gradient-to-br from-amber-400 to-amber-600 text-white border-amber-600 shadow-sm font-medium`;
    case 'past':
      return `${baseClasses} bg-gray-100 text-gray-500`;
    case 'available':
    default:
      return `${baseClasses} bg-gradient-to-br from-green-400 to-green-600 text-white border-green-600 shadow-sm`;
  }
};

// Funciones auxiliares para salones
const getSalonStatusClass = (salon: Salon) => {
  switch (salon.disponibilidad) {
    case 'ocupado':
      return 'bg-red-50 border-red-200';
    case 'parcial':
      return 'bg-amber-50 border-amber-200';
    case 'mantenimiento':
      return 'bg-gray-100 border-gray-300';
    default:
      return 'bg-green-50 border-green-200';
  }
};

const getSalonBadgeClass = (salon: Salon) => {
  switch (salon.disponibilidad) {
    case 'ocupado':
      return 'bg-red-100 text-red-800';
    case 'parcial':
      return 'bg-amber-100 text-amber-800';
    case 'mantenimiento':
      return 'bg-gray-100 text-gray-800';
    default:
      return 'bg-green-100 text-green-800';
  }
};

const getSalonDotClass = (salon: Salon) => {
  switch (salon.disponibilidad) {
    case 'ocupado':
      return 'bg-red-500';
    case 'parcial':
      return 'bg-amber-500';
    case 'mantenimiento':
      return 'bg-gray-500';
    default:
      return 'bg-green-500';
  }
};

const getSalonEstadoTexto = (salon: Salon) => {
  switch (salon.disponibilidad) {
    case 'ocupado':
      return `Ocupado (${salon.eventosHoy} eventos hoy)`;
    case 'parcial':
      return `Reservado (${salon.eventosProximos} próximos)`;
    case 'mantenimiento':
      return 'En Mantenimiento';
    default:
      return 'Disponible';
  }
};

const getSalonCapacityClass = (salon: Salon) => {
  const porcentaje = (salon.reservasCount || 0) / 10; // Asumiendo 10 como máximo razonable
  if (porcentaje > 0.8) return 'text-red-600';
  if (porcentaje > 0.5) return 'text-amber-600';
  return 'text-green-600';
};

const getSalonCapacityText = (salon: Salon) => {
  const porcentaje = (salon.reservasCount || 0) / 10;
  if (porcentaje > 0.8) return 'Muy Ocupado';
  if (porcentaje > 0.5) return 'Moderado';
  return 'Disponible';
};

// Funciones auxiliares generales
const getEventsForDate = (dateStr: string): Evento[] => {
  return eventos.value.filter(evento => {
    const eventDateOnly = evento.fecha.split('T')[0];
    return eventDateOnly === dateStr && evento.estado === 'programado';
  });
};

const areDatesEqual = (dateStr1: string, dateStr2: string): boolean => {
  const date1Only = dateStr1.split('T')[0];
  const date2Only = dateStr2.split('T')[0];
  return date1Only === date2Only;
};

const getEventTypeClass = (codigoTipo: string) => {
  switch(codigoTipo) {
    case 'REUN': return 'bg-blue-500';
    case 'EUC': return 'bg-purple-500';
    case 'PROC': return 'bg-amber-500';
    case 'ENS': return 'bg-green-500';
    case 'CONF': return 'bg-indigo-500';
    default: return 'bg-gray-500';
  }
};

const getEventTypeColor = (codigoTipo: string) => {
  switch(codigoTipo) {
    case 'REUN': return '#3b82f6';
    case 'EUC': return '#8b5cf6';
    case 'PROC': return '#f59e0b';
    case 'ENS': return '#10b981';
    case 'CONF': return '#6366f1';
    default: return '#6b7280';
  }
};

const getEventStatusClass = (evento: Evento) => {
  if (isEventoPasado(evento) && evento.estado === 'programado') {
    return 'bg-yellow-100 text-yellow-800';
  }
  
  switch(evento.estado) {
    case 'programado': return 'bg-green-100 text-green-800';
    case 'pendiente': return 'bg-amber-100 text-amber-800';
    case 'cancelado': return 'bg-red-100 text-red-800';
    case 'completado': return 'bg-blue-100 text-blue-800';
    default: return 'bg-gray-100 text-gray-800';
  }
};

const getEventStatusDotClass = (evento: Evento) => {
  if (isEventoPasado(evento) && evento.estado === 'programado') {
    return 'bg-yellow-500';
  }
  
  switch(evento.estado) {
    case 'programado': return 'bg-green-500';
    case 'pendiente': return 'bg-amber-500';
    case 'cancelado': return 'bg-red-500';
    case 'completado': return 'bg-blue-500';
    default: return 'bg-gray-500';
  }
};

const getEstadoTexto = (evento: Evento) => {
  if (isEventoPasado(evento) && evento.estado === 'programado') {
    return 'Evento Pasado';
  }
  
  const estados: { [key: string]: string } = {
    'programado': 'Programado',
    'pendiente': 'Pendiente',
    'cancelado': 'Cancelado',
    'completado': 'Completado'
  };
  return estados[evento.estado] || evento.estado;
};

const formatDay = (dateString: string) => {
  const date = new Date(dateString);
  return date.getDate();
};

const formatMonth = (dateString: string) => {
  const date = new Date(dateString);
  return date.toLocaleDateString('es-ES', { month: 'short' }).toUpperCase();
};

const formatDayMonth = (dateString: string) => {
  const date = new Date(dateString);
  return date.toLocaleDateString('es-ES', { day: 'numeric', month: 'short' });
};

const formatFullDate = (dateString: string) => {
  const date = new Date(dateString);
  return date.toLocaleDateString('es-ES', { 
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  });
};

// Inicialización
onMounted(async () => {
  await loadTiposEvento();
  await loadEventos();
  await loadSalones();
  generateCompactCalendar();
});
</script>

<style scoped>
/* Estilos personalizados para mejorar la experiencia visual */
* {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, sans-serif;
}

/* Mejoras de hover suaves */
button, .cursor-pointer {
  transition: all 0.2s ease;
}

button:hover {
  transform: translateY(-1px);
}

/* Mejora visual para elementos con bordes */
.rounded-xl {
  border-radius: 0.75rem;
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

/* Mejora de legibilidad para textos */
.text-gray-700 {
  color: #374151;
}

.text-gray-600 {
  color: #4B5563;
}

.text-gray-900 {
  color: #111827;
}

/* Scroll personalizado */
.overflow-y-auto::-webkit-scrollbar {
  width: 6px;
}

.overflow-y-auto::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

.overflow-y-auto::-webkit-scrollbar-thumb {
  background: #c4b5fd;
  border-radius: 3px;
}

.overflow-y-auto::-webkit-scrollbar-thumb:hover {
  background: #a78bfa;
}
</style>