<template>
  <div class="min-h-screen bg-background-light dark:bg-background-dark">
    <!-- Header -->
    <div class="bg-surface-light dark:bg-surface-dark shadow-sm border-b border-gray-200 dark:border-gray-700">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <h1 class="text-2xl font-bold text-text-light dark:text-text-dark">Calendario de Eventos</h1>
            <p class="mt-1 text-sm text-subtle-light dark:text-subtle-dark">
              Vista completa de todos los eventos y solicitudes programadas
            </p>
          </div>
          <div class="flex gap-3">
            <button
              v-if="esSecretaria"
              @click="mostrarModalSolicitud = true"
              class="inline-flex items-center px-4 py-2 border border-gray-300 dark:border-gray-600 text-sm font-medium rounded-lg text-text-light dark:text-text-dark bg-surface-light dark:bg-surface-dark hover:bg-gray-50 dark:hover:bg-gray-800 transition-colors"
            >
              <span class="material-icons mr-2 text-lg">add</span>
              Nueva Solicitud
            </button>
            <NuxtLink
              v-if="esSecretaria"
              to="/eventos/crear"
              class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-lg text-white bg-primary hover:bg-purple-800 transition-colors"
            >
              <span class="material-icons mr-2 text-lg">event</span>
              Crear Evento
            </NuxtLink>
            <NuxtLink
              to="/eventos"
              class="inline-flex items-center px-4 py-2 border border-gray-300 dark:border-gray-600 text-sm font-medium rounded-lg text-text-light dark:text-text-dark bg-surface-light dark:bg-surface-dark hover:bg-gray-50 dark:hover:bg-gray-800 transition-colors"
            >
              <span class="material-icons mr-2 text-lg">arrow_back</span>
              Volver
            </NuxtLink>
          </div>
        </div>
      </div>
    </div>

    <!-- Controles del Calendario -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <!-- Filtros -->
      <div class="bg-surface-light dark:bg-surface-dark rounded-lg shadow-sm border border-gray-200 dark:border-gray-700 p-6 mb-6">
        <div class="flex flex-col md:flex-row md:items-center md:justify-between gap-4">
          <div class="flex items-center gap-4">
            <button
              @click="vistaAnterior"
              class="p-2 rounded-full hover:bg-gray-200 dark:hover:bg-gray-700 transition-colors"
            >
              <span class="material-icons text-subtle-light dark:text-subtle-dark">chevron_left</span>
            </button>
            
            <h2 class="text-xl font-semibold text-text-light dark:text-text-dark min-w-48 text-center">
              {{ tituloVista }}
            </h2>
            
            <button
              @click="vistaSiguiente"
              class="p-2 rounded-full hover:bg-gray-200 dark:hover:bg-gray-700 transition-colors"
            >
              <span class="material-icons text-subtle-light dark:text-subtle-dark">chevron_right</span>
            </button>
            
            <button
              @click="irAHoy"
              class="px-3 py-1 text-sm border border-gray-300 dark:border-gray-600 rounded-lg hover:bg-gray-100 dark:hover:bg-gray-800 transition-colors"
            >
              Hoy
            </button>
          </div>
          
          <div class="flex gap-2">
            <button
              v-for="vista in vistas"
              :key="vista.id"
              @click="cambiarVista(vista.id)"
              :class="[
                'px-4 py-2 text-sm font-medium rounded-lg transition-colors',
                vistaActual === vista.id
                  ? 'bg-primary text-white'
                  : 'bg-gray-100 dark:bg-gray-800 text-text-light dark:text-text-dark hover:bg-gray-200 dark:hover:bg-gray-700'
              ]"
            >
              {{ vista.nombre }}
            </button>
          </div>
        </div>

        <!-- Filtros adicionales -->
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mt-4">
          <div>
            <label class="block text-sm font-medium text-subtle-light dark:text-subtle-dark mb-1">Tipo</label>
            <select
              v-model="filtroTipo"
              class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark text-sm"
            >
              <option value="">Todos</option>
              <option value="evento">Eventos Confirmados</option>
              <option value="solicitud">Solicitudes Pendientes</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-subtle-light dark:text-subtle-dark mb-1">Salón</label>
            <select
              v-model="filtroSalon"
              class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark text-sm"
            >
              <option value="">Todos los salones</option>
              <option v-for="salon in salones" :key="salon.id" :value="salon.id">
                {{ salon.nombre }}
              </option>
            </select>
          </div>
          <div class="md:col-span-2">
            <label class="block text-sm font-medium text-subtle-light dark:text-subtle-dark mb-1">Buscar</label>
            <div class="relative">
              <input
                v-model="filtroBusqueda"
                type="text"
                placeholder="Buscar eventos o solicitudes..."
                class="w-full pl-10 pr-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark text-sm"
              />
              <span class="absolute left-3 top-1/2 transform -translate-y-1/2 material-icons text-subtle-light dark:text-subtle-dark text-lg">search</span>
            </div>
          </div>
        </div>
      </div>

      <!-- Vista del Calendario -->
      <div class="bg-surface-light dark:bg-surface-dark rounded-lg shadow-sm border border-gray-200 dark:border-gray-700 p-6">
        <!-- Vista Mensual -->
        <div v-if="vistaActual === 'mes'" class="calendar-month">
          <div class="grid grid-cols-7 gap-1 mb-4">
            <div
              v-for="dia in diasSemana"
              :key="dia"
              class="text-center py-2 text-sm font-medium text-subtle-light dark:text-subtle-dark"
            >
              {{ dia }}
            </div>
          </div>
          
          <div class="grid grid-cols-7 gap-1">
            <div
              v-for="dia in diasMes"
              :key="dia.fecha"
              :class="[
                'min-h-32 p-2 border border-gray-200 dark:border-gray-700 transition-colors group relative',
                dia.esMesActual 
                  ? 'bg-surface-light dark:bg-surface-dark hover:bg-gray-50 dark:hover:bg-gray-800'
                  : 'bg-gray-50 dark:bg-gray-900 text-subtle-light dark:text-subtle-dark'
              ]"
            >
              <div class="flex justify-between items-start mb-1">
                <span
                  :class="[
                    'text-sm font-medium',
                    dia.esHoy ? 'bg-primary text-white w-6 h-6 rounded-full flex items-center justify-center' : ''
                  ]"
                >
                  {{ dia.numero }}
                </span>
                <button
                  v-if="dia.esMesActual && esSecretaria"
                  @click="crearEventoEnDia(dia.fecha)"
                  class="opacity-0 group-hover:opacity-100 p-1 rounded hover:bg-gray-200 dark:hover:bg-gray-700 transition-all"
                >
                  <span class="material-icons text-sm text-subtle-light dark:text-subtle-dark">add</span>
                </button>
              </div>
              
              <div class="space-y-1 max-h-20 overflow-y-auto">
                <div
                  v-for="evento in dia.eventosFiltrados"
                  :key="evento.id"
                  @click="verDetalles(evento)"
                  class="text-xs p-1 rounded cursor-pointer truncate border-l-4"
                  :class="getClaseEvento(evento)"
                  :title="`${evento.asunto} - ${evento.inicio}`"
                >
                  <div class="flex items-center gap-1">
                    <span class="material-icons text-xs" v-if="evento.tipo === 'solicitud'">pending</span>
                    <span class="material-icons text-xs" v-else>event</span>
                    {{ evento.inicio }} {{ evento.asunto }}
                  </div>
                </div>
                <div
                  v-if="dia.eventosFiltrados.length > 3"
                  class="text-xs text-subtle-light dark:text-subtle-dark pl-1"
                >
                  +{{ dia.eventosFiltrados.length - 3 }} más
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Vista Semanal -->
        <div v-else-if="vistaActual === 'semana'" class="calendar-week">
          <div class="grid grid-cols-8 gap-1">
            <div class="p-2"></div>
            <div
              v-for="dia in diasVistaSemanal"
              :key="dia.fecha"
              class="text-center py-2 text-sm font-medium text-subtle-light dark:text-subtle-dark border-b border-gray-200 dark:border-gray-700"
            >
              <div>{{ dia.nombreCorto }}</div>
              <div :class="dia.esHoy ? 'bg-primary text-white rounded-full w-6 h-6 flex items-center justify-center mx-auto' : ''">
                {{ dia.numero }}
              </div>
            </div>
          </div>
          
          <div class="grid grid-cols-8 gap-1">
            <div class="p-2 border-r border-gray-200 dark:border-gray-700">
              <div
                v-for="hora in horasDia"
                :key="hora"
                class="text-xs text-subtle-light dark:text-subtle-dark text-right pr-2 h-12"
              >
                {{ hora }}
              </div>
            </div>
            
            <div
              v-for="dia in diasVistaSemanal"
              :key="dia.fecha"
              class="min-h-96 border-r border-gray-200 dark:border-gray-700 relative"
            >
              <div
                v-for="hora in horasDia"
                :key="hora"
                class="h-12 border-b border-gray-100 dark:border-gray-800"
              ></div>
              
              <!-- Eventos -->
              <div
                v-for="evento in dia.eventosFiltrados"
                :key="evento.id"
                @click="verDetalles(evento)"
                class="absolute left-1 right-1 p-1 text-xs rounded cursor-pointer border-l-4"
                :class="getClaseEvento(evento)"
                :style="getEstiloEventoSemanal(evento)"
              >
                <div class="font-medium truncate flex items-center gap-1">
                  <span class="material-icons text-xs" v-if="evento.tipo === 'solicitud'">pending</span>
                  {{ evento.asunto }}
                </div>
                <div class="truncate">{{ evento.inicio }} - {{ evento.fin }}</div>
                <div class="truncate text-gray-600 dark:text-gray-400">{{ evento.lugar }}</div>
              </div>
            </div>
          </div>
        </div>

        <!-- Vista de Lista -->
        <div v-else class="calendar-list">
          <div class="space-y-4">
            <div
              v-for="grupo in eventosAgrupadosFiltrados"
              :key="grupo.fecha"
              class="border-b border-gray-200 dark:border-gray-700 pb-4 last:border-b-0"
            >
              <h3 class="text-lg font-semibold text-text-light dark:text-text-dark mb-3">
                {{ formatearFechaGrupo(grupo.fecha) }}
              </h3>
              
              <div class="space-y-2">
                <div
                  v-for="evento in grupo.eventos"
                  :key="evento.id"
                  @click="verDetalles(evento)"
                  class="flex items-center gap-4 p-3 rounded-lg border border-gray-200 dark:border-gray-700 hover:shadow-md transition-all cursor-pointer"
                >
                  <div class="flex-shrink-0 w-16 text-center">
                    <div class="text-sm font-medium text-text-light dark:text-text-dark">
                      {{ formatearHora(evento.inicio) }}
                    </div>
                    <div class="text-xs text-subtle-light dark:text-subtle-dark">
                      {{ formatearHora(evento.fin) }}
                    </div>
                  </div>
                  
                  <div class="flex-1 min-w-0">
                    <div class="flex items-center gap-2 mb-1">
                      <h4 class="font-semibold text-text-light dark:text-text-dark">
                        {{ evento.asunto }}
                      </h4>
                      <span
                        class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium"
                        :class="getClaseTipoEvento(evento)"
                      >
                        <span class="material-icons text-xs mr-1" v-if="evento.tipo === 'solicitud'">pending</span>
                        {{ evento.tipo === 'solicitud' ? 'Solicitud Pendiente' : 'Evento Confirmado' }}
                      </span>
                    </div>
                    <p class="text-sm text-subtle-light dark:text-subtle-dark truncate">
                      <span class="material-icons text-xs mr-1">location_on</span>
                      {{ evento.lugar }} • 
                      <span class="material-icons text-xs mr-1">person</span>
                      {{ evento.responsable }}
                    </p>
                  </div>
                  
                  <div class="flex-shrink-0">
                    <button
                      v-if="evento.tipo === 'solicitud' && esMayordomo"
                      @click.stop="aprobarDesdeCalendario(evento)"
                      class="p-2 text-green-600 hover:bg-green-100 dark:hover:bg-green-900 rounded-lg transition-colors"
                      title="Aprobar solicitud"
                    >
                      <span class="material-icons text-lg">check</span>
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal para Nueva Solicitud -->
    <div v-if="mostrarModalSolicitud" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white dark:bg-surface-dark rounded-lg max-w-2xl w-full p-6 max-h-[90vh] overflow-y-auto">
        <div class="flex justify-between items-center mb-4">
          <h3 class="text-lg font-semibold text-text-light dark:text-text-dark">Nueva Solicitud de Evento</h3>
          <button @click="mostrarModalSolicitud = false" class="text-gray-400 hover:text-gray-600">
            <span class="material-icons">close</span>
          </button>
        </div>
        
        <form @submit.prevent="crearSolicitud" class="space-y-4">
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">Asunto *</label>
              <input
                v-model="nuevaSolicitud.asunto"
                type="text"
                required
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
                placeholder="Nombre del evento"
              />
            </div>
            
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">Fecha *</label>
              <input
                v-model="nuevaSolicitud.fecha"
                type="date"
                required
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
              />
            </div>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">Hora Inicio *</label>
              <input
                v-model="nuevaSolicitud.inicio"
                type="time"
                required
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
              />
            </div>
            
            <div>
              <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">Hora Fin</label>
              <input
                v-model="nuevaSolicitud.fin"
                type="time"
                class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
              />
            </div>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">Salón Solicitado *</label>
            <select
              v-model="nuevaSolicitud.salon_id"
              required
              class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
            >
              <option value="">Seleccione un salón</option>
              <option v-for="salon in salones" :key="salon.id" :value="salon.id">
                {{ salon.nombre }} (Capacidad: {{ salon.capacidad }})
              </option>
            </select>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-text-light dark:text-text-dark mb-2">Descripción</label>
            <textarea
              v-model="nuevaSolicitud.descripcion"
              rows="3"
              class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:border-primary bg-background-light dark:bg-background-dark"
              placeholder="Describa el propósito del evento..."
            ></textarea>
          </div>
          
          <div class="flex justify-end gap-3 pt-4">
            <button
              type="button"
              @click="mostrarModalSolicitud = false"
              class="px-4 py-2 text-sm font-medium text-text-light dark:text-text-dark hover:bg-gray-100 dark:hover:bg-gray-800 rounded-lg transition-colors"
            >
              Cancelar
            </button>
            <button
              type="submit"
              class="px-4 py-2 bg-primary text-white text-sm font-medium rounded-lg hover:bg-purple-800 transition-colors"
            >
              Enviar Solicitud
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
definePageMeta({
  middleware: 'auth'
})

