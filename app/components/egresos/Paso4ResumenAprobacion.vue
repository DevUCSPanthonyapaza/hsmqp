<template>
  <div class="max-w-4xl mx-auto">
    <!-- Header del Paso -->
    <div class="text-center mb-8">
      <div class="w-16 h-16 bg-orange-50 rounded-full flex items-center justify-center mx-auto mb-4">
        <svg class="w-8 h-8 text-orange-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
        </svg>
      </div>
      <h2 class="text-2xl font-bold text-gray-900 mb-2">Revisión y Aprobación</h2>
      <p class="text-gray-600">Revisa toda la información antes de enviar</p>
    </div>

    <!-- Panel de Resumen -->
    <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
      <!-- Header del Resumen -->
      <div class="bg-gradient-to-r from-purple-600 to-purple-700 px-6 py-4">
        <div class="flex items-center justify-between">
          <h3 class="text-lg font-semibold text-white">Resumen del Egreso</h3>
          <div class="text-white/90 text-sm">
            {{ new Date().toLocaleDateString('es-ES') }}
          </div>
        </div>
      </div>

      <!-- Contenido del Resumen -->
      <div class="p-6 space-y-6">
        <!-- Información Básica -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div>
            <h4 class="text-sm font-medium text-gray-500 mb-3 uppercase tracking-wide">INFORMACIÓN BÁSICA</h4>
            <dl class="space-y-2">
              <div class="flex justify-between">
                <dt class="text-sm text-gray-600">Proveedor:</dt>
                <dd class="text-sm font-medium text-gray-900">{{ datos.proveedor?.nombre || datos.proveedor?.razon_social || 'No seleccionado' }}</dd>
              </div>
              <div class="flex justify-between">
                <dt class="text-sm text-gray-600">Tipo de Gasto:</dt>
                <dd class="text-sm font-medium text-gray-900">{{ obtenerNombreTipoGasto(datos.tipoGasto) }}</dd>
              </div>
              <div class="flex justify-between">
                <dt class="text-sm text-gray-600">Categoría:</dt>
                <dd class="text-sm font-medium text-gray-900">{{ datos.categoria }}</dd>
              </div>
              <div class="flex justify-between">
                <dt class="text-sm text-gray-600">Moneda:</dt>
                <dd class="text-sm font-medium text-gray-900">
                  {{ datos.pago?.moneda }}
                  <span v-if="datos.pago?.moneda !== 'PEN'" class="text-xs text-gray-500">
                    (TC: {{ datos.pago?.tipoCambio }})
                  </span>
                </dd>
              </div>
            </dl>
          </div>

          <div>
            <h4 class="text-sm font-medium text-gray-500 mb-3 uppercase tracking-wide">DOCUMENTO</h4>
            <dl class="space-y-2">
              <div class="flex justify-between">
                <dt class="text-sm text-gray-600">Tipo:</dt>
                <dd class="text-sm font-medium text-gray-900 uppercase">{{ datos.documento?.tipo }}</dd>
              </div>
              <div class="flex justify-between">
                <dt class="text-sm text-gray-600">Número:</dt>
                <dd class="text-sm font-medium text-gray-900">
                  {{ datos.documento?.serie }}-{{ datos.documento?.numero }}
                </dd>
              </div>
              <div class="flex justify-between">
                <dt class="text-sm text-gray-600">Fecha Emisión:</dt>
                <dd class="text-sm font-medium text-gray-900">
                  {{ formatFecha(datos.documento?.fechaEmision) }}
                </dd>
              </div>
              <div class="flex justify-between">
                <dt class="text-sm text-gray-600">Método Pago:</dt>
                <dd class="text-sm font-medium text-gray-900">{{ obtenerNombreMetodoPago(datos.pago?.metodo) }}</dd>
              </div>
            </dl>
          </div>
        </div>

        <!-- Configuración de IGV -->
        <div class="bg-gray-50 rounded-lg p-4">
          <h4 class="text-sm font-medium text-gray-500 mb-3 uppercase tracking-wide">CONFIGURACIÓN DE IMPUESTOS</h4>
          <div class="flex items-center justify-between">
            <div>
              <div class="font-medium text-gray-900">
                {{ obtenerTextoConfiguracionIGV(datos.configuracionIGV) }}
              </div>
              <div class="text-sm text-gray-600">
                {{ datos.configuracionIGV !== 'sin' ? `IGV ${datos.porcentajeIGV}%` : 'Sin impuestos aplicados' }}
              </div>
            </div>
            <div class="text-right">
              <div class="text-sm text-gray-600">Base Imponible</div>
              <div class="font-medium text-gray-900">
                {{ getSimboloMoneda(datos.pago?.moneda) }} {{ datos.baseImponible?.toFixed(2) || calcularBaseImponible().toFixed(2) }}
              </div>
            </div>
          </div>
        </div>

        <!-- Detalle de Items -->
        <div>
          <h4 class="text-sm font-medium text-gray-500 mb-3 uppercase tracking-wide">DETALLE DEL GASTO</h4>
          <div class="border border-gray-200 rounded-lg overflow-hidden">
            <div class="grid grid-cols-12 gap-4 px-4 py-3 bg-gray-50 text-sm font-medium text-gray-700">
              <div class="col-span-6">Descripción</div>
              <div class="col-span-2 text-right">Cantidad</div>
              <div class="col-span-2 text-right">P. Unitario</div>
              <div class="col-span-2 text-right">Subtotal</div>
            </div>
            
            <div 
              v-for="(item, index) in datos.items"
              :key="index"
              class="grid grid-cols-12 gap-4 px-4 py-3 border-b border-gray-200 last:border-b-0 hover:bg-gray-50 transition-colors"
            >
              <div class="col-span-6 text-sm text-gray-900">{{ item.descripcion }}</div>
              <div class="col-span-2 text-sm text-gray-600 text-right">{{ item.cantidad }}</div>
              <div class="col-span-2 text-sm text-gray-600 text-right">
                {{ getSimboloMoneda(datos.pago?.moneda) }} {{ item.precioUnitario.toFixed(2) }}
                <div 
                  v-if="datos.pago?.moneda !== 'PEN'"
                  class="text-xs text-gray-500"
                >
                  S/ {{ (item.precioUnitario * (datos.pago?.tipoCambio || 1)).toFixed(2) }}
                </div>
              </div>
              <div class="col-span-2 text-sm font-medium text-gray-900 text-right">
                {{ getSimboloMoneda(datos.pago?.moneda) }} {{ item.subtotal.toFixed(2) }}
                <div 
                  v-if="datos.pago?.moneda !== 'PEN'"
                  class="text-xs text-gray-500"
                >
                  S/ {{ (item.subtotal * (datos.pago?.tipoCambio || 1)).toFixed(2) }}
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Totales -->
        <div class="bg-gray-50 rounded-lg p-4">
          <div class="max-w-xs ml-auto space-y-2">
            <div class="flex justify-between text-sm">
              <span class="text-gray-600">Subtotal:</span>
              <span class="font-medium text-gray-900">
                {{ getSimboloMoneda(datos.pago?.moneda) }} {{ calcularSubtotal().toFixed(2) }}
              </span>
              <div 
                v-if="datos.pago?.moneda !== 'PEN'"
                class="text-xs text-gray-500"
              >
                S/ {{ (calcularSubtotal() * (datos.pago?.tipoCambio || 1)).toFixed(2) }}
              </div>
            </div>

            <div 
              v-if="datos.configuracionIGV !== 'sin'"
              class="flex justify-between text-sm"
            >
              <span class="text-gray-600">
                IGV ({{ datos.porcentajeIGV || 18 }}%):
                <span v-if="datos.configuracionIGV === 'incluido'" class="text-xs text-gray-500">(Incluido)</span>
              </span>
              <span class="font-medium text-gray-900">
                {{ getSimboloMoneda(datos.pago?.moneda) }} {{ calcularIGV().toFixed(2) }}
              </span>
              <div 
                v-if="datos.pago?.moneda !== 'PEN'"
                class="text-xs text-gray-500"
              >
                S/ {{ (calcularIGV() * (datos.pago?.tipoCambio || 1)).toFixed(2) }}
              </div>
            </div>

            <div class="flex justify-between text-lg border-t border-gray-300 pt-2">
              <span class="font-semibold text-gray-900">Total:</span>
              <span class="font-bold text-purple-600">
                {{ getSimboloMoneda(datos.pago?.moneda) }} {{ calcularTotal().toFixed(2) }}
              </span>
            </div>

            <!-- Equivalente en Soles -->
            <div 
              v-if="datos.pago?.moneda !== 'PEN'"
              class="flex justify-between text-sm pt-2 border-t border-gray-300"
            >
              <span class="text-gray-600">Equivalente en Soles:</span>
              <span class="font-medium text-gray-900">
                S/ {{ totalSoles.toFixed(2) }}
              </span>
            </div>
          </div>
        </div>

        <!-- Sistema de Aprobación -->
        <div class="border border-gray-200 rounded-lg p-4">
          <h4 class="text-sm font-medium text-gray-500 mb-3 uppercase tracking-wide">APROBACIÓN</h4>
          
          <div class="space-y-4">
            <!-- Información de Aprobación -->
            <div 
              :class="[
                'rounded-lg p-4',
                requiereAprobacionMayordomo 
                  ? 'bg-yellow-50 border border-yellow-200'
                  : 'bg-green-50 border border-green-200'
              ]"
            >
              <div class="flex items-center">
                <svg 
                  class="w-5 h-5 mr-3" 
                  :class="requiereAprobacionMayordomo ? 'text-yellow-500' : 'text-green-500'" 
                  fill="none" stroke="currentColor" viewBox="0 0 24 24"
                >
                  <path 
                    v-if="requiereAprobacionMayordomo"
                    stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                    d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z"
                  />
                  <path 
                    v-else
                    stroke-linecap="round" stroke-linejoin="round" stroke-width="2" 
                    d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"
                  />
                </svg>
                <div>
                  <div 
                    class="font-medium"
                    :class="requiereAprobacionMayordomo ? 'text-yellow-800' : 'text-green-800'"
                  >
                    {{ requiereAprobacionMayordomo ? 'Requiere Aprobación del Mayordomo' : 'Aprobación Automática' }}
                  </div>
                  <div 
                    class="text-sm mt-1"
                    :class="requiereAprobacionMayordomo ? 'text-yellow-700' : 'text-green-700'"
                  >
                    {{ requiereAprobacionMayordomo 
                      ? `Este egreso de S/ ${totalSoles.toLocaleString()} excede el límite de S/ 1,000 y requiere autorización.` 
                      : 'Este egreso puede ser registrado directamente según los límites establecidos.'
                    }}
                  </div>
                </div>
              </div>
            </div>

            <!-- Comentarios Adicionales -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Comentarios Adicionales (Opcional)
              </label>
              <textarea
                v-model="comentarios"
                rows="3"
                placeholder="Agrega cualquier comentario o justificación adicional para la aprobación..."
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 bg-white transition-colors resize-none"
              ></textarea>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Navegación Mejorada -->
    <div class="flex justify-between pt-8 mt-8 border-t border-gray-200">
      <button
        @click="anterior"
        class="px-6 py-3 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors flex items-center group"
      >
        <svg class="w-4 h-4 mr-2 group-hover:-translate-x-1 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
        </svg>
        Anterior
      </button>
      
      <div class="flex space-x-3">
        <!-- Botón dinámico según aprobación -->
        <button
          v-if="requiereAprobacionMayordomo"
          @click="solicitarAprobacion"
          :disabled="guardando"
          class="px-6 py-3 bg-yellow-500 text-white rounded-lg font-medium hover:bg-yellow-600 transition-colors flex items-center shadow-sm hover:shadow-md group disabled:opacity-50 disabled:cursor-not-allowed"
        >
          <svg v-if="!guardando" class="w-4 h-4 mr-2 group-hover:scale-110 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z"/>
          </svg>
          <svg v-else class="animate-spin w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"/>
          </svg>
          {{ guardando ? 'Enviando...' : 'Solicitar Aprobación' }}
        </button>
        
        <button
          v-else
          @click="registrarEgreso"
          :disabled="guardando"
          class="px-6 py-3 bg-purple-600 text-white rounded-lg font-medium hover:bg-purple-700 transition-colors flex items-center shadow-sm hover:shadow-md group disabled:opacity-50 disabled:cursor-not-allowed"
        >
          <svg v-if="!guardando" class="w-4 h-4 mr-2 group-hover:scale-110 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
          </svg>
          <svg v-else class="animate-spin w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"/>
          </svg>
          {{ guardando ? 'Registrando...' : 'Registrar Egreso' }}
        </button>

        <button
          @click="guardarBorrador"
          :disabled="guardando"
          class="px-6 py-3 border border-gray-300 text-gray-700 rounded-lg font-medium hover:bg-gray-50 transition-colors flex items-center group disabled:opacity-50 disabled:cursor-not-allowed"
        >
          <svg class="w-4 h-4 mr-2 group-hover:scale-110 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7H5a2 2 0 00-2 2v9a2 2 0 002 2h14a2 2 0 002-2V9a2 2 0 00-2-2h-3m-1 4l-3 3m0 0l-3-3m3 3V4"/>
          </svg>
          Guardar Borrador
        </button>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { useAuth } from '~/composables/useAuth'

