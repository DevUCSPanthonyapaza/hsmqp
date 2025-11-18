<!-- components/egresos/flujo-solicitud/StepperSolicitud.vue -->
<template>
  <div class="w-full relative">
    <!-- Loading Overlay -->
    <div v-if="loading" class="absolute inset-0 bg-gray-900 bg-opacity-50 flex items-center justify-center z-50 rounded-lg">
      <div class="bg-white p-6 rounded-lg shadow-xl flex flex-col items-center">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600 mb-4"></div>
        <p class="text-gray-700 font-medium">
          {{ guardandoAutomaticamente ? 'Guardando borrador...' : 'Procesando...' }}
        </p>
      </div>
    </div>

    <!-- Error Alert -->
    <div v-if="error" class="mb-4 bg-red-50 border border-red-200 text-red-800 px-4 py-3 rounded-lg flex items-center gap-3">
      <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 text-red-600" viewBox="0 0 20 20" fill="currentColor">
        <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
      </svg>
      <span>{{ error }}</span>
    </div>

    <!-- Stepper Navigation Mejorado -->
    <div class="mb-8">
      <div class="flex justify-between items-center">
        <div 
          v-for="paso in pasos" 
          :key="paso.numero"
          class="flex items-center flex-1"
        >
          <div class="flex items-center">
            <!-- Circle con iconos -->
            <div 
              class="w-10 h-10 rounded-full flex items-center justify-center text-sm font-semibold transition-all duration-300 shadow-sm"
              :class="getPasoClases(paso)"
            >
              <span v-if="paso.completado" class="text-white">✓</span>
              <span v-else>{{ paso.numero }}</span>
            </div>
            <!-- Label -->
            <div class="ml-3 hidden sm:block">
              <div class="text-sm font-medium" :class="getTextoClases(paso)">
                {{ paso.titulo }}
              </div>
              <div class="text-xs text-gray-500">
                {{ paso.subtitulo }}
              </div>
            </div>
          </div>
          <!-- Line -->
          <div 
            v-if="paso.numero < pasos.length"
            class="flex-1 h-1 mx-4 transition-colors rounded-full"
            :class="getLineaClases(paso.numero)"
          ></div>
        </div>
      </div>
    </div>

    <!-- Step Content -->
    <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
      <component 
        :is="componenteActual"
        :datos="datosFormulario"
        @actualizar-datos="actualizarDatos"
        @siguiente="siguientePaso"
        @anterior="anteriorPaso"
        @enviar="enviarSolicitud"
      />
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, computed, watch, onMounted, markRaw } from 'vue'
import { useAuth } from '~/composables/useAuth'
import { useSolicitudesEgreso } from '~/composables/useSolicitudesEgreso'
import Paso1InfoBasica from './Paso1InfoBasica.vue'
import Paso2DetalleGasto from './Paso2DetalleGasto.vue'
import Paso3Resumen from './Paso3Resumen.vue'

interface Props {
  pasoActual: number
  solicitudId?: string  // Para editar solicitud existente
}