const { $toast } = useNuxtApp()

// Estados de autenticación y roles (simulados)
const usuario = ref({
  id: 1,
  nombre: 'María López',
  rol: 'secretaria' // 'secretaria' | 'mayordomo' | 'hermano'
})

const esSecretaria = computed(() => usuario.value.rol === 'secretaria')
const esMayordomo = computed(() => usuario.value.rol === 'mayordomo')

// Estados del calendario
const fechaActual = ref(new Date())
const vistaActual = ref('mes')
const mostrarModalSolicitud = ref(false)

// Filtros
const filtroTipo = ref('')
const filtroSalon = ref('')
const filtroBusqueda = ref('')

// Vistas disponibles
const vistas = [
  { id: 'mes', nombre: 'Mes' },
  { id: 'semana', nombre: 'Semana' },
  { id: 'lista', nombre: 'Lista' }
]

// Días de la semana
const diasSemana = ['Dom', 'Lun', 'Mar', 'Mié', 'Jue', 'Vie', 'Sáb']

// Horas para vista semanal
const horasDia = [
  '6:00', '7:00', '8:00', '9:00', '10:00', '11:00', '12:00',
  '13:00', '14:00', '15:00', '16:00', '17:00', '18:00', '19:00',
  '20:00', '21:00', '22:00'
]

