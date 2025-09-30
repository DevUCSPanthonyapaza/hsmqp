<template>
  <div class="space-y-6">
    <!-- Título -->
    <div class="text-center">
      <h2 class="text-2xl font-bold text-gray-900">Previsualización de la Venta</h2>
      <p class="text-gray-600 mt-2">Revisa todos los datos antes de generar el comprobante</p>
    </div>

    <!-- Información del comprobante -->
    <div class="bg-white border border-gray-200 rounded-lg shadow-sm">
      <div class="px-6 py-4 border-b border-gray-200 bg-gray-50">
        <h3 class="text-lg font-semibold text-gray-900">Información del Comprobante</h3>
      </div>
      <div class="p-6">
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Documento</label>
            <div class="text-lg font-semibold text-gray-900">{{ formatearTipoDocumento(datosVenta?.tipoDocumento) }}</div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Serie y Número</label>
            <div class="text-lg font-semibold text-gray-900">{{ datosVenta?.serie }}-{{ datosVenta?.numero }}</div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Fecha de Emisión</label>
            <div class="text-lg font-semibold text-gray-900">{{ formatearFecha(datosVenta?.fechaEmision) }}</div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Método de Pago</label>
            <div class="text-lg font-semibold text-gray-900">{{ obtenerNombreMetodoPago(datosVenta?.metodoPago) }}</div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Operación</label>
            <div class="text-lg font-semibold text-gray-900 capitalize">{{ datosVenta?.tipoOperacion }}</div>
          </div>
        </div>
      </div>
    </div>

    <!-- Información del receptor -->
    <div class="bg-white border border-gray-200 rounded-lg shadow-sm">
      <div class="px-6 py-4 border-b border-gray-200 bg-gray-50">
        <h3 class="text-lg font-semibold text-gray-900">Información del Receptor</h3>
      </div>
      <div class="p-6">
        <div v-if="datosVenta?.receptor" class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Receptor</label>
            <div class="text-gray-900">{{ formatearTipoReceptor(datosVenta?.tipoReceptor) }}</div>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Número de Documento</label>
            <div class="text-gray-900 font-mono">{{ obtenerDocumentoCompleto(datosVenta?.receptor, datosVenta?.tipoReceptor) }}</div>
          </div>
          <div class="md:col-span-2">
            <label class="block text-sm font-medium text-gray-700 mb-1">
              {{ datosVenta?.tipoReceptor === '6' ? 'Razón Social' : 'Nombre Completo' }}
            </label>
            <div class="text-lg font-semibold text-gray-900">{{ obtenerNombreCompleto(datosVenta?.receptor, datosVenta?.tipoReceptor) }}</div>
          </div>
          <div v-if="obtenerDireccion(datosVenta?.receptor)" class="md:col-span-2">
            <label class="block text-sm font-medium text-gray-700 mb-1">Dirección</label>
            <div class="text-gray-900">{{ obtenerDireccion(datosVenta?.receptor) }}</div>
          </div>
          
          <!-- Información del beneficiario si existe -->
          <div v-if="datosVenta?.tieneBeneficiario && datosVenta?.beneficiario" class="md:col-span-2 mt-4 pt-4 border-t border-gray-200">
            <h4 class="text-md font-semibold text-gray-900 mb-3">Beneficiario (Hermano)</h4>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Código de Colegiatura</label>
                <div class="text-gray-900 font-mono">{{ datosVenta?.codigoBeneficiario || datosVenta?.beneficiario?.codigo }}</div>
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Nombre del Beneficiario</label>
                <div class="text-gray-900">{{ obtenerNombreBeneficiario(datosVenta?.beneficiario) }}</div>
              </div>
            </div>
          </div>
        </div>
        <div v-else class="text-center py-4 text-gray-500">
          <p>No se ha seleccionado un receptor</p>
        </div>
      </div>
    </div>

    <!-- Detalles de la venta -->
    <div class="bg-white border border-gray-200 rounded-lg shadow-sm">
      <div class="px-6 py-4 border-b border-gray-200 bg-gray-50">
        <h3 class="text-lg font-semibold text-gray-900">Detalles de la Venta</h3>
      </div>
      <div class="p-6">
        <div v-if="datosVenta?.detalles && datosVenta?.detalles?.length > 0">
          <!-- Tabla de detalles -->
          <div class="overflow-x-auto">
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Concepto
                  </th>
                  <th class="px-4 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Cantidad
                  </th>
                  <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Precio Unit.
                  </th>
                  <th class="px-4 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Descuento
                  </th>
                  <th class="px-4 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Total
                  </th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="(detalle, index) in datosVenta?.detalles" :key="index" class="hover:bg-gray-50">
                  <td class="px-4 py-4">
                    <div class="text-sm font-medium text-gray-900">
                      {{ detalle?.concepto?.nombre || 'Concepto no especificado' }}
                    </div>
                    <div v-if="detalle?.observacion" class="text-xs text-gray-500 mt-1">
                      {{ detalle?.observacion }}
                    </div>
                  </td>
                  <td class="px-4 py-4 text-center text-sm text-gray-900">
                    {{ detalle?.cantidad }}
                  </td>
                  <td class="px-4 py-4 text-right text-sm text-gray-900">
                    S/ {{ detalle?.precioUnitario ? parseFloat(detalle.precioUnitario).toFixed(2) : '0.00' }}
                  </td>
                  <td class="px-4 py-4 text-center text-sm text-gray-900">
                    {{ (detalle?.descuento || 0) > 0 ? `${detalle?.descuento}%` : '0' }}
                  </td>
                  <td class="px-4 py-4 text-right text-sm font-medium text-gray-900">
                    S/ {{ detalle?.total ? parseFloat(detalle.total).toFixed(2) : '0.00' }}
                  </td>
                </tr>
              </tbody>
            </table>
          </div>

          <!-- Totales -->
          <div class="mt-6 border-t pt-6">
            <div class="flex justify-end">
              <div class="w-full max-w-sm space-y-3">
                <div class="flex justify-between text-sm">
                  <span class="text-gray-600">Subtotal:</span>
                  <span class="font-medium text-gray-900">S/ {{ datosVenta?.subtotal ? Number(datosVenta.subtotal).toFixed(2) : '0.00' }}</span>
                </div>
                <div class="flex justify-between text-sm">
                  <span class="text-gray-600">IGV (18%):</span>
                  <span class="font-medium text-gray-900">S/ {{ datosVenta?.igv?.toFixed(2) || '0.00' }}</span>
                </div>
                <div class="flex justify-between text-lg font-bold border-t pt-3">
                  <span class="text-gray-900">Total:</span>
                  <span class="text-gray-900">S/ {{ datosVenta?.total?.toFixed(2) || '0.00' }}</span>
                </div>
              </div>
            </div>
          </div>

          <!-- Información sobre IGV -->
          <div class="mt-4 p-4 rounded-md"
               :class="datosVenta?.tipoOperacion === 'grabada' ? 'bg-blue-50 border border-blue-200' : 'bg-green-50 border border-green-200'">
            <div class="flex items-start">
              <svg class="w-5 h-5 mt-0.5 mr-3" 
                   :class="datosVenta?.tipoOperacion === 'grabada' ? 'text-blue-500' : 'text-green-500'"
                   fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd" />
              </svg>
              <div class="text-sm"
                   :class="datosVenta?.tipoOperacion === 'grabada' ? 'text-blue-700' : 'text-green-700'">
                <p class="font-medium mb-1">
                  {{ datosVenta?.tipoOperacion === 'grabada' ? 'Operación Gravada' : 'Operación Gratuita' }}
                </p>
                <p>
                  <template v-if="datosVenta?.tipoOperacion === 'grabada'">
                    Se aplicará IGV (18%) sobre los conceptos que correspondan según la normativa SUNAT.
                  </template>
                  <template v-else>
                    Esta operación está exenta del IGV según la normativa SUNAT.
                  </template>
                </p>
              </div>
            </div>
          </div>
        </div>
        <div v-else class="text-center py-8 text-gray-500">
          <svg class="w-12 h-12 mx-auto mb-4 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
          </svg>
          <p class="text-lg font-medium">No hay detalles de venta</p>
          <p class="text-sm">Regresa al paso anterior para agregar conceptos</p>
        </div>
      </div>
    </div>

    <!-- Validaciones y advertencias -->
    <div v-if="validaciones.length > 0" class="bg-red-50 border border-red-200 rounded-lg p-4">
      <div class="flex items-start">
        <svg class="w-5 h-5 text-red-500 mt-0.5 mr-3" fill="currentColor" viewBox="0 0 20 20">
          <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
        </svg>
        <div>
          <h4 class="text-sm font-medium text-red-800 mb-2">Se encontraron los siguientes errores:</h4>
          <ul class="text-sm text-red-700 space-y-1">
            <li v-for="(validacion, index) in validaciones" :key="index" class="flex items-start">
              <span class="inline-block w-1.5 h-1.5 bg-red-500 rounded-full mt-2 mr-2 flex-shrink-0"></span>
              {{ validacion }}
            </li>
          </ul>
        </div>
      </div>
    </div>

  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import { useMetodosPago } from '~/composables/useMetodosPago'

