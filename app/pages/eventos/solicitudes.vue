<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-amber-50">
    <!-- Header Mejorado -->
    <div class="bg-white shadow-sm border-b border-purple-200 sticky top-0 z-10">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center py-6 gap-4">
          <div class="flex-1">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 bg-gradient-to-r from-purple-600 to-purple-800 rounded-full flex items-center justify-center">
                <span class="text-white font-bold text-sm">SM</span>
              </div>
              <div>
                <h1 class="text-2xl font-bold text-gray-900">
                  {{ esMayordomo ? 'Solicitudes de Eventos' : 'Mis Solicitudes' }}
                </h1>
                <p class="mt-1 text-sm text-gray-600">
                  {{ esMayordomo ? 'Revise y apruebe las solicitudes de eventos' : 'Gestione sus solicitudes de eventos' }}
                </p>
              </div>
            </div>
          </div>
          <div class="flex flex-col sm:flex-row gap-3 w-full sm:w-auto">
            <NuxtLink
              to="/eventos"
              class="inline-flex items-center justify-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-lg text-gray-700 bg-white hover:bg-gray-50 transition-all shadow-sm"
            >
              <i class="material-icons mr-2 text-lg">arrow_back</i>
              Volver a Eventos
            </NuxtLink>
            <button

              @click="mostrarModalSolicitud = true"
              class="inline-flex items-center justify-center px-4 py-2 border border-transparent text-sm font-medium rounded-lg text-white bg-gradient-to-r from-purple-600 to-purple-700 hover:from-purple-700 hover:to-purple-800 transition-all shadow-lg"
            >
              <i class="material-icons mr-2 text-lg">add</i>
              Nueva Solicitud
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Contenido Principal -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Estadísticas para Mayordomo -->
      <div v-if="esMayordomo" class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8">
        <div class="bg-white rounded-2xl p-6 shadow-sm border border-purple-100">
          <div class="flex items-center gap-4">
            <div class="w-12 h-12 bg-gradient-to-r from-purple-500 to-purple-600 rounded-xl flex items-center justify-center">
              <i class="material-icons text-white text-xl">description</i>
            </div>
            <div>
              <div class="text-2xl font-bold text-gray-900">{{ estadisticas.total }}</div>
              <div class="text-sm text-gray-600">Total Solicitudes</div>
            </div>
          </div>
        </div>
        
        <div class="bg-white rounded-2xl p-6 shadow-sm border border-yellow-100">
          <div class="flex items-center gap-4">
            <div class="w-12 h-12 bg-gradient-to-r from-yellow-500 to-yellow-600 rounded-xl flex items-center justify-center">
              <i class="material-icons text-white text-xl">pending</i>
            </div>
            <div>
              <div class="text-2xl font-bold text-gray-900">{{ estadisticas.pendientes }}</div>
              <div class="text-sm text-gray-600">Pendientes</div>
            </div>
          </div>
        </div>
        
        <div class="bg-white rounded-2xl p-6 shadow-sm border border-green-100">
          <div class="flex items-center gap-4">
            <div class="w-12 h-12 bg-gradient-to-r from-green-500 to-green-600 rounded-xl flex items-center justify-center">
              <i class="material-icons text-white text-xl">check_circle</i>
            </div>
            <div>
              <div class="text-2xl font-bold text-gray-900">{{ estadisticas.aprobadas }}</div>
              <div class="text-sm text-gray-600">Aprobadas</div>
            </div>
          </div>
        </div>
        
        <div class="bg-white rounded-2xl p-6 shadow-sm border border-red-100">
          <div class="flex items-center gap-4">
            <div class="w-12 h-12 bg-gradient-to-r from-red-500 to-red-600 rounded-xl flex items-center justify-center">
              <i class="material-icons text-white text-xl">cancel</i>
            </div>
            <div>
              <div class="text-2xl font-bold text-gray-900">{{ estadisticas.rechazadas }}</div>
              <div class="text-sm text-gray-600">Rechazadas</div>
            </div>
          </div>
        </div>
      </div>

      <!-- Panel de Filtros Mejorado -->
      <div class="bg-white rounded-2xl shadow-sm border border-purple-100 p-6 mb-8">
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-4 items-end">
          <div class="lg:col-span-5">
            <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
              <i class="material-icons text-purple-600 text-lg">search</i>
              Buscar solicitudes
            </label>
            <div class="relative">
              <input
                v-model="filtroBusqueda"
                type="text"
                placeholder="Buscar por evento o solicitante..."
                class="w-full pl-12 pr-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 placeholder-gray-500 transition-all"
                @input="aplicarFiltros"
              />
              <i class="absolute left-4 top-1/2 transform -translate-y-1/2 material-icons text-purple-600 text-xl">search</i>
            </div>
          </div>
          
          <div class="lg:col-span-4">
            <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
              <i class="material-icons text-purple-600 text-lg">filter_alt</i>
              Estado
            </label>
            <select
              v-model="filtroEstado"
              class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 appearance-none transition-all"
              @change="aplicarFiltros"
            >
              <option value="">Todos los estados</option>
              <option value="pendiente">Pendientes</option>
              <option value="aprobado">Aprobadas</option>
              <option value="rechazado">Rechazadas</option>
            </select>
          </div>
          
          <div class="lg:col-span-3">
            <button
              @click="resetearFiltros"
              class="w-full px-4 py-3 border border-gray-300 text-gray-700 font-medium rounded-xl flex items-center justify-center gap-2 hover:bg-gray-50 transition-all shadow-sm"
            >
              <i class="material-icons text-lg">refresh</i>
              Limpiar Filtros
            </button>
          </div>
        </div>
        
        <!-- Filtros Activos -->
        <div v-if="filtroBusqueda || filtroEstado" class="mt-4 flex flex-wrap gap-2">
          <span class="text-sm text-gray-600 font-medium">Filtros activos:</span>
          <div 
            v-if="filtroBusqueda"
            class="inline-flex items-center gap-1 bg-purple-100 text-purple-800 px-3 py-1 rounded-full text-sm"
          >
            Búsqueda: "{{ filtroBusqueda }}"
            <button @click="filtroBusqueda = ''; aplicarFiltros()" class="hover:text-purple-900">
              <i class="material-icons text-sm">close</i>
            </button>
          </div>
          <div 
            v-if="filtroEstado"
            class="inline-flex items-center gap-1 bg-amber-100 text-amber-800 px-3 py-1 rounded-full text-sm"
          >
            Estado: {{ obtenerTextoEstado(filtroEstado) }}
            <button @click="filtroEstado = ''; aplicarFiltros()" class="hover:text-amber-900">
              <i class="material-icons text-sm">close</i>
            </button>
          </div>
        </div>
      </div>

      <!-- Lista de Solicitudes Mejorada -->
      <div class="space-y-6">
        <div
          v-for="solicitud in solicitudesFiltradas"
          :key="solicitud.id"
          class="bg-white rounded-2xl shadow-sm border border-gray-200 overflow-hidden hover:shadow-lg transition-all duration-300"
        >
          <!-- Header con Estado -->
          <div class="relative">
            <div 
              class="h-3 w-full"
              :class="{
                'bg-gradient-to-r from-yellow-500 to-yellow-600': solicitud.estado === 'pendiente',
                'bg-gradient-to-r from-green-500 to-green-600': solicitud.estado === 'aprobado',
                'bg-gradient-to-r from-red-500 to-red-600': solicitud.estado === 'rechazado'
              }"
            ></div>
            <div class="absolute top-3 right-3">
              <span
                class="inline-flex items-center gap-1 px-3 py-1 rounded-full text-xs font-semibold shadow-sm"
                :class="{
                  'bg-yellow-100 text-yellow-800': solicitud.estado === 'pendiente',
                  'bg-green-100 text-green-800': solicitud.estado === 'aprobado',
                  'bg-red-100 text-red-800': solicitud.estado === 'rechazado'
                }"
              >
                <span 
                  class="w-2 h-2 rounded-full"
                  :class="{
                    'bg-yellow-500': solicitud.estado === 'pendiente',
                    'bg-green-500': solicitud.estado === 'aprobado',
                    'bg-red-500': solicitud.estado === 'rechazado'
                  }"
                ></span>
                {{ obtenerTextoEstado(solicitud.estado) }}
              </span>
            </div>
          </div>

          <!-- Contenido Principal -->
          <div class="p-6">
            <div class="flex flex-col lg:flex-row lg:items-start lg:justify-between gap-6">
              <!-- Información de la solicitud -->
              <div class="flex-1 space-y-4">
                <!-- Título y Solicitante -->
                <div>
                  <h3 class="text-xl font-bold text-gray-900 mb-2">{{ solicitud.asunto }}</h3>
                  <div class="flex flex-wrap items-center gap-3 text-sm text-gray-600">
                    <span class="flex items-center gap-1">
                      <i class="material-icons text-base">person</i>
                      {{ solicitud.usuario?.name || 'Solicitante no disponible' }}
                    </span>
                    <span v-if="esMayordomo" class="bg-purple-100 text-purple-700 px-2 py-1 rounded-lg text-xs font-medium">
                      {{ solicitud.observaciones || 'Sin observaciones' }}
                    </span>
                  </div>
                </div>

                <!-- Detalles del Evento -->
                <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div class="flex items-start gap-3">
                    <div class="w-8 h-8 bg-purple-100 rounded-lg flex items-center justify-center flex-shrink-0">
                      <i class="material-icons text-purple-600 text-sm">event</i>
                    </div>
                    <div>
                      <div class="text-sm text-gray-600">Fecha y Hora</div>
                      <div class="font-semibold text-gray-900">{{ formatearFecha(solicitud.fecha) }}</div>
                      <div class="text-sm text-gray-600">{{ solicitud.inicio }} - {{ solicitud.fin }}</div>
                    </div>
                  </div>

                  <div class="flex items-start gap-3">
                    <div class="w-8 h-8 bg-blue-100 rounded-lg flex items-center justify-center flex-shrink-0">
                      <i class="material-icons text-blue-600 text-sm">location_on</i>
                    </div>
                    <div>
                      <div class="text-sm text-gray-600">Lugar Solicitado</div>
                      <div class="font-semibold text-gray-900">{{ solicitud.salon?.nombre || 'Salón no especificado' }}</div>
                      <div class="text-sm text-gray-600">Capacidad: {{ solicitud.salon?.capacidad || 'N/A' }} personas</div>
                    </div>
                  </div>
                </div>

                <!-- Descripción -->
                <div v-if="solicitud.descripcion" class="bg-gray-50 rounded-xl p-4">
                  <div class="text-sm font-semibold text-gray-900 mb-2">Descripción del Evento</div>
                  <p class="text-gray-700 leading-relaxed text-sm">{{ solicitud.descripcion }}</p>
                </div>

                <!-- Fechas de Solicitud y Revisión -->
                <div class="flex flex-wrap items-center gap-4 text-sm text-gray-600">
                  <span class="flex items-center gap-1">
                    <i class="material-icons text-base">schedule</i>
                    Solicitado: {{ formatearFechaCorta(solicitud.created_at) }}
                  </span>
                  <span v-if="solicitud.fecha_aprobacion || solicitud.fecha_rechazo" class="flex items-center gap-1">
                    <i class="material-icons text-base">update</i>
                    Revisado: {{ formatearFechaCorta(solicitud.fecha_aprobacion || solicitud.fecha_rechazo) }}
                  </span>
                </div>
              </div>

              <!-- Acciones -->
              <div v-if="solicitud.estado === 'pendiente'" class="flex flex-col sm:flex-row lg:flex-col gap-2">
                <button
                  v-if="esMayordomo"
                  @click="aprobarSolicitud(solicitud)"
                  class="inline-flex items-center justify-center gap-2 px-4 py-2 border border-transparent text-sm font-medium rounded-lg text-white bg-gradient-to-r from-green-500 to-green-600 hover:from-green-600 hover:to-green-700 transition-all shadow-sm"
                >
                  <i class="material-icons text-lg">check</i>
                  Aprobar
                </button>
                <button
                  v-if="esMayordomo"
                  @click="rechazarSolicitud(solicitud)"
                  class="inline-flex items-center justify-center gap-2 px-4 py-2 border border-red-300 text-sm font-medium rounded-lg text-red-700 bg-red-50 hover:bg-red-100 transition-all"
                >
                  <i class="material-icons text-lg">close</i>
                  Rechazar
                </button>
                <button
                  v-if="!esMayordomo || esSuperadministrador"
                  @click="editarSolicitud(solicitud)"
                  class="inline-flex items-center justify-center gap-2 px-4 py-2 border border-gray-300 text-sm font-medium rounded-lg text-gray-700 bg-white hover:bg-gray-50 transition-all"
                >
                  <i class="material-icons text-lg">edit</i>
                  Editar
                </button>
                <button
                  v-if="!esMayordomo || esSuperadministrador"
                  @click="cancelarSolicitud(solicitud)"
                  class="inline-flex items-center justify-center gap-2 px-4 py-2 border border-red-300 text-sm font-medium rounded-lg text-red-700 bg-red-50 hover:bg-red-100 transition-all"
                >
                  <i class="material-icons text-lg">delete</i>
                  Cancelar
                </button>
              </div>
            </div>
          </div>

          <!-- Información de Revisión -->
          <div 
            v-if="solicitud.estado !== 'pendiente'"
            class="px-6 py-4 border-t border-gray-200"
            :class="{
              'bg-green-50': solicitud.estado === 'aprobado',
              'bg-red-50': solicitud.estado === 'rechazado'
            }"
          >
            <div class="flex items-start gap-3">
              <i
                class="material-icons text-lg flex-shrink-0 mt-0.5"
                :class="{
                  'text-green-600': solicitud.estado === 'aprobado',
                  'text-red-600': solicitud.estado === 'rechazado'
                }"
              >
                {{ solicitud.estado === 'aprobado' ? 'check_circle' : 'cancel' }}
              </i>
              <div class="flex-1">
                <p class="text-sm font-semibold text-gray-900">
                  {{ solicitud.estado === 'aprobado' ? 'Solicitud aprobada' : 'Solicitud rechazada' }}
                  <span v-if="solicitud.aprobado_por || solicitud.rechazado_por">
                    por {{ solicitud.aprobado_por || solicitud.rechazado_por }}
                  </span>
                </p>
                <p v-if="solicitud.motivo_rechazo" class="text-sm text-gray-600 mt-1">
                  {{ solicitud.motivo_rechazo }}
                </p>
                <div v-if="solicitud.estado === 'aprobado' && solicitud.evento_id" class="mt-2">
                  <NuxtLink
                    :to="`/eventos/${solicitud.evento_id}`"
                    class="inline-flex items-center gap-1 text-sm text-green-600 hover:text-green-700 font-medium transition-colors"
                  >
                    <i class="material-icons text-base">visibility</i>
                    Ver evento creado
                  </NuxtLink>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Estado Vacío Mejorado -->
      <div v-if="solicitudesFiltradas.length === 0 && !loading" class="text-center py-16">
        <div class="max-w-md mx-auto">
          <div class="w-24 h-24 bg-gradient-to-r from-purple-100 to-purple-200 rounded-full flex items-center justify-center mx-auto mb-6">
            <i class="material-icons text-purple-600 text-4xl">description</i>
          </div>
          <h3 class="text-2xl font-bold text-gray-900 mb-3">
            {{ esMayordomo ? 'No hay solicitudes' : 'No tienes solicitudes' }}
          </h3>
          <p class="text-gray-600 mb-6 leading-relaxed">
            {{ filtroBusqueda || filtroEstado ? 
              'No hay solicitudes que coincidan con los filtros aplicados. Intente con otros criterios.' : 
              (esMayordomo ? 
                'Todas las solicitudes han sido procesadas.' : 
                'Comienza creando una nueva solicitud para tu evento.')
            }}
          </p>
          <div class="flex flex-col sm:flex-row gap-3 justify-center">
            <button
              v-if="filtroBusqueda || filtroEstado"
              @click="resetearFiltros"
              class="px-6 py-3 border border-gray-300 text-gray-700 font-medium rounded-xl hover:bg-gray-50 transition-all"
            >
              Limpiar Filtros
            </button>
            <button
              @click="mostrarModalSolicitud = true"
              class="px-6 py-3 bg-gradient-to-r from-purple-600 to-purple-700 text-white font-medium rounded-xl hover:from-purple-700 hover:to-purple-800 transition-all shadow-lg"
            >
              <i class="material-icons mr-2 text-lg">add</i>
              Crear Primera Solicitud
            </button>
          </div>
        </div>
      </div>

      <!-- Loading State -->
      <div v-if="loading" class="text-center py-16">
        <div class="max-w-md mx-auto">
          <div class="w-24 h-24 bg-gradient-to-r from-purple-100 to-purple-200 rounded-full flex items-center justify-center mx-auto mb-6">
            <i class="material-icons text-purple-600 text-4xl animate-spin">refresh</i>
          </div>
          <h3 class="text-2xl font-bold text-gray-900 mb-3">Cargando solicitudes...</h3>
          <p class="text-gray-600">Por favor espere mientras se cargan las solicitudes.</p>
        </div>
      </div>
    </div>

    <!-- Modal de Nueva/Editar Solicitud Mejorado -->
    <div v-if="mostrarModalSolicitud" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl max-w-2xl w-full mx-auto shadow-2xl max-h-[90vh] overflow-y-auto">
        <!-- Header del Modal -->
        <div class="px-6 py-4 border-b border-gray-200">
          <div class="flex items-center justify-between">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 bg-gradient-to-r from-purple-600 to-purple-700 rounded-xl flex items-center justify-center">
                <i class="material-icons text-white text-lg">{{ solicitudEditando ? 'edit' : 'add' }}</i>
              </div>
              <div>
                <h3 class="text-lg font-bold text-gray-900">
                  {{ solicitudEditando ? 'Editar Solicitud' : 'Nueva Solicitud de Evento' }}
                </h3>
                <p class="text-sm text-gray-600">
                  {{ solicitudEditando ? 'Modifique la información de la solicitud' : 'Complete la información para solicitar un evento' }}
                </p>
              </div>
            </div>
            <button 
              @click="cerrarModalSolicitud" 
              class="w-8 h-8 rounded-lg hover:bg-gray-100 flex items-center justify-center transition-colors"
            >
              <i class="material-icons text-gray-500 text-lg">close</i>
            </button>
          </div>
        </div>
        
        <!-- Formulario -->
        <form @submit.prevent="solicitudEditando ? actualizarSolicitud() : crearSolicitud()" class="p-6 space-y-5">
          <!-- Asunto -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
                <i class="material-icons text-purple-600 text-lg">title</i>
                Nombre del Evento *
              </label>
              <input
                v-model="formularioSolicitud.asunto"
                type="text"
                required
                class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 placeholder-gray-500 transition-all"
                placeholder="Ej: Encuentro de Jóvenes"
              />
            </div>

            <div>
              <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
                <i class="material-icons text-purple-600 text-lg">title</i>
                Tipo de Evento *
              </label>
              <select
                v-model="formularioSolicitud.tipo_evento_id"
                class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 placeholder-gray-500 transition-all"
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
              <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
                <i class="material-icons text-purple-600 text-lg">event</i>
                Fecha *
              </label>
              <input
                v-model="formularioSolicitud.fecha"
                type="date"
                required
                :min="fechaMinima"
                class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 transition-all"
              />
            </div>
            
            <div>
              <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
                <i class="material-icons text-purple-600 text-lg">schedule</i>
                Hora Inicio *
              </label>
              <input
                v-model="formularioSolicitud.inicio"
                type="time"
                required
                class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 transition-all"
              />
            </div>
            
            <div>
              <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
                <i class="material-icons text-purple-600 text-lg">schedule</i>
                Hora Fin
              </label>
              <input
                v-model="formularioSolicitud.fin"
                type="time"
                class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 transition-all"
              />
            </div>
          </div>
          
          <!-- Salón -->
          <div class="grid grid-cols-4 gap-4">
            <div class="col-span-3">
              <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
                <i class="material-icons text-purple-600 text-lg">meeting_room</i>
                Salón Solicitado *
              </label>
              <select
                v-model="formularioSolicitud.salon_id"
                required
                class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 transition-all appearance-none"
              >
                <option value="">Seleccione un salón</option>
                <option v-for="salon in salones" :key="salon.id" :value="salon.id">
                  {{ salon.nombre }} (Capacidad: {{ salon.capacidad }} personas)
                </option>
              </select>
            </div>

            <div class="col-span-1">
              <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
                <i class="material-icons text-purple-600 text-lg">meeting_room</i>
                Capacidad *
              </label>
              <input
                v-model.number="formularioSolicitud.capacidad_maxima"
                type="number"
                min="1"
                placeholder="50"
                class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 transition-all appearance-none"
              >
            </div>
          </div>

          <!-- Configuraciones del Evento -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div class="flex items-center">
              <input
                v-model="formularioSolicitud.requiere_registro"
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
                v-model="formularioSolicitud.es_publico"
                type="checkbox"
                id="es_publico"
                class="w-4 h-4 text-purple-600 border-purple-300 rounded focus:ring-purple-500"
              >
              <label for="es_publico" class="ml-2 text-sm text-gray-700">
                Evento público
              </label>
            </div>
          </div>

          <!-- Observaciones -->
          <div>
            <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
              <i class="material-icons text-purple-600 text-lg">notes</i>
              Observaciones
            </label>
            <textarea
              v-model="formularioSolicitud.observaciones"
              rows="3"
              class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 placeholder-gray-500 transition-all resize-none"
              placeholder="Observaciones adicionales sobre la solicitud..."
            ></textarea>
          </div>
          
          <!-- Descripción -->
          <div>
            <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
              <i class="material-icons text-purple-600 text-lg">description</i>
              Descripción del Evento *
            </label>
            <textarea
              v-model="formularioSolicitud.descripcion"
              rows="4"
              required
              class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 placeholder-gray-500 transition-all resize-none"
              placeholder="Describa el propósito del evento, número de participantes, necesidades especiales, materiales requeridos..."
            ></textarea>
          </div>
          
          <!-- Acciones -->
          <div class="flex justify-end gap-3 pt-4 border-t border-gray-200">
            <button
              type="button"
              @click="cerrarModalSolicitud"
              class="px-6 py-3 text-gray-700 font-medium rounded-xl hover:bg-gray-100 transition-all border border-gray-300"
            >
              Cancelar
            </button>
            <button
              type="submit"
              :disabled="loading"
              class="px-6 py-3 bg-gradient-to-r from-purple-600 to-purple-700 text-white font-medium rounded-xl hover:from-purple-700 hover:to-purple-800 transition-all shadow-lg disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <i class="material-icons mr-2 text-lg">{{ solicitudEditando ? 'check' : 'send' }}</i>
              {{ loading ? 'Procesando...' : (solicitudEditando ? 'Actualizar' : 'Enviar') }} Solicitud
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Modal de Rechazo Mejorado -->
    <div v-if="mostrarModalRechazo" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl max-w-md w-full mx-auto shadow-2xl">
        <!-- Header del Modal -->
        <div class="px-6 py-4 border-b border-gray-200">
          <div class="flex items-center justify-between">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 bg-gradient-to-r from-red-500 to-red-600 rounded-xl flex items-center justify-center">
                <i class="material-icons text-white text-lg">cancel</i>
              </div>
              <div>
                <h3 class="text-lg font-bold text-gray-900">Rechazar Solicitud</h3>
                <p class="text-sm text-gray-600">Explique el motivo del rechazo al solicitante</p>
              </div>
            </div>
            <button 
              @click="mostrarModalRechazo = false" 
              class="w-8 h-8 rounded-lg hover:bg-gray-100 flex items-center justify-center transition-colors"
            >
              <i class="material-icons text-gray-500 text-lg">close</i>
            </button>
          </div>
        </div>
        
        <!-- Contenido -->
        <div class="p-6 space-y-4">
          <div class="bg-red-50 border border-red-200 rounded-xl p-4">
            <div class="flex items-start gap-3">
              <i class="material-icons text-red-600 text-lg flex-shrink-0">warning</i>
              <div>
                <p class="text-sm font-semibold text-red-800">¿Está seguro de rechazar esta solicitud?</p>
                <p class="text-sm text-red-700 mt-1">Esta acción notificará al solicitante y no se puede deshacer.</p>
              </div>
            </div>
          </div>

          <div>
            <label class="block text-sm font-semibold text-gray-900 mb-2 flex items-center gap-2">
              <i class="material-icons text-purple-600 text-lg">message</i>
              Motivo del rechazo *
            </label>
            <textarea
              v-model="comentarioRechazo"
              rows="4"
              required
              class="w-full px-4 py-3 border border-gray-300 rounded-xl focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white text-gray-900 placeholder-gray-500 transition-all resize-none"
              placeholder="Explique detalladamente el motivo del rechazo para informar adecuadamente al solicitante..."
            ></textarea>
          </div>
        </div>
        
        <!-- Acciones -->
        <div class="flex justify-end gap-3 p-6 border-t border-gray-200">
          <button
            @click="mostrarModalRechazo = false"
            class="px-6 py-3 text-gray-700 font-medium rounded-xl hover:bg-gray-100 transition-all border border-gray-300"
          >
            Cancelar
          </button>
          <button
            @click="confirmarRechazo"
            :disabled="loading"
            class="px-6 py-3 bg-gradient-to-r from-red-500 to-red-600 text-white font-medium rounded-xl hover:from-red-600 hover:to-red-700 transition-all shadow-lg disabled:opacity-50 disabled:cursor-not-allowed"
          >
            <i class="material-icons mr-2 text-lg">cancel</i>
            {{ loading ? 'Procesando...' : 'Rechazar Solicitud' }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
definePageMeta({
  middleware: 'auth'
})

const toast = useToast()

// Obtener usuario actual desde useAuth()
const { user: usuario, hasRole } = useAuth()

// Verificar si es mayordomo usando el composable de auth
const esMayordomo = computed(() => hasRole('Mayordomo') || hasRole('Superadministrador'))
const esSuperadministrador = computed(() => hasRole('Superadministrador'))
// Estados
const solicitudes = ref<any[]>([])
const salones = ref<any[]>([])
const tiposEventos = ref<any[]>([])
const loading = ref(false)

// Filtros y modales
const mostrarModalSolicitud = ref(false)
const mostrarModalRechazo = ref(false)
const solicitudEditando = ref<any>(null)
const solicitudRechazo = ref<any>(null)
const filtroBusqueda = ref('')
const filtroEstado = ref('')
const comentarioRechazo = ref('')

const formularioSolicitud = reactive({
  asunto: '',
  descripcion: '',
  fecha: '',
  inicio: '',
  fin: '',
  salon_id: '',
  observaciones: '',
  requiere_registro: false,
  es_publico: false,
  capacidad_maxima: 0,
  tipo_evento_id: ''
})

// Fecha mínima para solicitudes (hoy)
const fechaMinima = new Date().toISOString().split('T')[0]

// Computed - SIMPLIFICADO
const solicitudesFiltradas = computed(() => {
  let solicitudesFiltradas = solicitudes.value
  
  // Si es hermano, solo ver sus propias solicitudes
  if (!esMayordomo.value) {
    solicitudesFiltradas = solicitudesFiltradas.filter(s => s.usuario_id === usuario.value?.id)
  }
  
  return solicitudesFiltradas.filter(solicitud => {
    const coincideBusqueda = solicitud.asunto.toLowerCase().includes(filtroBusqueda.value.toLowerCase()) ||
                           (solicitud.usuario?.name?.toLowerCase().includes(filtroBusqueda.value.toLowerCase()) || false)
    const coincideEstado = !filtroEstado.value || solicitud.estado === filtroEstado.value
    
    return coincideBusqueda && coincideEstado
  })
})

const estadisticas = computed(() => {
  const total = solicitudes.value.length
  const pendientes = solicitudes.value.filter(s => s.estado === 'pendiente').length
  const aprobadas = solicitudes.value.filter(s => s.estado === 'aprobado').length
  const rechazadas = solicitudes.value.filter(s => s.estado === 'rechazado').length
  
  return { total, pendientes, aprobadas, rechazadas }
})

// Métodos
const aplicarFiltros = () => {
  // Los filtros se aplican automáticamente mediante computed
}

const resetearFiltros = () => {
  filtroBusqueda.value = ''
  filtroEstado.value = ''
}

const obtenerTextoEstado = (estado: string) => {
  const estados: { [key: string]: string } = {
    'pendiente': 'Pendiente',
    'aprobado': 'Aprobado',
    'rechazado': 'Rechazado'
  }
  return estados[estado] || estado
}

const formatearFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const formatearFechaCorta = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES', {
    day: 'numeric',
    month: 'short',
    year: 'numeric'
  })
}