// Datos de ejemplo
const salones = ref([
  { id: 1, nombre: 'Iglesia San Agustín', capacidad: 200 },
  { id: 2, nombre: 'Salón Santa Mónica', capacidad: 80 },
  { id: 3, nombre: 'Capilla del Señor de los Milagros', capacidad: 50 }
])

const eventos = ref([
  {
    id: 1,
    asunto: 'Conferencia del Papa',
    descripcion: 'Conferencia especial sobre la fe católica',
    fecha: '2025-09-30',
    inicio: '19:30',
    fin: '21:00',
    lugar: 'Iglesia San Agustín',
    responsable: 'Padre Juan Pérez',
    tipo: 'evento',
    salon_id: 1
  },
  {
    id: 2,
    asunto: 'Reunión de planificación',
    descripcion: 'Planificación de actividades del mes',
    fecha: '2025-09-25',
    inicio: '18:00',
    fin: '20:00',
    lugar: 'Salón Santa Mónica',
    responsable: 'Hermana María',
    tipo: 'evento',
    salon_id: 2
  }
])

const solicitudes = ref([
  {
    id: 101,
    asunto: 'Encuentro de Jóvenes',
    descripcion: 'Encuentro mensual del grupo de jóvenes',
    fecha: '2025-10-15',
    inicio: '18:00',
    fin: '20:00',
    lugar: 'Salón Santa Mónica',
    responsable: 'Carlos Rodríguez',
    tipo: 'solicitud',
    salon_id: 2,
    estado: 'pendiente',
    solicitante: 'Carlos Rodríguez'
  },
  {
    id: 102,
    asunto: 'Ensayo del Coro',
    descripcion: 'Ensayo semanal del coro parroquial',
    fecha: '2025-10-12',
    inicio: '17:00',
    fin: '19:00',
    lugar: 'Iglesia San Agustín',
    responsable: 'Ana Martínez',
    tipo: 'solicitud',
    salon_id: 1,
    estado: 'pendiente',
    solicitante: 'Ana Martínez'
  }
])

