<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-purple-25">
    <!-- Header -->
    <header class="bg-white shadow-sm border-b border-purple-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-4">
          <div class="flex items-center gap-4">
            <button 
              @click="navigateTo('/secretaria')"
              class="p-2 hover:bg-purple-100 rounded-lg transition-colors"
            >
              <svg class="w-5 h-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
              </svg>
            </button>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">🏛️ Gestión de Salones</h1>
              <p class="text-gray-600 text-sm">Administra los salones y reservas de la hermandad</p>
            </div>
          </div>
          
          <div class="flex items-center gap-2">
            <button 
              @click="showNewRoomModal = true"
              class="px-4 py-2 bg-gradient-to-r from-green-600 to-green-700 text-white rounded-lg hover:from-green-700 hover:to-green-800 transition-all font-medium flex items-center gap-2"
            >
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
              </svg>
              Nuevo Salón
            </button>
            <button 
              @click="showNewReservationModal = true"
              class="px-4 py-2 bg-gradient-to-r from-purple-600 to-purple-700 text-white rounded-lg hover:from-purple-700 hover:to-purple-800 transition-all font-medium flex items-center gap-2"
            >
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
              </svg>
              Nueva Reserva
            </button>
          </div>
        </div>
      </div>
    </header>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <!-- Filtros y Controles -->
      <div class="bg-white rounded-2xl shadow-lg border border-purple-200 p-6 mb-6">
        <div class="flex flex-col lg:flex-row gap-4 justify-between items-start lg:items-center">
          <!-- Filtro de Búsqueda -->
          <div class="flex-1 w-full lg:w-auto">
            <div class="relative">
              <input
                v-model="filters.search"
                type="text"
                placeholder="Buscar salón, evento o responsable..."
                class="w-full lg:w-80 pl-10 pr-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
              >
              <svg class="absolute left-3 top-3.5 w-4 h-4 text-purple-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
              </svg>
            </div>
          </div>

          <!-- Filtros de Fecha -->
          <div class="flex flex-wrap gap-2">
            <button
              v-for="period in datePeriods"
              :key="period.value"
              @click="filters.datePeriod = period.value"
              :class="[
                'px-4 py-2 rounded-lg font-medium transition-colors',
                filters.datePeriod === period.value
                  ? 'bg-purple-600 text-white shadow-lg'
                  : 'bg-purple-100 text-purple-700 hover:bg-purple-200'
              ]"
            >
              {{ period.label }}
            </button>
          </div>

          <!-- Filtro de Tipo de Evento -->
          <div class="w-full lg:w-auto">
            <select
              v-model="filters.eventType"
              class="w-full lg:w-48 px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors bg-white"
            >
              <option value="">Todos los tipos</option>
              <option 
                v-for="type in tiposEventos" 
                :key="type.codigo_evento" 
                :value="type.codigo_evento"
              >
                {{ type.tipo_evento }}
              </option>
            </select>
          </div>
        </div>

        <!-- Filtros Avanzados -->
        <div class="mt-4 flex flex-wrap gap-4 items-center">
          <div class="flex items-center gap-2">
            <label class="text-sm font-medium text-gray-700">Fecha desde:</label>
            <input
              v-model="filters.startDate"
              type="date"
              class="px-3 py-2 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
            >
          </div>
          <div class="flex items-center gap-2">
            <label class="text-sm font-medium text-gray-700">Fecha hasta:</label>
            <input
              v-model="filters.endDate"
              type="date"
              class="px-3 py-2 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
            >
          </div>
          <button
            @click="clearFilters"
            class="px-3 py-2 text-purple-600 hover:text-purple-700 font-medium text-sm"
          >
            Limpiar filtros
          </button>
        </div>
      </div>

      <!-- Estadísticas Rápidas -->
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
        <div class="bg-white rounded-xl shadow-lg border border-purple-200 p-4 text-center">
          <div class="text-2xl font-bold text-purple-600">{{ statistics.totalRooms }}</div>
          <div class="text-sm text-gray-600">Salones Totales</div>
        </div>
        <div class="bg-white rounded-xl shadow-lg border border-purple-200 p-4 text-center">
          <div class="text-2xl font-bold text-green-600">{{ statistics.activeReservations }}</div>
          <div class="text-sm text-gray-600">Reservas Activas</div>
        </div>
        <div class="bg-white rounded-xl shadow-lg border border-purple-200 p-4 text-center">
          <div class="text-2xl font-bold text-orange-600">{{ statistics.pendingRequests }}</div>
          <div class="text-sm text-gray-600">Solicitudes Pendientes</div>
        </div>
        <div class="bg-white rounded-xl shadow-lg border border-purple-200 p-4 text-center">
          <div class="text-2xl font-bold text-blue-600">{{ statistics.occupancyRate }}%</div>
          <div class="text-sm text-gray-600">Tasa de Ocupación</div>
        </div>
      </div>

      <!-- Grid de Salones -->
      <div class="grid grid-cols-1 xl:grid-cols-2 gap-6">
        <!-- Tarjeta de Salón -->
        <div
          v-for="room in filteredRooms"
          :key="room.id"
          class="bg-white rounded-2xl shadow-lg border border-purple-200 overflow-hidden"
        >
          <!-- Header del Salón -->
          <div class="bg-gradient-to-r from-purple-600 to-purple-700 p-6 text-white">
            <div class="flex justify-between items-start">
              <div>
                <h3 class="text-xl font-bold mb-2">{{ room.nombre }}</h3>
                <p class="text-purple-100">{{ room.descripcion }}</p>
              </div>
              <div class="text-right">
                <div class="text-2xl font-bold">{{ room.capacidad }}</div>
                <div class="text-purple-100 text-sm">personas</div>
              </div>
            </div>
            
            <!-- Estado del Salón -->
            <div class="flex items-center gap-4 mt-4">
              <span :class="[
                'px-3 py-1 rounded-full text-sm font-medium',
                room.estado === 'disponible' ? 'bg-green-500 text-white' :
                room.estado === 'ocupado' ? 'bg-red-500 text-white' :
                'bg-yellow-500 text-white'
              ]">
                {{ room.estado === 'disponible' ? 'Disponible' : 
                   room.estado === 'ocupado' ? 'Ocupado' : 'Mantenimiento' }}
              </span>
              <div class="flex items-center gap-1 text-purple-100">
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                </svg>
                <span class="text-sm">{{ room.ubicacion }}</span>
              </div>
            </div>

            <!-- Botones de Acción del Salón -->
            <div class="flex gap-2 mt-4">
              <button
                @click="editRoom(room)"
                class="px-3 py-1 bg-blue-600 hover:bg-blue-700 text-white rounded-lg text-sm font-medium transition-colors flex items-center gap-1"
              >
                <svg class="w-3 h-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/>
                </svg>
                Editar
              </button>
              <button
                @click="deleteRoom(room)"
                class="px-3 py-1 bg-red-600 hover:bg-red-700 text-white rounded-lg text-sm font-medium transition-colors flex items-center gap-1"
              >
                <svg class="w-3 h-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/>
                </svg>
                Eliminar
              </button>
            </div>
          </div>

          <div class="p-6">
            <!-- Pestañas -->
            <div class="flex border-b border-gray-200 mb-4">
              <button
                v-for="tab in tabs"
                :key="tab.value"
                @click="activeTabs[room.id] = tab.value"
                :class="[
                  'px-4 py-2 font-medium text-sm border-b-2 transition-colors',
                  activeTabs[room.id] === tab.value
                    ? 'border-purple-600 text-purple-600'
                    : 'border-transparent text-gray-500 hover:text-gray-700'
                ]"
              >
                {{ tab.label }}
              </button>
            </div>

            <!-- Contenido de Reservas -->
            <div v-if="activeTabs[room.id] === 'reservas'">
              <div class="space-y-4">
                <div
                  v-for="reservation in getRoomReservations(room.id)"
                  :key="reservation.id"
                  class="border-2 border-gray-200 rounded-lg p-4 hover:border-purple-300 transition-colors"
                >
                  <div class="flex justify-between items-start mb-2">
                    <div>
                      <h4 class="font-semibold text-gray-900">{{ reservation.asunto }}</h4>
                      <p class="text-sm text-gray-600">{{ getEventTypeLabel(reservation.codigo_tipo_evento) }}</p>
                    </div>
                    <span :class="[
                      'px-2 py-1 rounded-full text-xs font-medium',
                      reservation.estado === 'programado' ? 'bg-green-100 text-green-800' :
                      reservation.estado === 'pendiente' ? 'bg-yellow-100 text-yellow-800' :
                      'bg-red-100 text-red-800'
                    ]">
                      {{ reservation.estado === 'programado' ? 'Confirmada' : 
                         reservation.estado === 'pendiente' ? 'Pendiente' : 'Cancelada' }}
                    </span>
                  </div>
                  
                  <div class="grid grid-cols-2 gap-4 text-sm">
                    <div class="flex items-center gap-2 text-gray-600">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                      </svg>
                      <span>{{ formatDate(reservation.fecha) }}</span>
                    </div>
                    <div class="flex items-center gap-2 text-gray-600">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                      </svg>
                      <span>{{ reservation.inicio }} - {{ reservation.finalizado }}</span>
                    </div>
                    <div class="flex items-center gap-2 text-gray-600">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                      </svg>
                      <span>{{ reservation.organizado_por }}</span>
                    </div>
                    <div class="flex items-center gap-2 text-gray-600">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"/>
                      </svg>
                      <span>{{ reservation.capacidad_maxima }} asistentes</span>
                    </div>
                  </div>

                  <div class="flex gap-2 mt-3">
                    <button
                      v-if="reservation.estado === 'pendiente'"
                      @click="approveReservation(reservation.id)"
                      class="px-3 py-1 bg-green-600 hover:bg-green-700 text-white rounded-lg text-sm font-medium transition-colors"
                    >
                      Confirmar
                    </button>
                    <button
                      v-if="reservation.estado === 'pendiente'"
                      @click="rejectReservation(reservation.id)"
                      class="px-3 py-1 bg-red-600 hover:bg-red-700 text-white rounded-lg text-sm font-medium transition-colors"
                    >
                      Rechazar
                    </button>
                    <button
                      @click="viewReservationDetails(reservation.id)"
                      class="px-3 py-1 bg-purple-600 hover:bg-purple-700 text-white rounded-lg text-sm font-medium transition-colors"
                    >
                      Ver Detalles
                    </button>
                  </div>
                </div>
              </div>

              <div v-if="getRoomReservations(room.id).length === 0" class="text-center py-8 text-gray-500">
                <svg class="mx-auto w-12 h-12 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                </svg>
                <p>No hay reservas para este salón</p>
                <button 
                  @click="createReservationForRoom(room.id)"
                  class="mt-2 text-purple-600 hover:text-purple-700 font-medium"
                >
                  Crear primera reserva
                </button>
              </div>
            </div>

            <!-- Contenido de Solicitudes - ACTUALIZADO PARA USAR BACKEND -->
            <div v-if="activeTabs[room.id] === 'solicitudes'">
              <div class="space-y-4">
                <div
                  v-for="solicitud in getRoomSolicitudes(room.id)"
                  :key="solicitud.id"
                  class="border-2 border-gray-200 rounded-lg p-4 hover:border-purple-300 transition-colors"
                >
                  <div class="flex justify-between items-start mb-2">
                    <div>
                      <h4 class="font-semibold text-gray-900">{{ solicitud.asunto }}</h4>
                      <p class="text-sm text-gray-600">{{ solicitud.tipo_evento?.nombre || 'Sin tipo especificado' }}</p>
                    </div>
                    <span :class="[
                      'px-2 py-1 rounded-full text-xs font-medium',
                      solicitud.estado === 'pendiente' ? 'bg-yellow-100 text-yellow-800' :
                      solicitud.estado === 'aprobado' ? 'bg-green-100 text-green-800' :
                      'bg-red-100 text-red-800'
                    ]">
                      {{ solicitud.estado === 'pendiente' ? 'Pendiente' : 
                         solicitud.estado === 'aprobado' ? 'Aprobada' : 'Rechazada' }}
                    </span>
                  </div>
                  
                  <div class="grid grid-cols-2 gap-4 text-sm mb-3">
                    <div class="flex items-center gap-2 text-gray-600">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                      </svg>
                      <span>{{ formatDate(solicitud.fecha) }}</span>
                    </div>
                    <div class="flex items-center gap-2 text-gray-600">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                      </svg>
                      <span>{{ solicitud.inicio }} - {{ solicitud.fin }}</span>
                    </div>
                    <div class="flex items-center gap-2 text-gray-600">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                      </svg>
                      <span>{{ solicitud.usuario?.name || 'Solicitante no disponible' }}</span>
                    </div>
                    <div class="flex items-center gap-2 text-gray-600">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"/>
                      </svg>
                      <span>{{ solicitud.capacidad_maxima || 'N/A' }} asistentes</span>
                    </div>
                  </div>

                  <p v-if="solicitud.descripcion" class="text-sm text-gray-600 mb-3">
                    <strong>Descripción:</strong> {{ solicitud.descripcion }}
                  </p>

                  <p v-if="solicitud.observaciones" class="text-sm text-gray-600 mb-3">
                    <strong>Observaciones:</strong> {{ solicitud.observaciones }}
                  </p>

                  <!-- Información de aprobación/rechazo -->
                  <div v-if="solicitud.estado !== 'pendiente'" class="mb-3 p-2 rounded bg-gray-50">
                    <p class="text-sm text-gray-600">
                      {{ solicitud.estado === 'aprobado' ? 'Aprobada' : 'Rechazada' }} 
                      por {{ solicitud.aprobado_por || solicitud.rechazado_por }}
                      <span v-if="solicitud.fecha_aprobacion || solicitud.fecha_rechazo">
                        el {{ formatDate(solicitud.fecha_aprobacion || solicitud.fecha_rechazo) }}
                      </span>
                    </p>
                    <p v-if="solicitud.motivo_rechazo" class="text-sm text-gray-600 mt-1">
                      <strong>Motivo:</strong> {{ solicitud.motivo_rechazo }}
                    </p>
                  </div>

                  <div class="flex gap-2">
                    <button
                      v-if="solicitud.estado === 'pendiente' && (esMayordomo || esAdministrador)"
                      @click="aprobarSolicitud(solicitud.id)"
                      class="px-3 py-1 bg-green-600 hover:bg-green-700 text-white rounded-lg text-sm font-medium transition-colors"
                    >
                      Aprobar
                    </button>
                    <button
                      v-if="solicitud.estado === 'pendiente' && (esMayordomo || esAdministrador)"
                      @click="rechazarSolicitud(solicitud)"
                      class="px-3 py-1 bg-red-600 hover:bg-red-700 text-white rounded-lg text-sm font-medium transition-colors"
                    >
                      Rechazar
                    </button>
                  </div>
                </div>
              </div>

              <div v-if="getRoomSolicitudes(room.id).length === 0" class="text-center py-8 text-gray-500">
                <svg class="mx-auto w-12 h-12 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                </svg>
                <p>No hay solicitudes para este salón</p>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Mensaje cuando no hay salones -->
      <div v-if="filteredRooms.length === 0" class="text-center py-12">
        <svg class="mx-auto w-24 h-24 text-purple-300 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/>
        </svg>
        <h3 class="text-lg font-semibold text-gray-900 mb-2">No se encontraron salones</h3>
        <p class="text-gray-600 mb-4">Intenta ajustar los filtros de búsqueda</p>
        <button
          @click="clearFilters"
          class="px-4 py-2 bg-purple-600 hover:bg-purple-700 text-white rounded-lg font-medium transition-colors"
        >
          Limpiar filtros
        </button>
      </div>
    </div>

    <!-- Modal Nuevo Salón -->
    <div v-if="showNewRoomModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl shadow-2xl max-w-md w-full max-h-[90vh] overflow-y-auto">
        <div class="p-6 border-b border-purple-200">
          <h2 class="text-xl font-bold text-gray-900">🏢 Nuevo Salón</h2>
        </div>

        <div class="p-6">
          <div class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Nombre del Salón *</label>
              <input
                v-model="newRoom.nombre"
                type="text"
                placeholder="Ej: Salón Principal"
                class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
              >
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Descripción</label>
              <textarea
                v-model="newRoom.descripcion"
                rows="3"
                placeholder="Descripción del salón..."
                class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors resize-none"
              ></textarea>
            </div>

            <div class="grid grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Capacidad *</label>
                <input
                  v-model.number="newRoom.capacidad"
                  type="number"
                  min="1"
                  placeholder="50"
                  class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Ubicación</label>
                <input
                  v-model="newRoom.ubicacion"
                  type="text"
                  placeholder="Ej: Planta Baja"
                  class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
              </div>
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Equipamiento</label>
              <div class="space-y-2">
                <div class="flex items-center">
                  <input
                    v-model="newRoom.equipamiento"
                    value="proyector"
                    type="checkbox"
                    id="proyector"
                    class="w-4 h-4 text-purple-600 border-purple-300 rounded focus:ring-purple-500"
                  >
                  <label for="proyector" class="ml-2 text-sm text-gray-700">Proyector</label>
                </div>
                <div class="flex items-center">
                  <input
                    v-model="newRoom.equipamiento"
                    value="sonido"
                    type="checkbox"
                    id="sonido"
                    class="w-4 h-4 text-purple-600 border-purple-300 rounded focus:ring-purple-500"
                  >
                  <label for="sonido" class="ml-2 text-sm text-gray-700">Sistema de Sonido</label>
                </div>
                <div class="flex items-center">
                  <input
                    v-model="newRoom.equipamiento"
                    value="aire"
                    type="checkbox"
                    id="aire"
                    class="w-4 h-4 text-purple-600 border-purple-300 rounded focus:ring-purple-500"
                  >
                  <label for="aire" class="ml-2 text-sm text-gray-700">Aire Acondicionado</label>
                </div>
                <div class="flex items-center">
                  <input
                    v-model="newRoom.equipamiento"
                    value="wifi"
                    type="checkbox"
                    id="wifi"
                    class="w-4 h-4 text-purple-600 border-purple-300 rounded focus:ring-purple-500"
                  >
                  <label for="wifi" class="ml-2 text-sm text-gray-700">WiFi</label>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="p-6 border-t border-purple-200 bg-gray-50">
          <div class="flex gap-3 justify-end">
            <button
              @click="showNewRoomModal = false"
              class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium"
            >
              Cancelar
            </button>
            <button
              @click="createRoom"
              :disabled="!canCreateRoom"
              :class="[
                'px-4 py-2 rounded-lg font-medium transition-colors',
                canCreateRoom
                  ? 'bg-gradient-to-r from-green-600 to-green-700 hover:from-green-700 hover:to-green-800 text-white shadow-lg hover:shadow-xl'
                  : 'bg-gray-300 text-gray-500 cursor-not-allowed'
              ]"
            >
              Crear Salón
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal Editar Salón -->
    <div v-if="showEditRoomModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl shadow-2xl max-w-md w-full max-h-[90vh] overflow-y-auto">
        <div class="p-6 border-b border-purple-200">
          <h2 class="text-xl font-bold text-gray-900">✏️ Editar Salón</h2>
        </div>

        <div class="p-6">
          <div class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Nombre del Salón *</label>
              <input
                v-model="editRoomData.nombre"
                type="text"
                class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
              >
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Descripción</label>
              <textarea
                v-model="editRoomData.descripcion"
                rows="3"
                class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors resize-none"
              ></textarea>
            </div>

            <div class="grid grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Capacidad *</label>
                <input
                  v-model.number="editRoomData.capacidad"
                  type="number"
                  min="1"
                  class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Estado</label>
                <select
                  v-model="editRoomData.estado"
                  class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
                  <option value="disponible">Disponible</option>
                  <option value="ocupado">Ocupado</option>
                  <option value="mantenimiento">En Mantenimiento</option>
                </select>
              </div>
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Ubicación</label>
              <input
                v-model="editRoomData.ubicacion"
                type="text"
                class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
              >
            </div>
          </div>
        </div>

        <div class="p-6 border-t border-purple-200 bg-gray-50">
          <div class="flex gap-3 justify-end">
            <button
              @click="showEditRoomModal = false"
              class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium"
            >
              Cancelar
            </button>
            <button
              @click="updateRoom()"
              :disabled="!canUpdateRoom"
              :class="[
                'px-4 py-2 rounded-lg font-medium transition-colors',
                canUpdateRoom
                  ? 'bg-gradient-to-r from-blue-600 to-blue-700 hover:from-blue-700 hover:to-blue-800 text-white shadow-lg hover:shadow-xl'
                  : 'bg-gray-300 text-gray-500 cursor-not-allowed'
              ]"
            >
              Actualizar Salón
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal Nueva Reserva -->
    <div v-if="showNewReservationModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl shadow-2xl max-w-2xl w-full max-h-[90vh] overflow-y-auto">
        <div class="p-6 border-b border-purple-200">
          <h2 class="text-xl font-bold text-gray-900">📅 Nueva Reserva de Salón</h2>
        </div>

        <div class="p-6">
          <div class="space-y-4">
            <!-- Selección de Salón -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Salón *</label>
              <select
                v-model="newReservation.lugar"
                class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
              >
                <option value="">Seleccionar salón</option>
                <option 
                  v-for="room in availableRooms" 
                  :key="room.id" 
                  :value="room.id"
                >
                  {{ room.nombre }} (Capacidad: {{ room.capacidad }} personas)
                </option>
              </select>
            </div>

            <!-- Información del Evento -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Asunto del Evento *</label>
                <input
                  v-model="newReservation.asunto"
                  type="text"
                  placeholder="Ej: Reunión de Consejo Directivo"
                  class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Tipo de Evento *</label>
                <select
                  v-model="newReservation.codigo_tipo_evento"
                  class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
                  <option value="">Seleccionar tipo</option>
                  <option 
                    v-for="type in tiposEventos" 
                    :key="type.codigo_evento" 
                    :value="type.codigo_evento"
                  >
                    {{ type.tipo_evento }}
                  </option>
                </select>
              </div>
            </div>

            <!-- Fecha y Hora -->
            <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Fecha *</label>
                <input
                  v-model="newReservation.fecha"
                  type="date"
                  :min="new Date().toISOString().split('T')[0]"
                  class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Hora Inicio *</label>
                <input
                  v-model="newReservation.inicio"
                  type="time"
                  class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Hora Fin *</label>
                <input
                  v-model="newReservation.finalizado"
                  type="time"
                  class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
              </div>
            </div>

            <!-- Información Adicional -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Organizado por *</label>
                <select
                  v-model="newReservation.organizado_por"
                  class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
                  <option value="">Seleccionar responsable</option>
                  <option 
                    v-for="hermano in hermanos" 
                    :key="hermano.id" 
                    :value="hermano.nombre_completo"
                  >
                    {{ hermano.nombre_completo }} ({{ hermano.cargo }})
                  </option>
                </select>
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Capacidad Máxima *</label>
                <input
                  v-model.number="newReservation.capacidad_maxima"
                  type="number"
                  min="1"
                  class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                >
              </div>
            </div>

            <!-- Configuraciones del Evento -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div class="flex items-center">
                <input
                  v-model="newReservation.requiere_registro"
                  type="checkbox"
                  id="requiere_registro"
                  class="w-4 h-4 text-purple-600 border-purple-300 rounded focus:ring-purple-500"
                >
                <label for="requiere_registro" class="ml-2 text-sm text-gray-700">
                  Requiere registro de asistentes
                </label>
              </div>
              <div class="flex items-center">
                <input
                  v-model="newReservation.es_publico"
                  type="checkbox"
                  id="es_publico"
                  class="w-4 h-4 text-purple-600 border-purple-300 rounded focus:ring-purple-500"
                >
                <label for="es_publico" class="ml-2 text-sm text-gray-700">
                  Evento público
                </label>
              </div>
            </div>

            <!-- Descripción -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Descripción</label>
              <textarea
                v-model="newReservation.descripcion"
                rows="3"
                placeholder="Descripción detallada del evento..."
                class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors resize-none"
              ></textarea>
            </div>
          </div>
        </div>

        <div class="p-6 border-t border-purple-200 bg-gray-50">
          <div class="flex gap-3 justify-end">
            <button
              @click="showNewReservationModal = false"
              class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium"
            >
              Cancelar
            </button>
            <button
              @click="createReservation"
              :disabled="!canCreateReservation"
              :class="[
                'px-4 py-2 rounded-lg font-medium transition-colors',
                canCreateReservation
                  ? 'bg-gradient-to-r from-purple-600 to-purple-700 hover:from-purple-700 hover:to-purple-800 text-white shadow-lg hover:shadow-xl'
                  : 'bg-gray-300 text-gray-500 cursor-not-allowed'
              ]"
            >
              Crear Reserva
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal de Rechazo para Solicitudes -->
    <div v-if="showRechazoModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl shadow-2xl max-w-md w-full">
        <div class="p-6 border-b border-purple-200">
          <h2 class="text-xl font-bold text-gray-900">❌ Rechazar Solicitud</h2>
        </div>

        <div class="p-6">
          <div class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Motivo del rechazo *</label>
              <textarea
                v-model="motivoRechazo"
                rows="4"
                placeholder="Explique el motivo del rechazo..."
                class="w-full px-4 py-3 border border-purple-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors resize-none"
              ></textarea>
            </div>
          </div>
        </div>

        <div class="p-6 border-t border-purple-200 bg-gray-50">
          <div class="flex gap-3 justify-end">
            <button
              @click="showRechazoModal = false"
              class="px-4 py-2 text-gray-700 border border-gray-300 rounded-lg hover:border-gray-400 transition-colors font-medium"
            >
              Cancelar
            </button>
            <button
              @click="confirmarRechazo"
              :disabled="!motivoRechazo.trim()"
              class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-lg font-medium transition-colors disabled:bg-gray-300 disabled:cursor-not-allowed"
            >
              Rechazar Solicitud
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
// Composable para gestión de eventos
const { 
  eventos,
  salones,
  tiposEvento,
  hermanos,
  solicitudes,
  loadingSolicitudes,
  obtenerEventos,
  obtenerSalones,
  obtenerTiposEvento,
  obtenerHermanos,
  obtenerSolicitudes,
  crearEvento,
  aprobarSolicitud: aprobarSolicitudApi,
  rechazarSolicitud: rechazarSolicitudApi
} = useEventos()

