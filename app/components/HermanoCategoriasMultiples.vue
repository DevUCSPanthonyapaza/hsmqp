<template>
  <div class="space-y-6">
    <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
      <div class="flex items-start">
        <div class="flex-shrink-0">
          <svg class="h-5 w-5 text-blue-400" fill="currentColor" viewBox="0 0 20 20">
            <path fill-rule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7-4a1 1 0 11-2 0 1 1 0 012 0zM9 9a1 1 0 000 2v3a1 1 0 001 1h1a1 1 0 100-2v-3a1 1 0 00-1-1H9z" clip-rule="evenodd" />
          </svg>
        </div>
        <div class="ml-3">
          <h3 class="text-sm font-medium text-blue-800">Sistema de Categorías Jerárquicas</h3>
          <div class="mt-2 text-sm text-blue-700">
            <p>Selecciona las categorías que apliquen al hermano. Algunas categorías tienen subcategorías adicionales:</p>
            <ul class="list-disc list-inside mt-1 space-y-1">
              <li><strong>Cuadrilla Cargadores:</strong> Requiere seleccionar número de cuadrilla (1-37) y rol específico</li>
              <li><strong>Cuadrilla Banda:</strong> Requiere seleccionar tipo de instrumento y instrumento específico</li>
              <li><strong>Otras categorías:</strong> Se asignan directamente sin subcategorías</li>
            </ul>
          </div>
        </div>
      </div>
    </div>

    <!-- Categorías Asignadas -->
    <div class="bg-white border border-gray-200 rounded-lg shadow-sm p-6 mb-6">
      <div class="flex items-center mb-4">
        <svg class="h-6 w-6 text-green-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
        </svg>
        <h3 class="text-lg font-semibold text-gray-900">Categorías Asignadas</h3>
      </div>

      <!-- Lista de categorías asignadas -->
      <div v-if="categoriasAsignadas.length === 0" class="text-center py-8 text-gray-500 border-2 border-dashed border-gray-300 rounded-lg bg-gray-50">
        <svg class="mx-auto h-12 w-12 text-gray-400 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10" />
        </svg>
        <p class="text-base font-medium">No hay categorías asignadas</p>
        <p class="text-sm text-gray-400 mt-1">Agrega una categoría usando el formulario de abajo</p>
      </div>

      <div v-else class="space-y-3">
        <div
          v-for="(categoria, index) in categoriasAsignadas"
          :key="`categoria-${index}`"
          class="border border-gray-200 rounded-lg p-4 bg-gradient-to-r from-white to-gray-50 hover:shadow-md transition-shadow duration-200"
        >
            <div class="flex items-start justify-between">
            <div class="flex-1">
              <div class="flex items-center mb-2">
                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800 mr-2">
                  {{ categoria.tipo || 'Categoría' }}
                </span>
                <h4 class="text-md font-semibold text-gray-800">{{ categoria.nombre_completo }}</h4>
              </div>
              <div class="text-sm text-gray-600">
                <p v-if="categoria.descripcion" class="mb-1">{{ categoria.descripcion }}</p>
                <p v-if="categoria.fecha_asignacion" class="text-xs text-gray-500 flex items-center">
                  <svg class="h-3 w-3 mr-1" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" />
                  </svg>
                  Asignado: {{ formatearFecha(categoria.fecha_asignacion) }}
                </p>
              </div>
            </div>
            <button
              type="button"
              @click="removerCategoria(index)"
              class="ml-4 p-2 text-red-600 hover:text-red-800 hover:bg-red-50 rounded-full transition-colors duration-200"
              title="Eliminar categoría"
            >
              <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
              </svg>
              </button>
            </div>

          <!-- Paso 1: Seleccionar categoría principal -->
          <div class="space-y-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                1. Seleccionar Categoría Principal <span class="text-red-500">*</span>
              </label>
              <select
                v-model="nuevaCategoria.categoria_principal"
                class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                @change="onCategoriaPrincipalChange"
              >
                <option value="">Seleccionar categoría...</option>
                <!-- Options populated from categoriasList (DB-driven) -->
                <option
                  v-for="cat in categoriasOperativas"
                  :key="cat.id"
                  :value="cat.id"
                >
                  {{ cat.nombre }}
                </option>
              </select>

              <!-- Inline: crear nueva categoría base -->
              <div class="mt-2 flex items-center space-x-2">
                <input v-model="newCategoriaBaseName" type="text" placeholder="Nueva categoría base" class="flex-1 px-3 py-2 border border-gray-300 rounded-md shadow-sm" />
                <button type="button" class="px-3 py-2 bg-green-600 text-white rounded-md" :disabled="creatingCategoriaBase" @click="createCategoriaBase">{{ creatingCategoriaBase ? 'Creando...' : 'Crear categoría base' }}</button>
              </div>
            </div>

            <!-- Paso 2: Subcategorías para Cuadrilla Cargadores -->
            <div v-if="esCategoria(nuevaCategoria.categoria_principal, 'cargador')" class="space-y-4">
                          <div>
                            <label class="block text-sm font-medium text-gray-700 mb-2">
                              2. Seleccionar Número de Cuadrilla <span class="text-red-500">*</span>
                            </label>
                            <div class="flex items-center space-x-2">
                              <select
                                v-model="nuevaCategoria.numero_cuadrilla"
                                class="flex-1 block px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                                @change="onNumeroCuadrillaChange"
                              >
                                <option value="">Seleccionar cuadrilla...</option>
                                <option v-for="n in 37" :key="n" :value="n">Cuadrilla {{ n }}</option>
                                <option v-for="c in customCuadrillas" :key="'custom-'+c" :value="c">Cuadrilla {{ c }}</option>
                              </select>
                              <button type="button" class="text-sm text-blue-600 hover:underline" @click="showAddCuadrilla = !showAddCuadrilla">{{ showAddCuadrilla ? 'Cancelar' : 'Agregar número' }}</button>
                            </div>

                            <div v-if="showAddCuadrilla" class="mt-2 flex space-x-2">
                              <input type="number" v-model.number="newCuadrillaNumber" min="1" placeholder="Número" class="block px-3 py-2 border border-gray-300 rounded-md shadow-sm" />
                              <button type="button" class="px-3 py-2 bg-blue-600 text-white rounded-md" @click="addCuadrillaNumber">Agregar</button>
                            </div>
                          </div>

              <div v-if="nuevaCategoria.numero_cuadrilla">
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  3. Seleccionar Rol en la Cuadrilla <span class="text-red-500">*</span>
                </label>
                <select
                  v-model="nuevaCategoria.rol_cuadrilla"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="">Seleccionar rol...</option>
                  <option value="delegado">Delegado</option>
                  <option value="sub_delegado">Sub. Delegado</option>
                  <option value="capataz">Capataz</option>
                  <option value="secretario">Secretario</option>
                  <option value="cargador">Cargador</option>
                </select>
              </div>
            </div>

            <!-- Paso 2: Subcategorías para Cuadrilla Banda -->
            <div v-if="esCategoria(nuevaCategoria.categoria_principal, 'banda')" class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  2. Seleccionar Tipo de Instrumento <span class="text-red-500">*</span>
                </label>
                <div class="flex items-center space-x-2">
                  <select
                    v-model="nuevaCategoria.tipo_instrumento"
                    class="flex-1 block px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                    @change="onTipoInstrumentoChange"
                  >
                    <option value="">Seleccionar tipo...</option>
                    <option v-for="t in tiposInstrumento" :key="t" :value="t">{{ t }}</option>
                  </select>
                  <button type="button" class="text-sm text-blue-600 hover:underline" @click="showNewTipo = !showNewTipo">{{ showNewTipo ? 'Cancelar' : 'Agregar tipo' }}</button>
                </div>

                <div v-if="showNewTipo" class="mt-2 flex space-x-2">
                  <input type="text" v-model="newTipoValue" placeholder="Nuevo tipo (p.ej. Metal)" class="block px-3 py-2 border border-gray-300 rounded-md shadow-sm" />
                  <button type="button" class="px-3 py-2 bg-blue-600 text-white rounded-md" @click="addNewTipo">Agregar</button>
                </div>
              </div>

              <div v-if="nuevaCategoria.tipo_instrumento">
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  3. Seleccionar Instrumento Específico <span class="text-red-500">*</span>
                </label>
                <div class="flex items-center space-x-2">
                  <select
                    v-model="nuevaCategoria.instrumento_id"
                    class="flex-1 block px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  >
                    <option value="">Seleccionar instrumento...</option>
                    <option 
                      v-for="instrumento in instrumentosFiltrados" 
                      :key="instrumento?.id || ''" 
                      :value="instrumento?.id || ''"
                    >
                      {{ instrumento?.nombre || 'Sin nombre' }}
                    </option>
                  </select>
                  <button type="button" class="text-sm text-blue-600 hover:underline" @click="showNewInstrument = !showNewInstrument">{{ showNewInstrument ? 'Cancelar' : 'Agregar instrumento' }}</button>
                </div>

                <div v-if="showNewInstrument" class="mt-2 flex space-x-2">
                  <input type="text" v-model="newInstrumentName" placeholder="Nombre instrumento" class="block px-3 py-2 border border-gray-300 rounded-md shadow-sm" />
                  <button type="button" class="px-3 py-2 bg-blue-600 text-white rounded-md" :disabled="creatingInstrument" @click="createInstrument">{{ creatingInstrument ? 'Creando...' : 'Crear' }}</button>
                </div>
              </div>
            </div>

            <!-- Fecha de asignación -->
            <div v-if="nuevaCategoria.categoria_principal">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Fecha de Asignación
              </label>
              <input
                v-model="nuevaCategoria.fecha_asignacion"
                type="date"
                class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>

            <!-- Observaciones -->
            <div v-if="nuevaCategoria.categoria_principal">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Observaciones
              </label>
              <textarea
                v-model="nuevaCategoria.observaciones"
                rows="3"
                class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                placeholder="Información adicional sobre la asignación..."
              ></textarea>
            </div>
          </div>

          <!-- Botones de acción -->
          <div class="flex justify-end space-x-3 mt-6">
            <button
              type="button"
              @click="cerrarSelectorCategorias"
              class="px-4 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              Cancelar
            </button>
            <button
              type="button"
              @click="agregarCategoria"
              :disabled="!puedeAgregarCategoria"
              class="px-4 py-2 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:bg-gray-300 disabled:cursor-not-allowed"
            >
              Agregar Categoría
            </button>
          </div>
