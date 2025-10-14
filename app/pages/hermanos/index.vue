<template>
  <div class="p-6 bg-gray-50 min-h-screen">
    <!-- Header -->
    <header class="flex items-center justify-between mb-6">
      <div class="flex items-center gap-3">
        <h1 class="text-xl font-bold">Resúmen General</h1>
      </div>
    </header>
    <!-- Quick stats -->
    <section class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-6 gap-4 mb-6">
      <div class="bg-white p-4 rounded-lg border shadow-sm">
        <div class="text-sm text-gray-600">TOTAL HERMANOS</div>
        <div class="text-2xl font-bold">{{ stats.total ?? '—' }}</div>
      </div>
      <div class="bg-white p-4 rounded-lg border shadow-sm flex items-center justify-between">
        <div>
          <div class="text-sm text-gray-600">ACTIVOS</div>
          <div class="text-2xl font-bold">{{ stats.activos ?? '—' }}</div>
        </div>
        <div class="text-xl">🟢</div>
      </div>
    <div class="bg-white p-4 rounded-lg border shadow-sm flex items-center gap-3">
        <div class="text-3xl">📅</div>
        <div>
          <div class="text-sm text-gray-600">Cumpleaños esta semana</div>
          <div class="text-lg font-semibold">{{ stats.cumple_semana ?? '—' }}</div>
        </div>
      </div>
    </section>

   <!-- Versión responsive optimizada -->
<section class="mb-6">
  <div class="flex flex-col lg:flex-row gap-4 items-stretch lg:items-center">
    
    <!-- Contenedor principal de búsqueda -->
    <div class="flex-1 w-full">
      <div class="bg-white border rounded-lg px-4 py-3 flex items-center gap-3 w-full shadow-sm hover:shadow-md transition-shadow">
        <span class="text-gray-500 flex-shrink-0">🔍</span>
        <input
          v-model="query"
          @input="onInput"
          placeholder="Buscar por código, DNI, nombre, apellido o cuadrilla..."
          class="flex-1 bg-transparent outline-none w-full text-base placeholder-gray-400"
        />
        <button 
          @click="toggleAdvanced" 
          class="text-gray-500 hover:text-purple-600 transition-colors flex-shrink-0 hover:bg-purple-50 p-1 rounded"
          title="Búsqueda avanzada"
        >
          🞁
        </button>
      </div>
    </div>

    <!-- Filtros - Se adaptan según tamaño -->
    <div class="flex flex-wrap gap-2 justify-start lg:justify-end items-center">
      <button
        v-for="f in filtersList"
        :key="f.key"
        @click="selectFilter(f.key)"
        :class="['px-4 py-2 rounded-full border cursor-pointer transition-all text-sm font-medium whitespace-nowrap flex-shrink-0 hover:scale-105', selectedFilter === f.key ? 'bg-purple-600 text-white border-purple-600 shadow-md' : 'bg-white text-gray-700 border-gray-300 hover:border-purple-300 hover:bg-purple-50']"
      >
        {{ f.label }}
      </button>
    </div>
    
  </div>