// Cargar datos iniciales - SIMPLIFICADO
const cargarDatos = async () => {
  loading.value = true
  try {
    await Promise.all([
      cargarSolicitudes(),
      cargarSalones(),
      cargarTiposEventos()
    ])
  } catch (error) {
    console.error('Error al cargar datos:', error)
    toast.error('Error al cargar los datos')
  } finally {
    loading.value = false
  }
}

const cargarSolicitudes = async () => {
  try {
    const query: any = {}
    if (!esMayordomo.value) {
      query.usuario_id = usuario.value?.id // Usar el ID del usuario actual
    }
    if (filtroEstado.value) {
      query.estado = filtroEstado.value
    }
    if (filtroBusqueda.value) {
      query.busqueda = filtroBusqueda.value
    }

    const response = await $fetch('/api/eventos/solicitudes', { query })
    
    if (response.success) {
      solicitudes.value = response.data || []
    } else {
      throw new Error(response.message)
    }
  } catch (error: any) {
    console.error('Error al cargar solicitudes:', error)
    toast.error('Error al cargar las solicitudes')
    solicitudes.value = []
  }
}

const cargarSalones = async () => {
  try {
    const response = await $fetch('/api/eventos/salones')
    
    if (response.success) {
      salones.value = response.data || []
    } else {
      throw new Error(response.message)
    }
  } catch (error: any) {
    console.error('Error al cargar salones:', error)
    toast.error('Error al cargar los salones')
    salones.value = []
  }
}
const cargarTiposEventos = async () => {
  try {
    const response = await $fetch('/api/eventos/tipos', {
      query: { estado: 'ACTIVO' }
    })
    if (response.success) {
      tiposEventos.value = response.data || []
    } else {
      throw new Error(response.message)
    }
  } catch (error: any) {
    console.error('Error al cargar tipos de eventos:', error)
    toast.error('Error al cargar los tipos de eventos')
    tiposEventos.value = []
  }
}

