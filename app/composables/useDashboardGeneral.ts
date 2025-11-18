import { ref, reactive } from 'vue'

// Interfaces para los tipos de datos
interface DashboardStats {
  totalHermanos: number
  nuevosEsteMes: number
  fondosTotales: number
  pendientes: number
  proximoEvento: {
    nombre: string
    diasRestantes: number
  }
}

interface EstadoHermano {
  label: string
  count: number
  percentage: number
  borderColor?: string
  bgColor?: string
  textColor?: string
}

interface ActividadReciente {
  id: number
  descripcion: string
  hora: string
  usuario: string
  color: string
}

interface AprobacionPendiente {
  id: number
  tipo: string
  detalles: string
}

interface AlertaCritica {
  id: number
  icono: string
  mensaje: string
}

interface AccionRapida {
  id: number
  icono: string
  label: string
}

interface HermanoStats {
  total: number
  nuevosEsteMes: number
  conDeuda: number
  activos: number
}

interface Hermano {
  colegiado_id: number
  nombres: string
  apellidos: string
  email: string
  dni: string
  estado: string
  estadoClase: string
  cuadrilla: string
  ultimo_pago: string
  iniciales: string
  deuda_acumulada?: number
}

interface Pagination {
  page: number
  limit: number
  total: number
}

interface TesoreriaStats {
  ingresosMes: number
  egresosMes: number
  balance: number
  deudasPendientes: number
  maxValor: number
}

interface FlujoCaja {
  mes: string
  ingresos: number
  egresos: number
}

interface Transaccion {
  id: number
  tipo: string
  descripcion: string
  fecha: string
  monto: number
  metodo: string
  estado: string
  montoColor: string
  bgColor: string
  textColor: string
}

interface MovimientoTesoreria {
  id: number
  fecha: string
  descripcion: string
  tipo: string
  metodo: string
  monto: number
  estado: string
  tipoClase: string
  montoColor: string
  estadoClase: string
}

interface DocumentoStats {
  total: number
  pendientes: number
  aprobados: number
  rechazados: number
}

interface DocumentoTipo {
  tipo: string
  descripcion: string
  cantidad: number
  porcentaje: number
  color: string
  icono: string
}

interface Documento {
  id: number
  nombre: string
  numero?: string
  tipo: string
  fecha: string
  remitente?: string
  estado: string
  estadoClase: string
}

interface EventoStats {
  total: number
  proximos: number
  enCurso: number
  finalizados: number
}

interface Evento {
  id: number
  nombre: string
  descripcion?: string
  fecha: string
  hora?: string
  lugar: string
  tipo: string
  asistentes: number
  capacidad?: number
  porcentajeAsistencia?: number
  tipoClase: string
  estado: string
  estadoClase: string
  dia?: string
  mes?: string
}

interface DiaCalendario {
  fecha: string
  dia: number
  esMesActual: boolean
  esHoy: boolean
  tieneEvento: boolean
  eventosLista: any[]
  seleccionado: boolean
}

interface ReporteStats {
  total: number
  esteMes: number
  programados: number
  completados: number
}

interface ReporteContrato {
  id: number
  nombre: string
  descripcion: string
  modulo: string
  estado: string
  estadoClase: string
  color: string
  icono: string
}

interface HistorialReporte {
  id: number
  nombre: string
  tipo: string
  generadoPor: string
  fecha: string
  tamano: string
  estado: string
  estadoClase: string
}

interface DashboardData {
  general: {
    dashboardStats: DashboardStats
    estadosHermanos: EstadoHermano[]
    actividadesRecientes: ActividadReciente[]
    aprobacionesPendientes: AprobacionPendiente[]
    alertasCriticas: AlertaCritica[]
    accionesRapidas: AccionRapida[]
  } | null
  hermanos: {
    hermanosStats: HermanoStats
    listaHermanos: Hermano[]
    pagination: Pagination
  } | null
  tesoreria: {
    tesoreriaStats: TesoreriaStats
    flujoCaja: FlujoCaja[]
    ultimasTransacciones: Transaccion[]
    movimientosTesoreria: MovimientoTesoreria[]
  } | null
  documentos: {
    documentosStats: DocumentoStats
    documentosPorTipo: DocumentoTipo[]
    documentosRecientes: Documento[]
    listaDocumentos: Documento[]
  } | null
  eventos: {
    eventosStats: EventoStats
    proximosEventos: Evento[]
    listaEventos: Evento[]
    calendarioMejorado: DiaCalendario[]
  } | null
  reportes: {
    reportesStats: ReporteStats
    reportesContrato: ReporteContrato[]
    historialReportes: HistorialReporte[]
  } | null
}

