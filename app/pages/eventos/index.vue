<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b border-gray-200">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <h1 class="text-2xl font-bold text-gray-900">Gestión de Eventos</h1>
            <p class="mt-1 text-sm text-gray-500">
              Administra eventos, asistencias y comparte con los colegiados
            </p>
          </div>
          <NuxtLink
            to="/eventos/crear"
            class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path>
            </svg>
            Nuevo Evento
          </NuxtLink>
        </div>
      </div>
    </div>

    <!-- Filtros -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <div class="bg-white p-4 rounded-lg shadow-sm border border-gray-200">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Buscar</label>
            <input
              v-model="filtros.search"
              type="text"
              placeholder="Asunto del evento..."
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Evento</label>
            <select
              v-model="filtros.tipo_evento"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="">Todos los tipos</option>
              <option v-for="tipo in tiposEventos" :key="tipo.id" :value="tipo.id">
                {{ tipo.tipo_evento }}
              </option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Fecha</label>
            <input
              v-model="filtros.fecha"
              type="date"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
          <div class="flex items-end">
            <button
              @click="limpiarFiltros"
              class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 hover:bg-gray-200 rounded-md focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-500"
            >
              Limpiar
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Loading -->
    <div v-if="loading" class="flex justify-center py-8">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <!-- Lista de eventos -->
    <div v-else class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pb-8">
      <div class="bg-white shadow-sm rounded-lg border border-gray-200 overflow-hidden">
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Evento
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Tipo
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Fecha
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Lugar
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Registrados
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Asistentes
                </th>
                <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Acciones
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="evento in eventos" :key="evento.id" class="hover:bg-gray-50">
                <td class="px-6 py-4 whitespace-nowrap">
                  <div class="flex items-center">
                    <div>
                      <div class="text-sm font-medium text-gray-900">
                        {{ evento.asunto }}
                      </div>
                      <div v-if="evento.descripcion" class="text-sm text-gray-500 max-w-xs truncate">
                        {{ evento.descripcion }}
                      </div>
                    </div>
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                  <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">
                    {{ evento.tipo_evento }}
                  </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  <div class="flex items-center">
                    <svg class="w-4 h-4 mr-2 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 002 2z"></path>
                    </svg>
                    {{ formatearFecha(evento.fecha) }}
                  </div>
                  <div v-if="evento.inicio" class="text-xs text-gray-500 mt-1">
                    {{ formatearHora(evento.inicio) }}
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  <div v-if="evento.lugar" class="flex items-center">
                    <svg class="w-4 h-4 mr-2 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"></path>
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"></path>
                    </svg>
                    <span class="max-w-xs truncate">{{ evento.lugar }}</span>
                  </div>
                  <span v-else class="text-gray-400">-</span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  <div class="flex items-center">
                    <div class="text-lg font-semibold text-blue-600">
                      {{ evento.total_registrados || 0 }}
                    </div>
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  <div class="flex items-center">
                    <div class="text-lg font-semibold text-green-600">
                      {{ evento.total_asistentes || 0 }}
                    </div>
                  </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-center text-sm font-medium">
                  <div class="flex items-center justify-center space-x-2">
                    <!-- Botón Editar -->
                    <NuxtLink
                      :to="`/eventos/${evento.id}`"
                      class="inline-flex items-center px-3 py-1.5 border border-gray-300 text-xs font-medium rounded text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
                      title="Editar evento"
                    >
                      <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                      </svg>
                      Editar
                    </NuxtLink>
                    
                    <!-- Botón Ver Asistencias -->
                    <button
                      @click="verAsistencias(evento)"
                      class="inline-flex items-center px-3 py-1.5 border border-gray-300 text-xs font-medium rounded text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500"
                      title="Ver asistencias"
                    >
                      <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
                      </svg>
                      Asistencias
                    </button>
                    
                    <!-- Botón Compartir -->
                    <button
                      @click="compartirEvento(evento)"
                      class="inline-flex items-center px-3 py-1.5 border border-blue-300 text-xs font-medium rounded text-blue-700 bg-blue-50 hover:bg-blue-100 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
                      title="Compartir evento"
                    >
                      <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8.684 13.342C8.886 12.938 9 12.482 9 12c0-.482-.114-.938-.316-1.342m0 2.684a3 3 0 110-2.684m0 2.684l6.632 3.316m-6.632-6l6.632-3.316m0 0a3 3 0 105.367-2.684 3 3 0 00-5.367 2.684zm0 9.316a3 3 0 105.367 2.684 3 3 0 00-5.367-2.684z"></path>
                      </svg>
                      Compartir
                    </button>
                  </div>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <!-- Empty state -->
      <div v-if="eventos.length === 0" class="text-center py-12">
        <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
        </svg>
        <h3 class="mt-2 text-sm font-medium text-gray-900">No hay eventos</h3>
        <p class="mt-1 text-sm text-gray-500">Comienza creando un nuevo evento.</p>
      </div>

      <!-- Paginación -->
      <div v-if="totalPaginas > 1" class="mt-8 flex justify-center">
        <nav class="relative z-0 inline-flex rounded-md shadow-sm -space-x-px">
          <button
            @click="paginaAnterior"
            :disabled="paginaActual === 1"
            class="relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
            </svg>
          </button>
          
          <button
            v-for="pagina in paginasVisibles"
            :key="pagina"
            @click="irAPagina(pagina)"
            :class="{
              'bg-blue-50 border-blue-500 text-blue-600': pagina === paginaActual,
              'bg-white border-gray-300 text-gray-500 hover:bg-gray-50': pagina !== paginaActual
            }"
            class="relative inline-flex items-center px-4 py-2 border text-sm font-medium"
          >
            {{ pagina }}
          </button>
          
          <button
            @click="paginaSiguiente"
            :disabled="paginaActual === totalPaginas"
            class="relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
            </svg>
          </button>
        </nav>
      </div>
    </div>

    <!-- Modal de compartir -->
    <div v-if="mostrarModalCompartir" class="fixed inset-0 bg-gray-600/50 overflow-y-auto h-full w-full z-50">
      <div class="relative top-20 mx-auto p-5 border w-full max-w-md shadow-lg rounded-md bg-white">
        <div class="mt-3">
          <h3 class="text-lg font-medium text-gray-900 mb-4">Compartir Evento</h3>
          
          <div class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Enlace público</label>
              <div class="flex">
                <input
                  :value="enlacePublico"
                  readonly
                  class="flex-1 px-3 py-2 border border-gray-300 rounded-l-md bg-gray-50 text-sm"
                />
                <button
                  @click="copiarEnlace"
                  class="px-3 py-2 bg-blue-600 text-white rounded-r-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 16H6a2 2 0 01-2-2V6a2 2 0 012-2h8a2 2 0 012 2v2m-6 12h8a2 2 0 002-2v-8a2 2 0 00-2-2h-8a2 2 0 00-2 2v8a2 2 0 002 2z"></path>
                  </svg>
                </button>
              </div>
            </div>
            
            <div class="text-center">
              <div class="mb-2">
                <label class="block text-sm font-medium text-gray-700">Código QR</label>
              </div>
              <div id="qr-code" class="flex justify-center"></div>
            </div>
          </div>
          
          <div class="flex justify-end mt-6">
            <button
              @click="cerrarModalCompartir"
              class="px-4 py-2 text-sm font-medium text-gray-700 bg-gray-100 hover:bg-gray-200 rounded-md focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-500"
            >
              Cerrar
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted, watch, nextTick } from 'vue'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Estados reactivos
const loading = ref(false)
const eventos = ref<any[]>([])
const tiposEventos = ref<any[]>([])
const menuAbierto = ref<string | null>(null)