</div>
    </div>
  </div>
  </div>
</template>

<script setup lang="ts">
interface CategoriaAsignada {
  id?: string
  categoria_principal: string
  numero_cuadrilla?: number
  rol_cuadrilla?: string
  tipo_instrumento?: string
  instrumento_id?: string
  tipo?: string
  fecha_asignacion?: string
  observaciones?: string
  nombre_completo: string
  descripcion?: string
}

interface NuevaCategoria {
  categoria_principal: string
  numero_cuadrilla?: number
  rol_cuadrilla?: string
  tipo_instrumento?: string
  instrumento_id?: string
  fecha_asignacion?: string
  observaciones?: string
}

interface Instrumento {
  id: string
  nombre: string
  tipo_instrumento: string
  categoria_id?: string
  descripcion?: string
  activo: boolean
}

interface Categoria {
  id: string
  nombre: string
  descripcion?: string
  activa?: number
}

import { ref, computed, watch, onMounted } from 'vue'

// Props
interface Props {
  modelValue?: CategoriaAsignada[]
}

const props = withDefaults(defineProps<Props>(), {
  modelValue: () => []
})

// Emits
const emit = defineEmits<{
  'update:modelValue': [value: CategoriaAsignada[]]
}>()

// Estados reactivos
const categoriasAsignadas = ref<CategoriaAsignada[]>(props.modelValue || [])
const instrumentos = ref<Instrumento[]>([])
const categoriasList = ref<Categoria[]>([])
const loading = ref(false)
const errors = ref<Record<string, string>>({})
const successMessage = ref('')

