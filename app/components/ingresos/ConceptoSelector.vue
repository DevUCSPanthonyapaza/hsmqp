<template>
  <div class="space-y-4">
    <!-- Búsqueda de conceptos -->
    <div>
      <label class="block text-sm font-medium text-gray-700 mb-2">
        Buscar Concepto
      </label>
      <div class="relative">
        <input
          v-model="searchTerm"
          type="text"
          placeholder="Buscar por código o descripción..."
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          @input="buscarConceptos"
        />
        <div v-if="loading" class="absolute right-3 top-2.5">
          <div class="animate-spin rounded-full h-5 w-5 border-b-2 border-blue-600"></div>
        </div>
      </div>
    </div>

    <!-- Lista de conceptos encontrados -->
    <div v-if="conceptos.length > 0" class="max-h-60 overflow-y-auto border border-gray-200 rounded-md">
      <div class="p-2 text-sm font-medium text-gray-700 bg-gray-50 border-b">
        Conceptos encontrados ({{ conceptos.length }})
      </div>
      <div
        v-for="concepto in conceptos"
        :key="concepto.id"
        class="p-3 border-b border-gray-100 hover:bg-gray-50 cursor-pointer transition-colors"
        @click="seleccionarConcepto(concepto)"
      >
        <div class="flex justify-between items-start">
          <div class="flex-1">
            <div class="font-medium text-gray-900">{{ concepto.codigo }}</div>
            <div class="text-sm text-gray-600">{{ concepto.nombre }}</div>
            <div class="flex items-center gap-2 mt-1">
              <span class="text-xs px-2 py-1 rounded-full" :class="{
                'bg-green-100 text-green-800': concepto.estado,
                'bg-red-100 text-red-800': !concepto.estado
              }">
                {{ concepto.estado ? 'Activo' : 'Inactivo' }}
              </span>
              <span v-if="concepto.afecta_igv" class="text-xs px-2 py-1 bg-blue-100 text-blue-800 rounded-full">
                Afecto IGV
              </span>
            </div>
          </div>
          <div class="text-right">
            <div class="font-semibold text-gray-900">S/ {{ parseFloat(concepto.precio).toFixed(2) }}</div>
          </div>
        </div>
      </div>
    </div>

    <!-- Conceptos seleccionados -->
    <div v-if="conceptosSeleccionados.length > 0" class="space-y-2">
      <h4 class="text-sm font-medium text-gray-700">Conceptos Seleccionados</h4>
      <div class="space-y-2">
        <div
          v-for="(item, index) in conceptosSeleccionados"
          :key="item.concepto.id"
          class="flex items-center gap-3 p-3 bg-gray-50 rounded-md"
        >
          <div class="flex-1">
            <div class="font-medium text-gray-900">{{ item.concepto.codigo }}</div>
            <div class="text-sm text-gray-600">{{ item.concepto.nombre }}</div>
          </div>
          
          <div class="flex items-center gap-2">
            <!-- Cantidad -->
            <div class="flex items-center">
              <label class="text-xs text-gray-500 mr-1">Cant:</label>
              <input
                v-model.number="item.cantidad"
                type="number"
                min="1"
                step="1"
                class="w-16 px-2 py-1 text-sm border border-gray-300 rounded focus:outline-none focus:ring-1 focus:ring-blue-500"
                @input="actualizarItem(index)"
              />
            </div>
            
            <!-- Precio unitario -->
            <div class="flex items-center">
              <label class="text-xs text-gray-500 mr-1">P.U.:</label>
              <input
                v-model.number="item.precio_unitario"
                type="number"
                min="0"
                step="0.01"
                class="w-20 px-2 py-1 text-sm border border-gray-300 rounded focus:outline-none focus:ring-1 focus:ring-blue-500"
                @input="actualizarItem(index)"
              />
            </div>
            
            <!-- Subtotal -->
            <div class="text-sm font-medium text-gray-900 min-w-[60px] text-right">
              S/ {{ item.subtotal.toFixed(2) }}
            </div>
            
            <!-- Botón eliminar -->
            <button
              @click="eliminarConcepto(index)"
              class="text-red-600 hover:text-red-800 p-1"
              title="Eliminar concepto"
            >
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
              </svg>
            </button>
          </div>
        </div>
      </div>
      
      <!-- Totales -->
      <div class="border-t pt-3 mt-3">
        <div class="flex justify-between text-sm">
          <span>Subtotal:</span>
          <span>S/ {{ subtotal.toFixed(2) }}</span>
        </div>
        <div class="flex justify-between text-sm">
          <span>IGV (18%):</span>
          <span>S/ {{ igv.toFixed(2) }}</span>
        </div>
        <div class="flex justify-between font-semibold text-lg border-t pt-2 mt-2">
          <span>Total:</span>
          <span>S/ {{ total.toFixed(2) }}</span>
        </div>
      </div>
    </div>

    <!-- Mensaje cuando no hay conceptos seleccionados -->
    <div v-else class="text-center py-8 text-gray-500">
      <svg class="w-12 h-12 mx-auto mb-2 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
      </svg>
      <p>No hay conceptos seleccionados</p>
      <p class="text-sm">Busca y selecciona conceptos para agregar a la venta</p>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import type { Concepto } from '~/shared/types/ingresos'