// Estados para compartir
const mostrarModalCompartir = ref(false)
const eventoCompartir = ref<any>(null)

// Filtros
const filtros = reactive({
  search: '',
  tipo_evento: '',
  fecha: ''
})

// Paginación
const paginaActual = ref(1)
const totalPaginas = ref(1)
const totalEventos = ref(0)
const eventosPorPagina = 12

// Computed
const paginasVisibles = computed(() => {
  const paginas = []
  const inicio = Math.max(1, paginaActual.value - 2)
  const fin = Math.min(totalPaginas.value, paginaActual.value + 2)
  
  for (let i = inicio; i <= fin; i++) {
    paginas.push(i)
  }
  
  return paginas
})

const enlacePublico = computed(() => {
  if (!eventoCompartir.value) return ''
  const baseUrl = window.location.origin
  return `${baseUrl}/evento/${eventoCompartir.value.id}`
})

// Watchers
watch(filtros, () => {
  paginaActual.value = 1
  cargarEventos()
}, { deep: true })

// Métodos
const cargarEventos = async () => {
  loading.value = true
  try {
    const query: any = {
      page: paginaActual.value,
      limit: eventosPorPagina
    }
    
    if (filtros.search) query.search = filtros.search
    if (filtros.tipo_evento) query.tipo_evento = filtros.tipo_evento
    if (filtros.fecha) query.fecha = filtros.fecha

    const response: any = await $fetch('/api/eventos', { query })
    
    if (response.success) {
      eventos.value = response.data || []
      totalEventos.value = response.total || 0
      totalPaginas.value = Math.ceil(totalEventos.value / eventosPorPagina)
    }
  } catch (error) {
    console.error('Error al cargar eventos:', error)
  } finally {
    loading.value = false
  }
}

