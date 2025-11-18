<template>
  <div class="max-w-4xl mx-auto">
    <!-- Header del Paso -->
    <div class="text-center mb-8">
      <div class="w-16 h-16 bg-purple-50 rounded-full flex items-center justify-center mx-auto mb-4">
        <svg class="w-8 h-8 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"/>
        </svg>
      </div>
      <h2 class="text-2xl font-bold text-gray-900 mb-2">Detalle del Gasto</h2>
      <p class="text-gray-600">Agrega los items y conceptos del gasto</p>
    </div>

    <!-- Resumen Rápido -->
    <div class="bg-blue-50 border border-blue-200 rounded-xl p-4 mb-6">
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4 text-sm">
        <div>
          <div class="text-blue-700 font-medium">Proveedor</div>
          <div class="text-blue-900">{{ datos.proveedor?.nombre || 'No seleccionado' }}</div>
        </div>
        <div>
          <div class="text-blue-700 font-medium">Tipo de Gasto</div>
          <div class="text-blue-900">{{ obtenerNombreTipoGasto(datos.tipoGasto) }}</div>
        </div>
        <div>
          <div class="text-blue-700 font-medium">Moneda</div>
          <div class="text-blue-900">{{ datos.pago?.moneda || 'PEN' }}</div>
          <div v-if="datos.pago?.moneda !== 'PEN'" class="text-xs text-blue-600">
            Tipo cambio: {{ datos.pago?.tipoCambio }}
          </div>
        </div>
      </div>
    </div>

    <!-- Configuración de IGV -->
    <div class="bg-white border border-gray-200 rounded-lg p-4 mb-6">
      <div class="flex items-center justify-between mb-4">
        <div>
          <div class="font-medium text-gray-900">Configuración de Impuestos</div>
          <div class="text-sm text-gray-600">Gestiona el IGV para este egreso</div>
        </div>
      </div>
      
      <div class="flex items-center space-x-6">
        <div class="flex items-center space-x-4">
          <div class="flex items-center">
            <input
              type="radio"
              id="igv-incluido"
              v-model="configuracionIGV"
              value="incluido"
              class="w-4 h-4 text-primary border-gray-300 focus:ring-primary"
            >
            <label for="igv-incluido" class="ml-2 text-sm text-gray-700">
              IGV Incluido
            </label>
          </div>
          <div class="flex items-center">
            <input
              type="radio"
              id="igv-adicional"
              v-model="configuracionIGV"
              value="adicional"
              class="w-4 h-4 text-primary border-gray-300 focus:ring-primary"
            >
            <label for="igv-adicional" class="ml-2 text-sm text-gray-700">
              IGV Adicional
            </label>
          </div>
          <div class="flex items-center">
            <input
              type="radio"
              id="sin-igv"
              v-model="configuracionIGV"
              value="sin"
              class="w-4 h-4 text-primary border-gray-300 focus:ring-primary"
            >
            <label for="sin-igv" class="ml-2 text-sm text-gray-700">
              Sin IGV
            </label>
          </div>
        </div>

        <!-- Porcentaje de IGV -->
        <div v-if="configuracionIGV !== 'sin'" class="flex items-center space-x-3">
          <label class="text-sm font-medium text-gray-700">Porcentaje IGV:</label>
          <div class="flex items-center space-x-2">
            <input
              v-model="porcentajeIGV"
              type="number"
              min="0"
              max="100"
              step="0.1"
              class="w-20 px-2 py-1 border border-gray-300 rounded focus:ring-1 focus:ring-primary focus:border-primary bg-white"
            >
            <span class="text-sm text-gray-600">%</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Items del Gasto -->
    <div class="space-y-4">
      <!-- Header de la tabla -->
      <div class="grid grid-cols-12 gap-4 px-4 py-3 bg-gray-50 rounded-lg text-sm font-medium text-gray-700">
        <div class="col-span-5">Descripción</div>
        <div class="col-span-2 text-right">Cantidad</div>
        <div class="col-span-2 text-right">Precio Unit.</div>
        <div class="col-span-2 text-right">Subtotal</div>
        <div class="col-span-1"></div>
      </div>

      <!-- Items -->
      <div 
        v-for="(item, index) in datosLocales.items"
        :key="index"
        class="grid grid-cols-12 gap-4 px-4 py-3 bg-white border border-gray-200 rounded-lg items-center hover:bg-gray-50 transition-colors"
      >
        <!-- Descripción -->
        <div class="col-span-5">
          <input
            v-model="item.descripcion"
            type="text"
            placeholder="Descripción del item..."
            class="w-full px-2 py-1 border border-gray-300 rounded focus:ring-1 focus:ring-primary focus:border-primary bg-transparent text-sm"
            @input="actualizarItem(index)"
          >
        </div>

        <!-- Cantidad -->
        <div class="col-span-2">
          <input
            v-model="item.cantidad"
            type="number"
            min="1"
            step="1"
            class="w-full px-2 py-1 border border-gray-300 rounded focus:ring-1 focus:ring-primary focus:border-primary bg-transparent text-sm text-right"
            @input="actualizarItem(index)"
          >
        </div>

        <!-- Precio Unitario -->
        <div class="col-span-2">
          <div class="relative">
            <span class="absolute left-2 top-1/2 -translate-y-1/2 text-gray-500 text-sm">
              {{ getSimboloMoneda(datos.pago?.moneda) }}
            </span>
            <input
              v-model="item.precioUnitario"
              type="number"
              step="0.01"
              min="0"
              class="w-full pl-6 pr-2 py-1 border border-gray-300 rounded focus:ring-1 focus:ring-primary focus:border-primary bg-transparent text-sm text-right"
              @input="actualizarItem(index)"
              placeholder="0.00"
            >
          </div>
          <!-- Mostrar conversión si la moneda no es PEN -->
          <div 
            v-if="datos.pago?.moneda !== 'PEN' && item.precioUnitario > 0"
            class="text-xs text-gray-500 text-right mt-1"
          >
            S/ {{ (item.precioUnitario * (datos.pago?.tipoCambio || 1)).toFixed(2) }}
          </div>
        </div>

        <!-- Subtotal -->
        <div class="col-span-2 text-right">
          <div class="text-sm font-medium text-gray-900">
            {{ getSimboloMoneda(datos.pago?.moneda) }} {{ calcularSubtotalItem(item).toFixed(2) }}
          </div>
          <!-- Mostrar conversión del subtotal si la moneda no es PEN -->
          <div 
            v-if="datos.pago?.moneda !== 'PEN' && calcularSubtotalItem(item) > 0"
            class="text-xs text-gray-500"
          >
            S/ {{ (calcularSubtotalItem(item) * (datos.pago?.tipoCambio || 1)).toFixed(2) }}
          </div>
        </div>

        <!-- Eliminar -->
        <div class="col-span-1 text-center">
          <button
            @click="eliminarItem(index)"
            class="p-1 text-gray-400 hover:text-red-500 transition-colors group"
            title="Eliminar item"
          >
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/>
            </svg>
          </button>
        </div>
      </div>

      <!-- Agregar Item -->
      <button
        @click="agregarItem"
        class="w-full p-4 border-2 border-dashed border-gray-300 rounded-lg hover:border-primary hover:bg-primary/5 transition-colors text-gray-600 hover:text-primary group"
      >
        <div class="flex items-center justify-center space-x-2">
          <svg class="w-5 h-5 group-hover:scale-110 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
          </svg>
          <span class="font-medium">Agregar Item</span>
        </div>
      </button>
    </div>

    <!-- Totales -->
    <div class="mt-8 p-6 bg-gray-50 rounded-xl">
      <div class="max-w-xs ml-auto space-y-3">
        <!-- Subtotal -->
        <div class="flex justify-between text-sm">
          <span class="text-gray-600">Subtotal:</span>
          <span class="font-medium text-gray-900">
            {{ getSimboloMoneda(datos.pago?.moneda) }} {{ baseImponible.toFixed(2) }}
          </span>
          <div 
            v-if="datos.pago?.moneda !== 'PEN'"
            class="text-xs text-gray-500"
          >
            S/ {{ (baseImponible * (datos.pago?.tipoCambio || 1)).toFixed(2) }}
          </div>
        </div>

        <!-- IGV (condicional) -->
        <div v-if="configuracionIGV !== 'sin'" class="flex justify-between text-sm">
          <span class="text-gray-600">
            IGV ({{ porcentajeIGV }}%):
            <span v-if="configuracionIGV === 'incluido'" class="text-xs text-gray-500">(Incluido)</span>
          </span>
          <span class="font-medium text-gray-900">
            {{ getSimboloMoneda(datos.pago?.moneda) }} {{ igvCalculado.toFixed(2) }}
          </span>
          <div 
            v-if="datos.pago?.moneda !== 'PEN'"
            class="text-xs text-gray-500"
          >
            S/ {{ (igvCalculado * (datos.pago?.tipoCambio || 1)).toFixed(2) }}
          </div>
        </div>

        <!-- Total -->
        <div class="flex justify-between text-lg border-t border-gray-200 pt-3">
          <span class="font-semibold text-gray-900">Total:</span>
          <span class="font-bold text-primary">
            {{ getSimboloMoneda(datos.pago?.moneda) }} {{ totalCalculado.toFixed(2) }}
          </span>
        </div>

        <!-- Equivalente en Soles -->
        <div 
          v-if="datos.pago?.moneda !== 'PEN'"
          class="flex justify-between text-sm pt-2 border-t border-gray-200"
        >
          <span class="text-gray-600">Equivalente en Soles:</span>
          <span class="font-medium text-gray-900">
            S/ {{ totalSoles.toFixed(2) }}
          </span>
        </div>

        <!-- Desglose si IGV está incluido -->
        <div 
          v-if="configuracionIGV === 'incluido'"
          class="bg-blue-50 p-3 rounded text-xs text-blue-700 mt-2"
        >
          <div class="font-medium mb-1">Desglose del Total:</div>
          <div class="flex justify-between">
            <span>Base Imponible:</span>
            <span>{{ getSimboloMoneda(datos.pago?.moneda) }} {{ baseImponible.toFixed(2) }}</span>
          </div>
          <div class="flex justify-between">
            <span>IGV Incluido:</span>
            <span>{{ getSimboloMoneda(datos.pago?.moneda) }} {{ igvCalculado.toFixed(2) }}</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Navegación -->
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
      
      <button
        @click="siguiente"
        :disabled="!formularioValido"
        :class="[
          'px-6 py-3 rounded-lg font-medium transition-all duration-200 flex items-center group',
          formularioValido
            ? 'bg-purple-600 text-white hover:bg-purple-500/90 shadow-sm hover:shadow-md'
            : 'bg-gray-100 text-gray-400 cursor-not-allowed'
        ]"
      >
        Continuar
        <svg class="w-4 h-4 ml-2 group-hover:translate-x-1 transition-transform" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
        </svg>
      </button>
    </div>
  </div>
