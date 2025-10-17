<template>
  <div class="space-y-6">
    <h3 class="text-lg font-semibold text-gray-900">Información del Documento</h3>
    
    <!-- Tipo de Documento -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Tipo de Documento <span class="text-red-500">*</span>
        </label>
        <select
          v-model="formData.tipo_documento_id"
          @change="cargarSerieNumero"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          required
        >
          <option value="">Seleccionar...</option>
          <option 
            v-for="tipo in tiposDocumento" 
            :key="tipo.id" 
            :value="tipo.id"
          >
            {{ tipo.nombre }}
          </option>
        </select>
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Serie <span class="text-red-500">*</span>
        </label>
        <input
          v-model="formData.serie"
          type="text"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg bg-gray-50"
          placeholder="001"
          readonly
        />
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Número <span class="text-red-500">*</span>
        </label>
        <input
          v-model="formData.numero"
          type="text"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg bg-gray-50"
          placeholder="0000001"
          readonly
        />
      </div>
    </div>

    <!-- Tipo de Búsqueda -->
    <div>
      <label class="block text-sm font-medium text-gray-700 mb-2">
        ¿Cómo desea registrar el pago?
      </label>
      <div class="grid grid-cols-1 md:grid-cols-3 gap-3">
        <button
          type="button"
          @click="tipoBusqueda = 'hermano'"
          class="px-4 py-3 rounded-lg border-2 transition-all"
          :class="tipoBusqueda === 'hermano' 
            ? 'border-purple-500 bg-purple-50 text-purple-700' 
            : 'border-gray-300 hover:border-gray-400'"
        >
          <div class="flex items-center justify-center space-x-2">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
            </svg>
            <span class="font-medium">Hermano Individual</span>
          </div>
        </button>

        <button
          type="button"
          @click="tipoBusqueda = 'cuadrilla'"
          class="px-4 py-3 rounded-lg border-2 transition-all"
          :class="tipoBusqueda === 'cuadrilla' 
            ? 'border-purple-500 bg-purple-50 text-purple-700' 
            : 'border-gray-300 hover:border-gray-400'"
        >
          <div class="flex items-center justify-center space-x-2">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
            </svg>
            <span class="font-medium">Pago por Cuadrilla</span>
          </div>
        </button>

        <button
          type="button"
          @click="tipoBusqueda = 'publico'"
          class="px-4 py-3 rounded-lg border-2 transition-all"
          :class="tipoBusqueda === 'publico' 
            ? 'border-purple-500 bg-purple-50 text-purple-700' 
            : 'border-gray-300 hover:border-gray-400'"
        >
          <div class="flex items-center justify-center space-x-2">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z"></path>
            </svg>
            <span class="font-medium">Público General</span>
          </div>
        </button>
      </div>
    </div>

    <!-- Búsqueda Individual -->
    <div v-if="tipoBusqueda === 'hermano'" class="space-y-4">
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Buscar Hermano
        </label>
        <div class="flex space-x-2">
          <div class="flex-1">
            <input
              v-model="busquedaHermano"
              @input="buscarHermanosDinamico"
              type="text"
              placeholder="Buscar por código, DNI o nombre... (mínimo 1 carácter)"
              class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
            />
          </div>
        </div>
      </div>

      <!-- Resultados de búsqueda dinámica -->
      <div v-if="resultadosBusqueda.length > 0" class="border border-gray-300 rounded-lg overflow-hidden max-h-80 overflow-y-auto">
        <div class="bg-gray-50 px-4 py-2 border-b">
          <p class="text-sm font-medium text-gray-700">{{ resultadosBusqueda.length }} hermanos encontrados</p>
        </div>
        <div class="divide-y divide-gray-200">
          <div 
            v-for="hermano in resultadosBusqueda" 
            :key="hermano.id"
            @click="seleccionarHermanoDeBusqueda(hermano)"
            class="px-4 py-3 hover:bg-purple-50 cursor-pointer transition-colors"
          >
            <div class="flex items-center justify-between">
              <div>
                <p class="font-medium text-gray-900">
                  {{ hermano.nombres }} {{ hermano.apellidos }}
                </p>
                <p class="text-sm text-gray-600">
                  Código: {{ hermano.codigo_hermano }} | DNI: {{ hermano.numero_documento }}
                </p>
                <div class="flex items-center space-x-2 mt-1">
                  <span 
                    class="px-2 py-0.5 text-xs font-medium rounded-full"
                    :class="{
                      'bg-green-100 text-green-800': hermano.estado === 'activo',
                      'bg-yellow-100 text-yellow-800': hermano.estado === 'suspendido',
                      'bg-gray-100 text-gray-800': hermano.estado === 'inactivo'
                    }"
                  >
                    {{ hermano.estado.toUpperCase() }}
                  </span>
                  <span class="text-xs text-gray-500">{{ hermano.categorias }}</span>
                </div>
              </div>
              <svg class="w-5 h-5 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path>
              </svg>
            </div>
          </div>
        </div>
      </div>

      <!-- Hermano Seleccionado -->
      <div v-if="hermanoSeleccionado" class="p-4 bg-green-50 border border-green-200 rounded-lg">
        <div class="flex items-center justify-between">
          <div class="flex items-center space-x-3">
            <div class="w-12 h-12 bg-green-600 rounded-full flex items-center justify-center text-white font-bold">
              {{ hermanoSeleccionado.nombres?.charAt(0) }}{{ hermanoSeleccionado.apellidos?.charAt(0) }}
            </div>
            <div>
              <p class="font-semibold text-gray-900">
                {{ hermanoSeleccionado.nombres }} {{ hermanoSeleccionado.apellidos }}
              </p>
              <p class="text-sm text-gray-600">
                DNI: {{ hermanoSeleccionado.numero_documento }} | 
                Código: {{ hermanoSeleccionado.codigo_hermano }}
              </p>
            </div>
          </div>
          <button
            type="button"
            @click="limpiarHermano"
            class="text-red-600 hover:text-red-800"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
            </svg>
          </button>
        </div>
      </div>
    </div>

    <!-- Búsqueda por Cuadrilla -->
    <div v-if="tipoBusqueda === 'cuadrilla'" class="space-y-4">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <!-- Paso 1: Seleccionar Categoría PRINCIPAL -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            1. Seleccionar Categoría <span class="text-red-500">*</span>
          </label>
          <select
            v-model="categoriaSeleccionada"
            @change="cargarCuadrillasPorCategoria"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="">Seleccionar categoría...</option>
            <option 
              v-for="categoria in categoriasPrincipales" 
              :key="categoria.id" 
              :value="categoria.id"
            >
              {{ categoria.nombre }}
            </option>
          </select>
          <!-- Debug info -->
          <p v-if="categoriaSeleccionada" class="text-xs text-gray-500 mt-1">
            Categoría ID seleccionado: {{ categoriaSeleccionada }} | Cuadrillas filtradas: {{ cuadrillasFiltradas.length }}
          </p>
        </div>

        <!-- Paso 2: Seleccionar Cuadrilla (solo visible si hay categoría seleccionada) -->
        <div v-if="categoriaSeleccionada">
          <label class="block text-sm font-medium text-gray-700 mb-2">
            2. Seleccionar Cuadrilla <span class="text-red-500">*</span>
          </label>
          <select
            v-model="cuadrillaSeleccionada"
            @change="cargarHermanosCuadrilla"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
            :disabled="cuadrillasFiltradas.length === 0"
          >
            <option value="">{{ cuadrillasFiltradas.length === 0 ? 'No hay cuadrillas disponibles' : 'Seleccionar cuadrilla...' }}</option>
            <option 
              v-for="cuadrilla in cuadrillasFiltradas" 
              :key="cuadrilla.id" 
              :value="cuadrilla.id"
            >
              Cuadrilla {{ cuadrilla.numero_cuadrilla }} - {{ cuadrilla.nombre }} ({{ cuadrilla.total_hermanos || 0 }} hermanos)
            </option>
          </select>
        </div>

        <!-- Búsqueda en cuadrilla (solo visible si hay hermanos cargados) -->
        <div v-if="hermanosCuadrilla.length > 0" class="md:col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Buscar hermano en la cuadrilla seleccionada
          </label>
          <input
            v-model="busquedaEnCuadrilla"
            type="text"
            placeholder="Buscar por nombre, código o DNI..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>
      </div>

      <!-- Tabla de hermanos de la cuadrilla -->
      <div v-if="hermanosCuadrilla.length > 0" class="border border-gray-300 rounded-lg overflow-hidden">
        <div class="overflow-x-auto max-h-96">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50 sticky top-0">
              <tr>
                <th class="px-4 py-3 text-left">
                  <input
                    type="checkbox"
                    @change="seleccionarTodos"
                    :checked="todosSeleccionados"
                    class="rounded border-gray-300 text-purple-600 focus:ring-purple-500"
                  />
                </th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Código</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Hermano</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">DNI</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Estado</th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr 
                v-for="hermano in hermanosCuadrillaFiltrados" 
                :key="hermano.id"
                class="hover:bg-gray-50"
              >
                <td class="px-4 py-3">
                  <input
                    type="checkbox"
                    :value="hermano.id"
                    v-model="hermanosSeleccionados"
                    class="rounded border-gray-300 text-purple-600 focus:ring-purple-500"
                  />
                </td>
                <td class="px-4 py-3 text-sm">{{ hermano.codigo_hermano }}</td>
                <td class="px-4 py-3">
                  <div class="text-sm font-medium text-gray-900">
                    {{ hermano.nombres }} {{ hermano.apellidos }}
                  </div>
                </td>
                <td class="px-4 py-3 text-sm text-gray-600">{{ hermano.numero_documento }}</td>
                <td class="px-4 py-3">
                  <span 
                    class="px-2 py-1 text-xs font-medium rounded-full"
                    :class="{
                      'bg-green-100 text-green-800': hermano.estado === 'activo',
                      'bg-yellow-100 text-yellow-800': hermano.estado === 'suspendido',
                      'bg-gray-100 text-gray-800': hermano.estado === 'inactivo'
                    }"
                  >
                    {{ hermano.estado.toUpperCase() }}
                  </span>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
        <div class="px-4 py-3 bg-gray-50 border-t border-gray-200">
          <p class="text-sm text-gray-600">
            {{ hermanosSeleccionados.length }} de {{ hermanosCuadrillaFiltrados.length }} hermanos seleccionados
          </p>
        </div>
      </div>
    </div>

    <!-- Público General -->
    <div v-if="tipoBusqueda === 'publico'" class="space-y-4">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Tipo de Documento
          </label>
          <select
            v-model="formData.receptor_tipo_documento"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="DNI">DNI</option>
            <option value="RUC">RUC</option>
            <option value="CE">Carnet de Extranjería</option>
            <option value="PASAPORTE">Pasaporte</option>
          </select>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Número de Documento
          </label>
          <input
            v-model="formData.receptor_numero_documento"
            type="text"
            placeholder="Ingrese número..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>

        <div class="md:col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Nombre / Razón Social
          </label>
          <input
            v-model="formData.receptor_nombre"
            type="text"
            placeholder="Ingrese nombre..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>
      </div>
    </div>

    <!-- Botones de navegación -->
    <div class="flex justify-end pt-4 border-t border-gray-200">
      <!-- Debug info temporal -->
      <div class="flex-1 text-xs text-gray-500 space-y-1">
        <p>✓ Tipo documento: {{ formData.tipo_documento_id ? 'Sí' : 'No' }}</p>
        <p v-if="tipoBusqueda === 'hermano'">✓ Hermano: {{ hermanoSeleccionado ? 'Sí' : 'No' }}</p>
        <p v-if="tipoBusqueda === 'cuadrilla'">✓ Hermanos seleccionados: {{ hermanosSeleccionados.length }}</p>
        <p v-if="tipoBusqueda === 'publico'">✓ Datos público: {{ formData.receptor_numero_documento && formData.receptor_nombre ? 'Sí' : 'No' }}</p>
        <p class="font-bold" :class="puedeAvanzar ? 'text-green-600' : 'text-red-600'">
          {{ puedeAvanzar ? '✓ Puede avanzar' : '✗ No puede avanzar' }}
        </p>
      </div>
      <button
        type="button"
        @click="siguiente"
        :disabled="!puedeAvanzar"
        class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors"
      >
        Siguiente
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch, onMounted } from 'vue'