const cargarTiposEventos = async () => {
  try {
    const response: any = await $fetch('/api/evento-tipos', {
      query: { estado: 'ACTIVO' }
    })
    
    if (response.success) {
      tiposEventos.value = response.data || []
    }
  } catch (error) {
    console.error('Error al cargar tipos de eventos:', error)
  }
}

const verAsistencias = (evento: any) => {
  // Navegar a la nueva página de asistencias del evento
  navigateTo(`/asistencias/${evento.id}`)
  menuAbierto.value = null
}

const compartirEvento = async (evento: any) => {
  eventoCompartir.value = evento
  mostrarModalCompartir.value = true
  menuAbierto.value = null
  
  // Generar QR code
  await nextTick()
  await generarQR()
}

const cerrarModalCompartir = () => {
  mostrarModalCompartir.value = false
  eventoCompartir.value = null
  // Limpiar QR code
  const qrContainer = document.getElementById('qr-code')
  if (qrContainer) {
    qrContainer.innerHTML = ''
  }
}

const copiarEnlace = async () => {
  try {
    await navigator.clipboard.writeText(enlacePublico.value)
    // Aquí podrías mostrar una notificación de éxito
    console.log('Enlace copiado al portapapeles')
  } catch (error) {
    console.error('Error al copiar enlace:', error)
  }
}

const generarQR = async () => {
  try {
    // Importar QRCode dinámicamente
    const QRCode = await import('qrcode')
    const qrContainer = document.getElementById('qr-code')
    
    if (qrContainer && enlacePublico.value) {
      qrContainer.innerHTML = ''
      const canvas = document.createElement('canvas')
      await QRCode.toCanvas(canvas, enlacePublico.value, {
        width: 200,
        margin: 2
      })
      qrContainer.appendChild(canvas)
    }
  } catch (error) {
    console.error('Error al generar QR:', error)
  }
}

const toggleMenuEvento = (eventoId: string) => {
  menuAbierto.value = menuAbierto.value === eventoId ? null : eventoId
}

const limpiarFiltros = () => {
  filtros.search = ''
  filtros.tipo_evento = ''
  filtros.fecha = ''
}

const formatearFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const formatearHora = (hora: string) => {
  if (!hora) return ''
  return new Date(`2000-01-01T${hora}`).toLocaleTimeString('es-ES', {
    hour: '2-digit',
    minute: '2-digit'
  })
}

const formatearDatetimeLocal = (datetime: string) => {
  const date = new Date(datetime)
  return date.toISOString().slice(0, 16)
}

// Paginación
const paginaAnterior = () => {
  if (paginaActual.value > 1) {
    paginaActual.value--
    cargarEventos()
  }
}

const paginaSiguiente = () => {
  if (paginaActual.value < totalPaginas.value) {
    paginaActual.value++
    cargarEventos()
  }
}

const irAPagina = (pagina: number) => {
  paginaActual.value = pagina
  cargarEventos()
}

// Cerrar menú al hacer clic fuera
const cerrarMenus = () => {
  menuAbierto.value = null
}

// Cargar datos al montar
onMounted(() => {
  cargarTiposEventos()
  cargarEventos()
  
  // Agregar listener para cerrar menús
  document.addEventListener('click', cerrarMenus)
})

// Limpiar listeners al desmontar
onUnmounted(() => {
  document.removeEventListener('click', cerrarMenus)
})

useHead({
  title: 'Gestión de Eventos'
})
</script>

<style scoped>
.line-clamp-3 {
  display: -webkit-box;
  -webkit-line-clamp: 3;
  line-clamp: 3;
  -webkit-box-orient: vertical;
  overflow: hidden;
}
</style>