</template>

<script lang="ts" setup>
interface ItemGasto {
  descripcion: string
  cantidad: number
  precioUnitario: number
  subtotal: number
}

interface Props {
  datos: any
}

interface Emits {
  (e: 'actualizar-datos', datos: any): void
  (e: 'siguiente'): void
  (e: 'anterior'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Datos locales del paso
const datosLocales = ref({
  items: [] as ItemGasto[]
})

// Variables reactivas para IGV
const configuracionIGV = ref<'incluido' | 'adicional' | 'sin'>('adicional')
const porcentajeIGV = ref(18)

// Computed
const formularioValido = computed(() => {
  return datosLocales.value.items.length > 0 && 
         datosLocales.value.items.every(item => 
           item.descripcion && item.cantidad > 0 && item.precioUnitario > 0
         )
})

const subtotal = computed(() => {
  return datosLocales.value.items.reduce((sum, item) => sum + item.subtotal, 0)
})

const baseImponible = computed(() => {
  if (configuracionIGV.value === 'incluido') {
    return subtotal.value / (1 + (porcentajeIGV.value / 100))
  }
  return subtotal.value
})

const igvCalculado = computed(() => {
  if (configuracionIGV.value === 'sin') return 0
  if (configuracionIGV.value === 'incluido') {
    return subtotal.value - baseImponible.value
  }
  return subtotal.value * (porcentajeIGV.value / 100)
})

const totalCalculado = computed(() => {
  if (configuracionIGV.value === 'incluido') {
    return subtotal.value // El total ya incluye IGV
  }
  return subtotal.value + igvCalculado.value
})

const totalSoles = computed(() => {
  return totalCalculado.value * (props.datos.pago?.tipoCambio || 1)
})

// Métodos
const agregarItem = () => {
  datosLocales.value.items.push({
    descripcion: '',
    cantidad: 1,
    precioUnitario: 0,
    subtotal: 0
  })
  onDatosCambiados()
}

const eliminarItem = (index: number) => {
  datosLocales.value.items.splice(index, 1)
  onDatosCambiados()
}

const actualizarItem = (index: number) => {
  const item = datosLocales.value.items[index]
  item.subtotal = item.cantidad * item.precioUnitario
  onDatosCambiados()
}

const calcularSubtotalItem = (item: ItemGasto) => {
  return item.cantidad * item.precioUnitario
}

const getSimboloMoneda = (moneda: string) => {
  switch (moneda) {
    case 'PEN': return 'S/'
    case 'USD': return '$'
    case 'EUR': return '€'
    default: return moneda
  }
}

const obtenerNombreTipoGasto = (tipo: string) => {
  const tipos: { [key: string]: string } = {
    corriente: 'Gasto Corriente',
    capital: 'Gasto de Capital',
    extraordinario: 'Gasto Extraordinario',
    formacion: 'Formación y Capacitación'
  }
  return tipos[tipo] || tipo
}

const onDatosCambiados = () => {
  // Actualizar datos locales con configuración de IGV
  const datosActualizados = {
    ...datosLocales.value,
    configuracionIGV: configuracionIGV.value,
    porcentajeIGV: porcentajeIGV.value,
    baseImponible: baseImponible.value,
    igv: igvCalculado.value,
    total: totalCalculado.value
  }
  emit('actualizar-datos', datosActualizados)
}

const siguiente = () => {
  if (formularioValido.value) {
    emit('siguiente')
  }
}

const anterior = () => {
  emit('anterior')
}

// Watchers para IGV
watch([configuracionIGV, porcentajeIGV], () => {
  onDatosCambiados()
})

// Inicializar con datos existentes
watchEffect(() => {
  if (props.datos) {
    datosLocales.value = { 
      ...datosLocales.value, 
      ...props.datos,
      items: props.datos.items || []
    }
    
    if (props.datos.configuracionIGV) {
      configuracionIGV.value = props.datos.configuracionIGV
    }
    if (props.datos.porcentajeIGV) {
      porcentajeIGV.value = props.datos.porcentajeIGV
    }
  }
})

// Agregar un item por defecto si no hay items
onMounted(() => {
  if (datosLocales.value.items.length === 0) {
    agregarItem()
  }
})
</script>