// Tipos
interface ConceptoSeleccionado {
  concepto: Concepto
  cantidad: number
  precio_unitario: number
  subtotal: number
}

// Props
interface Props {
  modelValue: ConceptoSeleccionado[]
}

const props = withDefaults(defineProps<Props>(), {
  modelValue: () => []
})

// Emits
const emit = defineEmits<{
  'update:modelValue': [conceptos: ConceptoSeleccionado[]]
}>()

// Estado reactivo
const searchTerm = ref('')
const conceptos = ref<any[]>([])
const loading = ref(false)
const conceptosSeleccionados = ref<ConceptoSeleccionado[]>(props.modelValue)

// Computed
const subtotal = computed(() => {
  return conceptosSeleccionados.value.reduce((sum, item) => {
    const itemSubtotal = item.concepto.afecta_igv ? item.subtotal / 1.18 : item.subtotal
    return sum + itemSubtotal
  }, 0)
})

const igv = computed(() => {
  return conceptosSeleccionados.value.reduce((sum, item) => {
    if (item.concepto.afecta_igv) {
      const baseImponible = item.subtotal / 1.18
      return sum + (baseImponible * 0.18)
    }
    return sum
  }, 0)
})

const total = computed(() => {
  return conceptosSeleccionados.value.reduce((sum, item) => sum + item.subtotal, 0)
})

// Watchers
watch(() => props.modelValue, (newValue) => {
  conceptosSeleccionados.value = newValue
}, { deep: true })

watch(conceptosSeleccionados, (newValue) => {
  emit('update:modelValue', newValue)
}, { deep: true })

// Métodos
const buscarConceptos = async () => {
  if (searchTerm.value.length < 2) {
    conceptos.value = []
    return
  }

  loading.value = true
  try {
    const { data } = await $fetch('/api/conceptos', {
      query: {
        search: searchTerm.value,
        activo: true,
        limit: 20
      }
    })
    
    conceptos.value = (data || []) as any[]
  } catch (error) {
    console.error('Error al buscar conceptos:', error)
    conceptos.value = []
  } finally {
    loading.value = false
  }
}

const seleccionarConcepto = (concepto: any) => {
  // Verificar si ya está seleccionado
  const yaSeleccionado = conceptosSeleccionados.value.find(item => item.concepto.id === concepto.id)
  if (yaSeleccionado) {
    return
  }

  const nuevoItem: ConceptoSeleccionado = {
    concepto,
    cantidad: 1,
    precio_unitario: concepto.precio,
    subtotal: concepto.precio
  }

  conceptosSeleccionados.value.push(nuevoItem)
  
  // Limpiar búsqueda
  searchTerm.value = ''
  conceptos.value = []
}

const actualizarItem = (index: number) => {
  const item = conceptosSeleccionados.value[index]
  if (item) {
    item.subtotal = item.cantidad * item.precio_unitario
  }
}

const eliminarConcepto = (index: number) => {
  conceptosSeleccionados.value.splice(index, 1)
}
</script>