</section>


    <!-- Results -->
    <section>
      <div class="mb-2 text-sm text-gray-700">👥 RESULTADOS ({{ filtered.length }} hermanos encontrados)</div>

      <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
        <article
          v-for="h in pagedResults"
          :key="h.id"
          class="bg-white p-4 rounded-lg border shadow-sm cursor-pointer hover:shadow-lg transition-transform transform hover:-translate-y-1"
          @click="openModal(h)"
        >
          <div class="flex gap-4">
            <div class="w-24 h-32 bg-gray-100 rounded overflow-hidden flex items-center justify-center">
              <template v-if="h.foto">
                <img :src="h.foto" class="w-full h-full object-cover" />
              </template>
              <template v-else>
                <span class="text-gray-400 text-sm">No foto</span>
              </template>
            </div>

            <div class="flex-1">
              <div class="flex items-start justify-between">
                <div class="text-sm text-gray-600">
                  <div class="flex items-center gap-2">
                    <span class="font-mono text-xs">{{ h.codigo }}</span>
                   
                  </div>
                </div>
                <div :class="['text-xs font-semibold px-2 py-1 rounded border', statusClass(h.estado)]">
                  {{ h.estado }}
                </div>
              </div>

              <div class="mt-2 font-bold text-lg">{{ h.nombre }}</div>
              <div class="text-sm text-gray-600 mt-1">DNI: {{ h.dni }} • {{ h.telefono }}</div>
              <div class="text-sm text-gray-600 mt-1">CONTACTO: {{ h.contactoEmergencia || '—' }}</div>

              <div class="mt-3 flex items-center gap-2 text-sm">
                <div v-for="(s, idx) in h.sacramentos" :key="idx" class="px-2 py-1 rounded text-white text-xs" :class="s === true ? 'bg-green-500' : s === false ? 'bg-red-500' : 'bg-gray-300'">
                  {{ s === true ? '✅' : s === false ? '❌' : '—' }}
                </div>
                <div class="ml-auto text-xs text-gray-500">Última: {{ h.ultimaActividad }}</div>
              </div>
            </div>
          </div>
        </article>
      </div>

      <!-- Pagination -->
      <div class="mt-6 flex items-center justify-between">
        <div class="text-sm text-gray-600">
          Mostrando {{ startIndex + 1 }} - {{ Math.min(endIndex, filtered.length) }} de {{ filtered.length }}
        </div>
        <div class="flex items-center gap-2">
          <button @click="prevPage" :disabled="page === 1" class="px-3 py-1 border rounded disabled:opacity-50">Anterior</button>
          <button @click="nextPage" :disabled="page === totalPages" class="px-3 py-1 border rounded disabled:opacity-50">Siguiente</button>
        </div>
      </div>
    </section>

    <!-- Modal: Replaced by HermanoModal component -->
    <HermanoModal v-model:open="showModal" :hermanoData="activeItem" @close="closeModal" />
  </div>
</template>

<script setup lang="ts">
definePageMeta({ middleware: 'auth' })

type Estado = string

interface Hermano {
  id: number
  codigo: string
  nombre: string
  apellidos?: string
  dni: string
  telefono?: string
  contactoEmergencia?: { nombre?: string; telefono?: string; parentesco?: string; direccion?: string } | string
  estado?: Estado
  sacramentos: (boolean | null)[]
  ultimaActividad?: string
  fechaNacimiento?: string
  foto?: string | null
  cuadrilla?: string
}