// Obtener información del usuario actual
const { user, hasRole } = useAuth()
const esMayordomo = computed(() => hasRole('Mayordomo'))
const esAdministrador = computed(() => hasRole('Superadministrador'))

// State
const showNewRoomModal = ref(false)
const showEditRoomModal = ref(false)
const showNewReservationModal = ref(false)
const showRechazoModal = ref(false)
const activeTabs = ref<Record<string, string>>({})
const filters = ref({
  search: '',
  datePeriod: 'today',
  eventType: '',
  startDate: '',
  endDate: ''
})

const newRoom = ref({
  nombre: '',
  descripcion: '',
  capacidad: 0,
  ubicacion: '',
  equipamiento: [] as string[],
  estado: 'disponible'
})

const editRoomData = ref({
  id: '',
  nombre: '',
  descripcion: '',
  capacidad: 0,
  ubicacion: '',
  estado: 'disponible'
})

const newReservation = ref({
  lugar: '',
  asunto: '',
  codigo_tipo_evento: '',
  descripcion: '',
  fecha: '',
  inicio: '',
  finalizado: '',
  organizado_por: '',
  capacidad_maxima: 0,
  requiere_registro: false,
  es_publico: true
})

const tiposEventos = ref<any[]>([])
const motivoRechazo = ref('')
const solicitudSeleccionada = ref<any>(null)

