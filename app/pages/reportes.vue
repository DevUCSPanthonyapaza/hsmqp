<template>
  <div class="min-h-screen bg-gray-50 p-6">
    <!-- Header -->
    <div class="mb-8">
      <h1 class="text-3xl font-bold text-gray-900 mb-2">📊 Reportes del Sistema</h1>
      <p class="text-gray-600">Genere y visualice reportes financieros y empresariales</p>
    </div>

    <!-- Filtros Generales -->
    <FiltroReportes
      :filtros="filtros"
      :filtros-validos="!!filtrosValidos"
      :loading="loading"
      @actualizar-filtro="actualizarFiltro"
      @establecer-periodo="cambiarPeriodoRapido"
      @limpiar-filtros="limpiarFiltros"
    />

    <!-- Pestañas de Reportes -->
    <div class="bg-white rounded-lg shadow-sm border mb-6">
      <div class="border-b border-gray-200">
        <nav class="-mb-px flex space-x-8 px-6" aria-label="Tabs">
          <button
            v-for="tab in tabs"
            :key="tab.id"
            @click="cambiarTab(tab.id)"
            :class="[
              tabActivo === tab.id
                ? 'border-purple-500 text-purple-600'
                : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300',
              'whitespace-nowrap py-4 px-1 border-b-2 font-medium text-sm flex items-center gap-2'
            ]"
          >
            <span>{{ tab.icon }}</span>
            {{ tab.nombre }}
          </button>
        </nav>
      </div>

      <!-- Contenido de las Pestañas -->
      <div class="p-6">
        <!-- Pestaña Financieros -->
        <div v-if="tabActivo === 'financieros'" class="space-y-4">
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
            <button
              v-for="reporte in reportesFinancieros"
              :key="reporte.id"
              @click="seleccionarReporte(reporte.id)"
              :class="[
                'p-4 border-2 rounded-lg text-left transition-all duration-200',
                reporteSeleccionado === reporte.id
                  ? 'border-purple-500 bg-purple-50 shadow-md'
                  : 'border-gray-200 hover:border-gray-300 hover:shadow-sm'
              ]"
            >
              <div class="flex items-center gap-3 mb-2">
                <div :class="[reporte.colorFondo, 'w-10 h-10 rounded-lg flex items-center justify-center text-lg']">
                  {{ reporte.icono }}
                </div>
                <div>
                  <h3 class="font-medium text-gray-900">{{ reporte.nombre }}</h3>
                  <p class="text-sm text-gray-600">{{ reporte.descripcion }}</p>
                </div>
              </div>
            </button>
          </div>
          
          <div class="flex justify-center">
            <button
              @click="generarReporte"
              :disabled="!reporteSeleccionado || !filtrosValidos || loading"
              class="bg-purple-600 text-white px-8 py-3 rounded-lg hover:bg-purple-700 disabled:opacity-50 disabled:cursor-not-allowed font-medium"
            >
              {{ loading ? 'Generando...' : 'Generar Reporte' }}
            </button>
          </div>
        </div>

        <!-- Pestaña Empresariales -->
        <div v-if="tabActivo === 'empresariales'" class="space-y-4">
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
            <button
              v-for="reporte in reportesEmpresariales"
              :key="reporte.id"
              @click="seleccionarReporte(reporte.id)"
              :class="[
                'p-4 border-2 rounded-lg text-left transition-all duration-200',
                reporteSeleccionado === reporte.id
                  ? 'border-purple-500 bg-purple-50 shadow-md'
                  : 'border-gray-200 hover:border-gray-300 hover:shadow-sm'
              ]"
            >
              <div class="flex items-center gap-3 mb-2">
                <div :class="[reporte.colorFondo, 'w-10 h-10 rounded-lg flex items-center justify-center text-lg']">
                  {{ reporte.icono }}
                </div>
                <div>
                  <h3 class="font-medium text-gray-900">{{ reporte.nombre }}</h3>
                  <p class="text-sm text-gray-600">{{ reporte.descripcion }}</p>
                </div>
              </div>
            </button>
          </div>
          
          <div class="flex justify-center">
            <button
              @click="generarReporte"
              :disabled="!reporteSeleccionado || !filtrosValidos || loading"
              class="bg-purple-600 text-white px-8 py-3 rounded-lg hover:bg-purple-700 disabled:opacity-50 disabled:cursor-not-allowed font-medium"
            >
              {{ loading ? 'Generando...' : 'Generar Reporte' }}
            </button>
          </div>
        </div>

        <!-- Pestaña Administrativos -->
        <div v-if="tabActivo === 'administrativos'" class="space-y-4">
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
            <button
              v-for="reporte in reportesAdministrativos"
              :key="reporte.id"
              @click="seleccionarReporte(reporte.id)"
              :class="[
                'p-4 border-2 rounded-lg text-left transition-all duration-200',
                reporteSeleccionado === reporte.id
                  ? 'border-purple-500 bg-purple-50 shadow-md'
                  : 'border-gray-200 hover:border-gray-300 hover:shadow-sm'
              ]"
            >
              <div class="flex items-center gap-3 mb-2">
                <div :class="[reporte.colorFondo, 'w-10 h-10 rounded-lg flex items-center justify-center text-lg']">
                  {{ reporte.icono }}
                </div>
                <div>
                  <h3 class="font-medium text-gray-900">{{ reporte.nombre }}</h3>
                  <p class="text-sm text-gray-600">{{ reporte.descripcion }}</p>
                </div>
              </div>
            </button>
          </div>
          
          <div class="flex justify-center">
            <button
              @click="generarReporte"
              :disabled="!reporteSeleccionado || !filtrosValidos || loading"
              class="bg-purple-600 text-white px-8 py-3 rounded-lg hover:bg-purple-700 disabled:opacity-50 disabled:cursor-not-allowed font-medium"
            >
              {{ loading ? 'Generando...' : 'Generar Reporte' }}
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Área de Resultados -->
    <div v-if="datosReporte" class="bg-white rounded-lg shadow-sm border">
      <div class="p-6 border-b border-gray-200">
        <div class="flex justify-between items-center">
          <h2 class="text-xl font-semibold text-gray-900">📋 {{ obtenerTituloReporte() }}</h2>
          <button
            @click="limpiarResultados"
            class="text-gray-400 hover:text-gray-600 text-xl"
          >
            ✕
          </button>
        </div>
      </div>
      
      <div class="p-6">
        <!-- Componente específico para cada tipo de reporte -->
        <ResponseVentas v-if="reporteSeleccionado === 'ventas'" :data="datosReporte" />
        <ResponseEgresos v-if="reporteSeleccionado === 'egresos'" :data="datosReporte" />
        
        <!-- Componente genérico para otros reportes -->
        <div v-else-if="datosReporte" class="space-y-6">
          <!-- Totales si existen -->
          <div v-if="datosReporte.totales" class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
            <div
              v-for="(valor, key) in datosReporte.totales"
              :key="String(key)"
              class="bg-gray-50 rounded-lg p-4 text-center"
            >
              <div class="text-2xl font-bold text-gray-900">
                {{ typeof valor === 'number' ? formatearMoneda(valor, filtros.moneda || 'PEN') : valor }}
              </div>
              <div class="text-sm text-gray-600 capitalize">{{ String(key).replace('_', ' ') }}</div>
            </div>
          </div>

          <!-- Tabla de datos si existen -->
          <div v-if="datosReporte.data?.length" class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th
                    v-for="(valor, key) in datosReporte.data[0]"
                    :key="String(key)"
                    class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider"
                  >
                    {{ String(key).replace('_', ' ') }}
                  </th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="(fila, index) in datosReporte.data" :key="index">
                  <td
                    v-for="(valor, key) in fila"
                    :key="String(key)"
                    class="px-6 py-4 whitespace-nowrap text-sm text-gray-900"
                  >
                    {{ typeof valor === 'number' && String(key).includes('monto') ? formatearMoneda(valor, filtros.moneda || 'PEN') : valor }}
                  </td>
                </tr>
              </tbody>
            </table>
          </div>

          <!-- Mensaje si no hay datos -->
          <div v-else class="text-center py-8 text-gray-500">
            📊 No se encontraron datos para los filtros seleccionados
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
//import FiltroReportes from '~/components/reportes/FiltroReportes.vue'
//import ResponseVentas from '~/components/reportes/ResponseVentas.vue'
//import ResponseEgresos from '~/components/reportes/ResponseEgresos.vue'
//
definePageMeta({
  middleware: 'auth'
})