interface Props {
  datos: any
}

interface Emits {
  (e: 'actualizar-datos', datos: any): void
  (e: 'siguiente'): void
  (e: 'anterior'): void
  (e: 'completar'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()
const { user } = useAuth()

// Estado local
const comentarios = ref('')
const guardando = ref(false)
const errorGuardado = ref<string | null>(null)

// Computed
const requiereAprobacionMayordomo = computed(() => {
  const totalSoles = calcularTotal() * (props.datos.pago?.tipoCambio || 1)
  return totalSoles > 1000
})

const totalSoles = computed(() => {
  const total = calcularTotal()
  return total * (props.datos.pago?.tipoCambio || 1)
})

// Métodos
const obtenerNombreTipoGasto = (tipo: string) => {
  const tipos: { [key: string]: string } = {
    corriente: 'Gasto Corriente',
    capital: 'Gasto de Capital',
    extraordinario: 'Gasto Extraordinario',
    formacion: 'Formación y Capacitación'
  }
  return tipos[tipo] || tipo
}

const obtenerNombreMetodoPago = (metodo: string) => {
  const metodos: { [key: string]: string } = {
    transferencia: 'Transferencia Bancaria',
    cheque: 'Cheque',
    efectivo: 'Efectivo',
    tarjeta: 'Tarjeta de Crédito/Débito'
  }
  return metodos[metodo] || metodo
}

const obtenerTextoConfiguracionIGV = (configuracion: string) => {
  const textos: { [key: string]: string } = {
    incluido: 'IGV Incluido en el Precio',
    adicional: 'IGV Adicional al Precio',
    sin: 'Sin IGV'
  }
  return textos[configuracion] || configuracion
}

const formatFecha = (fecha: string) => {
  if (!fecha) return ''
  return new Date(fecha).toLocaleDateString('es-ES')
}

const getSimboloMoneda = (moneda: string) => {
  switch (moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return moneda
  }
}

const calcularSubtotal = () => {
  return props.datos.items?.reduce((sum: number, item: any) => sum + item.subtotal, 0) || 0
}

const calcularBaseImponible = () => {
  if (props.datos.configuracionIGV === 'incluido') {
    return calcularSubtotal() / (1 + ((props.datos.porcentajeIGV || 18) / 100))
  }
  return calcularSubtotal()
}

const calcularIGV = () => {
  if (props.datos.configuracionIGV === 'sin') return 0
  
  const subtotal = calcularSubtotal()
  const porcentaje = props.datos.porcentajeIGV || 18
  
  if (props.datos.configuracionIGV === 'incluido') {
    return subtotal - calcularBaseImponible()
  }
  
  return subtotal * (porcentaje / 100)
}

const calcularTotal = () => {
  if (props.datos.configuracionIGV === 'incluido') {
    return calcularSubtotal()
  }
  return calcularSubtotal() + calcularIGV()
}

const anterior = () => {
  emit('anterior')
}

const guardarBorrador = async () => {
  console.log('Guardando borrador...', { 
    ...props.datos, 
    comentarios: comentarios.value,
    estado: 'borrador'
  })
  navigateTo('/egresos')
}

const solicitarAprobacion = async () => {
  try {
    guardando.value = true
    errorGuardado.value = null

    // Preparar datos para solicitud
    const solicitudData = {
      solicitante_id: user.value?.id || '',
      solicitante_nombre: user.value?.name || 'Usuario',
      proveedor_id: props.datos.proveedor_id,
      proveedor_nombre: props.datos.proveedor_nombre,
      tipo_gasto: props.datos.tipoGasto,
      categoria: props.datos.categoria,
      descripcion: props.datos.descripcion || comentarios.value,
      monto_total: totalSoles.value,
      moneda: props.datos.pago?.moneda || 'PEN',
      tipo_cambio: props.datos.pago?.tipoCambio || 1.000,
      justificacion: comentarios.value,
      urgencia: 'normal',
      metodo_pago: props.datos.pago?.metodo || 'transferencia',
      fecha_requerida: props.datos.documento?.fechaVencimiento || null,
      
      // Información del documento
      tipo_documento: props.datos.documento?.tipo || 'factura',
      serie: props.datos.documento?.serie || '',
      numero: props.datos.documento?.numero || '',
      fecha_emision: props.datos.documento?.fechaEmision || new Date().toISOString().split('T')[0],
      
      // Items
      items: props.datos.items?.map((item: any) => ({
        descripcion: item.descripcion,
        cantidad: item.cantidad,
        precio_unitario: item.precioUnitario,
        subtotal: item.subtotal
      })) || [],
      
      // Totales
      subtotal: calcularSubtotal(),
      igv: calcularIGV(),
      total: calcularTotal(),
      configuracion_igv: props.datos.configuracionIGV,
      porcentaje_igv: props.datos.porcentajeIGV || 18
    }

    const response: any = await $fetch('/api/egresos/solicitudes', {
      method: 'POST',
      body: solicitudData
    })

    if (response.success) {
      // Actualizar datos con la solicitud creada
      emit('actualizar-datos', {
        solicitudCreada: response.data,
        requiereAprobacion: true
      })
      
      // Avanzar al paso 5
      emit('siguiente')
    } else {
      errorGuardado.value = response.message || 'Error al crear solicitud'
      alert(errorGuardado.value)
    }
  } catch (error: any) {
    console.error('Error al solicitar aprobación:', error)
    errorGuardado.value = error.data?.message || error.message || 'Error al crear solicitud'
    alert(errorGuardado.value)
  } finally {
    guardando.value = false
  }
}

const registrarEgreso = async () => {
  try {
    guardando.value = true
    errorGuardado.value = null

    // Preparar datos para egreso directo
    const egresoData = {
      idproveedor: props.datos.proveedor_id,
      tipo_documento: props.datos.documento?.tipo || 'factura',
      serie: props.datos.documento?.serie || 'F001',
      numero: props.datos.documento?.numero || '000001',
      fecha: props.datos.documento?.fechaEmision || new Date().toISOString().split('T')[0],
      orden_compra: null,
      observaciones: props.datos.descripcion || comentarios.value,
      moneda: props.datos.pago?.moneda || 'PEN',
      categoria: props.datos.categoria || null,
      categoria_id: props.datos.categoria_id || null,
      tipo_gasto: props.datos.tipoGasto || null,
      
      // Detalles
      detalles: props.datos.items?.map((item: any) => ({
        descripcion: item.descripcion,
        cantidad: item.cantidad,
        precio: item.precioUnitario
      })) || [],
      
      // Pagos (opcional)
      pagos: props.datos.pago?.metodo ? [{
        fecha: new Date().toISOString().split('T')[0],
        monto: calcularTotal(),
        moneda: props.datos.pago?.moneda || 'PEN',
        metodo_pago: props.datos.pago?.metodo
      }] : []
    }

    const response: any = await $fetch('/api/egresos', {
      method: 'POST',
      body: egresoData
    })

    if (response.success) {
      // Actualizar datos con el egreso creado
      emit('actualizar-datos', {
        egresoCreado: response.data,
        requiereAprobacion: false
      })
      
      // Avanzar al paso 5
      emit('siguiente')
    } else {
      errorGuardado.value = response.message || 'Error al crear egreso'
      alert(errorGuardado.value)
    }
  } catch (error: any) {
    console.error('Error al registrar egreso:', error)
    errorGuardado.value = error.data?.message || error.message || 'Error al crear egreso'
    alert(errorGuardado.value)
  } finally {
    guardando.value = false
  }
}
</script>