// Nueva solicitud
const nuevaSolicitud = reactive({
  asunto: '',
  descripcion: '',
  fecha: '',
  inicio: '',
  fin: '',
  salon_id: ''
})

// Computed
const tituloVista = computed(() => {
  if (vistaActual.value === 'mes') {
    return fechaActual.value.toLocaleDateString('es-ES', { 
      month: 'long', 
      year: 'numeric' 
    })
  } else if (vistaActual.value === 'semana') {
    const inicioSemana = new Date(fechaActual.value)
    inicioSemana.setDate(fechaActual.value.getDate() - fechaActual.value.getDay())
    const finSemana = new Date(inicioSemana)
    finSemana.setDate(inicioSemana.getDate() + 6)
    
    return `${inicioSemana.toLocaleDateString('es-ES', { day: 'numeric', month: 'short' })} - ${finSemana.toLocaleDateString('es-ES', { day: 'numeric', month: 'short', year: 'numeric' })}`
  } else {
    return fechaActual.value.toLocaleDateString('es-ES', { 
      month: 'long', 
      year: 'numeric' 
    })
  }
})

const todosLosEventos = computed(() => {
  return [
    ...eventos.value.map(e => ({ ...e, tipo: 'evento' })),
    ...solicitudes.value.map(s => ({ ...s, tipo: 'solicitud' }))
  ]
})