const {
  loading,
  filtros,
  filtrosValidos,
  //obtenerReporteVentas,
  //obtenerReporteEgresos,
  //obtenerReporteFlujo,
  //obtenerReporteMembresia,
  //obtenerReporteClientes,
  //obtenerReporteProductos,
  //obtenerDashboardEmpresarial,
  limpiarFiltros,
  establecerFiltrosPredefinidos,
  formatearMoneda
} = useReportes()

// Estado de la interfaz
const tabActivo = ref('financieros')
const reporteSeleccionado = ref<string | null>(null)
const datosReporte = ref<any>(null)

// Configuración de pestañas
const tabs = [
  { id: 'financieros', nombre: 'Financieros', icon: '💰' },
  { id: 'empresariales', nombre: 'Empresariales', icon: '🏢' },
  { id: 'administrativos', nombre: 'Administrativos', icon: '📋' }
]

// Configuración de reportes por categoría
const reportesFinancieros = [
  {
    id: 'ventas',
    nombre: 'Ventas por Período',
    descripcion: 'Ingresos y estadísticas',
    icono: '📈',
    colorFondo: 'bg-green-100'
  },
  {
    id: 'egresos',
    nombre: 'Egresos por Período',
    descripcion: 'Gastos y pagos',
    icono: '📉',
    colorFondo: 'bg-red-100'
  },
  {
    id: 'flujo',
    nombre: 'Flujo de Caja',
    descripcion: 'Ingresos vs Egresos',
    icono: '💸',
    colorFondo: 'bg-purple-100'
  }
]

