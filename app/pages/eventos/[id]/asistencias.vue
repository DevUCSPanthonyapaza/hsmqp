<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-amber-50">
    <!-- Header -->
    <header class="bg-white shadow-sm border-b border-purple-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between py-4">
          <div class="flex items-center gap-4">
            <button 
              @click="navigateTo(`/secretaria/eventos/${eventId}`)"
              class="text-purple-700 hover:text-purple-900 transition-colors flex items-center gap-2 font-medium"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
              </svg>
              Volver al Evento
            </button>
          </div>
          
          <div class="flex items-center gap-4">
            <div class="flex items-center gap-2">
              <div class="w-8 h-8 bg-purple-600 rounded-full flex items-center justify-center">
                <span class="text-white font-bold text-sm">HM</span>
              </div>
              <span class="text-gray-700 font-medium">Gestión de Asistencia</span>
            </div>
          </div>
        </div>
      </div>
    </header>

    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Encabezado -->
      <div class="bg-gradient-to-r from-purple-700 to-purple-900 rounded-2xl shadow-xl text-white overflow-hidden mb-8">
        <div class="p-8">
          <div class="flex flex-col md:flex-row justify-between items-start md:items-center gap-6">
            <div>
              <h1 class="text-3xl md:text-4xl font-bold mb-2">Gestión de Asistencia</h1>
              <p class="text-purple-100 text-lg">{{ event.title }}</p>
              <div class="flex flex-wrap gap-4 mt-4">
                <div class="flex items-center gap-2">
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                  </svg>
                  <span>{{ formatDate(event.date) }}</span>
                </div>
                <div class="flex items-center gap-2">
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                  </svg>
                  <span>{{ event.location }}</span>
                </div>
              </div>
            </div>
            
            <!-- Estadísticas Rápidas -->
            <div class="bg-white bg-opacity-10 backdrop-blur-sm rounded-xl p-6 min-w-64">
              <div class="grid grid-cols-2 gap-4">
                <div class="text-center">
                  <div class="text-2xl font-bold">{{ confirmedAttendees.length }}</div>
                  <div class="text-sm text-purple-200">Confirmados</div>
                </div>
                <div class="text-center">
                  <div class="text-2xl font-bold">{{ pendingAttendees.length }}</div>
                  <div class="text-sm text-purple-200">Pendientes</div>
                </div>
                <div class="text-center">
                  <div class="text-2xl font-bold">{{ declinedAttendees.length }}</div>
                  <div class="text-sm text-purple-200">No asistirán</div>
                </div>
                <div class="text-center">
                  <div class="text-2xl font-bold">{{ event.capacity }}</div>
                  <div class="text-sm text-purple-200">Capacidad</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="grid grid-cols-1 xl:grid-cols-4 gap-8">
        <!-- Panel Principal -->
        <div class="xl:col-span-3 space-y-6">
          <!-- Filtros y Búsqueda -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
            <div class="flex flex-col md:flex-row gap-4 justify-between">
              <div class="flex-1">
                <div class="relative">
                  <input
                    v-model="searchQuery"
                    type="text"
                    placeholder="Buscar hermano por nombre..."
                    class="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                  >
                  <svg class="w-5 h-5 text-gray-400 absolute left-3 top-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                  </svg>
                </div>
              </div>
              
              <div class="flex gap-3">
                <select 
                  v-model="statusFilter"
                  class="border border-gray-300 rounded-lg px-4 py-3 focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                >
                  <option value="all">Todos los estados</option>
                  <option value="confirmed">Confirmados</option>
                  <option value="pending">Pendientes</option>
                  <option value="declined">No asistirán</option>
                </select>
                
                <button
                  @click="exportAttendance"
                  class="bg-green-600 hover:bg-green-700 text-white px-4 py-3 rounded-lg font-medium transition-colors flex items-center gap-2"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                  </svg>
                  Exportar
                </button>
              </div>
            </div>
          </div>

          <!-- Lista de Asistentes -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
            <div class="bg-gradient-to-r from-amber-500 to-amber-600 px-6 py-4">
              <h2 class="text-xl font-bold text-white flex items-center gap-2">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m13.5-9a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z"/>
                </svg>
                Lista de Hermanos ({{ filteredAttendees.length }})
              </h2>
            </div>
            
            <div class="overflow-x-auto">
              <table class="w-full">
                <thead class="bg-gray-50 border-b border-gray-200">
                  <tr>
                    <th class="px-6 py-4 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Hermano
                    </th>
                    <th class="px-6 py-4 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Rol
                    </th>
                    <th class="px-6 py-4 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Estado
                    </th>
                    <th class="px-6 py-4 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Fecha Confirmación
                    </th>
                    <th class="px-6 py-4 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Acciones
                    </th>
                  </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                  <tr 
                    v-for="attendee in filteredAttendees" 
                    :key="attendee.id"
                    class="hover:bg-gray-50 transition-colors"
                  >
                    <td class="px-6 py-4 whitespace-nowrap">
                      <div class="flex items-center gap-3">
                        <div class="w-10 h-10 bg-gradient-to-r from-purple-500 to-purple-700 rounded-full flex items-center justify-center text-white font-bold text-sm">
                          {{ getInitials(attendee.name) }}
                        </div>
                        <div>
                          <div class="font-medium text-gray-900">{{ attendee.name }}</div>
                          <div class="text-sm text-gray-500">{{ attendee.email }}</div>
                        </div>
                      </div>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap">
                      <div class="text-sm text-gray-900">{{ attendee.role }}</div>
                      <div class="text-xs text-gray-500">{{ attendee.membershipType }}</div>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap">
                      <span 
                        class="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full text-xs font-medium"
                        :class="getStatusClasses(attendee.status)"
                      >
                        <span class="w-1.5 h-1.5 rounded-full" :class="getStatusDotClass(attendee.status)"></span>
                        {{ getStatusText(attendee.status) }}
                      </span>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                      {{ attendee.confirmedAt ? formatShortDate(attendee.confirmedAt) : '--' }}
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                      <div class="flex items-center gap-2">
                        <button
                          v-if="attendee.status !== 'confirmed'"
                          @click="updateAttendance(attendee.id, 'confirmed')"
                          class="text-green-600 hover:text-green-900 transition-colors p-1 rounded"
                          title="Confirmar asistencia"
                        >
                          <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                          </svg>
                        </button>
                        
                        <button
                          v-if="attendee.status !== 'declined'"
                          @click="updateAttendance(attendee.id, 'declined')"
                          class="text-red-600 hover:text-red-900 transition-colors p-1 rounded"
                          title="Marcar como no asistirá"
                        >
                          <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                          </svg>
                        </button>
                        
                        <button
                          v-if="attendee.status !== 'pending'"
                          @click="updateAttendance(attendee.id, 'pending')"
                          class="text-gray-600 hover:text-gray-900 transition-colors p-1 rounded"
                          title="Marcar como pendiente"
                        >
                          <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                          </svg>
                        </button>
                        
                        <button
                          @click="openDetailsModal(attendee)"
                          class="text-purple-600 hover:text-purple-900 transition-colors p-1 rounded"
                          title="Ver detalles"
                        >
                          <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                          </svg>
                        </button>
                      </div>
                    </td>
                  </tr>
                </tbody>
              </table>
              
              <!-- Estado vacío -->
              <div 
                v-if="filteredAttendees.length === 0"
                class="text-center py-12"
              >
                <div class="text-4xl mb-4">🔍</div>
                <h3 class="text-lg font-semibold text-gray-900 mb-2">No se encontraron resultados</h3>
                <p class="text-gray-600">Intenta ajustar los filtros de búsqueda</p>
              </div>
            </div>
          </div>
        </div>

        <!-- Panel Lateral -->
        <div class="space-y-6">
          <!-- Resumen de Asistencia -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
            <div class="bg-gradient-to-r from-purple-600 to-purple-800 px-6 py-4">
              <h2 class="text-xl font-bold text-white">Resumen de Asistencia</h2>
            </div>
            <div class="p-6 space-y-4">
              <!-- Progreso de Capacidad -->
              <div>
                <div class="flex justify-between items-center mb-2">
                  <span class="text-sm font-medium text-gray-700">Capacidad utilizada</span>
                  <span class="text-sm font-semibold text-gray-900">{{ capacityPercentage }}%</span>
                </div>
                <div class="w-full bg-gray-200 rounded-full h-2">
                  <div 
                    class="bg-green-600 h-2 rounded-full transition-all duration-500" 
                    :style="{ width: capacityPercentage + '%' }"
                    :class="{
                      'bg-yellow-500': capacityPercentage > 70,
                      'bg-red-500': capacityPercentage > 90
                    }"
                  ></div>
                </div>
                <div class="flex justify-between text-xs text-gray-500 mt-1">
                  <span>{{ confirmedAttendees.length }} confirmados</span>
                  <span>{{ event.capacity }} capacidad</span>
                </div>
              </div>

              <!-- Estadísticas por Estado -->
              <div class="space-y-3">
                <div 
                  v-for="stat in attendanceStats" 
                  :key="stat.status"
                  class="flex items-center justify-between p-3 rounded-lg border"
                  :class="getStatCardClass(stat.status)"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-3 h-3 rounded-full" :class="getStatusDotClass(stat.status)"></div>
                    <span class="font-medium text-sm">{{ stat.label }}</span>
                  </div>
                  <span class="font-bold">{{ stat.count }}</span>
                </div>
              </div>
            </div>
          </div>

          <!-- Acciones Rápidas -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
            <div class="bg-gradient-to-r from-blue-600 to-blue-800 px-6 py-4">
              <h2 class="text-xl font-bold text-white">Acciones Rápidas</h2>
            </div>
            <div class="p-6 space-y-3">
              <button
                @click="sendReminders"
                class="w-full flex items-center justify-center gap-2 bg-blue-600 hover:bg-blue-700 text-white py-2.5 px-4 rounded-lg font-medium transition-colors text-sm"
              >
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 19l9 2-9-18-9 18 9-2zm0 0v-8"/>
                </svg>
                Enviar Recordatorios
              </button>
              
              <button
                @click="openBulkUpdateModal"
                class="w-full flex items-center justify-center gap-2 bg-amber-500 hover:bg-amber-600 text-white py-2.5 px-4 rounded-lg font-medium transition-colors text-sm"
              >
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/>
                </svg>
                Actualización Masiva
              </button>
              
              <button
                @click="openQRScanner"
                class="w-full flex items-center justify-center gap-2 bg-green-600 hover:bg-green-700 text-white py-2.5 px-4 rounded-lg font-medium transition-colors text-sm"
              >
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v1m6 11h2m-6 0h-2v4m0-11v3m0 0h.01M12 12h4.01M16 20h4M4 12h4m12 0h.01M5 8h2a1 1 0 001-1V5a1 1 0 00-1-1H5a1 1 0 00-1 1v2a1 1 0 001 1zm12 0h2a1 1 0 001-1V5a1 1 0 00-1-1h-2a1 1 0 00-1 1v2a1 1 0 001 1zM5 20h2a1 1 0 001-1v-2a1 1 0 00-1-1H5a1 1 0 00-1 1v2a1 1 0 001 1z"/>
                </svg>
                Escanear QR
              </button>
            </div>
          </div>

          <!-- Hermanos Destacados -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
            <div class="bg-gradient-to-r from-green-600 to-green-800 px-6 py-4">
              <h2 class="text-xl font-bold text-white">Hermanos Destacados</h2>
            </div>
            <div class="p-6">
              <div class="space-y-4">
                <div 
                  v-for="featured in featuredAttendees" 
                  :key="featured.id"
                  class="flex items-center gap-3 p-3 bg-green-50 rounded-lg border border-green-200"
                >
                  <div class="w-10 h-10 bg-gradient-to-r from-green-500 to-green-700 rounded-full flex items-center justify-center text-white font-bold text-sm">
                    {{ getInitials(featured.name) }}
                  </div>
                  <div class="flex-1">
                    <div class="font-medium text-green-900 text-sm">{{ featured.name }}</div>
                    <div class="text-xs text-green-700">{{ featured.role }}</div>
                  </div>
                  <div class="text-green-600">
                    <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 20 20">
                      <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"/>
                    </svg>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </main>

    <!-- Modal de Detalles del Hermano -->
    <div v-if="showDetailsModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-xl shadow-2xl max-w-md w-full max-h-[90vh] overflow-y-auto">
        <div class="p-6 border-b border-gray-200">
          <div class="flex items-center justify-between">
            <h2 class="text-xl font-bold text-gray-900">Detalles del Hermano</h2>
            <button @click="closeDetailsModal" class="text-gray-400 hover:text-gray-600 transition-colors">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
              </svg>
            </button>
          </div>
        </div>

        <div class="p-6">
          <div v-if="selectedAttendee" class="space-y-6">
            <!-- Información Personal -->
            <div class="text-center">
              <div class="w-20 h-20 bg-gradient-to-r from-purple-500 to-purple-700 rounded-full flex items-center justify-center text-white font-bold text-xl mx-auto mb-4">
                {{ getInitials(selectedAttendee.name) }}
              </div>
              <h3 class="text-xl font-bold text-gray-900 mb-1">{{ selectedAttendee.name }}</h3>
              <p class="text-gray-600">{{ selectedAttendee.role }}</p>
              <span 
                class="inline-flex items-center gap-1 px-3 py-1 rounded-full text-sm font-medium mt-2"
                :class="getStatusClasses(selectedAttendee.status)"
              >
                <span class="w-2 h-2 rounded-full" :class="getStatusDotClass(selectedAttendee.status)"></span>
                {{ getStatusText(selectedAttendee.status) }}
              </span>
            </div>

            <!-- Detalles de Contacto -->
            <div class="space-y-4">
              <div>
                <h4 class="font-semibold text-gray-900 mb-3">Información de Contacto</h4>
                <div class="space-y-2">
                  <div class="flex justify-between">
                    <span class="text-gray-600">Email:</span>
                    <span class="font-medium text-gray-900">{{ selectedAttendee.email }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Teléfono:</span>
                    <span class="font-medium text-gray-900">{{ selectedAttendee.phone || 'No registrado' }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Tipo de Membresía:</span>
                    <span class="font-medium text-gray-900">{{ selectedAttendee.membershipType }}</span>
                  </div>
                </div>
              </div>

              <!-- Historial de Asistencia -->
              <div>
                <h4 class="font-semibold text-gray-900 mb-3">Historial Reciente</h4>
                <div class="space-y-2">
                  <div 
                    v-for="history in selectedAttendee.attendanceHistory"
                    :key="history.eventId"
                    class="flex justify-between items-center p-2 bg-gray-50 rounded"
                  >
                    <div>
                      <div class="font-medium text-sm text-gray-900">{{ history.eventName }}</div>
                      <div class="text-xs text-gray-500">{{ formatShortDate(history.date) }}</div>
                    </div>
                    <span 
                      class="text-xs px-2 py-1 rounded-full"
                      :class="history.attended ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'"
                    >
                      {{ history.attended ? 'Asistió' : 'No asistió' }}
                    </span>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <div class="p-6 border-t border-gray-200 bg-gray-50">
          <div class="flex gap-3">
            <button
              v-if="selectedAttendee && selectedAttendee.status !== 'confirmed'"
              @click="updateAttendance(selectedAttendee.id, 'confirmed')"
              class="flex-1 bg-green-600 hover:bg-green-700 text-white py-2.5 px-4 rounded-lg font-medium transition-colors text-sm"
            >
              Confirmar Asistencia
            </button>
            <button
              v-if="selectedAttendee && selectedAttendee.status !== 'declined'"
              @click="updateAttendance(selectedAttendee.id, 'declined')"
              class="flex-1 bg-red-600 hover:bg-red-700 text-white py-2.5 px-4 rounded-lg font-medium transition-colors text-sm"
            >
              No Asistirá
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
// Types
interface AttendanceHistory {
  eventId: string;
  eventName: string;
  date: string;
  attended: boolean;
}

interface Attendee {
  id: string;
  name: string;
  email: string;
  phone?: string;
  role: string;
  membershipType: string;
  status: 'confirmed' | 'pending' | 'declined';
  confirmedAt?: string;
  attendanceHistory: AttendanceHistory[];
}

interface Event {
  id: string;
  title: string;
  date: string;
  location: string;
  capacity: number;
}

// Route and State
const route = useRoute();
const eventId = route.params.id as string;

const searchQuery = ref('');
const statusFilter = ref('all');
const showDetailsModal = ref(false);
const selectedAttendee = ref<Attendee | null>(null);

// Sample Data
const event = ref<Event>({
  id: eventId,
  title: 'Procesión del Señor de los Milagros - Recorrido Central',
  date: '2023-10-28',
  location: 'Sede Central de la Hermandad',
  capacity: 200
});

const attendees = ref<Attendee[]>([
  {
    id: '1',
    name: 'María González',
    email: 'maria.gonzalez@email.com',
    phone: '+51 987 654 321',
    role: 'Cargadora',
    membershipType: 'Activa',
    status: 'confirmed',
    confirmedAt: '2023-10-15',
    attendanceHistory: [
      { eventId: '1', eventName: 'Misa Mensual', date: '2023-09-15', attended: true },
      { eventId: '2', eventName: 'Procesión Anual', date: '2023-08-20', attended: true },
      { eventId: '3', eventName: 'Junta General', date: '2023-07-10', attended: false }
    ]
  },
  {
    id: '2',
    name: 'José López',
    email: 'jose.lopez@email.com',
    phone: '+51 987 123 456',
    role: 'Saumador',
    membershipType: 'Activa',
    status: 'confirmed',
    confirmedAt: '2023-10-16',
    attendanceHistory: [
      { eventId: '1', eventName: 'Misa Mensual', date: '2023-09-15', attended: true },
      { eventId: '2', eventName: 'Procesión Anual', date: '2023-08-20', attended: true },
      { eventId: '3', eventName: 'Junta General', date: '2023-07-10', attended: true }
    ]
  },
  {
    id: '3',
    name: 'Ana Martínez',
    email: 'ana.martinez@email.com',
    role: 'Cantora',
    membershipType: 'Activa',
    status: 'pending',
    attendanceHistory: [
      { eventId: '1', eventName: 'Misa Mensual', date: '2023-09-15', attended: true },
      { eventId: '2', eventName: 'Procesión Anual', date: '2023-08-20', attended: false },
      { eventId: '3', eventName: 'Junta General', date: '2023-07-10', attended: true }
    ]
  },
  {
    id: '4',
    name: 'Roberto Silva',
    email: 'roberto.silva@email.com',
    phone: '+51 987 789 123',
    role: 'Diputado de tramo',
    membershipType: 'Honoraria',
    status: 'declined',
    confirmedAt: '2023-10-10',
    attendanceHistory: [
      { eventId: '1', eventName: 'Misa Mensual', date: '2023-09-15', attended: false },
      { eventId: '2', eventName: 'Procesión Anual', date: '2023-08-20', attended: true },
      { eventId: '3', eventName: 'Junta General', date: '2023-07-10', attended: true }
    ]
  },
  {
    id: '5',
    name: 'Carlos Mendoza',
    email: 'carlos.mendoza@email.com',
    role: 'Tesorero',
    membershipType: 'Activa',
    status: 'confirmed',
    confirmedAt: '2023-10-18',
    attendanceHistory: [
      { eventId: '1', eventName: 'Misa Mensual', date: '2023-09-15', attended: true },
      { eventId: '2', eventName: 'Procesión Anual', date: '2023-08-20', attended: true },
      { eventId: '3', eventName: 'Junta General', date: '2023-07-10', attended: true }
    ]
  }
]);

// Computed Properties
const confirmedAttendees = computed(() => {
  return attendees.value.filter(a => a.status === 'confirmed');
});

const pendingAttendees = computed(() => {
  return attendees.value.filter(a => a.status === 'pending');
});

const declinedAttendees = computed(() => {
  return attendees.value.filter(a => a.status === 'declined');
});

const capacityPercentage = computed(() => {
  return Math.round((confirmedAttendees.value.length / event.value.capacity) * 100);
});

const filteredAttendees = computed(() => {
  let filtered = attendees.value;

  // Aplicar filtro de búsqueda
  if (searchQuery.value) {
    const query = searchQuery.value.toLowerCase();
    filtered = filtered.filter(attendee => 
      attendee.name.toLowerCase().includes(query) ||
      attendee.email.toLowerCase().includes(query) ||
      attendee.role.toLowerCase().includes(query)
    );
  }

  // Aplicar filtro de estado
  if (statusFilter.value !== 'all') {
    filtered = filtered.filter(attendee => attendee.status === statusFilter.value);
  }

  return filtered;
});

const attendanceStats = computed(() => [
  { status: 'confirmed', label: 'Confirmados', count: confirmedAttendees.value.length },
  { status: 'pending', label: 'Pendientes', count: pendingAttendees.value.length },
  { status: 'declined', label: 'No asistirán', count: declinedAttendees.value.length }
]);

const featuredAttendees = computed(() => {
  return confirmedAttendees.value.slice(0, 3);
});

// Methods
const formatDate = (dateString: string) => {
  const date = new Date(dateString);
  return date.toLocaleDateString('es-ES', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  });
};

const formatShortDate = (dateString: string) => {
  const date = new Date(dateString);
  return date.toLocaleDateString('es-ES', {
    day: '2-digit',
    month: '2-digit',
    year: 'numeric'
  });
};

const getInitials = (name: string) => {
  return name
    .split(' ')
    .map(part => part[0])
    .join('')
    .toUpperCase()
    .substring(0, 2);
};

const getStatusText = (status: string) => {
  const statusMap: Record<string, string> = {
    'confirmed': 'Confirmado',
    'pending': 'Pendiente',
    'declined': 'No asistirá'
  };
  return statusMap[status] || status;
};

const getStatusClasses = (status: string) => {
  const classes: Record<string, string> = {
    'confirmed': 'bg-green-100 text-green-800',
    'pending': 'bg-yellow-100 text-yellow-800',
    'declined': 'bg-red-100 text-red-800'
  };
  return classes[status] || 'bg-gray-100 text-gray-800';
};

const getStatusDotClass = (status: string) => {
  const classes: Record<string, string> = {
    'confirmed': 'bg-green-500',
    'pending': 'bg-yellow-500',
    'declined': 'bg-red-500'
  };
  return classes[status] || 'bg-gray-500';
};

const getStatCardClass = (status: string) => {
  const classes: Record<string, string> = {
    'confirmed': 'bg-green-50 border-green-200',
    'pending': 'bg-yellow-50 border-yellow-200',
    'declined': 'bg-red-50 border-red-200'
  };
  return classes[status] || 'bg-gray-50 border-gray-200';
};

const updateAttendance = async (attendeeId: string, newStatus: 'confirmed' | 'pending' | 'declined') => {
  try {
    const attendee = attendees.value.find(a => a.id === attendeeId);
    if (!attendee) return;

    // Simular actualización en API
    console.log(`Actualizando asistencia de ${attendee.name} a ${newStatus}`);
    
    // Actualizar estado local
    attendee.status = newStatus;
    if (newStatus === 'confirmed') {
      attendee.confirmedAt = new Date().toISOString().split('T')[0];
    }

    // Mostrar confirmación
    const statusText = getStatusText(newStatus);
    alert(`Asistencia de ${attendee.name} actualizada a: ${statusText}`);
    
    // Cerrar modal si está abierto
    if (showDetailsModal.value) {
      closeDetailsModal();
    }

  } catch (error) {
    console.error('Error al actualizar asistencia:', error);
    alert('Error al actualizar la asistencia. Por favor, intenta nuevamente.');
  }
};

const openDetailsModal = (attendee: Attendee) => {
  selectedAttendee.value = attendee;
  showDetailsModal.value = true;
};

const closeDetailsModal = () => {
  showDetailsModal.value = false;
  selectedAttendee.value = null;
};

const exportAttendance = () => {
  // Simular exportación de datos
  const csvContent = generateCSV();
  const blob = new Blob([csvContent], { type: 'text/csv;charset=utf-8;' });
  const link = document.createElement('a');
  const url = URL.createObjectURL(blob);
  
  link.setAttribute('href', url);
  link.setAttribute('download', `asistencia-${event.value.title}-${new Date().toISOString().split('T')[0]}.csv`);
  link.style.visibility = 'hidden';
  
  document.body.appendChild(link);
  link.click();
  document.body.removeChild(link);
  
  alert('Lista de asistencia exportada exitosamente');
};

const generateCSV = () => {
  const headers = ['Nombre', 'Email', 'Rol', 'Estado', 'Fecha Confirmación'];
  const rows = attendees.value.map(attendee => [
    attendee.name,
    attendee.email,
    attendee.role,
    getStatusText(attendee.status),
    attendee.confirmedAt || '--'
  ]);
  
  return [headers, ...rows].map(row => row.join(',')).join('\n');
};

const sendReminders = () => {
  const pendingCount = pendingAttendees.value.length;
  if (pendingCount === 0) {
    alert('No hay hermanos pendientes por confirmar');
    return;
  }
  
  if (confirm(`¿Enviar recordatorios a ${pendingCount} hermanos pendientes?`)) {
    // Simular envío de recordatorios
    console.log('Enviando recordatorios...');
    alert(`Recordatorios enviados a ${pendingCount} hermanos`);
  }
};

const openBulkUpdateModal = () => {
  alert('Funcionalidad de actualización masiva - Próximamente');
};

const openQRScanner = () => {
  alert('Escáner QR para registro de asistencia - Próximamente');
};
</script>

<style scoped>
/* Estilos adicionales para mejorar la experiencia visual */
table {
  border-collapse: separate;
  border-spacing: 0;
}

th {
  position: sticky;
  top: 0;
  background-color: #f9fafb;
  z-index: 10;
}

tr:last-child td {
  border-bottom: none;
}

/* Mejoras de hover para elementos interactivos */
button {
  transition: all 0.3s ease;
}

button:hover {
  transform: translateY(-1px);
}

/* Scroll personalizado */
.overflow-x-auto {
  scrollbar-width: thin;
  scrollbar-color: #cbd5e0 #f7fafc;
}

.overflow-x-auto::-webkit-scrollbar {
  height: 6px;
}

.overflow-x-auto::-webkit-scrollbar-track {
  background: #f7fafc;
}

.overflow-x-auto::-webkit-scrollbar-thumb {
  background-color: #cbd5e0;
  border-radius: 3px;
}
</style>