const emit = defineEmits(['siguiente', 'actualizar-datos'])

const props = defineProps({
  datosIniciales: {
    type: Object,
    default: () => ({})
  }
})

// Estado reactivo
const formData = ref({
  tipo_documento_id: '',
  serie: '',
  numero: '',
  tipo_receptor: 'hermano',
  receptor_id: null,
  receptor_tipo_documento: 'DNI',
  receptor_numero_documento: '',
  receptor_nombre: '',
  hermanos_ids: [] as string[]
})

const tipoBusqueda = ref<'hermano' | 'cuadrilla' | 'publico'>('hermano')
const busquedaHermano = ref('')
const hermanoSeleccionado = ref<any>(null)
const resultadosBusqueda = ref<any[]>([]) // Resultados de búsqueda dinámica
const categoriaSeleccionada = ref('') // Nueva: categoría PRINCIPAL seleccionada
const cuadrillaSeleccionada = ref('')
const hermanosCuadrilla = ref<any[]>([])
const hermanosSeleccionados = ref<string[]>([])
const busquedaEnCuadrilla = ref('')

// Datos de catálogos
const tiposDocumento = ref<any[]>([])
const categoriasPrincipales = ref<any[]>([]) // Nueva: solo categorías PRINCIPALES
const cuadrillas = ref<any[]>([]) // Todas las cuadrillas
const cuadrillasFiltradas = ref<any[]>([]) // Cuadrillas filtradas por categoría

