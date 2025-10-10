<template>
  <div class="min-h-screen bg-gray-50">
    <main class="py-6 sm:px-6 lg:px-8">
      <ClientOnly>
        <div class="w-full px-4 py-6 sm:px-0 space-y-6">

          <!-- Filtros Mes/Año -->
          <div class="bg-white shadow rounded-lg p-4 flex items-center justify-between">
            <div class="flex items-center gap-3">
              <div>
                <label class="block text-xs text-gray-500">Mes</label>
                <select v-model="selectedMonth" class="mt-1 border rounded-md px-3 py-2 text-sm">
                  <option v-for="m in 12" :key="m" :value="m">{{ monthName(m) }}</option>
                </select>
              </div>
              <div>
                <label class="block text-xs text-gray-500">Año</label>
                <select v-model="selectedYear" class="mt-1 border rounded-md px-3 py-2 text-sm">
                  <option v-for="y in years" :key="y" :value="y">{{ y }}</option>
                </select>
              </div>
              <button @click="cargarResumen" class="mt-5 inline-flex items-center px-4 py-2 text-sm font-medium rounded-md bg-blue-600 text-white hover:bg-blue-700">
                Actualizar
              </button>
            </div>
            <div class="text-sm text-gray-500">Periodo: {{ monthName(selectedMonth) }} {{ selectedYear }}</div>
          </div>

          <!-- Tarjetas Resumen Mensual -->
          <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
            <div class="bg-white shadow rounded-lg p-4">
              <div class="flex items-center justify-between">
                <div>
                  <p class="text-sm text-gray-500">Ingresos (Mes)</p>
                  <p class="text-2xl font-semibold text-green-600">{{ formatCurrency(resumenVentas.total) }}</p>
                </div>
                <div class="h-10 w-10 rounded-full bg-green-100 flex items-center justify-center">
                  <i class="i-heroicons-banknotes-20-solid text-green-600"></i>
                </div>
              </div>
              <p class="mt-2 text-xs text-gray-400">Cambio vs ant.: {{ formatDelta(deltaVentas) }}</p>
            </div>

            <div class="bg-white shadow rounded-lg p-4">
              <div class="flex items-center justify-between">
                <div>
                  <p class="text-sm text-gray-500">Egresos (Mes)</p>
                  <p class="text-2xl font-semibold text-red-600">{{ formatCurrency(resumenEgresos.total) }}</p>
                </div>
                <div class="h-10 w-10 rounded-full bg-red-100 flex items-center justify-center">
                  <i class="i-heroicons-credit-card-20-solid text-red-600"></i>
                </div>
              </div>
              <p class="mt-2 text-xs text-gray-400">Cambio vs ant.: {{ formatDelta(deltaEgresos) }}</p>
            </div>

            <div class="bg-white shadow rounded-lg p-4">
              <div class="flex items-center justify-between">
                <div>
                  <p class="text-sm text-gray-500">Balance (Mes)</p>
                  <p class="text-2xl font-semibold" :class="balance >= 0 ? 'text-emerald-600' : 'text-red-600'">{{ formatCurrency(balance) }}</p>
                </div>
                <div class="h-10 w-10 rounded-full bg-emerald-100 flex items-center justify-center">
                  <i class="i-heroicons-chart-bar-20-solid text-emerald-600"></i>
                </div>
              </div>
              <p class="mt-2 text-xs text-gray-400">Ingresos - Egresos</p>
            </div>

            <div class="bg-white shadow rounded-lg p-4">
              <div class="flex items-center justify-between">
                <div>
                  <p class="text-sm text-gray-500">Usuarios registrados</p>
                  <p class="text-2xl font-semibold text-purple-600">{{ resumenUsuarios.total }}</p>
                </div>
                <div class="h-10 w-10 rounded-full bg-purple-100 flex items-center justify-center">
                  <i class="i-heroicons-user-group-20-solid text-purple-600"></i>
                </div>
              </div>
              <p class="mt-2 text-xs text-gray-400">Activos: {{ resumenUsuarios.activos }} • Inactivos: {{ resumenUsuarios.inactivos }}</p>
            </div>
          </div>

          <!-- Gráficos de Tendencia -->
          <div class="grid grid-cols-1 lg:grid-cols-2 gap-4">
            <div class="bg-white shadow rounded-lg p-4">
              <h3 class="text-sm font-medium text-gray-700 mb-3">Ingresos por día</h3>
              <LineChart :labels="labelsDias" :datasets="[
                { label: 'Ingresos', data: serieVentas, borderColor: '#16a34a', backgroundColor: 'rgba(22,163,74,0.2)' }
              ]" />
            </div>
            <div class="bg-white shadow rounded-lg p-4">
              <h3 class="text-sm font-medium text-gray-700 mb-3">Egresos por día</h3>
              <LineChart :labels="labelsDias" :datasets="[
                { label: 'Egresos', data: serieEgresos, borderColor: '#dc2626', backgroundColor: 'rgba(220,38,38,0.2)' }
              ]" />
            </div>
          </div>

          <div class="bg-white shadow rounded-lg p-4">
            <h3 class="text-sm font-medium text-gray-700 mb-3">Usuarios registrados por día</h3>
            <BarChart :labels="labelsDias" :datasets="[
              { label: 'Registrados', data: serieUsuariosRegistrados, backgroundColor: '#7c3aed' }
            ]" />
          </div>

        </div>
      </ClientOnly>
    </main>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ middleware: 'auth', ssr: false })