// Nueva categoría en proceso
const nuevaCategoria = ref<NuevaCategoria>({
  categoria_principal: '',
  fecha_asignacion: new Date().toISOString().split('T')[0],
  observaciones: ''
})

// Mapeo de nombres de categorías
const nombresCategorias: Record<string, string> = {
  'ninos_jovenes': 'Niños/Jóvenes',
  'aspirantes': 'Aspirantes',
  'aspirante': 'Aspirantes',
  'hermanos_activos': 'Hermanos Activos',
  'hermano_activo': 'Hermano Activo',
  'cuadrilla_cantoras': 'Cuadrilla Cantoras',
  'cuadrilla_saumadoras': 'Cuadrilla Saumadoras',
  'cuadrilla_cargadores': 'Cuadrilla Cargadores',
  'cuadrilla_banda': 'Cuadrilla Banda',
  'cuadrilla_custodios': 'Cuadrilla Custodios',
  'cuadrilla_descalzas': 'Cuadrilla Descalzas'
}

// Mapeo de roles
const nombresRoles: Record<string, string> = {
  'delegado': 'Delegado',
  'sub_delegado': 'Sub. Delegado',
  'capataz': 'Capataz',
  'secretario': 'Secretario',
  'cargador': 'Cargador'
}

// Computed properties
const instrumentosFiltrados = computed(() => {
  if (!nuevaCategoria.value.tipo_instrumento) return []
  const filtrados = instrumentos.value.filter(inst => 
    inst.tipo_instrumento === nuevaCategoria.value.tipo_instrumento && inst.activo
  )
  console.log(`Instrumentos filtrados para tipo "${nuevaCategoria.value.tipo_instrumento}":`, filtrados.length)
  return filtrados
})