interface Emits {
  (e: 'cambiar-paso', paso: number): void
  (e: 'completado'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Composables
const { user } = useAuth()
const { 
  crearSolicitud, 
  actualizarSolicitud, 
  obtenerSolicitud,
  loading, 
  error 
} = useSolicitudesEgreso()

// Estado del formulario
const datosFormulario = ref({
  proveedor_id: null as string | null,
  proveedor_nombre: '',
  tipo_gasto: '',
  categoria: '',
  descripcion: '',
  monto_total: 0,
  moneda: 'PEN',
  tipo_cambio: 1,
  justificacion: '',
  urgencia: 'normal' as 'normal' | 'media' | 'alta',
  documentos: [] as Array<{
    nombre_archivo: string
    ruta_archivo: string
    tipo_mime?: string
    tamano_bytes?: number
  }>,
  fecha_requerida: '',
  metodo_pago: 'transferencia'
})

// ID de la solicitud actual (borrador)
const solicitudIdActual = ref<string | null>(props.solicitudId || null)
const guardandoAutomaticamente = ref(false)

// Configuración de pasos con tema morado - CORREGIDO CON markRaw
const pasos = ref([
  {
    numero: 1,
    titulo: 'Información Básica',
    subtitulo: 'Datos del gasto',
    completado: false,
    activo: true,
    componente: markRaw(Paso1InfoBasica)
  },
  {
    numero: 2,
    titulo: 'Justificación',
    subtitulo: 'Detalles y documentos',
    completado: false,
    activo: false,
    componente: markRaw(Paso2DetalleGasto)
  },
  {
    numero: 3,
    titulo: 'Revisión',
    subtitulo: 'Confirmar y enviar',
    completado: false,
    activo: false,
    componente: markRaw(Paso3Resumen)
  }
])

// Computed
const componenteActual = computed(() => {
  return pasos.value.find(paso => paso.numero === props.pasoActual)?.componente
})

// Métodos con colores de la hermandad
const getPasoClases = (paso: any) => {
  if (paso.completado) {
    return 'bg-purple-600 text-white shadow-purple-200'
  }
  if (paso.numero === props.pasoActual) {
    return 'bg-purple-500 text-white shadow-purple-200 ring-2 ring-purple-200'
  }
  return 'bg-gray-100 text-gray-400'
}

const getTextoClases = (paso: any) => {
  if (paso.completado || paso.numero === props.pasoActual) {
    return 'text-purple-600'
  }
  return 'text-gray-500'
}

const getLineaClases = (numeroPaso: number) => {
  return numeroPaso < props.pasoActual 
    ? 'bg-purple-500' 
    : 'bg-gray-200'
}

const siguientePaso = async () => {
  // Guardar el progreso antes de avanzar
  await guardarBorrador()
  
  const pasoIndex = pasos.value.findIndex(p => p.numero === props.pasoActual)
  if (pasoIndex !== -1 && pasos.value[pasoIndex]) {
    pasos.value[pasoIndex].completado = true
  }
  
  const siguiente = props.pasoActual + 1
  if (siguiente <= pasos.value.length) {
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
}

/**
 * Guardar borrador automáticamente
 */
const guardarBorrador = async () => {
  if (!user.value) return

  guardandoAutomaticamente.value = true

  try {
    const datos = {
      solicitante_id: user.value.id,
      solicitante_nombre: user.value.name || user.value.email,
      proveedor_id: datosFormulario.value.proveedor_id || undefined,
      proveedor_nombre: datosFormulario.value.proveedor_nombre || undefined,
      tipo_gasto: datosFormulario.value.tipo_gasto,
      categoria: datosFormulario.value.categoria,
      descripcion: datosFormulario.value.descripcion,
      monto_total: datosFormulario.value.monto_total,
      moneda: datosFormulario.value.moneda,
      tipo_cambio: datosFormulario.value.tipo_cambio,
      justificacion: datosFormulario.value.justificacion || undefined,
      urgencia: datosFormulario.value.urgencia,
      fecha_requerida: datosFormulario.value.fecha_requerida || undefined,
      metodo_pago: datosFormulario.value.metodo_pago,
      documentos: datosFormulario.value.documentos,
      paso_actual: props.pasoActual
    }

    if (solicitudIdActual.value) {
      // Actualizar borrador existente
      await actualizarSolicitud(solicitudIdActual.value, datos)
    } else {
      // Crear nuevo borrador
      const solicitud = await crearSolicitud(datos)
      if (solicitud) {
        solicitudIdActual.value = solicitud.id
      }
    }
  } catch (err: any) {
    console.error('Error al guardar borrador:', err)
    // No mostramos error al usuario, es guardado automático
  } finally {
    guardandoAutomaticamente.value = false
  }
}

/**
 * Enviar solicitud final (cambiar estado a pendiente)
 */
const enviarSolicitud = async () => {
  if (!solicitudIdActual.value) {
    await guardarBorrador()
  }

  if (!solicitudIdActual.value) {
    alert('Error al crear la solicitud. Por favor, intenta nuevamente.')
    return
  }

  try {
    // Cambiar estado a 'pendiente' para que pase a revisión
    await actualizarSolicitud(solicitudIdActual.value, {
      estado: 'pendiente',
      paso_actual: 3
    })

    pasos.value.forEach(paso => paso.completado = true)
    emit('completado')
  } catch (err: any) {
    alert('Error al enviar la solicitud: ' + (err.message || 'Error desconocido'))
  }
}

/**
 * Cargar solicitud existente si se está editando
 */
const cargarSolicitudExistente = async () => {
  if (props.solicitudId) {
    const solicitud = await obtenerSolicitud(props.solicitudId)
    if (solicitud) {
      datosFormulario.value = {
        proveedor_id: solicitud.proveedor_id || null,
        proveedor_nombre: solicitud.proveedor_nombre || '',
        tipo_gasto: solicitud.tipo_gasto,
        categoria: solicitud.categoria,
        descripcion: solicitud.descripcion,
        monto_total: solicitud.monto_total,
        moneda: solicitud.moneda,
        tipo_cambio: solicitud.tipo_cambio,
        justificacion: solicitud.justificacion || '',
        urgencia: solicitud.urgencia,
        documentos: solicitud.documentos || [],
        fecha_requerida: solicitud.fecha_requerida || '',
        metodo_pago: solicitud.metodo_pago
      }
    }
  }
}

// Watchers
watch(() => props.pasoActual, (nuevoPaso) => {
  pasos.value.forEach(paso => {
    paso.activo = paso.numero === nuevoPaso
  })
})

// Lifecycle
onMounted(() => {
  cargarSolicitudExistente()
})
</script>