// Props
interface Props {
  datosVenta: any
}

const props = defineProps<Props>()

// Emits
const emit = defineEmits<{
  'confirmar': []
  'regresar': []
  'cancelar': []
}>()

// Composables
const { metodosPago } = useMetodosPago()

// Estado reactivo
const generandoVenta = ref(false)

// Debug: Log de datos recibidos
console.log('Paso4 - Datos recibidos:', props.datosVenta)

// Watcher para detectar cambios en los datos
watch(() => props.datosVenta, (newData) => {
  console.log('Paso4 - Datos actualizados:', newData)
}, { deep: true, immediate: true })

// Computed
const validaciones = computed(() => {
  const errores: string[] = []
  
  // Validar información básica
  if (!props.datosVenta.tipoDocumento) {
    errores.push('Debe seleccionar un tipo de documento')
  }
  
  if (!props.datosVenta.serie || !props.datosVenta.numero) {
    errores.push('Debe especificar la serie y número del comprobante')
  }
  
  if (!props.datosVenta.fechaEmision) {
    errores.push('Debe especificar la fecha de emisión')
  }
  
  if (!props.datosVenta.metodoPago) {
    errores.push('Debe seleccionar un método de pago')
  }
  
  if (!props.datosVenta.tipoOperacion) {
    errores.push('Debe especificar el tipo de operación')
  }
  
  // Validar receptor
  if (!props.datosVenta.receptor) {
    errores.push('Debe seleccionar un receptor para el comprobante')
  }
  
  // Validar detalles
  if (!props.datosVenta.detalles || props.datosVenta.detalles.length === 0) {
    errores.push('Debe agregar al menos un concepto a la venta')
  } else {
    // Validar cada detalle
    props.datosVenta.detalles.forEach((detalle: any, index: number) => {
      if (!detalle.concepto) {
        errores.push(`El concepto ${index + 1} no tiene un producto/servicio seleccionado`)
      }
      if (!detalle.cantidad || detalle.cantidad <= 0) {
        errores.push(`El concepto ${index + 1} debe tener una cantidad mayor a 0`)
      }
      if (isNaN(Number(detalle.precioUnitario)) || Number(detalle.precioUnitario) <= 0) {
        errores.push(`El concepto ${index + 1} debe tener un precio unitario mayor a 0`)
      }
    })
  }
  
  // Validar totales
  if (!props.datosVenta.total || props.datosVenta.total <= 0) {
    errores.push('El total de la venta debe ser mayor a 0')
  }
  
  return errores
})