// Computed
const hermanosCuadrillaFiltrados = computed(() => {
  if (!busquedaEnCuadrilla.value) return hermanosCuadrilla.value
  
  const busqueda = busquedaEnCuadrilla.value.toLowerCase()
  return hermanosCuadrilla.value.filter(h => 
    h.nombres?.toLowerCase().includes(busqueda) ||
    h.apellidos?.toLowerCase().includes(busqueda) ||
    h.codigo_hermano?.toLowerCase().includes(busqueda) ||
    h.numero_documento?.toLowerCase().includes(busqueda)
  )
})

const todosSeleccionados = computed(() => {
  return hermanosCuadrillaFiltrados.value.length > 0 && 
         hermanosSeleccionados.value.length === hermanosCuadrillaFiltrados.value.length
})

const puedeAvanzar = computed(() => {
  // Verificar tipo de documento
  if (!formData.value.tipo_documento_id) {
    console.log('❌ No puede avanzar: falta tipo_documento_id')
    return false
  }
  
  // Verificar según tipo de búsqueda
  if (tipoBusqueda.value === 'hermano') {
    const puede = !!hermanoSeleccionado.value
    console.log('🔍 Hermano individual:', puede, hermanoSeleccionado.value)
    return puede
  } else if (tipoBusqueda.value === 'cuadrilla') {
    const puede = hermanosSeleccionados.value.length > 0
    console.log('👥 Cuadrilla:', puede, 'Seleccionados:', hermanosSeleccionados.value.length)
    return puede
  } else if (tipoBusqueda.value === 'publico') {
    const puede = !!formData.value.receptor_numero_documento && !!formData.value.receptor_nombre
    console.log('🌍 Público:', puede, formData.value.receptor_numero_documento, formData.value.receptor_nombre)
    return puede
  }
  
  return false
})