const { user, hasPermission, verifyToken, token } = useAuth()
import LineChart from '~/components/charts/LineChart.vue'
import BarChart from '~/components/charts/BarChart.vue'

// Tipos de respuesta de resumen mensual
interface SerieVentas { fecha: string; total: number }
interface VentasResumenResponse { success: boolean; data?: { total: number; serie: SerieVentas[] } }
interface SerieEgresos { fecha: string; total: number }
interface EgresosResumenResponse { success: boolean; data?: { total: number; serie: SerieEgresos[] } }
interface SerieUsuarios { fecha: string; registrados: number; activos: number }
interface UsuariosResumenResponse { success: boolean; data?: { total: number; activos: number; inactivos: number; serie: SerieUsuarios[] } }

// Filtros de periodo
const today = new Date()
const selectedMonth = ref(today.getMonth() + 1)
const selectedYear = ref(today.getFullYear())
const years = Array.from({ length: 6 }, (_, i) => today.getFullYear() - i)

// Estado de datos
const resumenVentas = reactive<{ total: number; serie: number[] }>({ total: 0, serie: [] })
const resumenEgresos = reactive<{ total: number; serie: number[] }>({ total: 0, serie: [] })
const resumenUsuarios = reactive<{ total: number; activos: number; inactivos: number; serie: number[] }>({ total: 0, activos: 0, inactivos: 0, serie: [] })

const labelsDias = ref<string[]>([])
const serieVentas = ref<number[]>([])
const serieEgresos = ref<number[]>([])
const serieUsuariosRegistrados = ref<number[]>([])

// Deltas vs mes anterior
const deltaVentas = ref<number>(0)
const deltaEgresos = ref<number>(0)

const balance = computed(() => (resumenVentas.total - resumenEgresos.total))

function formatCurrency(n: number) {
  return new Intl.NumberFormat('es-PE', { style: 'currency', currency: 'PEN' }).format(n || 0)
}

function formatDelta(n: number) {
  const sign = n > 0 ? '+' : ''
  return `${sign}${(n * 100).toFixed(1)}%`
}

function monthName(m: number) {
  return new Date(2000, m - 1, 1).toLocaleString('es-PE', { month: 'long' })
}

function diasDelMes(year: number, month: number) {
  const lastDay = new Date(year, month, 0).getDate()
  return Array.from({ length: lastDay }, (_, i) => String(i + 1).padStart(2, '0'))
}

async function cargarResumen() {
  const y = selectedYear.value
  const m = selectedMonth.value
  const dias = diasDelMes(y, m)
  labelsDias.value = dias.map(d => `${String(d).padStart(2, '0')}`)

  // Ventas
  const ventasResp = await $fetch<VentasResumenResponse>('/api/ventas/resumen-mensual', { query: { year: y, month: m } })
  const ventasSerie: SerieVentas[] = ventasResp?.data?.serie || []
  resumenVentas.total = Number(ventasResp?.data?.total || 0)
  serieVentas.value = dias.map(d => Number(ventasSerie.find(s => s.fecha.endsWith(`-${d}`))?.total || 0))

  // Egresos
  const egresosResp = await $fetch<EgresosResumenResponse>('/api/egresos/resumen-mensual', { query: { year: y, month: m } })
  const egresosSerie: SerieEgresos[] = egresosResp?.data?.serie || []
  resumenEgresos.total = Number(egresosResp?.data?.total || 0)
  serieEgresos.value = dias.map(d => Number(egresosSerie.find(s => s.fecha.endsWith(`-${d}`))?.total || 0))

  // Usuarios
  const usuariosResp = await $fetch<UsuariosResumenResponse>('/api/colegiados/resumen-mensual', { query: { year: y, month: m } })
  const usuariosSerie: SerieUsuarios[] = usuariosResp?.data?.serie || []
  resumenUsuarios.total = Number(usuariosResp?.data?.total || 0)
  resumenUsuarios.activos = Number(usuariosResp?.data?.activos || 0)
  resumenUsuarios.inactivos = Number(usuariosResp?.data?.inactivos || 0)
  serieUsuariosRegistrados.value = dias.map(d => Number(usuariosSerie.find(s => s.fecha.endsWith(`-${d}`))?.registrados || 0))

  // Calcular delta contra mes anterior (simple: (actual - anterior)/anterior)
  const prevMonth = m === 1 ? 12 : m - 1
  const prevYear = m === 1 ? y - 1 : y
  const prevVentas = await $fetch<VentasResumenResponse>('/api/ventas/resumen-mensual', { query: { year: prevYear, month: prevMonth } })
  const prevEgresos = await $fetch<EgresosResumenResponse>('/api/egresos/resumen-mensual', { query: { year: prevYear, month: prevMonth } })
  const pv = Number(prevVentas?.data?.total || 0)
  const pe = Number(prevEgresos?.data?.total || 0)
  deltaVentas.value = pv === 0 ? 0 : (resumenVentas.total - pv) / pv
  deltaEgresos.value = pe === 0 ? 0 : (resumenEgresos.total - pe) / pe
}

watch([selectedMonth, selectedYear], () => cargarResumen())

onMounted(async () => {
  if (token.value && !user.value) await verifyToken()
  await cargarResumen()
})
</script>