// Métodos para crear/editar solicitudes - ACTUALIZADOS
const crearSolicitud = async () => {
  // Verificar que tenemos usuario
  if (!usuario.value?.id) {
    toast.error('No se pudo identificar al usuario')
    return
  }

  loading.value = true
  try {
    console.log('Informacion del formulario Creando solicitud con datos:', formularioSolicitud)
    const solicitudData = {
      ...formularioSolicitud,
      usuario_id: usuario.value.id, // Usar ID del usuario actual
      salon_id: formularioSolicitud.salon_id
    }
    console.log('Creando solicitud con datos:', solicitudData)
    const response = await $fetch('/api/eventos/solicitudes', {
      method: 'POST',
      body: solicitudData
    })

    if (response.success) {
      await cargarSolicitudes()
      cerrarModalSolicitud()
    } else {
      throw new Error(response.message)
    }
  } catch (error: any) {
    console.error('Error al crear solicitud:', error)
  } finally {
    loading.value = false
  }
}

const aprobarSolicitud = async (solicitud: any) => {
  loading.value = true

  try {
    const response = await $fetch(`/api/eventos/solicitudes/${solicitud.id}/aprobar`, {
      method: 'POST',
      body: {
        aprobado_por: usuario.value.id || 'Mayordomo' // Usar ID del usuario actual
      }
    })

    if (response.success) {
      await cargarSolicitudes()
      toast.success('Solicitud aprobada y evento creado exitosamente')
    } else {
      throw new Error(response.message)
    }
  } catch (error: any) {
    console.error('Error al aprobar solicitud:', error)
    toast.error(error.message || 'Error al aprobar la solicitud')
  } finally {
    loading.value = false
  }
}

