<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Barra superior de acciones -->
    <header class="bg-transparent">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4 flex items-center justify-between">
        <div class="flex items-center gap-3">
          <button class="px-4 py-2 bg-white rounded-full shadow-sm border border-gray-200 text-gray-700 flex items-center gap-2 hover:bg-gray-100">
            <i class="i-heroicons-funnel"></i>
            <span>Filter</span>
          </button>
          <div class="px-3 py-2 bg-white rounded-full shadow-sm border border-gray-200 text-gray-700 flex items-center gap-2">
            <i class="i-heroicons-calendar"></i>
            <select v-model="mes" class="bg-transparent outline-none">
              <option v-for="m in 12" :key="m" :value="m">{{ nombreMes(m) }}</option>
            </select>
            <select v-model="anio" class="bg-transparent outline-none">
              <option v-for="y in aniosDisponibles" :key="y" :value="y">{{ y }}</option>
            </select>
          </div>
        <!---
        <button @click="descargarDatos" class="px-4 py-2 bg-white rounded-full shadow-sm border border-gray-200 text-gray-700 flex items-center gap-2 hover:bg-gray-100">
          <i class="i-heroicons-arrow-down-tray"></i>
          <span>Download Data</span>
        </button>
        -->
        </div>

        <!--
          <div class="flex items-center gap-3">
            <button class="px-3 py-2 bg-white rounded-full shadow-sm border border-gray-200 text-gray-700 hover:bg-gray-100" title="Buscar">
              <i class="i-heroicons-magnifying-glass"></i>
            </button>
            <button class="px-3 py-2 bg-white rounded-full shadow-sm border border-gray-200 text-gray-700 hover:bg-gray-100" title="Soporte">
              <i class="i-heroicons-lifebuoy"></i>
            </button>
            <button class="px-3 py-2 bg-white rounded-full shadow-sm border border-gray-200 text-gray-700 hover:bg-gray-100" title="Layout">
              <i class="i-heroicons-rectangle-group"></i>
            </button>
          </div>
        -->
      </div>
    </header>

    <!-- Contenido -->
    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pb-10">
      <ClientOnly>
        <div class="grid grid-cols-1 xl:grid-cols-4 gap-6">
          <!-- Bloque grande: actividad mensual, reporte 6 meses, información de usuario, tendencia e héroe (Resumen del día) -->
          <div class="xl:col-span-3 grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Card: Actividad mensual (línea doble) -->
            <div class="bg-white rounded-xl shadow-sm p-4">
              <div class="flex items-start justify-between mb-4">
                <div>
                  <h3 class="text-gray-900 font-semibold">Actividad mensual</h3>
                  <p class="text-xs text-gray-500">Ingresos y egresos diarios</p>
                </div>
                <button class="text-xs text-blue-600">Reporte</button>
              </div>
              <LineChart
                :labels="labelsDias"
                :datasets="[
                  { label: 'Ingresos', data: serieVentas, borderColor: '#2563eb', backgroundColor: 'rgba(37,99,235,0.1)' },
                  { label: 'Egresos', data: serieEgresos, borderColor: '#7c3aed', backgroundColor: 'rgba(124,58,237,0.1)' }
                ]"
                :options="lineOptionsLight"
              />
              <div class="mt-4 flex items-center gap-3">
                <span class="text-xs px-2 py-1 rounded-full bg-blue-100 text-blue-700">{{ diasConIngresos }} días con ingresos</span>
                <span class="text-xs px-2 py-1 rounded-full bg-violet-100 text-violet-700">{{ diasConEgresos }} días con egresos</span>
              </div>
            </div>

            <!-- Reporte financiero 6 meses -->
            <div class="bg-white rounded-xl shadow-sm p-4">
              <div class="flex items-center justify-between mb-4">
                <h3 class="text-gray-900 font-semibold">Reporte financiero 6 meses</h3>
                <button class="text-xs text-blue-600">Ver detalles</button>
              </div>
              <BarChart :labels="labelsMeses6" :datasets="[
                { label: 'Ingresos', data: serieVentas6, backgroundColor: 'rgba(59,130,246,0.7)' },
                { label: 'Egresos', data: serieEgresos6, backgroundColor: 'rgba(124,58,237,0.7)' }
              ]" />
            </div>

            <!-- Información de usuario -->
            <div class="bg-white rounded-xl shadow-sm p-4">
              <div class="flex items-center justify-between mb-4">
                <h3 class="text-gray-900 font-semibold">Información de usuario</h3>
                <button class="text-xs text-blue-600">Ver detalles</button>
              </div>
              <div class="flex items-center gap-4">
                <img v-if="user?.pic_user" :src="user.pic_user" class="h-12 w-12 rounded-full object-cover" />
                <div>
                  <p class="text-gray-900 font-medium">{{ user?.name }}</p>
                  <p class="text-xs text-gray-500">{{ user?.email }}</p>
                </div>
              </div>
              <div class="grid grid-cols-2 gap-4 mt-6 text-sm">
                <div>
                  <p class="text-gray-500">Ingresos del mes</p>
                  <p class="font-semibold text-blue-600">{{ formatCurrency(resumenVentas.total) }}</p>
                </div>
                <div>
                  <p class="text-gray-500">Egresos del mes</p>
                  <p class="font-semibold text-violet-600">{{ formatCurrency(resumenEgresos.total) }}</p>
                </div>
                <div>
                  <p class="text-gray-500">Usuarios nuevos</p>
                  <p class="font-semibold text-emerald-600">{{ resumenUsuarios.nuevos }}</p>
                </div>
                <div>
                  <p class="text-gray-500">Activos</p>
                  <p class="font-semibold text-purple-600">{{ resumenUsuarios.activos }}</p>
                </div>
              </div>
            </div>

            <!-- Tendencia ingresos -->
            <div class="bg-white rounded-xl shadow-sm p-4">
              <div class="flex items-start justify-between mb-4">
                <div>
                  <h3 class="text-gray-900 font-semibold">Tendencia ingresos</h3>
                  <p class="text-xs text-gray-500">Variación semanal</p>
                </div>
                <div class="text-right">
                  <p class="text-2xl font-bold text-blue-600">{{ porcentajeCrecimientoIngresos }}%</p>
                  <p class="text-[11px] text-green-600">{{ deltaVentas >= 0 ? '+' : '' }}{{ formatPorcentaje(deltaVentas) }} vs mes anterior</p>
                </div>
              </div>
              <LineChart
                :labels="labelsDias"
                :datasets="[
                  { label: 'Ingresos', data: serieVentas, borderColor: '#0ea5e9', backgroundColor: 'rgba(14,165,233,0.1)' }
                ]"
                :options="sparkOptions"
              />
            </div>

            <!-- Hero: Resumen del día ocupa dos columnas en md+ -->
            <div class="md:col-span-2">
              <div class="rounded-xl p-6 text-white relative overflow-hidden" :class="gradientHero">
                <div class="absolute inset-0 opacity-20 pointer-events-none" style="background-image: radial-gradient(circle at 20% 20%, rgba(255,255,255,.5), transparent 40%), radial-gradient(circle at 80% 10%, rgba(255,255,255,.4), transparent 40%)"></div>
                <div class="relative z-10">
                  <div class="flex items-center justify-between">
                    <span class="px-3 py-1 bg-white/20 rounded-full text-xs">Hoy</span>
                    <span class="text-sm opacity-90">{{ nombreMes(mes) }} {{ anio }}</span>
                  </div>
                  <h3 class="mt-5 text-2xl font-bold">Resumen del día</h3>
                  <p class="mt-2 text-sm opacity-90">Ingresos {{ formatCurrency(resumenVentas.total) }} • Egresos {{ formatCurrency(resumenEgresos.total) }}</p>
                  <div class="mt-6 h-2 rounded-full bg-white/20">
                    <div class="h-2 rounded-full bg-white" :style="{ width: progresoPorcentaje(resumenVentas.total, resumenEgresos.total) + '%' }"></div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Bloque pequeño (sidebar): progreso y nuevos hermanos -->
          <aside class="xl:col-span-1 grid grid-cols-1 gap-6">
            <div class="bg-white rounded-xl shadow-sm p-4">
              <h3 class="text-gray-900 font-semibold">Progreso</h3>
              <div class="mt-4 space-y-4">
                <div class="flex items-center gap-3">
                  <i class="i-heroicons-calendar text-blue-600"></i>
                  <div class="flex-1">
                    <p class="text-sm text-gray-700">Mejor día de ingresos</p>
                    <div class="h-2 bg-blue-100 rounded-full mt-2">
                      <div class="h-2 bg-blue-600 rounded-full" :style="{ width: mejorDiaIngresos.porcentaje + '%' }"></div>
                    </div>
                    <p class="text-xs text-gray-500 mt-1">{{ mejorDiaIngresos.etiqueta }} • {{ formatCurrency(mejorDiaIngresos.monto) }}</p>
                  </div>
                </div>
                <div class="flex items-center gap-3">
                  <i class="i-heroicons-calendar text-violet-600"></i>
                  <div class="flex-1">
                    <p class="text-sm text-gray-700">Peor día de egresos</p>
                    <div class="h-2 bg-violet-100 rounded-full mt-2">
                      <div class="h-2 bg-violet-600 rounded-full" :style="{ width: peorDiaEgresos.porcentaje + '%' }"></div>
                    </div>
                    <p class="text-xs text-gray-500 mt-1">{{ peorDiaEgresos.etiqueta }} • {{ formatCurrency(peorDiaEgresos.monto) }}</p>
                  </div>
                </div>
              </div>
            </div>

            <!-- Nuevos hermanos -->
            <div class="bg-white rounded-xl shadow-sm p-4">
              <div class="flex items-center justify-between mb-4">
                <h3 class="text-gray-900 font-semibold">Nuevos hermanos</h3>
                <button class="text-xs text-blue-600">Ver detalles</button>
              </div>
              <ul class="space-y-4">
                <li v-for="c in colegiadosRecientes" :key="c.id" class="flex items-center justify-between">
                  <div class="flex items-center gap-3">
                    <img :src="c.pic_user || 'https://i.pravatar.cc/5'+ (Math.floor(Math.random() * 9) + 1)" class="h-9 w-9 rounded-full object-cover" />
                    <div>
                      <p class="text-sm text-gray-900">{{ c.nombres }} {{ c.apellidos }}</p>
                      <p class="text-xs text-gray-500">{{ c.email }}</p>
                    </div>
                  </div>
                  <span class="text-xs px-2 py-1 rounded-full" :class="c.active ? 'bg-emerald-100 text-emerald-700' : 'bg-gray-100 text-gray-600'">{{ c.active ? 'Activo' : 'Inactivo' }}</span>
                </li>
              </ul>
            </div>
          </aside>

          <!-- Bloque inferior eliminado: contenido reubicado en el bloque grande y sidebar -->
        </div>
      </ClientOnly>
    </main>
  </div>
