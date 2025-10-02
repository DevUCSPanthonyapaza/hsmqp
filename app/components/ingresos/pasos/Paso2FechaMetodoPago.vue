<template>
  <div class="space-y-6">
    <!-- Información previa seleccionada -->
    <div class="bg-gray-50 p-4 rounded-lg">
      <h3 class="text-lg font-medium text-gray-900 mb-3">Información del Documento</h3>
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 text-sm">
        <div>
          <span class="font-medium text-gray-700">Comprobante:</span>
          <div class="text-gray-900">{{ formatearTipoDocumento(datosVenta.tipoDocumento) }}</div>
        </div>
        <div>
          <span class="font-medium text-gray-700">Número:</span>
          <div class="text-gray-900">{{ datosVenta.serie }}-{{ datosVenta.numero }}</div>
        </div>
        <div>
          <span class="font-medium text-gray-700">Tipo:</span>
          <div class="text-gray-900">{{ formatearTipoReceptor(datosVenta.tipoReceptor) }}</div>
        </div>
        <div>
          <span class="font-medium text-gray-700">Documento:</span>
          <div class="text-gray-900">{{ obtenerDocumentoCompleto() }}</div>
        </div>
      </div>
      <div class="mt-3 pt-3 border-t border-gray-200">
        <div>
          <span class="font-medium text-gray-700">Nombre/Razón:</span>
          <div class="text-gray-900">{{ datosVenta.receptor?.nombre || 'No seleccionado' }}</div>
        </div>
        <div v-if="datosVenta.receptor?.direccion" class="mt-1">
          <span class="font-medium text-gray-700">Dirección:</span>
          <div class="text-gray-900">{{ datosVenta.receptor.direccion }}</div>
        </div>
        <!-- Información del beneficiario -->
        <div v-if="datosVenta.tieneBeneficiario && datosVenta.beneficiario" class="mt-3 pt-3 border-t border-gray-200">
          <div class="bg-blue-50 p-3 rounded-lg">
            <div class="flex items-center mb-2">
              <svg class="w-4 h-4 text-blue-500 mr-2" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M10 9a3 3 0 100-6 3 3 0 000 6zm-7 9a7 7 0 1114 0H3z" clip-rule="evenodd" />
              </svg>
              <span class="font-medium text-blue-700">Beneficiario:</span>
            </div>
            <div class="text-sm text-blue-600">
              <div><strong>Hermano:</strong> {{ datosVenta.beneficiario.nombre }}</div>
              <div><strong>Código:</strong> {{ datosVenta.beneficiario.codigo }}</div>
            </div>
            <div class="text-xs text-blue-500 mt-1">
              Esta factura es pagada por la empresa para el hermano beneficiario
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Configuración de fecha y método de pago -->
    <div class="space-y-6">
      <h3 class="text-lg font-medium text-gray-900">Configuración de la Venta</h3>
      
      <div class="flex align-items gap-4">

        <!-- Fecha de emisión -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Fecha de Emisión *
          </label>
          <input
            v-model="datosLocales.fechaEmision"
            @change="actualizarDatos"
            type="date"
            required
            class="w-full md:w-auto px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
  
        <!-- Método de pago -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Método de Pago *
          </label>
          <div v-if="cargandoMetodos" class="flex items-center text-gray-500">
            <div class="animate-spin rounded-full h-4 w-4 border-b-2 border-gray-500 mr-2"></div>
            Cargando métodos de pago...
          </div>
          <select
            v-else
            v-model="datosLocales.metodoPago"
            @change="actualizarDatos"
            required
            class="w-full md:w-auto px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Seleccionar método de pago...</option>
            <option
              v-for="metodo in metodosPago"
              :key="metodo.id"
              :value="metodo.codigo"
            >
              {{ metodo.nombre }}
            </option>
          </select>
        </div>

        <!-- Tipo de Pago -->
         <div class="space-y-3">
           <label class="block text-sm font-medium text-gray-700">
             Tipo de Pago *
           </label>
           <div class="flex space-x-6">
             <label class="flex items-center">
               <input
                 type="radio"
                 v-model="datosLocales.tipoPago"
                 value="CONTADO"
                 @change="actualizarDatos"
                 class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300"
               />
               <span class="ml-2 text-sm text-gray-700">Contado</span>
             </label>
             <label class="flex items-center">
               <input
                 type="radio"
                 v-model="datosLocales.tipoPago"
                 value="CREDITO"
                 @change="actualizarDatos"
                 class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300"
               />
               <span class="ml-2 text-sm text-gray-700">Crédito</span>
             </label>
           </div>
         </div>
  
        <!-- Tipo de operación -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Tipo de Operación *
          </label>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <label class="flex items-center px-2 py-2 border rounded-lg cursor-pointer hover:bg-gray-50"
                   :class="{ 'border-blue-500 bg-blue-50': datosLocales.tipoOperacion === 'grabada' }">
              <input
                v-model="datosLocales.tipoOperacion"
                @change="actualizarDatos"
                type="radio"
                value="grabada"
                class="sr-only"
              />
              <div class="flex items-center">
                <div class="w-4 h-4 border-1 rounded-full mr-3"
                     :class="datosLocales.tipoOperacion === 'grabada' ? 'border-blue-500 bg-blue-500' : 'border-gray-300'">
                  <div v-if="datosLocales.tipoOperacion === 'grabada'" class="w-2 h-2 bg-white rounded-full mx-auto mt-0.5"></div>
                </div>
                <div>
                  <div class="text-sm font-medium text-gray-900">Operación Grabada</div>
                  <div class="text-xs text-gray-500">Operación sujeta a IGV (18%)</div>
                </div>
              </div>
            </label>
            
            <label class="flex items-center border rounded-lg cursor-pointer hover:bg-gray-50"
                   :class="{ 'border-blue-500 bg-blue-50': datosLocales.tipoOperacion === 'gratuita' }">
              <input
                v-model="datosLocales.tipoOperacion"
                @change="actualizarDatos"
                type="radio"
                value="gratuita"
                class="sr-only"
              />
              <div class="flex items-center">
                <div class="w-auto border-2 rounded-full mr-3"
                     :class="datosLocales.tipoOperacion === 'gratuita' ? 'border-blue-500 bg-blue-500' : 'border-gray-300'">
                  <div v-if="datosLocales.tipoOperacion === 'gratuita'" class="w-2 h-2 bg-white rounded-full mx-auto mt-0.5"></div>
                </div>
                <div>
                  <div class="text-sm font-medium text-gray-900">Operación Gratuita</div>
                  <div class="text-xs text-gray-500">Operación exenta de IGV</div>
                </div>
              </div>
            </label>
          </div>
          
        </div>
      </div>
      <!-- Información adicional sobre el tipo de operación -->
      <div v-if="datosLocales.tipoOperacion" class="p-4 rounded-lg"
           :class="datosLocales.tipoOperacion === 'grabada' ? 'bg-blue-50 border border-blue-200' : 'bg-green-50 border border-green-200'">
        <div class="flex items-start">
          <svg class="w-5 h-5 mt-0.5 mr-3"
               :class="datosLocales.tipoOperacion === 'grabada' ? 'text-blue-500' : 'text-green-500'"
               fill="currentColor" viewBox="0 0 20 20">
            <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd" />
          </svg>
          <div>
            <h4 class="font-medium"
                :class="datosLocales.tipoOperacion === 'grabada' ? 'text-blue-900' : 'text-green-900'">
              {{ datosLocales.tipoOperacion === 'grabada' ? 'Operación Grabada' : 'Operación Gratuita' }}
            </h4>
            <p class="text-sm mt-1"
               :class="datosLocales.tipoOperacion === 'grabada' ? 'text-blue-700' : 'text-green-700'">
              <template v-if="datosLocales.tipoOperacion === 'grabada'">
                Esta operación estará sujeta al Impuesto General a las Ventas (IGV) del 18%. 
                El IGV se calculará automáticamente sobre el subtotal de los conceptos que lo requieran.
              </template>
              <template v-else>
                Esta operación está exenta del Impuesto General a las Ventas (IGV). 
                No se aplicará ningún impuesto adicional sobre los conceptos seleccionados.
              </template>
            </p>
          </div>
        </div>
      </div>

    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, watch } from 'vue'