const confirmarRechazo = async () => {
  if (!comentarioRechazo.value.trim()) {
    toast.warning('Por favor, ingrese un motivo para el rechazo')
    return
  }
  
  loading.value = true
  try {
    const solicitud = solicitudRechazo.value
    const response = await $fetch(`/api/eventos/solicitudes/${solicitud.id}/rechazar`, {
      method: 'POST',
      body: {
        rechazado_por: usuario.value?.id || 'Mayordomo', // Usar nombre del usuario actual
        motivo_rechazo: comentarioRechazo.value
      }
    })

    if (response.success) {
      await cargarSolicitudes()
      mostrarModalRechazo.value = false
      solicitudRechazo.value = null
      comentarioRechazo.value = ''
      toast.success('Solicitud rechazada exitosamente')
    } else {
      throw new Error(response.message)
    }
  } catch (error: any) {
    console.error('Error al rechazar solicitud:', error)
  } finally {
    loading.value = false
  }
}

// Resto de métodos permanecen igual...
const editarSolicitud = (solicitud: any) => {
  if (solicitud.estado !== 'pendiente') {
    toast.warning('Solo se pueden editar solicitudes pendientes')
    return
  }
  console.log('Editando solicitud:', solicitud)
  solicitudEditando.value = solicitud
  Object.assign(formularioSolicitud, {
    asunto: solicitud.asunto,
    descripcion: solicitud.descripcion,
    fecha: new Date(solicitud.fecha).toISOString().split('T')[0],
    inicio: solicitud.inicio,
    fin: solicitud.fin,
    salon_id: solicitud.salon.id,
    observaciones: solicitud.observaciones,
    requiere_registro: solicitud.requiere_registro,
    es_publico: solicitud.es_publico,
    capacidad_maxima: solicitud.capacidad_maxima,
    tipo_evento_id: solicitud.tipo_evento?.id || null
  })
  mostrarModalSolicitud.value = true
}