// Métodos
// En tu componente - VERSIÓN SIMPLIFICADA
const cargarTiposDocumento = async () => {
  try {
    // Solo estado, sin paginación ni búsqueda
    const response = await $fetch('/api/tipos-documento-ingreso', {
      query: { estado: 1 }
    })
    
    if (response.success) {
      tiposDocumento.value = response.data
      console.log(`✅ ${tiposDocumento.value.length} tipos de documento cargados`)
    }
  } catch (error) {
    console.error('Error al cargar tipos de documento:', error)
    // Fallback básico
    tiposDocumento.value = [
      { id: '1', codigo: 'BOL', nombre: 'Boleta' },
      { id: '2', codigo: 'TIC', nombre: 'Ticket' }
    ]
  }
}

const cargarCategoriasPrincipales = async () => {
  try {
    const response = await $fetch('/api/categorias/principales') as any
    if (response.success) {
      categoriasPrincipales.value = response.data || []
      console.log('Categorías principales cargadas:', categoriasPrincipales.value)
    }
  } catch (error) {
    console.error('Error al cargar categorías principales:', error)
  }
}

const cargarCuadrillas = async () => {
  try {
    const response = await $fetch('/api/cuadrillas', {
      query: { activo: 1 }
    }) as any
    if (response.success) {
      cuadrillas.value = response.data || []
      console.log('Cuadrillas cargadas:', cuadrillas.value.length)
      console.log('Ejemplo de cuadrilla:', cuadrillas.value[0])
    }
  } catch (error) {
    console.error('Error al cargar cuadrillas:', error)
  }
}