</template>

<script setup lang="ts">
definePageMeta({ middleware: 'auth', ssr: false })

import LineChart from '~/components/charts/LineChart.vue'
import BarChart from '~/components/charts/BarChart.vue'
const { user } = useAuth()

// Filtros de fecha
const hoy = new Date()
const mes = ref(hoy.getMonth() + 1)
const anio = ref(hoy.getFullYear())
const aniosDisponibles = Array.from({ length: 5 }, (_, i) => anio.value - i)

// Datos de resumen
const resumenVentas = reactive({ total: 0, series: [] as number[] })
const resumenEgresos = reactive({ total: 0, series: [] as number[] })
const resumenUsuarios = reactive({ total: 0, activos: 0, inactivos: 0, nuevos: 0, seriesRegistrados: [] as number[] })

// Series diarias
const labelsDias = ref<string[]>([])
const serieVentas = ref<number[]>([])
const serieEgresos = ref<number[]>([])
const serieUsuariosRegistrados = ref<number[]>([])

// 6 meses
const labelsMeses6 = ref<string[]>([])
const serieVentas6 = ref<number[]>([])
const serieEgresos6 = ref<number[]>([])

// Recientes
const colegiadosRecientes = ref<any[]>([])

// Deltas
const deltaVentas = ref(0)
const deltaEgresos = ref(0)