// Constantes
const tabs = [
  { value: 'reservas', label: 'Reservas' },
  { value: 'solicitudes', label: 'Solicitudes' }
]

const datePeriods = [
  { value: 'today', label: 'Hoy' },
  { value: 'week', label: 'Semana' },
  { value: 'month', label: 'Mes' },
  { value: 'year', label: 'Año' },
  { value: 'all', label: 'Todos' }
]

// Computed
const filteredRooms = computed(() => {
  return salones.value.filter(salon => {
    // Filtro de búsqueda
    if (filters.value.search) {
      const searchTerm = filters.value.search.toLowerCase()
      const matchesSalon = salon.nombre.toLowerCase().includes(searchTerm) ||
                         salon.descripcion?.toLowerCase().includes(searchTerm) ||
                         salon.ubicacion?.toLowerCase().includes(searchTerm)
      
      const matchesEventos = getRoomReservations(salon.id).some(evento =>
        evento.asunto.toLowerCase().includes(searchTerm) ||
        evento.organizado_por?.toLowerCase().includes(searchTerm)
      )

      if (!matchesSalon && !matchesEventos) {
        return false
      }
    }

    // Filtro por tipo de evento
    if (filters.value.eventType) {
      const hasMatchingEventos = getRoomReservations(salon.id).some(
        evento => evento.codigo_tipo_evento === filters.value.eventType
      )
      
      if (!hasMatchingEventos) {
        return false
      }
    }

    return true
  })
})