import { useMetodosPago } from '~/composables/useMetodosPago'

// Props
interface Props {
  datosVenta: any
}

const props = defineProps<Props>()

// Emits
const emit = defineEmits<{
  'actualizar': [datos: any]
}>()

// Composables
const { metodosPago, obtenerMetodosPago, loading: cargandoMetodos } = useMetodosPago()

// Estado reactivo
const datosLocales = ref({
  fechaEmision: props.datosVenta.fechaEmision || new Date().toISOString().split('T')[0],
  metodoPago: props.datosVenta.metodoPago || '',
  tipoPago: props.datosVenta.tipoPago || 'CONTADO',
  tipoOperacion: props.datosVenta.tipoOperacion || 'grabada'
})

// Métodos
const actualizarDatos = () => {
  emit('actualizar', datosLocales.value)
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
    '00': 'Código de Colegiatura',
    '6': 'RUC',
    '1': 'DNI'
  }
  return tipos[tipo] || tipo
}

const obtenerDocumentoCompleto = () => {
  if (!props.datosVenta.receptor) {
    return props.datosVenta.documentoReceptor || 'No seleccionado'
  }
  
  const receptor = props.datosVenta.receptor
  switch (props.datosVenta.tipoReceptor) {
    case '00': return receptor.codigo || receptor.id || 'No disponible'
    case '6': return receptor.ruc || 'No disponible'
    case '1': return receptor.dni || 'No disponible'
    default: return receptor.documento || props.datosVenta.documentoReceptor || 'No disponible'
  }
}

// Lifecycle
onMounted(async () => {
  await obtenerMetodosPago()
})

// Watchers
watch(() => props.datosVenta, (nuevosDatos) => {
  datosLocales.value = {
    fechaEmision: nuevosDatos.fechaEmision || new Date().toISOString().split('T')[0],
    metodoPago: nuevosDatos.metodoPago || '',
    tipoPago: nuevosDatos.tipoPago || 'CONTADO',
    tipoOperacion: nuevosDatos.tipoOperacion || 'grabada'
  }
}, { deep: true })
</script>