const actualizarSolicitud = async () => {
  loading.value = true
  try {
    if (solicitudEditando.value) {
      const solicitudData = {
        ...formularioSolicitud,
        salon_id: formularioSolicitud.salon_id
      }

      const response = await $fetch(`/api/eventos/solicitudes/${solicitudEditando.value.id}`, {
        method: 'PUT',
        body: solicitudData
      })

      if (response.success) {
        await cargarSolicitudes()
        cerrarModalSolicitud()
        toast.success('Solicitud actualizada exitosamente')
      } else {
        throw new Error(response.message)
      }
    }
  } catch (error: any) {
    console.error('Error al actualizar solicitud:', error)
  } finally {
    loading.value = false
  }
}

const cancelarSolicitud = async (solicitud: any) => {
  if (solicitud.estado !== 'pendiente') {
    toast.warning('Solo se pueden cancelar solicitudes pendientes')
    return
  }
  
  if (confirm('¿Está seguro de que desea cancelar esta solicitud?')) {
    loading.value = true
    try {
      const response = await $fetch(`/api/eventos/solicitudes/${solicitud.id}`, {
        method: 'DELETE'
      })

      if (response.success) {
        await cargarSolicitudes()
        toast.success('Solicitud cancelada exitosamente')
      } else {
        throw new Error(response.message)
      }
    } catch (error: any) {
      console.error('Error al cancelar solicitud:', error)
    } finally {
      loading.value = false
    }
  }
}