const puedeAgregarCategoria = computed(() => {
  if (!nuevaCategoria.value.categoria_principal) return false
  
  // If categoria_principal is an ID (from DB), detect category by name
  const categoriaPrincipalVal = nuevaCategoria.value.categoria_principal
  const categoriaObj = categoriasList.value.find(c => c.id === categoriaPrincipalVal) || null
  if (categoriaObj && (categoriaObj.nombre || '').toLowerCase().includes('cargador')) {
    return nuevaCategoria.value.numero_cuadrilla && nuevaCategoria.value.rol_cuadrilla
  }
  if (categoriaObj && (categoriaObj.nombre || '').toLowerCase().includes('banda')) {
    return nuevaCategoria.value.tipo_instrumento && nuevaCategoria.value.instrumento_id
  }
  
  return true
})

// Métodos para cargar datos
const getInstrumentos = async () => {
  try {
    loading.value = true
    // Cargar todos los instrumentos disponibles
    const response = await $fetch('/api/hermanos/categorias/instrumentos') as { success: boolean; data?: Instrumento[]; message?: string }
    if (response.success && response.data) {
      instrumentos.value = response.data
      console.log('Instrumentos cargados:', instrumentos.value.length)
    }
  } catch (err: any) {
    console.error('Error al cargar instrumentos:', err)
  } finally {
    loading.value = false
  }
}

const getCategorias = async () => {
  try {
    loading.value = true
    const res = await $fetch('/api/hermanos/categorias') as { success: boolean; data?: any[] }
    if (res && res.success && Array.isArray(res.data)) {
      categoriasList.value = res.data
    }
  } catch (err: any) {
    console.error('Error al cargar categorias:', err)
  } finally {
    loading.value = false
  }
}

// Event handlers
const onCategoriaPrincipalChange = () => {
  // Limpiar subcategorías cuando cambia la categoría principal
  nuevaCategoria.value.numero_cuadrilla = undefined
  nuevaCategoria.value.rol_cuadrilla = ''
  nuevaCategoria.value.tipo_instrumento = ''
  nuevaCategoria.value.instrumento_id = ''
}

const onNumeroCuadrillaChange = () => {
  // Limpiar rol cuando cambia el número de cuadrilla
  nuevaCategoria.value.rol_cuadrilla = ''
}

const onTipoInstrumentoChange = () => {
  // Limpiar instrumento específico cuando cambia el tipo
  nuevaCategoria.value.instrumento_id = ''
}

// Métodos de gestión
const construirNombreCompleto = (categoria: NuevaCategoria): string => {
  let nombre = nombresCategorias[categoria.categoria_principal] || categoria.categoria_principal
  
  if (categoria.categoria_principal === 'cuadrilla_cargadores' && categoria.numero_cuadrilla && categoria.rol_cuadrilla) {
    const rolNombre = nombresRoles[categoria.rol_cuadrilla] || categoria.rol_cuadrilla
    nombre += ` - Cuadrilla ${categoria.numero_cuadrilla} - ${rolNombre}`
  }
  
  if (categoria.categoria_principal === 'cuadrilla_banda' && categoria.tipo_instrumento && categoria.instrumento_id) {
    const instrumento = instrumentos.value.find(inst => inst.id === categoria.instrumento_id)
    const instrumentoNombre = instrumento?.nombre || 'Instrumento'
    nombre += ` - ${categoria.tipo_instrumento} - ${instrumentoNombre}`
  }
  
  return nombre
}