const cargarCuadrillasPorCategoria = () => {
  if (!categoriaSeleccionada.value) {
    cuadrillasFiltradas.value = []
    cuadrillaSeleccionada.value = ''
    hermanosCuadrilla.value = []
    hermanosSeleccionados.value = []
    return
  }
  
  console.log('Categoría seleccionada ID:', categoriaSeleccionada.value)
  console.log('Total cuadrillas cargadas:', cuadrillas.value.length)
  
  // Filtrar cuadrillas por la categoría seleccionada (comparar IDs)
  cuadrillasFiltradas.value = cuadrillas.value.filter(c => {
    console.log(`Cuadrilla ${c.nombre} - categoria_id: ${c.categoria_id}, tipo: ${typeof c.categoria_id}`)
    return String(c.categoria_id) === String(categoriaSeleccionada.value)
  })
  
  console.log('Cuadrillas filtradas:', cuadrillasFiltradas.value.length)
  
  // Limpiar selección de cuadrilla y hermanos
  cuadrillaSeleccionada.value = ''
  hermanosCuadrilla.value = []
  hermanosSeleccionados.value = []
}

const cargarSerieNumero = async () => {
  if (!formData.value.tipo_documento_id) return
  
  try {
    const response = await $fetch('/api/ingresos/siguiente-numero', {
      query: { tipo_documento_id: formData.value.tipo_documento_id }
    }) as any
    
    if (response.success) {
      formData.value.serie = response.data.serie
      formData.value.numero = response.data.numero
    }
  } catch (error) {
    console.error('Error al cargar serie/número:', error)
  }
}

const buscarHermanosDinamico = async () => {
  if (!busquedaHermano.value || busquedaHermano.value.length < 1) {
    resultadosBusqueda.value = []
    return
  }
  
  try {
    const response = await $fetch('/api/hermanos/buscar', {
      query: { q: busquedaHermano.value }
    }) as any
    
    if (response.success && response.data) {
      resultadosBusqueda.value = Array.isArray(response.data) ? response.data : [response.data]
    } else {
      resultadosBusqueda.value = []
    }
  } catch (error) {
    console.error('Error al buscar hermanos:', error)
    resultadosBusqueda.value = []
  }
}

const seleccionarHermanoDeBusqueda = (hermano: any) => {
  hermanoSeleccionado.value = hermano
  formData.value.receptor_id = hermano.id
  formData.value.tipo_receptor = 'hermano'
  resultadosBusqueda.value = []
  busquedaHermano.value = `${hermano.codigo_hermano} - ${hermano.nombres} ${hermano.apellidos}`
}