export default function useDashboardGeneral() {
  // Estado reactivo para los datos
  const dashboardData = reactive<DashboardData>({
    general: null,
    hermanos: null,
    tesoreria: null,
    documentos: null,
    eventos: null,
    reportes: null
  })

  // Estados de carga y errores
  const isLoading = ref(false)
  const hasErrors = ref(false)
  const errorMessage = ref('')

  // Función para hacer peticiones HTTP
  const fetchData = async (url: string, params: any = {}) => {
    try {
      const queryString = new URLSearchParams(params).toString()
      const fullUrl = queryString ? `${url}?${queryString}` : url
      
      const response = await fetch(fullUrl)
      
      if (!response.ok) {
        throw new Error(`Error ${response.status}: ${response.statusText}`)
      }
      
      const result = await response.json()
      
      if (!result.success) {
        throw new Error(result.message || 'Error en la respuesta del servidor')
      }
      
      return result.data
    } catch (error: any) {
      console.error(`Error fetching data from ${url}:`, error)
      hasErrors.value = true
      errorMessage.value = error.message
      throw error
    }
  }

  // Cargar datos generales del dashboard
  const fetchDashboardGeneral = async () => {
    isLoading.value = true
    try {
      const data = await fetchData('/api/dashboard-general')
      
      // Procesar estados de hermanos con colores
      const estadosProcesados = data.estadosHermanos?.map((estado: EstadoHermano, index: number) => {
        const colors = [
          { border: 'border-green-200', bg: 'bg-green-500', text: 'text-green-600' },
          { border: 'border-blue-200', bg: 'bg-blue-500', text: 'text-blue-600' },
          { border: 'border-amber-200', bg: 'bg-amber-500', text: 'text-amber-600' },
          { border: 'border-purple-200', bg: 'bg-purple-500', text: 'text-purple-600' }
        ]
        const colorIndex = index % colors.length
        return {
          ...estado,
          borderColor: colors[colorIndex].border,
          bgColor: colors[colorIndex].bg,
          textColor: colors[colorIndex].text
        }
      }) || []

      // Datos estáticos para complementar
      const alertasCriticas: AlertaCritica[] = [
        { id: 1, icono: '⚠️', mensaje: '3 hermanos con deuda mayor a 3 meses' },
        { id: 2, icono: '📋', mensaje: '5 documentos pendientes de aprobación' },
        { id: 3, icono: '💰', mensaje: 'Presupuesto del próximo evento requiere revisión' }
      ]

      const accionesRapidas: AccionRapida[] = [
        { id: 1, icono: '👥', label: 'Nuevo Hermano' },
        { id: 2, icono: '💰', label: 'Registrar Pago' },
        { id: 3, icono: '📋', label: 'Nuevo Documento' },
        { id: 4, icono: '📅', label: 'Crear Evento' }
      ]

      dashboardData.general = {
        dashboardStats: data.dashboardStats || {
          totalHermanos: 0,
          nuevosEsteMes: 0,
          fondosTotales: 0,
          pendientes: 0,
          proximoEvento: {
            nombre: 'No hay eventos programados',
            diasRestantes: 0
          }
        },
        estadosHermanos: estadosProcesados,
        actividadesRecientes: data.actividadesRecientes || [],
        aprobacionesPendientes: data.aprobacionesPendientes || [],
        alertasCriticas,
        accionesRapidas
      }

      return dashboardData.general
    } catch (error) {
      console.error('Error loading dashboard general:', error)
      throw error
    } finally {
      isLoading.value = false
    }
  }

  // Cargar datos de hermanos
  const fetchHermanos = async (params: { 
    search?: string; 
    page?: number; 
    limit?: number;
    periodo?: string;
  } = {}) => {
    isLoading.value = true
    try {
      const data = await fetchData('/api/dashboard-general/hermanos', params)
      dashboardData.hermanos = data
      return data
    } catch (error) {
      console.error('Error loading hermanos data:', error)
      throw error
    } finally {
      isLoading.value = false
    }
  }

  // Cargar datos de tesorería
const fetchTesoreria = async (periodo: string = 'mes', filtrosAdicionales: any = {}) => {
  isLoading.value = true
  try {
    const data = await fetchData('/api/dashboard-general/tesoreria', { 
      periodo,
      ...filtrosAdicionales 
    })
    
    // Validar y corregir datos del flujo de caja
    if (data.flujoCaja) {
      data.flujoCaja = data.flujoCaja.map((mes: any) => ({
        ...mes,
        ingresos: Number(mes.ingresos) || 0,
        egresos: Number(mes.egresos) || 0,
        balance: (Number(mes.ingresos) || 0) - (Number(mes.egresos) || 0)
      }))
    }
    
    dashboardData.tesoreria = data
    return data
  } catch (error) {
    console.error('Error loading tesoreria data:', error)
    throw error
  } finally {
    isLoading.value = false
  }
}

  // Cargar datos de documentos
  const fetchDocumentos = async () => {
    isLoading.value = true
    try {
      const data = await fetchData('/api/dashboard-general/documentos')
      dashboardData.documentos = data
      return data
    } catch (error) {
      console.error('Error loading documentos data:', error)
      throw error
    } finally {
      isLoading.value = false
    }
  }

  // Cargar datos de eventos
  const fetchEventos = async () => {
    isLoading.value = true
    try {
      const data = await fetchData('/api/dashboard-general/eventos')
      
      // Procesar calendario mejorado
      const calendarioMejorado = generateCalendarioMejorado(data.eventosCalendario || [])
      
      dashboardData.eventos = {
        ...data,
        calendarioMejorado
      }
      
      return dashboardData.eventos
    } catch (error) {
      console.error('Error loading eventos data:', error)
      throw error
    } finally {
      isLoading.value = false
    }
  }

  // Cargar datos de reportes
  const fetchReportes = async () => {
    isLoading.value = true
    try {
      const data = await fetchData('/api/dashboard-general/reportes')
      dashboardData.reportes = data
      return data
    } catch (error) {
      console.error('Error loading reportes data:', error)
      throw error
    } finally {
      isLoading.value = false
    }
  }

  // Función para generar datos del calendario
  const generateCalendarioMejorado = (eventos: any[]): DiaCalendario[] => {
    const today = new Date()
    const currentMonth = today.getMonth()
    const currentYear = today.getFullYear()
    
    // Primer día del mes
    const firstDay = new Date(currentYear, currentMonth, 1)
    // Último día del mes
    const lastDay = new Date(currentYear, currentMonth + 1, 0)
    
    // Días del mes anterior para completar la primera semana
    const startingDayOfWeek = firstDay.getDay()
    const daysInPreviousMonth = new Date(currentYear, currentMonth, 0).getDate()
    
    const calendario: DiaCalendario[] = []
    
    // Días del mes anterior
    for (let i = startingDayOfWeek - 1; i >= 0; i--) {
      const day = daysInPreviousMonth - i
      const fecha = new Date(currentYear, currentMonth - 1, day)
      calendario.push({
        fecha: fecha.toISOString().split('T')[0],
        dia: day,
        esMesActual: false,
        esHoy: false,
        tieneEvento: false,
        eventosLista: [],
        seleccionado: false
      })
    }
    
    // Días del mes actual
    for (let day = 1; day <= lastDay.getDate(); day++) {
      const fecha = new Date(currentYear, currentMonth, day)
      const fechaStr = fecha.toISOString().split('T')[0]
      const eventosDelDia = eventos.filter((evento: any) => 
        new Date(evento.fecha).toISOString().split('T')[0] === fechaStr
      )
      
      calendario.push({
        fecha: fechaStr,
        dia: day,
        esMesActual: true,
        esHoy: fecha.toDateString() === today.toDateString(),
        tieneEvento: eventosDelDia.length > 0,
        eventosLista: eventosDelDia.slice(0, 2), // Máximo 2 eventos por día en el calendario
        seleccionado: false
      })
    }
    
    // Días del próximo mes para completar la última semana
    const totalCells = 42 // 6 semanas * 7 días
    const remainingCells = totalCells - calendario.length
    
    for (let day = 1; day <= remainingCells; day++) {
      const fecha = new Date(currentYear, currentMonth + 1, day)
      calendario.push({
        fecha: fecha.toISOString().split('T')[0],
        dia: day,
        esMesActual: false,
        esHoy: false,
        tieneEvento: false,
        eventosLista: [],
        seleccionado: false
      })
    }
    
    return calendario
  }

  // Cargar todos los datos iniciales
  const cargarTodo = async () => {
    isLoading.value = true
    hasErrors.value = false
    errorMessage.value = ''
    
    try {
      await Promise.all([
        fetchDashboardGeneral(),
        fetchHermanos(),
        fetchTesoreria(),
        fetchDocumentos(),
        fetchEventos(),
        fetchReportes()
      ])
    } catch (error) {
      console.error('Error loading all dashboard data:', error)
      hasErrors.value = true
      errorMessage.value = 'Error al cargar los datos del dashboard'
    } finally {
      isLoading.value = false
    }
  }

  // Resetear errores
  const resetErrors = () => {
    hasErrors.value = false
    errorMessage.value = ''
  }

  return {
    // Estado
    dashboardData,
    isLoading,
    hasErrors,
    errorMessage,
    
    // Métodos
    fetchDashboardGeneral,
    fetchHermanos,
    fetchTesoreria,
    fetchDocumentos,
    fetchEventos,
    fetchReportes,
    cargarTodo,
    resetErrors
  }
}