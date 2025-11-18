<!-- components/egresos/flujo-solicitud/Paso3Resumen.vue -->
<template>
  <div class="max-w-3xl mx-auto">
    <!-- Header del Paso -->
    <div class="text-center mb-8">
      <div class="w-16 h-16 bg-purple-100 rounded-full flex items-center justify-center mx-auto mb-4">
        <svg class="w-8 h-8 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
        </svg>
      </div>
      <h2 class="text-2xl font-bold text-gray-900 mb-2">Revisión Final</h2>
      <p class="text-gray-600">Revisa toda la información antes de enviar la solicitud</p>
    </div>

    <!-- Panel de Resumen -->
    <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
      <!-- Header del Resumen -->
      <div class="bg-gradient-to-r from-purple-600 to-purple-700 px-6 py-4 text-white">
        <div class="flex items-center justify-between">
          <div class="flex items-center space-x-3">
            <div class="w-10 h-10 bg-white bg-opacity-20 rounded-lg flex items-center justify-center">
              <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
              </svg>
            </div>
            <div>
              <h3 class="text-lg font-semibold">Resumen de la Solicitud</h3>
              <div class="text-purple-100 text-sm">
                Hermandad del Señor de los Milagros
              </div>
            </div>
          </div>
          <div class="text-right">
            <div class="text-purple-100 text-sm">Solicitud #</div>
            <div class="text-white font-mono font-semibold">
              SOL-{{ new Date().getFullYear() }}-{{ Math.floor(Math.random() * 1000).toString().padStart(3, '0') }}
            </div>
          </div>
        </div>
      </div>

      <!-- Contenido del Resumen -->
      <div class="p-6 space-y-6">
        <!-- Información Básica -->
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
          <div class="space-y-4">
            <h4 class="text-sm font-semibold text-purple-600 uppercase tracking-wide flex items-center">
              <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/>
              </svg>
              Información del Gasto
            </h4>
            <div class="space-y-3">
              <div class="flex justify-between items-start py-2 border-b border-gray-100">
                <dt class="text-sm text-gray-600 font-medium">Proveedor:</dt>
                <dd class="text-sm text-gray-900 font-semibold text-right">{{ datos.proveedor_nombre || 'No especificado' }}</dd>
              </div>
              <div class="flex justify-between items-start py-2 border-b border-gray-100">
                <dt class="text-sm text-gray-600 font-medium">Tipo de Gasto:</dt>
                <dd class="text-sm text-gray-900 font-semibold text-right">{{ obtenerNombreTipoGasto(datos.tipo_gasto) }}</dd>
              </div>
              <div class="flex justify-between items-start py-2 border-b border-gray-100">
                <dt class="text-sm text-gray-600 font-medium">Categoría:</dt>
                <dd class="text-sm text-gray-900 font-semibold text-right">{{ datos.categoria || 'No especificada' }}</dd>
              </div>
              <div class="flex justify-between items-start py-2 border-b border-gray-100">
                <dt class="text-sm text-gray-600 font-medium">Método de Pago:</dt>
                <dd class="text-sm text-gray-900 font-semibold text-right">{{ obtenerNombreMetodoPago(datos.metodo_pago) }}</dd>
              </div>
            </div>
          </div>

          <div class="space-y-4">
            <h4 class="text-sm font-semibold text-purple-600 uppercase tracking-wide flex items-center">
              <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"/>
              </svg>
              Montos y Fechas
            </h4>
            <div class="space-y-3">
              <div class="flex justify-between items-start py-2 border-b border-gray-100">
                <dt class="text-sm text-gray-600 font-medium">Monto Total:</dt>
                <dd class="text-sm text-gray-900 font-semibold text-right">
                  {{ getSimboloMoneda(datos.moneda) }} {{ datos.monto_total?.toFixed(2) || '0.00' }}
                </dd>
              </div>
              <div class="flex justify-between items-start py-2 border-b border-gray-100" v-if="datos.moneda !== 'PEN'">
                <dt class="text-sm text-gray-600 font-medium">Equivalente en Soles:</dt>
                <dd class="text-sm text-gray-900 font-semibold text-right">
                  S/ {{ ((datos.monto_total || 0) * (datos.tipo_cambio || 1)).toFixed(2) }}
                </dd>
              </div>
              <div class="flex justify-between items-start py-2 border-b border-gray-100">
                <dt class="text-sm text-gray-600 font-medium">Urgencia:</dt>
                <dd class="text-sm font-semibold text-right">
                  <span :class="getClaseUrgencia(datos.urgencia)" class="px-2 py-1 rounded-full text-xs">
                    {{ obtenerTextoUrgencia(datos.urgencia) }}
                  </span>
                </dd>
              </div>
              <div class="flex justify-between items-start py-2 border-b border-gray-100">
                <dt class="text-sm text-gray-600 font-medium">Fecha Requerida:</dt>
                <dd class="text-sm text-gray-900 font-semibold text-right">{{ formatFecha(datos.fecha_requerida) }}</dd>
              </div>
            </div>
          </div>
        </div>

        <!-- Descripción -->
        <div class="space-y-3">
          <h4 class="text-sm font-semibold text-purple-600 uppercase tracking-wide flex items-center">
            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h7"/>
            </svg>
            Descripción del Gasto
          </h4>
          <div class="p-4 bg-gray-50 rounded-lg border border-gray-200">
            <p class="text-gray-700 leading-relaxed">{{ datos.descripcion || 'No se proporcionó descripción' }}</p>
          </div>
        </div>

        <!-- Justificación -->
        <div class="space-y-3">
          <h4 class="text-sm font-semibold text-purple-600 uppercase tracking-wide flex items-center">
            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
            </svg>
            Justificación
          </h4>
          <div class="p-4 bg-purple-50 rounded-lg border border-purple-200">
            <p class="text-purple-700 leading-relaxed">{{ datos.justificacion || 'No se proporcionó justificación' }}</p>
          </div>
        </div>

        <!-- Documentos Adjuntos -->
        <div v-if="datos.documentos?.length > 0" class="space-y-3">
          <h4 class="text-sm font-semibold text-purple-600 uppercase tracking-wide flex items-center">
            <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 13h6m-3-3v6m-9 1V7a2 2 0 012-2h6l2 2h6a2 2 0 012 2v8a2 2 0 01-2 2H5a2 2 0 01-2-2z"/>
            </svg>
            Documentos Adjuntos
          </h4>
          <div class="space-y-2">
            <div 
              v-for="(documento, index) in datos.documentos"
              :key="index"
              class="flex items-center p-3 bg-white rounded-lg border border-gray-200 hover:border-purple-300 transition-colors"
            >
              <svg class="w-5 h-5 text-gray-400 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
              </svg>
              <div class="min-w-0 flex-1">
                <p class="text-sm font-medium text-gray-700 truncate">{{ documento.nombre }}</p>
                <p class="text-xs text-gray-500">{{ documento.tamaño }}</p>
              </div>
              <span class="text-xs text-gray-500 bg-gray-100 px-2 py-1 rounded border ml-3">{{ documento.extension }}</span>
            </div>
          </div>
        </div>

        <!-- Información de Aprobación -->
        <div class="bg-gradient-to-r from-yellow-50 to-orange-50 border border-yellow-200 rounded-lg p-4">
          <div class="flex items-start">
            <div class="flex-shrink-0">
              <svg class="w-5 h-5 text-yellow-500 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z"/>
              </svg>
            </div>
            <div class="ml-3">
              <div class="font-semibold text-yellow-800">
                Proceso de Aprobación
              </div>
              <div class="text-sm text-yellow-700 mt-1">
                Esta solicitud será enviada al mayordomo para su revisión y aprobación. 
                Recibirás una notificación cuando se tome una decisión.
              </div>
              <div class="text-xs text-yellow-600 mt-2 font-medium">
                Tiempo estimado de respuesta: 2-3 días hábiles
              </div>
            </div>
          </div>
        </div>

        <!-- Resumen de Monto Final -->
        <div class="bg-gray-900 rounded-lg p-4 text-white">
          <div class="flex items-center justify-between">
            <div>
              <div class="text-gray-300 text-sm font-medium">Total a Solicitar</div>
              <div class="text-white text-2xl font-bold">
                {{ getSimboloMoneda(datos.moneda) }} {{ datos.monto_total?.toFixed(2) || '0.00' }}
              </div>
              <div v-if="datos.moneda !== 'PEN'" class="text-gray-400 text-sm mt-1">
                S/ {{ ((datos.monto_total || 0) * (datos.tipo_cambio || 1)).toFixed(2) }} en Soles
              </div>
            </div>
            <div class="text-right">
              <div class="text-gray-300 text-sm">Estado</div>
              <div class="text-green-400 font-semibold flex items-center justify-end">
                <svg class="w-4 h-4 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                </svg>
                Listo para enviar
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Navegación -->
    <div class="flex justify-between pt-8 mt-8 border-t border-gray-200">
      <button
        @click="anterior"
        class="px-6 py-3 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors flex items-center shadow-sm hover:shadow-md transform hover:-translate-y-0.5"
      >
        <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
        </svg>
        Anterior
      </button>
      
      <div class="flex space-x-3">
        <button
          @click="guardarBorrador"
          class="px-6 py-3 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors shadow-sm hover:shadow-md transform hover:-translate-y-0.5"
        >
          <svg class="w-4 h-4 mr-2 inline" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7H5a2 2 0 00-2 2v9a2 2 0 002 2h14a2 2 0 002-2V9a2 2 0 00-2-2h-3m-1 4l-3 3m0 0l-3-3m3 3V4"/>
          </svg>
          Guardar Borrador
        </button>
        
        <button
          @click="enviarSolicitud"
          class="px-6 py-3 bg-gradient-to-r from-purple-600 to-purple-700 text-white rounded-lg font-medium hover:from-purple-700 hover:to-purple-800 transition-all duration-200 flex items-center shadow-lg hover:shadow-xl transform hover:-translate-y-0.5"
        >
          <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
          </svg>
          Enviar para Aprobación
        </button>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