const limpiarHermano = () => {
  hermanoSeleccionado.value = null
  busquedaHermano.value = ''
  resultadosBusqueda.value = []
  formData.value.receptor_id = null
}

const cargarHermanosCuadrilla = async () => {
  if (!cuadrillaSeleccionada.value) {
    console.log('⚠️ No hay cuadrilla seleccionada')
    return
  }
  
  console.log('🔄 Cargando hermanos de cuadrilla:', cuadrillaSeleccionada.value)
  
  try {
    const response = await $fetch('/api/hermanos/por-cuadrilla', {
      query: { cuadrilla_id: cuadrillaSeleccionada.value }
    }) as any
    
    console.log('✅ Respuesta hermanos cuadrilla:', response)
    
    if (response.success) {
      hermanosCuadrilla.value = response.data || []
      hermanosSeleccionados.value = []
      console.log(`✅ ${hermanosCuadrilla.value.length} hermanos cargados`)
    } else {
      console.error('❌ Error en respuesta:', response.message)
    }
  } catch (error) {
    console.error('❌ Error al cargar hermanos de cuadrilla:', error)
  }
}

const seleccionarTodos = () => {
  if (todosSeleccionados.value) {
    hermanosSeleccionados.value = []
    console.log('❌ Deseleccionar todos')
  } else {
    hermanosSeleccionados.value = hermanosCuadrillaFiltrados.value.map(h => h.id)
    console.log('✅ Seleccionar todos:', hermanosSeleccionados.value.length, 'hermanos')
  }
}

const siguiente = () => {
  // Preparar datos según tipo de búsqueda
  if (tipoBusqueda.value === 'hermano') {
    formData.value.tipo_receptor = 'hermano'
    formData.value.hermanos_ids = [hermanoSeleccionado.value.id]
    formData.value.receptor_id = hermanoSeleccionado.value.id
    formData.value.receptor_nombre = `${hermanoSeleccionado.value.nombres} ${hermanoSeleccionado.value.apellidos}`
    formData.value.receptor_numero_documento = hermanoSeleccionado.value.numero_documento || hermanoSeleccionado.value.dni
    
    console.log('✅ Hermano seleccionado para siguiente paso:', {
      id: formData.value.receptor_id,
      nombre: formData.value.receptor_nombre,
      documento: formData.value.receptor_numero_documento
    })
  } else if (tipoBusqueda.value === 'cuadrilla') {
    formData.value.tipo_receptor = 'grupo'
    formData.value.hermanos_ids = hermanosSeleccionados.value
    formData.value.receptor_nombre = `Grupo de ${hermanosSeleccionados.value.length} hermanos`
    
    console.log('✅ Cuadrilla seleccionada:', hermanosSeleccionados.value.length, 'hermanos')
  } else {
    formData.value.tipo_receptor = 'publico'
    formData.value.hermanos_ids = []
    
    console.log('✅ Público general:', formData.value.receptor_nombre)
  }
  
  emit('actualizar-datos', formData.value)
  emit('siguiente')
}

// Watch
watch(tipoBusqueda, () => {
  limpiarHermano()
  hermanosCuadrilla.value = []
  hermanosSeleccionados.value = []
  cuadrillaSeleccionada.value = ''
  categoriaSeleccionada.value = ''
  cuadrillasFiltradas.value = []
})

// Watch para debug de hermanos seleccionados
watch(hermanosSeleccionados, (nuevo, viejo) => {
  console.log('🔄 Hermanos seleccionados cambió:', {
    anterior: viejo?.length || 0,
    nuevo: nuevo?.length || 0,
    ids: nuevo
  })
}, { deep: true })

// Lifecycle
onMounted(() => {
  cargarTiposDocumento()
  cargarCategoriasPrincipales() // Nueva: cargar categorías principales
  cargarCuadrillas() // Cargar todas las cuadrillas
  
  // Cargar datos iniciales si existen
  if (props.datosIniciales) {
    Object.assign(formData.value, props.datosIniciales)
  }
})
</script>