// Métodos
const confirmarVenta = async () => {
  if (validaciones.value.length > 0) {
    return
  }
  
  generandoVenta.value = true
  
  try {
    // Emitir evento para confirmar la venta
    emit('confirmar')
  } catch (error) {
    console.error('Error al generar la venta:', error)
  } finally {
    generandoVenta.value = false
  }
}

const formatearTipoDocumento = (tipo: string) => {
  const tipos: Record<string, string> = {
    'BOLETA': 'Boleta de Venta',
    'FACTURA': 'Factura',
    'NOTA_CREDITO': 'Nota de Crédito',
    'NOTA_DEBITO': 'Nota de Débito'
  }
  return tipos[tipo] || tipo
}

const formatearTipoReceptor = (tipo: string) => {
  const tipos: Record<string, string> = {
    '00': 'Código de Hermano',
    '1': 'DNI',
    '6': 'RUC'
  }
  return tipos[tipo] || tipo
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return ''
  return new Date(fecha).toLocaleDateString('es-PE', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const obtenerDocumentoCompleto = (receptor: any, tipoReceptor: string) => {
  if (!receptor) return ''
  
  switch (tipoReceptor) {
    case '00': // Hermano
      return receptor.codigo || receptor.id || ''
    case '6': // RUC
      return receptor.ruc || ''
    case '1': // DNI
      return receptor.dni || ''
    default:
      return receptor.documento || receptor.dni || ''
  }
}

const obtenerNombreCompleto = (receptor: any, tipoReceptor: string) => {
  if (!receptor) return ''
  
  // Primero intentar con el campo 'nombre' que es el que está llegando
  if (receptor.nombre) {
    return receptor.nombre
  }
  
  // Fallback a otros campos posibles
  switch (tipoReceptor) {
    case '00': // Hermano
      return `${receptor.nombres || ''} ${receptor.apellidos || ''}`.trim() || receptor.nombre || ''
    case '6': // RUC - Empresa
      return receptor.razon_social || receptor.nombre || ''
    case '1': // DNI - Cliente
      return `${receptor.nombres || ''} ${receptor.apellidos || ''}`.trim() || receptor.nombre || ''
    default:
      return receptor.nombre || `${receptor.nombres || ''} ${receptor.apellidos || ''}`.trim() || ''
  }
}

const obtenerDireccion = (receptor: any) => {
  if (!receptor) return ''
  return receptor.direccion || ''
}

const obtenerNombreBeneficiario = (beneficiario: any) => {
  if (!beneficiario) return ''
  
  // Intentar diferentes formatos de nombre
  if (beneficiario.nombres && beneficiario.apellidos) {
    return `${beneficiario.nombres} ${beneficiario.apellidos}`.trim()
  }
  
  if (beneficiario.nombre) {
    return beneficiario.nombre
  }
  
  return beneficiario.nombre_completo || ''
}

const obtenerNombreMetodoPago = (codigo: string | number) => {
  if (!codigo) return 'No especificado'
  const metodo = metodosPago.value.find(m => m.codigo === String(codigo))
  return metodo?.nombre || `Método ${codigo}`
}

// Lifecycle
onMounted(() => {
  // Scroll al inicio del componente
  window.scrollTo({ top: 0, behavior: 'smooth' })
  
  // Debug adicional en mounted
  console.log('Paso4 - Mounted - Datos:', props.datosVenta)
  console.log('Paso4 - Detalles:', props.datosVenta?.detalles)
  console.log('Paso4 - Receptor:', props.datosVenta?.receptor)
})
</script>