const availableRooms = computed(() => {
  return salones.value.filter(salon => salon.estado === 'disponible')
})

const statistics = computed(() => {
  const totalRooms = salones.value.length
  const activeReservations = eventos.value.filter(e => 
    e.estado === 'programado' && isDateInRange(e.fecha)
  ).length
  const pendingRequests = solicitudes.value.filter(s => s.estado === 'pendiente').length
  const occupancyRate = Math.round((activeReservations / totalRooms) * 100)

  return {
    totalRooms,
    activeReservations,
    pendingRequests,
    occupancyRate
  }
})

const canCreateRoom = computed(() => {
  return newRoom.value.nombre && newRoom.value.capacidad > 0
})

const canUpdateRoom = computed(() => {
  return editRoomData.value.nombre && editRoomData.value.capacidad > 0
})

const canCreateReservation = computed(() => {
  return newReservation.value.lugar &&
         newReservation.value.asunto &&
         newReservation.value.codigo_tipo_evento &&
         newReservation.value.fecha &&
         newReservation.value.inicio &&
         newReservation.value.finalizado &&
         newReservation.value.organizado_por &&
         newReservation.value.capacidad_maxima > 0
})

// Methods
const getRoomReservations = (salonId: string) => {
  const eventosFiltrados = eventos.value
    .filter(evento => {
      const coincide = evento.lugar === salonId;
      return coincide;
    })
    .filter(evento => {
      const enRango = isDateInRange(evento.fecha);
       return enRango;
    })
    .sort((a, b) => new Date(a.fecha).getTime() - new Date(b.fecha).getTime());
  
  return eventosFiltrados;
}

