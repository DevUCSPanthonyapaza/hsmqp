<template>
  <div class="bg-white rounded-xl shadow-sm border border-gray-200">
    <!-- Header del Stepper Responsive -->
    <div class="px-4 sm:px-6 lg:px-8 py-4 sm:py-6 border-b border-gray-200">
      <div class="flex flex-col sm:flex-row items-start sm:items-center justify-between space-y-4 sm:space-y-0">
        <div class="flex items-center space-x-4 sm:space-x-8 w-full sm:w-auto overflow-x-auto pb-2 sm:pb-0">
          <!-- Pasos - Versión responsive -->
          <div 
            v-for="paso in pasos" 
            :key="paso.numero"
            class="flex items-center space-x-2 sm:space-x-3 cursor-pointer group flex-shrink-0"
            @click="cambiarPaso(paso.numero)"
          >
            <!-- Círculo del paso -->
            <div 
              class="flex items-center justify-center w-8 h-8 rounded-full border-2 transition-all duration-200 relative z-10"
              :class="getClasePaso(paso)"
            >
              <span 
                v-if="paso.completado"
                class="text-white text-sm font-semibold"
              >✓</span>
              <span 
                v-else
                class="text-sm font-semibold"
                :class="getClaseTextoPaso(paso)"
              >
                {{ paso.numero }}
              </span>
            </div>
            
            <!-- Texto del paso - Solo visible en tablets y desktop -->
            <div class="hidden sm:block">
              <div class="text-sm font-medium" :class="getClaseTextoPaso(paso)">
                {{ paso.titulo }}
              </div>
              <div class="text-xs text-gray-500">
                {{ paso.subtitulo }}
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Indicador móvil del paso actual -->
      <div class="sm:hidden mt-4 pt-4 border-t border-gray-200">
        <div class="text-sm font-medium text-gray-800">
          Paso {{ pasoActual }}: {{ pasoActualTitulo }}
        </div>
        <div class="text-xs text-gray-500">
          {{ pasoActualSubtitulo }}
        </div>
      </div>
    </div>

    <!-- Contenido del Paso -->
    <div class="p-4 sm:p-6 lg:p-8">
      <component 
        :is="componenteActual"
        :datos="datosFormulario"
        @actualizar-datos="actualizarDatos"
        @siguiente="siguientePaso"
        @anterior="anteriorPaso"
        @completar="completarFlujo"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch, markRaw, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'
import { useAuth } from '~/composables/useAuth'
// Importar componentes de pasos - usando markRaw para evitar el warning
import Paso1ProveedorTipo from '~/components/egresos/Paso1ProveedorTipo.vue'
import Paso2DocumentoConfig from '~/components/egresos/Paso2DocumentoConfig.vue'
import Paso3DetalleGasto from '~/components/egresos/Paso3DetalleGasto.vue'
import Paso4ResumenAprobacion from '~/components/egresos/Paso4ResumenAprobacion.vue'
import Paso5ExitoEgreso from '~/components/egresos/Paso5ExitoEgreso.vue'

interface Paso {
  numero: number
  titulo: string
  subtitulo: string
  completado: boolean
  activo: boolean
  componente: any
}

interface Props {
  pasoActual: number
}