// Opciones charts
const lineOptionsLight = {
  responsive: true,
  plugins: { legend: { display: true } },
  scales: { y: { beginAtZero: true, grid: { color: '#f3f4f6' } }, x: { grid: { display: false } } }
}
const sparkOptions = {
  responsive: true,
  plugins: { legend: { display: false }, tooltip: { enabled: true } },
  scales: { y: { display: false }, x: { display: false } }
}

// Estilo
const gradientHero = computed(() => 'bg-gradient-to-br from-blue-500 via-indigo-500 to-indigo-600')

// Utilitarios
const nombreMes = (m: number) => new Date(2024, m - 1, 1).toLocaleString('es-PE', { month: 'short' }).replace('.', '')
const formatoMesCompleto = (m: number, a: number) => new Date(a, m - 1, 1).toLocaleString('es-PE', { month: 'long', year: 'numeric' })
const formatCurrency = (n: number) => new Intl.NumberFormat('es-PE', { style: 'currency', currency: 'PEN' }).format(n || 0)
const formatPorcentaje = (n: number) => `${Math.abs(n * 100).toFixed(2)}%`

// Cargas
const cargarResumenMensual = async () => {
  const [rvRes, reRes, ruRes] = await Promise.all([
    $fetch(`/api/ventas/resumen-mensual`, { query: { year: anio.value, month: mes.value } }),
    $fetch(`/api/egresos/resumen-mensual`, { query: { year: anio.value, month: mes.value } }),
    $fetch(`/api/colegiados/resumen-mensual`, { query: { year: anio.value, month: mes.value } })
  ])

  // Normalizar respuestas según contrato real
  const rv = (rvRes as any)?.data || { total: 0, serie: [] }
  const re = (reRes as any)?.data || { total: 0, serie: [] }
  const ru = (ruRes as any)?.data || { total: 0, activos: 0, inactivos: 0, serie: [] }

  // Ventas
  resumenVentas.total = Number(rv.total || 0)
  resumenVentas.series = (rv.serie || []).map((d: any) => Number(d.total || 0))
  // Egresos
  resumenEgresos.total = Number(re.total || 0)
  resumenEgresos.series = (re.serie || []).map((d: any) => Number(d.total || 0))
  // Usuarios (colegiados)
  resumenUsuarios.total = Number(ru.total || 0)
  resumenUsuarios.activos = Number(ru.activos || 0)
  resumenUsuarios.inactivos = Number(ru.inactivos || 0)
  const serieRegistrados = (ru.serie || []).map((d: any) => Number(d.registrados || 0))
  resumenUsuarios.nuevos = serieRegistrados.reduce((a: number, b: number) => a + b, 0)
  resumenUsuarios.seriesRegistrados = serieRegistrados

  // Labels y series
  const dias = (rv.serie || []).length || new Date(anio.value, mes.value, 0).getDate()
  labelsDias.value = Array.from({ length: dias }, (_, i) => `${i + 1}`)
  serieVentas.value = [...resumenVentas.series]
  serieEgresos.value = [...resumenEgresos.series]
  serieUsuariosRegistrados.value = [...resumenUsuarios.seriesRegistrados]

  // Deltas contra mes anterior
  const prevMonth = mes.value === 1 ? 12 : mes.value - 1
  const prevYear = mes.value === 1 ? anio.value - 1 : anio.value
  const [rvPrevRes, rePrevRes] = await Promise.all([
    $fetch(`/api/ventas/resumen-mensual`, { query: { year: prevYear, month: prevMonth } }),
    $fetch(`/api/egresos/resumen-mensual`, { query: { year: prevYear, month: prevMonth } })
  ])
  const rvPrev = (rvPrevRes as any)?.data || { total: 0 }
  const rePrev = (rePrevRes as any)?.data || { total: 0 }
  deltaVentas.value = rvPrev.total ? (resumenVentas.total - Number(rvPrev.total)) / Number(rvPrev.total) : 0
  deltaEgresos.value = rePrev.total ? (resumenEgresos.total - Number(rePrev.total)) / Number(rePrev.total) : 0
}