const reportesEmpresariales = [
  {
    id: 'clientes',
    nombre: 'Análisis de Clientes',
    descripcion: 'Comportamiento y segmentación',
    icono: '👥',
    colorFondo: 'bg-purple-100'
  },
  {
    id: 'productos',
    nombre: 'Análisis de Productos',
    descripcion: 'Rendimiento y ventas',
    icono: '📦',
    colorFondo: 'bg-purple-100'
  },
  {
    id: 'dashboard',
    nombre: 'Dashboard Empresarial',
    descripcion: 'Vista general del negocio',
    icono: '📊',
    colorFondo: 'bg-purple-100'
  }
]

const reportesAdministrativos = [
  {
    id: 'membresia',
    nombre: 'Reporte de Membresía',
    descripcion: 'Estado de membresías',
    icono: '🎫',
    colorFondo: 'bg-yellow-100'
  }
]

// Métodos
const actualizarFiltro = (campo: string, valor: any) => {
  (filtros.value as any)[campo] = valor
}

const cambiarPeriodoRapido = (periodo: string) => {
  establecerFiltrosPredefinidos(periodo as any)
}

const cambiarTab = (tabId: string) => {
  tabActivo.value = tabId
  reporteSeleccionado.value = null
  datosReporte.value = null
}

const seleccionarReporte = (tipoReporte: string) => {
  reporteSeleccionado.value = tipoReporte
  datosReporte.value = null
}

const generarReporte = async () => {
  if (!reporteSeleccionado.value) {
    alert('Por favor seleccione un tipo de reporte')
    return
  }

  try {
    let resultado
    
    //switch (reporteSeleccionado.value) {
    //  case 'ventas':
    //    resultado = await obtenerReporteVentas()
    //    break
    //  case 'egresos':
    //    resultado = await obtenerReporteEgresos()
    //    break
    //  case 'flujo':
    //    resultado = await obtenerReporteFlujo()
    //    break
    //  case 'clientes':
    //    resultado = await obtenerReporteClientes()
    //    break
    //  case 'productos':
    //    resultado = await obtenerReporteProductos()
    //    break
    //  case 'dashboard':
    //    resultado = await obtenerDashboardEmpresarial()
    //    break
    //  case 'membresia':
    //    resultado = await obtenerReporteMembresia()
    //    break
    //  default:
    //    throw new Error('Tipo de reporte no válido')
    //}

    datosReporte.value = resultado
    
  } catch (error) {
    console.error('Error al generar reporte:', error)
    alert('Error al generar el reporte. Por favor, intente nuevamente.')
  }
}

const limpiarResultados = () => {
  datosReporte.value = null
  reporteSeleccionado.value = null
}

const obtenerTituloReporte = () => {
  const reportes = [...reportesFinancieros, ...reportesEmpresariales, ...reportesAdministrativos]
  const reporte = reportes.find(r => r.id === reporteSeleccionado.value)
  return reporte?.nombre || 'Reporte'
}
</script>