interface Emits {
  (e: 'cambiar-paso', paso: number): void
  (e: 'completado'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()
const { user } = useAuth()
const router = useRouter()

// Estado del formulario - INICIALIZAR VACÍO
const datosFormulario = ref(obtenerDatosIniciales())

// Datos para la ticketera (se preservan solo para mostrar)
const datosTicketera = ref<any>(null)

// Estado de guardado
const guardando = ref(false)
const errorGuardado = ref<string | null>(null)

// Configuración de pasos - usando markRaw para evitar el warning de Vue
const pasos = ref<Paso[]>([
  {
    numero: 1,
    titulo: 'Proveedor y Tipo',
    subtitulo: 'Información básica',
    completado: false,
    activo: true,
    componente: markRaw(Paso1ProveedorTipo)
  },
  {
    numero: 2,
    titulo: 'Documento',
    subtitulo: 'Configuración documentaria',
    completado: false,
    activo: false,
    componente: markRaw(Paso2DocumentoConfig)
  },
  {
    numero: 3,
    titulo: 'Detalle',
    subtitulo: 'Items y montos',
    completado: false,
    activo: false,
    componente: markRaw(Paso3DetalleGasto)
  },
  {
    numero: 4,
    titulo: 'Revisión',
    subtitulo: 'Confirmación final',
    completado: false,
    activo: false,
    componente: markRaw(Paso4ResumenAprobacion)
  },
  {
    numero: 5,
    titulo: 'Completado',
    subtitulo: 'Egreso registrado',
    completado: false,
    activo: false,
    componente: markRaw(Paso5ExitoEgreso)
  }
])

// Función para obtener datos iniciales vacíos
function obtenerDatosIniciales() {
  return {
    // Paso 1
    proveedor: null as any,
    proveedor_id: '',
    proveedor_nombre: '',
    tipoGasto: '',
    categoria_id: '',
    categoria: '',
    
    // Paso 2
    documento: {
      tipo: 'factura',
      serie: '',
      numero: '',
      fechaEmision: '',
      fechaVencimiento: ''
    },
    pago: {
      metodo: 'transferencia',
      moneda: 'PEN',
      tipoCambio: 1
    },
    descripcion: '',
    
    // Paso 3
    items: [] as any[],
    configuracionIGV: 'adicional' as 'incluido' | 'adicional' | 'sin',
    porcentajeIGV: 18,
    baseImponible: 0,
    igv: 0,
    total: 0,
    
    // Paso 4
    requiereAprobacion: false,
    comentarios: '',
    
    // Paso 5
    egresoCreado: null as any,
    solicitudCreada: null as any
  }
}

// Computed
const componenteActual = computed(() => {
  const paso = pasos.value.find(paso => paso.numero === props.pasoActual)
  return paso?.componente
})

const pasoActualTitulo = computed(() => {
  const paso = pasos.value.find(p => p.numero === props.pasoActual)
  return paso?.titulo || ''
})

const pasoActualSubtitulo = computed(() => {
  const paso = pasos.value.find(p => p.numero === props.pasoActual)
  return paso?.subtitulo || ''
})

// Métodos
const getClasePaso = (paso: Paso) => {
  if (paso.completado) {
    return 'bg-green-500 border-green-500'
  }
  if (paso.numero === props.pasoActual) {
    return 'bg-purple-600 border-purple-600'
  }
  return 'border-gray-300 bg-white'
}

const getClaseTextoPaso = (paso: Paso) => {
  if (paso.completado || paso.numero === props.pasoActual) {
    return 'text-gray-800'
  }
  return 'text-gray-500'
}

const cambiarPaso = (numeroPaso: number) => {
  if (numeroPaso <= props.pasoActual) {
    emit('cambiar-paso', numeroPaso)
  }
}

const siguientePaso = () => {
  console.log('Siguiente paso desde stepper, actual:', props.pasoActual)
  
  const pasoIndex = pasos.value.findIndex(p => p.numero === props.pasoActual)
  if (pasoIndex !== -1 && pasos.value[pasoIndex]) {
    pasos.value[pasoIndex].completado = true
  }
  
  const siguiente = props.pasoActual + 1
  console.log('Siguiente paso calculado:', siguiente)
  
  if (siguiente <= pasos.value.length) {
    console.log('Cambiando al paso:', siguiente)
    emit('cambiar-paso', siguiente)
  }
}

const anteriorPaso = () => {
  const anterior = props.pasoActual - 1
  if (anterior >= 1) {
    emit('cambiar-paso', anterior)
  }
}

const actualizarDatos = (nuevosDatos: any) => {
  datosFormulario.value = { ...datosFormulario.value, ...nuevosDatos }
  guardarBorrador() // Auto-guardar en localStorage
}

const completarFlujo = () => {
  console.log('Completando flujo desde stepper')
  
  // Guardar datos para la ticketera antes de limpiar
  datosTicketera.value = { ...datosFormulario.value }
  
  // Limpiar formulario para nuevo egreso
  limpiarFormularioCompleto()
  
  // Limpiar borrador
  limpiarBorrador()
  
  // Marcar todos los pasos como completados
  pasos.value.forEach(paso => paso.completado = true)
  
  emit('completado')
}

// NUEVO MÉTODO: Limpiar formulario completamente
const limpiarFormularioCompleto = () => {
  console.log('🧹 Limpiando formulario completo')
  datosFormulario.value = obtenerDatosIniciales()
  
  // También resetear el estado de los pasos
  pasos.value.forEach(paso => {
    paso.completado = false
    paso.activo = false
  })
  
  // Activar solo el primer paso
  if (pasos.value[0]) {
    pasos.value[0].activo = true
  }
}

// Auto-guardado en localStorage
const guardarBorrador = () => {
  try {
    localStorage.setItem('egreso_borrador', JSON.stringify(datosFormulario.value))
  } catch (error) {
    console.error('Error guardando borrador:', error)
  }
}

// Cargar borrador desde localStorage
const cargarBorrador = () => {
  try {
    const borrador = localStorage.getItem('egreso_borrador')
    if (borrador) {
      const datos = JSON.parse(borrador)
      datosFormulario.value = { ...datosFormulario.value, ...datos }
    }
  } catch (error) {
    console.error('Error cargando borrador:', error)
  }
}

// Limpiar borrador
const limpiarBorrador = () => {
  try {
    localStorage.removeItem('egreso_borrador')
    console.log('🗑️ Borrador eliminado de localStorage')
  } catch (error) {
    console.error('Error limpiando borrador:', error)
  }
}

// NUEVO: Detectar cuando el usuario abandona la página
const manejarAntesDeDescargar = (event: BeforeUnloadEvent) => {
  // Si hay datos en el formulario, preguntar antes de salir
  if (datosFormulario.value.proveedor_id || datosFormulario.value.items.length > 0) {
    event.preventDefault()
    event.returnValue = 'Tienes un egreso en progreso. ¿Estás seguro de que quieres salir?'
    return 'Tienes un egreso en progreso. ¿Estás seguro de que quieres salir?'
  }
}

// NUEVO: Limpiar cuando se desmonta el componente
onUnmounted(() => {
  console.log('🔴 Stepper desmontado - limpiando datos')
  limpiarFormularioCompleto()
  limpiarBorrador()
  window.removeEventListener('beforeunload', manejarAntesDeDescargar)
})

// Watchers
watch(() => props.pasoActual, (nuevoPaso) => {
  console.log('Paso actual cambiado a:', nuevoPaso)
  pasos.value.forEach(paso => {
    paso.activo = paso.numero === nuevoPaso
  })
})

// Cargar borrador al montar y configurar event listeners
onMounted(() => {
  cargarBorrador()
  
  // Agregar listener para detectar cuando el usuario intenta salir
  window.addEventListener('beforeunload', manejarAntesDeDescargar)
  
  // También limpiar si se recarga la página
  window.addEventListener('pagehide', () => {
    limpiarFormularioCompleto()
    limpiarBorrador()
  })
})
</script>