const rechazarSolicitud = (solicitud: any) => {
  solicitudRechazo.value = solicitud
  comentarioRechazo.value = ''
  mostrarModalRechazo.value = true
}

const cerrarModalSolicitud = () => {
  mostrarModalSolicitud.value = false
  solicitudEditando.value = null
  Object.assign(formularioSolicitud, {
    asunto: '',
    descripcion: '',
    fecha: fechaMinima,
    inicio: '',
    fin: '',
    salon_id: '',
    observaciones: '',
    requiere_registro: false,
    es_publico: false,
    capacidad_maxima: 0,
    tipo_evento_id: ''
  })
}

// Cargar datos al montar el componente
onMounted(() => {
  cargarDatos()
  formularioSolicitud.fecha = fechaMinima
})

// Watch filters para recargar datos
watch([filtroBusqueda, filtroEstado], () => {
  cargarSolicitudes()
})
</script>

<style scoped>
/* Mejoras de animación y transiciones */
.transition-all {
  transition: all 0.3s ease;
}

.hover\:translate-y-\[-2px\]:hover {
  transform: translateY(-2px);
}

/* Scroll suave para el modal */
.fixed {
  animation: fadeIn 0.2s ease-out;
}

@keyframes fadeIn {
  from {
    opacity: 0;
  }
  to {
    opacity: 1;
  }
}

/* Mejora de legibilidad */
.text-gray-900 {
  color: #1f2937;
}

.text-gray-600 {
  color: #4b5563;
}

.text-gray-700 {
  color: #374151;
}

/* Responsividad mejorada */
@media (max-width: 640px) {
  .grid-cols-1 {
    grid-template-columns: 1fr;
  }
  
  .text-2xl {
    font-size: 1.5rem;
  }
  
  .p-6 {
    padding: 1rem;
  }
}

/* Mejora del scroll en modales */
.max-h-\[90vh\] {
  max-height: 90vh;
}

.overflow-y-auto {
  scrollbar-width: thin;
  scrollbar-color: #c7d2fe #f5f3ff;
}

.overflow-y-auto::-webkit-scrollbar {
  width: 6px;
}

.overflow-y-auto::-webkit-scrollbar-track {
  background: #f5f3ff;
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