interface Props {
  datos: any
}

interface Emits {
  (e: 'actualizar-datos', datos: any): void
  (e: 'siguiente'): void
  (e: 'anterior'): void
  (e: 'enviar'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Métodos
const obtenerNombreTipoGasto = (tipo: string) => {
  const tipos: { [key: string]: string } = {
    corriente: 'Gasto Corriente',
    capital: 'Gasto de Capital',
    extraordinario: 'Gasto Extraordinario',
    formacion: 'Formación y Capacitación',
    comunicacion: 'Comunicación y Difusión'
  }
  return tipos[tipo] || tipo || 'No especificado'
}

const obtenerNombreMetodoPago = (metodo: string) => {
  const metodos: { [key: string]: string } = {
    transferencia: 'Transferencia Bancaria',
    cheque: 'Cheque',
    efectivo: 'Efectivo',
    tarjeta: 'Tarjeta de Crédito/Débito'
  }
  return metodos[metodo] || metodo || 'No especificado'
}

const obtenerTextoUrgencia = (urgencia: string) => {
  const textos: { [key: string]: string } = {
    alta: 'Alta Urgencia',
    media: 'Urgencia Media',
    normal: 'Urgencia Normal'
  }
  return textos[urgencia] || urgencia || 'No especificada'
}

const getClaseUrgencia = (urgencia: string) => {
  const clases: { [key: string]: string } = {
    alta: 'bg-red-100 text-red-800',
    media: 'bg-orange-100 text-orange-800',
    normal: 'bg-green-100 text-green-800'
  }
  return clases[urgencia] || 'bg-gray-100 text-gray-800'
}

const getSimboloMoneda = (moneda: string) => {
  switch (moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return moneda
  }
}

const formatFecha = (fecha: string) => {
  if (!fecha) return 'No especificada'
  return new Date(fecha).toLocaleDateString('es-ES', {
    weekday: 'long',
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const anterior = () => {
  emit('anterior')
}

const guardarBorrador = async () => {
  try {
    // Emitir evento para que el padre guarde el borrador
    emit('actualizar-datos', props.datos)
    
    // Mostrar feedback al usuario
    alert('Borrador guardado correctamente')
    
    // Navegar a la lista de solicitudes
    navigateTo('/egresos/solicitudes')
  } catch (error) {
    console.error('Error al guardar borrador:', error)
    alert('Error al guardar el borrador')
  }
}

const enviarSolicitud = () => {
  // Validar datos completos antes de enviar
  if (!props.datos.descripcion || !props.datos.justificacion || !props.datos.monto_total) {
    alert('Por favor, completa todos los campos obligatorios antes de enviar.')
    return
  }

  // Confirmar envío
  if (confirm('¿Estás seguro de que quieres enviar esta solicitud para aprobación? Una vez enviada, no podrás modificarla.')) {
    emit('enviar')
  }
}
</script>