const getRoomSolicitudes = (salonId: string) => {
  return solicitudes.value
    .filter(solicitud => solicitud.salon?.id === salonId)
    .filter(solicitud => isDateInRange(solicitud.fecha))
    .sort((a, b) => new Date(a.fecha).getTime() - new Date(b.fecha).getTime())
}

const getEventTypeLabel = (codigoTipoEvento: string) => {
  const tipo = tiposEvento.value.find(t => t.codigo_evento === codigoTipoEvento)
  return tipo ? tipo.tipo_evento : codigoTipoEvento
}

const formatDate = (dateString: string) => {
  return new Date(dateString).toLocaleDateString('es-ES', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const isDateInRange = (dateString: string) => {
  const date = new Date(dateString)
  const now = new Date()
  
  switch (filters.value.datePeriod) {
    case 'today':
      return date.toDateString() === now.toDateString()
    case 'week':
      const startOfWeek = new Date(now)
      startOfWeek.setDate(now.getDate() - now.getDay())
      const endOfWeek = new Date(startOfWeek)
      endOfWeek.setDate(startOfWeek.getDate() + 6)
      return date >= startOfWeek && date <= endOfWeek
    case 'month':
      return date.getMonth() === now.getMonth() && date.getFullYear() === now.getFullYear()
    case 'year':
      return date.getFullYear() === now.getFullYear()
    default:
      return true
  }
}

const clearFilters = () => {
  filters.value = {
    search: '',
    datePeriod: 'today',
    eventType: '',
    startDate: '',
    endDate: ''
  }
}

// Actions para Salones
const createRoom = async () => {
  if (!canCreateRoom.value) return

  try {
    const result = await $fetch('/api/eventos/salones', {
      method: 'POST',
      body: newRoom.value
    })

    if (result.success) {
      // Reset form
      newRoom.value = {
        nombre: '',
        descripcion: '',
        capacidad: 0,
        ubicacion: '',
        equipamiento: [],
        estado: 'disponible'
      }
      
      showNewRoomModal.value = false
      alert('✅ Salón creado exitosamente')
      
      // Recargar salones
      await obtenerSalones()
    } else {
      alert(`Error: ${result.message}`)
    }
  } catch (error: any) {
    alert('Error al crear el salón: ' + error.message)
  }
}

const editRoom = (room: any) => {
  editRoomData.value = {
    id: room.id,
    nombre: room.nombre,
    descripcion: room.descripcion || '',
    capacidad: room.capacidad,
    ubicacion: room.ubicacion || '',
    estado: room.estado
  }
  showEditRoomModal.value = true
}

const updateRoom = async () => {
  if (!canUpdateRoom.value) {
    alert('Por favor complete todos los campos requeridos')
    return
  }

  try {
    console.log('Datos a actualizar:', editRoomData.value)
    
    const result = await $fetch(`/api/eventos/salones/${editRoomData.value.id}`, {
      method: 'PUT',
      body: {
        nombre: editRoomData.value.nombre,
        descripcion: editRoomData.value.descripcion,
        capacidad: editRoomData.value.capacidad,
        ubicacion: editRoomData.value.ubicacion,
        estado: editRoomData.value.estado
      }
    })

    if (result.success) {
      showEditRoomModal.value = false
      alert('✅ Salón actualizado exitosamente')
      
      // Recargar salones
      await obtenerSalones()
    } else {
      alert(`Error: ${result.message}`)
    }
  } catch (error: any) {
    console.error('Error completo al actualizar el salón:', error)
    alert('Error al actualizar el salón: ' + (error.data?.message || error.message))
  }
}

const deleteRoom = async (room: any) => {
  if (!confirm(`¿Estás seguro de que quieres eliminar el salón "${room.nombre}"? Esta acción no se puede deshacer.`)) {
    return
  }

  try {
    console.log('Eliminando salón:', room.id)
    const result = await $fetch(`/api/eventos/salones/${room.id}`, {
      method: 'DELETE'
    })

    if (result.success) {
      alert('✅ Salón eliminado exitosamente')
      // Recargar salones
      await obtenerSalones()
    } else {
      alert(`Error: ${result.message}`)
    }
  } catch (error: any) {
    alert('Error al eliminar el salón: ' + error.message)
  }
}

// Actions para Reservas
const approveReservation = async (eventoId: string) => {
  try {
    // En una implementación real, llamaríamos a un endpoint para actualizar el estado
    const evento = eventos.value.find(e => e.id === eventoId)
    if (evento) {
      evento.estado = 'programado'
      alert(`Evento "${evento.asunto}" aprobado exitosamente`)
    }
  } catch (error) {
    alert('Error al aprobar el evento')
  }
}

const rejectReservation = async (eventoId: string) => {
  try {
    const evento = eventos.value.find(e => e.id === eventoId)
    if (evento) {
      evento.estado = 'cancelado'
      alert(`Evento "${evento.asunto}" rechazado`)
    }
  } catch (error) {
    alert('Error al rechazar el evento')
  }
}

const viewReservationDetails = (eventoId: string) => {
  const router = useRouter()
  router.push(`/eventos/${eventoId}`)
}



const createReservationForRoom = (salonId: string) => {
  newReservation.value.lugar = salonId
  showNewReservationModal.value = true
}

const createReservation = async () => {
  if (!canCreateReservation.value) return

  try {
    const result = await crearEvento(newReservation.value)
    
    if (result.success) {
      // Reset form
      newReservation.value = {
        lugar: '',
        asunto: '',
        codigo_tipo_evento: '',
        descripcion: '',
        fecha: '',
        inicio: '',
        finalizado: '',
        organizado_por: '',
        capacidad_maxima: 0,
        requiere_registro: false,
        es_publico: true
      }
      
      showNewReservationModal.value = false
      alert('✅ Evento creado exitosamente')
      
      // Recargar datos
      await Promise.all([
        obtenerEventos(),
        obtenerSalones()
      ])
    } else {
      alert(`Error: ${result.message}`)
    }
  } catch (error) {
    alert('Error al crear el evento')
  }
}

// Actions para Solicitudes - CONECTADAS AL BACKEND
const aprobarSolicitud = async (solicitudId: string) => {
  if (!confirm('¿Está seguro de que desea aprobar esta solicitud?')) return

  try {
    const result = await aprobarSolicitudApi(solicitudId, {
      aprobado_por: user.value?.id || 'Mayordomo'
    })
    
    if (result.success) {
      alert('✅ Solicitud aprobada exitosamente')
      // Los datos se actualizan automáticamente gracias al composable
    } else {
      alert(`Error: ${result.message}`)
    }
  } catch (error: any) {
    alert(`Error al aprobar solicitud: ${error.message}`)
  }
}

const rechazarSolicitud = (solicitud: any) => {
  solicitudSeleccionada.value = solicitud
  motivoRechazo.value = ''
  showRechazoModal.value = true
}

const confirmarRechazo = async () => {
  if (!motivoRechazo.value.trim()) {
    alert('Por favor ingrese un motivo para el rechazo')
    return
  }

  try {
    const result = await rechazarSolicitudApi(solicitudSeleccionada.value.id, {
      rechazado_por: user.value?.id || 'Mayordomo',
      motivo_rechazo: motivoRechazo.value
    })
    
    if (result.success) {
      alert('✅ Solicitud rechazada exitosamente')
      showRechazoModal.value = false
      solicitudSeleccionada.value = null
      motivoRechazo.value = ''
      // Los datos se actualizan automáticamente gracias al composable
    } else {
      alert(`Error: ${result.message}`)
    }
  } catch (error: any) {
    alert(`Error al rechazar solicitud: ${error.message}`)
  }
}

// Navigation (simulada)
const navigateTo = (path: string) => {
  alert(`Navegando a: ${path}`)
  // En producción: useRouter().push(path)
}

// Inicialización
onMounted(async () => {
  try {
    await Promise.all([
      obtenerSalones(),
      obtenerTiposEvento().then(tipos => {
        tiposEventos.value = tipos
      }),
      obtenerHermanos(),
      obtenerEventos(),
      obtenerSolicitudes() // CARGAR SOLICITUDES AL INICIALIZAR
    ])
    console.log('Datos iniciales cargados correctamente', salones)
    // Inicializar pestañas activas
    salones.value.forEach(salon => {
      activeTabs.value[salon.id] = 'reservas'
    })
  } catch (error) {
    alert('Error al cargar los datos iniciales')
  }
})
</script>

<style scoped>
/* Estilos personalizados con colores de la hermandad */
.bg-gradient-to-br {
  background-size: 200% 200%;
  animation: gradient 15s ease infinite;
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

/* Scroll personalizado */
::-webkit-scrollbar {
  width: 6px;
}

::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 3px;
}

::-webkit-scrollbar-thumb {
  background: #c4b5fd;
  border-radius: 3px;
}

::-webkit-scrollbar-thumb:hover {
  background: #a78bfa;
}
</style>