const agregarCategoria = () => {
  if (!puedeAgregarCategoria.value) return
  
  const nuevaCategoriaCompleta: CategoriaAsignada = {
    ...nuevaCategoria.value,
    nombre_completo: construirNombreCompleto(nuevaCategoria.value),
    descripcion: `Asignado el ${formatearFecha(nuevaCategoria.value.fecha_asignacion || '')}`
  }
  
  categoriasAsignadas.value.push(nuevaCategoriaCompleta)
  emitUpdate()
  cerrarSelectorCategorias()
}

const removerCategoria = (index: number) => {
  categoriasAsignadas.value.splice(index, 1)
  emitUpdate()
}

const cerrarSelectorCategorias = () => {
  // Limpiar formulario
  nuevaCategoria.value = {
    categoria_principal: '',
    fecha_asignacion: new Date().toISOString().split('T')[0],
    observaciones: ''
  }
}

const formatearFecha = (fecha: string): string => {
  if (!fecha) return ''
  const date = new Date(fecha)
  return date.toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const emitUpdate = () => {
  emit('update:modelValue', categoriasAsignadas.value)
}

// Watchers
watch(() => props.modelValue, (newValue) => {
  if (newValue) {
    categoriasAsignadas.value = newValue
  }
}, { deep: true })

// Inicialización
onMounted(async () => {
  await Promise.all([getInstrumentos(), getCategorias()])
  await loadTiposInstrumento()
})

// --- Nuevas utilidades para UI dinámica ---
const customCuadrillas = ref<number[]>([])
const showAddCuadrilla = ref(false)
const newCuadrillaNumber = ref<number | null>(null)

// Crear nueva categoría base
const creatingCategoriaBase = ref(false)
const newCategoriaBaseName = ref('')

// Crear nueva categoría base (persistir en backend)
const createCategoriaBase = async () => {
  const nombre = newCategoriaBaseName.value && newCategoriaBaseName.value.trim()
  if (!nombre) return
  creatingCategoriaBase.value = true
  try {
    const body = { nombre, descripcion: '', es_categoria_base: true }
    const res = await $fetch('/api/hermanos/categorias', { method: 'POST', body }) as any
    if (res && res.success && res.data) {
      // Insertar al inicio de la lista local y mostrar éxito
      categoriasList.value.unshift(res.data)
      newCategoriaBaseName.value = ''
      successMessage.value = 'Categoría base creada correctamente.'
      setTimeout(() => { successMessage.value = '' }, 3500)
    } else {
      errors.value.general = res?.message || 'No se pudo crear la categoría base.'
      setTimeout(() => { errors.value.general = '' }, 4000)
    }
  } catch (err: any) {
    console.error('Error creando categoría base:', err)
    errors.value.general = err?.message || 'Error al crear categoría base.'
    setTimeout(() => { errors.value.general = '' }, 4000)
  } finally {
    creatingCategoriaBase.value = false
  }
}

const addCuadrillaNumber = () => {
  if (!newCuadrillaNumber.value) return
  if (!customCuadrillas.value.includes(newCuadrillaNumber.value)) {
    customCuadrillas.value.push(newCuadrillaNumber.value)
  }
  nuevaCategoria.value.numero_cuadrilla = newCuadrillaNumber.value
  newCuadrillaNumber.value = null
  showAddCuadrilla.value = false
}

// Tipos de instrumento dinámicos
const tiposInstrumento = ref<string[]>([])
const showNewTipo = ref(false)
const newTipoValue = ref('')

const loadTiposInstrumento = async () => {
  try {
    const res = await $fetch('/api/hermanos/categorias/tipos') as { success: boolean; data?: string[] }
    if (res && res.success && Array.isArray(res.data)) {
      tiposInstrumento.value = res.data
    } else {
      tiposInstrumento.value = ['Metales', 'Maderas', 'Percusión']
    }
  } catch (err: any) {
    console.error('Error cargando tipos de instrumento:', err)
    tiposInstrumento.value = ['Metales', 'Maderas', 'Percusión']
  }
}

// Nota: los tipos vienen del enum DB, no permitimos crear nuevos tipos arbitrarios desde UI
const addNewTipo = () => {
  // Mostrar mensaje si intenta crear un tipo nuevo; preferimos que los tipos sean administrados en BD
  const v = newTipoValue.value && newTipoValue.value.trim()
  if (!v) return
  errors.value.general = 'No es posible crear un nuevo tipo de instrumento desde la UI. Contacta al administrador.'
  setTimeout(() => { errors.value.general = '' }, 4000)
  newTipoValue.value = ''
  showNewTipo.value = false
}

// Crear un nuevo instrumento (persistir en backend)
const showNewInstrument = ref(false)
const newInstrumentName = ref('')
const creatingInstrument = ref(false)

const createInstrument = async () => {
  if (!newInstrumentName.value || !nuevaCategoria.value.tipo_instrumento) return
  creatingInstrument.value = true
  try {
    // Determinar categoria_id para instrumentos de banda
    let categoriaIdToUse: string | null = null
    if (nuevaCategoria.value.categoria_principal) {
      // If the principal is already an ID, use it directly for banda instruments
      const principalObj = categoriasList.value.find(c => c.id === nuevaCategoria.value.categoria_principal)
      if (principalObj && (principalObj.nombre || '').toLowerCase().includes('banda')) {
        categoriaIdToUse = principalObj.id
      } else {
        // Fallback: search DB for banda-related category
        const found = categoriasList.value.find(c => (c.nombre || '').toLowerCase().includes('banda') && (c.nombre || '').toLowerCase().includes('cuadrilla'))
        const fallback = categoriasList.value.find(c => (c.nombre || '').toLowerCase().includes('banda'))
        categoriaIdToUse = found?.id || fallback?.id || null
      }
    } else {
      categoriaIdToUse = categoriasList.value[0]?.id || null
    }

    if (!categoriaIdToUse) {
      errors.value.general = 'No se encontró una categoría válida para asociar el instrumento. Por favor crea primero la categoría correspondiente.'
      creatingInstrument.value = false
      return
    }

    const body = {
      nombre: newInstrumentName.value.trim(),
      tipo_instrumento: nuevaCategoria.value.tipo_instrumento,
      categoria_id: categoriaIdToUse,
      descripcion: ''
    }
    const res = await $fetch('/api/hermanos/categorias/instrumentos', { method: 'POST', body }) as any
    if (res && res.success) {
      instrumentos.value.push(res.data)
      nuevaCategoria.value.instrumento_id = res.data.id
      newInstrumentName.value = ''
      showNewInstrument.value = false
      successMessage.value = 'Instrumento creado correctamente.'
      setTimeout(() => { successMessage.value = '' }, 3000)
    } else {
      errors.value.general = res?.message || 'No se pudo crear el instrumento.'
    }
  } catch (err: any) {
    console.error('Error creando instrumento:', err)
    errors.value.general = err?.message || 'Error al crear instrumento.'
  } finally {
    creatingInstrument.value = false
  }
}

// Helper: derive operative categories (exclude base categories)
const categoriasOperativas = computed(() => {
  // Consider categories with nivel_jerarquia >= 2 or those that look like 'cuadrilla' / 'banda'
  return categoriasList.value.filter(c => {
    const nombre = (c.nombre || '').toString().toLowerCase()
    const nivel = Number((c as any).nivel_jerarquia || 0)
    if (nivel >= 2) return true
    if (nombre.includes('cuadrilla') || nombre.includes('banda') || nombre.includes('cargador') || nombre.includes('cantora') || nombre.includes('custodio') || nombre.includes('descalza')) return true
    return false
  })
})

// Utility to test if a selected categoria (id or legacy key) corresponds to a named hint
const esCategoria = (categoriaVal: string | undefined, hint: string) => {
  if (!categoriaVal) return false
  // if categoriaVal looks like an id, try to find object
  const found = categoriasList.value.find(c => c.id === categoriaVal)
  if (found) return (found.nombre || '').toLowerCase().includes(hint)
  // otherwise, support legacy string keys
  return String(categoriaVal).toLowerCase().includes(hint)
}
</script>