const cargarUltimosMeses = async () => {
  const mesesLabels: string[] = []
  const ventas: number[] = []
  const egresos: number[] = []
  let m = mes.value
  let a = anio.value
  for (let i = 5; i >= 0; i--) {
    const mm = m - i
    let targetM = mm
    let targetY = a
    if (mm <= 0) { targetM = 12 + mm; targetY = a - 1 }
    mesesLabels.push(nombreMes(targetM))
    const [rvRes, reRes] = await Promise.all([
      $fetch(`/api/ventas/resumen-mensual`, { query: { year: targetY, month: targetM } }),
      $fetch(`/api/egresos/resumen-mensual`, { query: { year: targetY, month: targetM } })
    ])
    const rv = (rvRes as any)?.data || { total: 0 }
    const re = (reRes as any)?.data || { total: 0 }
    ventas.push(Number(rv.total || 0))
    egresos.push(Number(re.total || 0))
  }
  labelsMeses6.value = mesesLabels
  serieVentas6.value = ventas
  serieEgresos6.value = egresos
}

type RecientesResponse = { success: boolean; data: any[] } | { success: boolean; message: string }
const cargarRecientes = async () => {
  const res = await $fetch<RecientesResponse>(`/api/colegiados/recientes`, { query: { limit: 6 } })
  colegiadosRecientes.value = ('data' in res) ? (res.data || []) : []
}