const eventosFiltrados = computed(() => {
  return todosLosEventos.value.filter(evento => {
    const coincideTipo = !filtroTipo.value || evento.tipo === filtroTipo.value
    const coincideSalon = !filtroSalon.value || evento.salon_id === parseInt(filtroSalon.value)
    const coincideBusqueda = !filtroBusqueda.value || 
      evento.asunto.toLowerCase().includes(filtroBusqueda.value.toLowerCase()) ||
      evento.descripcion.toLowerCase().includes(filtroBusqueda.value.toLowerCase())
    
    return coincideTipo && coincideSalon && coincideBusqueda
  })
})

const diasMes = computed(() => {
  const year = fechaActual.value.getFullYear()
  const month = fechaActual.value.getMonth()
  
  const primerDia = new Date(year, month, 1)
  const ultimoDia = new Date(year, month + 1, 0)
  
  const dias = []
  
  // Días del mes anterior
  const primerDiaSemana = primerDia.getDay()
  for (let i = primerDiaSemana - 1; i >= 0; i--) {
    const fecha = new Date(year, month, -i)
    dias.push(crearDiaCalendario(fecha, false))
  }
  
  // Días del mes actual
  const hoy = new Date().toDateString()
  for (let i = 1; i <= ultimoDia.getDate(); i++) {
    const fecha = new Date(year, month, i)
    dias.push(crearDiaCalendario(fecha, true, fecha.toDateString() === hoy))
  }
  
  return dias
})

