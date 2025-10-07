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
        </div>
      </div>
    </div>

    <!-- Formulario para agregar nueva categoría -->
    <div class="bg-gradient-to-r from-blue-50 to-indigo-50 border border-blue-200 rounded-lg p-6">
      <div class="flex items-center mb-4">
        <svg class="h-6 w-6 text-blue-600 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6" />
        </svg>
        <h3 class="text-lg font-semibold text-gray-900">Agregar Nueva Categoría</h3>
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
                <option value="ninos_jovenes">Niños/Jóvenes</option>
                <option value="aspirantes">Aspirantes</option>
                <option value="hermanos_activos">Hermanos Activos</option>
                <option value="cuadrilla_cantoras">Cuadrilla Cantoras</option>
                <option value="cuadrilla_saumadoras">Cuadrilla Saumadoras</option>
                <option value="cuadrilla_cargadores">Cuadrilla Cargadores</option>
                <option value="cuadrilla_banda">Cuadrilla Banda</option>
                <option value="cuadrilla_custodios">Cuadrilla Custodios</option>
                <option value="cuadrilla_descalzas">Cuadrilla Descalzas</option>
              </select>
            </div>

            <!-- Paso 2: Subcategorías para Cuadrilla Cargadores -->
            <div v-if="nuevaCategoria.categoria_principal === 'cuadrilla_cargadores'" class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  2. Seleccionar Número de Cuadrilla <span class="text-red-500">*</span>
                </label>
                <select
                  v-model="nuevaCategoria.numero_cuadrilla"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  @change="onNumeroCuadrillaChange"
                >
                  <option value="">Seleccionar cuadrilla...</option>
                  <option v-for="n in 37" :key="n" :value="n">Cuadrilla {{ n }}</option>
                </select>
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
            <div v-if="nuevaCategoria.categoria_principal === 'cuadrilla_banda'" class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  2. Seleccionar Tipo de Instrumento <span class="text-red-500">*</span>
                </label>
                <select
                  v-model="nuevaCategoria.tipo_instrumento"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                  @change="onTipoInstrumentoChange"
                >
                  <option value="">Seleccionar tipo...</option>
                  <option value="Metales">Metales Bronce</option>
                  <option value="Maderas">Maderas</option>
                  <option value="Percusión">Percusión</option>
                </select>
              </div>

              <div v-if="nuevaCategoria.tipo_instrumento">
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  3. Seleccionar Instrumento Específico <span class="text-red-500">*</span>
                </label>
                <select
                  v-model="nuevaCategoria.instrumento_id"
                  class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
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
              />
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
</template>

<script setup lang="ts">
interface CategoriaAsignada {
  id?: string
  categoria_principal: string
  numero_cuadrilla?: number
  rol_cuadrilla?: string
  tipo_instrumento?: string
  instrumento_id?: string
  fecha_asignacion: string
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
  fecha_asignacion: string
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
const loading = ref(false)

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
  'hermanos_activos': 'Hermanos Activos',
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
  
  if (nuevaCategoria.value.categoria_principal === 'cuadrilla_cargadores') {
    return nuevaCategoria.value.numero_cuadrilla && nuevaCategoria.value.rol_cuadrilla
  }
  
  if (nuevaCategoria.value.categoria_principal === 'cuadrilla_banda') {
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
    descripcion: `Asignado el ${formatearFecha(nuevaCategoria.value.fecha_asignacion)}`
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
  await getInstrumentos()
})
</script>