// KPIs auxiliares
const diasConIngresos = computed(() => (serieVentas.value || []).filter(v => v > 0).length)
const diasConEgresos = computed(() => (serieEgresos.value || []).filter(v => v > 0).length)
const porcentajeCrecimientoIngresos = computed(() => (deltaVentas.value * 100).toFixed(2))

const mejorDiaIngresos = computed(() => {
  const max = Math.max(...(serieVentas.value || [0]))
  const idx = (serieVentas.value || []).indexOf(max)
  const etiqueta = `${idx + 1} ${nombreMes(mes.value)}`
  const porcentaje = resumenVentas.total ? Math.round((max / resumenVentas.total) * 100) : 0
  return { monto: max, etiqueta, porcentaje }
})

const peorDiaEgresos = computed(() => {
  const max = Math.max(...(serieEgresos.value || [0]))
  const idx = (serieEgresos.value || []).indexOf(max)
  const etiqueta = `${idx + 1} ${nombreMes(mes.value)}`
  const porcentaje = resumenEgresos.total ? Math.round((max / resumenEgresos.total) * 100) : 0
  return { monto: max, etiqueta, porcentaje }
})

const progresoPorcentaje = (ing: number, egr: number) => {
  const total = ing + egr
  if (!total) return 0
  return Math.min(100, Math.round((ing / total) * 100))
}

const descargarDatos = () => {
  const payload = {
    periodo: formatoMesCompleto(mes.value, anio.value),
    ventas: resumenVentas,
    egresos: resumenEgresos,
    usuarios: resumenUsuarios,
    ultimos6Meses: { labels: labelsMeses6.value, ventas: serieVentas6.value, egresos: serieEgresos6.value }
  }
  const blob = new Blob([JSON.stringify(payload, null, 2)], { type: 'application/json' })
  const url = URL.createObjectURL(blob)
  const a = document.createElement('a')
  a.href = url
  a.download = `dashboard-${anio.value}-${mes.value}.json`
  a.click()
  URL.revokeObjectURL(url)
}

// Reacciones
watch([mes, anio], async () => { await cargarResumenMensual(); await cargarUltimosMeses() })

onMounted(async () => {
  await cargarResumenMensual()
  await cargarUltimosMeses()
  await cargarRecientes()
})
</script>

<style scoped>
.rounded-3xl { border-radius: 1.5rem; }
</style>