const diasVistaSemanal = computed(() => {
  const dias = []
  const inicioSemana = new Date(fechaActual.value)
  inicioSemana.setDate(fechaActual.value.getDate() - fechaActual.value.getDay())
  
  const hoy = new Date().toDateString()
  
  for (let i = 0; i < 7; i++) {
    const fecha = new Date(inicioSemana)
    fecha.setDate(inicioSemana.getDate() + i)
    
    dias.push({
      fecha: fecha.toISOString().split('T')[0],
      nombreCorto: diasSemana[fecha.getDay()],
      numero: fecha.getDate(),
      esHoy: fecha.toDateString() === hoy,
      eventosFiltrados: obtenerEventosDiaFiltrados(fecha)
    })
  }
  
  return dias
})

const eventosAgrupadosFiltrados = computed(() => {
  const grupos: any = {}
  
  eventosFiltrados.value.forEach(evento => {
    if (!grupos[evento.fecha]) {
      grupos[evento.fecha] = {
        fecha: evento.fecha,
        eventos: []
      }
    }
    grupos[evento.fecha].eventos.push(evento)
  })
  
  return Object.values(grupos).sort((a: any, b: any) => 
    new Date(a.fecha).getTime() - new Date(b.fecha).getTime()
  )
})

// Métodos
const crearDiaCalendario = (fecha: Date, esMesActual: boolean, esHoy = false) => {
  const fechaStr = fecha.toISOString().split('T')[0]
  return {
    fecha: fechaStr,
    numero: fecha.getDate(),
    esMesActual,
    esHoy,
    eventosFiltrados: obtenerEventosDiaFiltrados(fecha)
  }
}

const obtenerEventosDiaFiltrados = (fecha: Date) => {
  const fechaStr = fecha.toISOString().split('T')[0]
  return eventosFiltrados.value.filter(evento => evento.fecha === fechaStr)
}

const getClaseEvento = (evento: any) => {
  if (evento.tipo === 'solicitud') {
    return 'bg-yellow-100 dark:bg-yellow-900 text-yellow-800 dark:text-yellow-200 border-yellow-400 dark:border-yellow-600 hover:bg-yellow-200 dark:hover:bg-yellow-800'
  } else {
    return 'bg-blue-100 dark:bg-blue-900 text-blue-800 dark:text-blue-200 border-blue-400 dark:border-blue-600 hover:bg-blue-200 dark:hover:bg-blue-800'
  }
}

const getClaseTipoEvento = (evento: any) => {
  if (evento.tipo === 'solicitud') {
    return 'bg-yellow-100 dark:bg-yellow-900 text-yellow-800 dark:text-yellow-200'
  } else {
    return 'bg-blue-100 dark:bg-blue-900 text-blue-800 dark:text-blue-200'
  }
}