import { ref, computed, watch, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { useHermanosApi } from '~/composables/useHermanosApi'
import HermanoModal from '~/components/HermanoModal.vue'

const query = ref('')
const page = ref(1)
const perPage = ref(6)
const selectedFilter = ref<string>('todos')
const showModal = ref(false)
const activeItem = ref<Partial<Hermano>>({})
const route = useRoute()

// Mock demo data for previewing the modal via URL
const demoHermano = {
  id: 9999,
  codigo: 'HSM-12121212-A',
  nombre: 'Juan Pérez García',
  dni: '12121212',
  telefono: '+51 999 888 777',
  email: 'juan.perez@email.com',
  direccion: 'Av. Ejemplo 123, Arequipa',
  estado: 'ACTIVO',
  cuadrilla: 'CDR-15',
  fechaNacimiento: '1980-03-15',
  contactoEmergencia: { nombre: 'María Pérez', telefono: '+51 999 888 666', parentesco: 'Esposa', direccion: 'Misma del hermano' },
  informacionReligiosa: { bautizo: true, comunion: true, confirmacion: true, parroquia: 'San Agustín', grupos: 'Coro Parroquial', fechaIngreso: '2015-03-15' },
  historial: [
    { fecha: '2024-10-15', estado: 'ACTIVO', descripcion: 'Participó en Procesión Virgen del Rosario' },
    { fecha: '2024-09-28', estado: 'ACTIVO', description: 'Asistió a Asamblea General Mensual', descripcion: 'Asistió a Asamblea General Mensual' },
    { fecha: '2024-09-15', estado: 'PENDIENTE', descripcion: 'Pagó cuota parcial - Pendiente saldo' }
  ],
  observaciones: 'Hermano puntual en actividades. Buen desempeño en cuadrilla. Último pago pendiente de completar.'
}

const hermanosData = ref<any[]>([])
const totalResults = ref(0)
const loading = ref(false)
const api: any = useHermanosApi()

const stats = ref<any>({})

const fetchStats = async () => {
  const res = await api.getStats()
  if (res && res.success) {
    stats.value = res.data || {}
  } else {
    stats.value = {}
  }
}

const fetchPage = async () => {
  loading.value = true
  const res = await api.search({ q: query.value, estado: selectedFilter.value, page: page.value, limit: perPage.value })
  if (res && res.success) {
    hermanosData.value = res.data || []
    totalResults.value = res.total || 0
  }
  loading.value = false
}

// inicial
onMounted(() => {
  fetchStats(); fetchPage()

  // If URL contains ?preview=hermano or ?hid=demo open the modal with demo data
  const q = String(route.query.preview || route.query.hid || '')
  if (q === 'hermano' || q === 'demo' || q === 'demo-1') {
    activeItem.value = demoHermano
    showModal.value = true
  }
})

// re-fetch on query/filter/page changes (debounced input handled already)
watch([query, selectedFilter, page], () => {
  fetchPage()
})

const filtersList = [
  { key: 'todos', label: 'Todos' },
  { key: 'ACTIVO', label: 'Activos' },
  { key: 'ASPIRANTE', label: 'Aspirantes' },
  { key: 'por_cuadrilla_banda', label: 'CDR Banda' },
  { key: 'por_cuadrilla_cargadores', label: 'CDR Cargadores' }
]

const filtered = computed(() => hermanosData.value)
const totalPages = computed(() => Math.max(1, Math.ceil((totalResults.value || filtered.value.length) / perPage.value)))
const startIndex = computed(() => (page.value - 1) * perPage.value)
const endIndex = computed(() => startIndex.value + perPage.value)
const pagedResults = computed(() => filtered.value)

let debounceTimer: any = null
const onInput = () => {
  clearTimeout(debounceTimer)
  debounceTimer = setTimeout(() => { page.value = 1; fetchPage() }, 300)
}

const selectFilter = (k: string) => {
  selectedFilter.value = k
  page.value = 1
}

const prevPage = () => { if (page.value > 1) { page.value--; /*fetchPage()*/ } }
const nextPage = () => { if (page.value < totalPages.value) { page.value++; /*fetchPage()*/ } }

const statusClass = (s: Estado | string) => {
  switch (s) {
    case 'ACTIVO': return 'bg-green-100 text-green-800 border-green-300'
    case 'MOROSO': return 'bg-red-100 text-red-800 border-red-300'
    case 'PENDIENTE': return 'bg-yellow-100 text-yellow-800 border-yellow-300'
    case 'ASPIRANTE': return 'bg-orange-100 text-orange-800 border-orange-300'
    default: return 'bg-blue-100 text-blue-800 border-blue-300'
  }
}

const openModal = async (h: any) => {
  // pedir detalle al servidor
  loading.value = true
  const res = await api.getById(String(h.id))
  loading.value = false
  if (res && res.success) {
    activeItem.value = res.data
    showModal.value = true
  } else {
    // fallback local
    activeItem.value = h
    showModal.value = true
  }
}

const closeModal = () => { showModal.value = false; activeItem.value = {} }

const toggleAdvanced = () => { /* placeholder */ }
</script>

<style scoped>
.fotocheck-card {
  transition: transform 0.15s ease, box-shadow 0.15s ease;
}
.fotocheck-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 10px 20px rgba(0,0,0,0.06);
}
</style>