const getEstiloEventoSemanal = (evento: any) => {
  const inicio = new Date(`2000-01-01T${evento.inicio}`)
  const fin = new Date(`2000-01-01T${evento.fin}`)
  
  const horaInicio = inicio.getHours() + inicio.getMinutes() / 60
  const duracion = (fin.getTime() - inicio.getTime()) / (1000 * 60 * 60)
  
  const top = (horaInicio - 6) * 48 // 6:00 es el inicio, 48px por hora
  const height = duracion * 48
  
  return {
    top: `${top}px`,
    height: `${height}px`
  }
}

const formatearFechaGrupo = (fecha: string) => {
  const fechaObj = new Date(fecha)
  const hoy = new Date().toDateString()
  
  if (fechaObj.toDateString() === hoy) {
    return 'Hoy'
  } else {
    return fechaObj.toLocaleDateString('es-ES', {
      weekday: 'long',
      day: 'numeric',
      month: 'long'
    })
  }
}

const formatearHora = (hora: string) => {
  if (!hora) return ''
  return new Date(`2000-01-01T${hora}`).toLocaleTimeString('es-ES', {
    hour: '2-digit',
    minute: '2-digit'
  })
}

const vistaAnterior = () => {
  if (vistaActual.value === 'mes') {
    fechaActual.value = new Date(fechaActual.value.getFullYear(), fechaActual.value.getMonth() - 1, 1)
  } else {
    fechaActual.value = new Date(fechaActual.value.getTime() - 7 * 24 * 60 * 60 * 1000)
  }
}

const vistaSiguiente = () => {
  if (vistaActual.value === 'mes') {
    fechaActual.value = new Date(fechaActual.value.getFullYear(), fechaActual.value.getMonth() + 1, 1)
  } else {
    fechaActual.value = new Date(fechaActual.value.getTime() + 7 * 24 * 60 * 60 * 1000)
  }
}

const irAHoy = () => {
  fechaActual.value = new Date()
}

const cambiarVista = (vista: string) => {
  vistaActual.value = vista
}

const crearEventoEnDia = (fecha: string) => {
  navigateTo(`/eventos/crear?fecha=${fecha}`)
}

const crearSolicitud = async () => {
  try {
    const solicitud = {
      id: Date.now(),
      ...nuevaSolicitud,
      tipo: 'solicitud',
      estado: 'pendiente',
      solicitante: usuario.value.nombre,
      responsable: usuario.value.nombre,
      lugar: salones.value.find(s => s.id === parseInt(nuevaSolicitud.salon_id))?.nombre || ''
    }
    
    solicitudes.value.push(solicitud)
    mostrarModalSolicitud.value = false
    
    // Reset form
    Object.assign(nuevaSolicitud, {
      asunto: '',
      descripcion: '',
      fecha: '',
      inicio: '',
      fin: '',
      salon_id: ''
    })
    
    $toast.success('Solicitud enviada para aprobación')
  } catch (error) {
    console.error('Error al crear solicitud:', error)
    $toast.error('Error al enviar la solicitud')
  }
}

const verDetalles = (evento: any) => {
  if (evento.tipo === 'evento') {
    navigateTo(`/eventos/${evento.id}`)
  } else {
    // Para solicitudes, podrías navegar a una página de detalles o mostrar un modal
    $toast.info(`Solicitud: ${evento.asunto} - Pendiente de aprobación`)
  }
}

const aprobarDesdeCalendario = (solicitud: any) => {
  // Mover solicitud a eventos y eliminarla de solicitudes
  const eventoAprobado = {
    ...solicitud,
    id: Date.now(),
    tipo: 'evento'
  }
  
  eventos.value.push(eventoAprobado)
  solicitudes.value = solicitudes.value.filter(s => s.id !== solicitud.id)
  
  $toast.success('Solicitud aprobada y convertida en evento')
}

// Establecer fecha mínima como hoy para nueva solicitud
onMounted(() => {
  const hoy = new Date().toISOString().split('T')[0]
  nuevaSolicitud.fecha = hoy
})
</script>

<style scoped>
.calendar-week {
  max-height: calc(100vh - 300px);
  overflow-y: auto;
}

.calendar-list {
  max-height: calc(100vh - 300px);
  overflow-y: auto;
}
</style>