<template>
  <div class="space-y-4">
    <!-- Selector de Categoría Principal -->
    <div>
      <label for="categoria" class="block text-sm font-medium text-gray-700">
        Categoría de Hermano
      </label>
      <select
        id="categoria"
        v-model="selectedCategoria"
        class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
        @change="onCategoriaChange"
      >
        <option value="">Seleccionar categoría...</option>
        <optgroup label="Categorías Base">
          <option 
            v-for="categoria in categoriasBase" 
            :key="categoria.id" 
            :value="categoria.id"
          >
            {{ categoria.nombre }}
          </option>
        </optgroup>
        <optgroup label="Especializaciones" v-if="especializaciones.length > 0">
          <option 
            v-for="categoria in especializaciones" 
            :key="categoria.id" 
            :value="categoria.id"
          >
            {{ categoria.nombre }}
          </option>
        </optgroup>
        <optgroup label="Cargos Administrativos" v-if="cargosAdministrativos.length > 0">
          <option 
            v-for="categoria in cargosAdministrativos" 
            :key="categoria.id" 
            :value="categoria.id"
          >
            {{ categoria.nombre }}
          </option>
        </optgroup>
      </select>
    </div>

    <!-- Selector de Cuadrilla (si aplica) -->
    <div v-if="showCuadrilla && cuadrillas.length > 0">
      <label for="cuadrilla" class="block text-sm font-medium text-gray-700">
        Cuadrilla
      </label>
      <select
        id="cuadrilla"
        v-model="selectedCuadrilla"
        class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
      >
        <option value="">Seleccionar cuadrilla...</option>
        <option 
          v-for="cuadrilla in cuadrillas" 
          :key="cuadrilla.id" 
          :value="cuadrilla.id"
        >
          Cuadrilla {{ cuadrilla.numero_cuadrilla }} - {{ cuadrilla.nombre }}
        </option>
      </select>
    </div>

    <!-- Selector de Instrumento (si aplica) -->
    <div v-if="showInstrumento && instrumentos.length > 0">
      <label for="instrumento" class="block text-sm font-medium text-gray-700">
        Instrumento
      </label>
      <select
        id="instrumento"
        v-model="selectedInstrumento"
        class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
      >
        <option value="">Seleccionar instrumento...</option>
        <optgroup 
          v-for="tipo in tiposInstrumento" 
          :key="tipo" 
          :label="tipo"
        >
          <option 
            v-for="instrumento in instrumentosPorTipo[tipo]" 
            :key="instrumento.id" 
            :value="instrumento.id"
          >
            {{ instrumento.nombre }}
          </option>
        </optgroup>
      </select>
    </div>

    <!-- Campo de Rol Específico (opcional) -->
    <div v-if="selectedCategoria">
      <label for="rol_especifico" class="block text-sm font-medium text-gray-700">
        Rol Específico (opcional)
      </label>
      <input
        id="rol_especifico"
        v-model="rolEspecifico"
        type="text"
        class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
        placeholder="Ej: Capitán, Abanderado, etc."
      />
    </div>

    <!-- Campo de Observaciones (opcional) -->
    <div v-if="selectedCategoria">
      <label for="observaciones" class="block text-sm font-medium text-gray-700">
        Observaciones (opcional)
      </label>
      <textarea
        id="observaciones"
        v-model="observaciones"
        rows="3"
        class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
        placeholder="Información adicional sobre la asignación..."
      ></textarea>
    </div>

    <!-- Información de la categoría seleccionada -->
    <div v-if="categoriaSeleccionadaInfo" class="bg-blue-50 p-3 rounded-md">
      <h4 class="text-sm font-medium text-blue-800">{{ categoriaSeleccionadaInfo.nombre }}</h4>
      <p class="text-sm text-blue-600 mt-1">{{ categoriaSeleccionadaInfo.descripcion }}</p>
      <div class="text-xs text-blue-500 mt-2">
        <span v-if="categoriaSeleccionadaInfo.es_categoria_base" class="inline-block bg-blue-100 px-2 py-1 rounded">
          Categoría Base
        </span>
        <span v-if="categoriaSeleccionadaInfo.es_especializacion" class="inline-block bg-green-100 px-2 py-1 rounded ml-1">
          Especialización
        </span>
        <span v-if="categoriaSeleccionadaInfo.requiere_cuadrilla" class="inline-block bg-yellow-100 px-2 py-1 rounded ml-1">
          Requiere Cuadrilla
        </span>
        <span v-if="categoriaSeleccionadaInfo.requiere_instrumento" class="inline-block bg-purple-100 px-2 py-1 rounded ml-1">
          Requiere Instrumento
        </span>
      </div>
    </div>
  </div>

    <!-- (debug removed) -->
</template>

<script setup lang="ts">
interface Categoria {
  id: string
  nombre: string
  descripcion: string
  es_categoria_base: boolean
  es_especializacion: boolean
  requiere_cuadrilla: boolean
  requiere_instrumento: boolean
}

interface Cuadrilla {
  id: string
  numero_cuadrilla: number
  nombre: string
}

interface Instrumento {
  id: string
  nombre: string
  tipo_instrumento: string
}

interface Props {
  modelValue?: {
    categoria_id?: string
    cuadrilla_id?: string
    instrumento_id?: string
    rol_especifico?: string
    observaciones?: string
  }
  disabled?: boolean
  showOptionalFields?: boolean
  categoriasList?: any[]
  instrumentosList?: any[]
  cuadrillasList?: any[]
}

interface Emits {
  (e: 'update:modelValue', value: any): void
}

const props = withDefaults(defineProps<Props>(), {
  modelValue: () => ({}),
  disabled: false,
  showOptionalFields: true,
  categoriasList: () => [],
  instrumentosList: () => [],
  cuadrillasList: () => []
})

const emit = defineEmits<Emits>()

// Estados reactivos
const categorias = ref<any[]>([])
const cuadrillas = ref<any[]>([])
const instrumentos = ref<any[]>([])
const loading = ref(false)
const error = ref('')

// Fuente de verdad: prop (si viene) o la lista local cargada
const sourceCategorias = computed(() => (props.categoriasList && props.categoriasList.length > 0) ? props.categoriasList : categorias.value)

// Computed properties (usando sourceCategorias)
const categoriasBase = computed(() => 
  (sourceCategorias.value || []).filter(cat => Number(cat.es_categoria_base) === 1)
)

const especializaciones = computed(() => 
  (sourceCategorias.value || []).filter(cat => Number(cat.es_especializacion) === 1)
)

const cargosAdministrativos = computed(() => 
  (sourceCategorias.value || []).filter(cat => Number(cat.es_categoria_base) !== 1 && Number(cat.es_especializacion) !== 1)
)

// Métodos para cargar datos
const getCategorias = async () => {
  try {
    loading.value = true
    const response = await $fetch('/api/hermanos/categorias') as { success: boolean; data?: any[]; message?: string }
    if (response.success && response.data) {
      categorias.value = response.data
    }
  } catch (err: any) {
    error.value = err.message || 'Error al cargar categorías'
    console.error('Error al cargar categorías:', err)
  } finally {
    loading.value = false
  }
}

// keep categories reactive; no verbose debug logs

const getCuadrillas = async (categoriaId?: string | number) => {
  try {
    loading.value = true
    const url = categoriaId 
      ? `/api/hermanos/categorias/cuadrillas?categoria_id=${encodeURIComponent(categoriaId)}`
      : '/api/hermanos/categorias/cuadrillas'
    const response = await $fetch(url) as { success: boolean; data?: any[]; message?: string }
    if (response.success && response.data) {
      cuadrillas.value = response.data
    }
  } catch (err: any) {
    error.value = err.message || 'Error al cargar cuadrillas'
    console.error('Error al cargar cuadrillas:', err)
  } finally {
    loading.value = false
  }
}

const getInstrumentos = async (categoriaId?: string | number) => {
  try {
    loading.value = true
    const url = categoriaId 
      ? `/api/hermanos/categorias/instrumentos?categoria_id=${encodeURIComponent(categoriaId)}`
      : '/api/hermanos/categorias/instrumentos'
    const response = await $fetch(url) as { success: boolean; data?: any[]; message?: string }
    if (response.success && response.data) {
      instrumentos.value = response.data
    }
  } catch (err: any) {
    error.value = err.message || 'Error al cargar instrumentos'
    console.error('Error al cargar instrumentos:', err)
  } finally {
    loading.value = false
  }
}

// Estados locales
const selectedCategoria = ref(props.modelValue?.categoria_id || '')
const selectedCuadrilla = ref(props.modelValue?.cuadrilla_id || '')
const selectedInstrumento = ref(props.modelValue?.instrumento_id || '')
const rolEspecifico = ref(props.modelValue?.rol_especifico || '')
const observaciones = ref(props.modelValue?.observaciones || '')

// Computed
const categoriaSeleccionadaInfo = computed(() => {
  if (!selectedCategoria.value) return null
  // Hacemos la comparación robusta (string/number) para evitar que no encuentre la categoría
  const key = String(selectedCategoria.value)
  return (sourceCategorias.value as Categoria[]).find((cat: Categoria) => String(cat.id) === key) || null
})

const showCuadrilla = computed(() => {
  const info = categoriaSeleccionadaInfo.value
  if (!info) return false
  // Prefer explicit flag when available
  if (typeof info.requiere_cuadrilla !== 'undefined') return !!info.requiere_cuadrilla
  // Fallback: infer from name (legacy categories sometimes don't have the flag)
  const name = (info.nombre || '').toString().toLowerCase()
  if (name.includes('cuadrilla') || name.includes('cargadores') || name.includes('cantoras') || name.includes('custodios')) return true

  // Additional fallback: if there are categories in the full list that look like 'cuadrillas' and are at a higher nivel_jerarquia
  const hasRelated = (sourceCategorias.value as any[]).some((cat: any) => {
    const n = (cat.nombre || '').toString().toLowerCase()
    const nivel = Number(cat.nivel_jerarquia || 0)
    return (n.includes('cuadrilla') || n.includes('cargadores') || n.includes('cantoras') || n.includes('custodios')) && nivel > Number(info.nivel_jerarquia || 0)
  })
  if (hasRelated) return true

  return false
})

const showInstrumento = computed(() => {
  const info = categoriaSeleccionadaInfo.value
  if (!info) return false
  if (typeof info.requiere_instrumento !== 'undefined') return !!info.requiere_instrumento
  const name = (info.nombre || '').toString().toLowerCase()
  if (name.includes('banda') || name.includes('instrumento') || name.includes('metales') || name.includes('maderas') || name.includes('percusi')) return true

  // Additional fallback: check if categories list contains 'banda'/'instrumento' entries with higher nivel
  const hasInstrRelated = (sourceCategorias.value as any[]).some((cat: any) => {
    const n = (cat.nombre || '').toString().toLowerCase()
    const nivel = Number(cat.nivel_jerarquia || 0)
    return (n.includes('banda') || n.includes('instrumento') || n.includes('metales') || n.includes('maderas') || n.includes('percusi')) && nivel > Number(info.nivel_jerarquia || 0)
  })
  if (hasInstrRelated) return true

  return false
})

const tiposInstrumento = computed(() => {
  const tipos = [...new Set((instrumentos.value as Instrumento[]).map((inst: Instrumento) => inst.tipo_instrumento))]
  return tipos.sort()
})

const instrumentosPorTipo = computed(() => {
  const grupos: Record<string, Instrumento[]> = {}
  ;(instrumentos.value as Instrumento[]).forEach((inst: Instrumento) => {
    if (inst.tipo_instrumento && !grupos[inst.tipo_instrumento]) {
      grupos[inst.tipo_instrumento] = []
    }
    if (inst.tipo_instrumento) {
      grupos[inst.tipo_instrumento].push(inst)
    }
  })
  return grupos
})

// Watchers
watch([selectedCategoria, selectedCuadrilla, selectedInstrumento, rolEspecifico, observaciones], () => {
  emit('update:modelValue', {
    categoria_id: selectedCategoria.value || undefined,
    cuadrilla_id: selectedCuadrilla.value || undefined,
    instrumento_id: selectedInstrumento.value || undefined,
    rol_especifico: rolEspecifico.value || undefined,
    observaciones: observaciones.value || undefined
  })
}, { deep: true })

// Sync when parent changes the modelValue prop
watch(() => props.modelValue, (nv) => {
  selectedCategoria.value = nv?.categoria_id || ''
  selectedCuadrilla.value = nv?.cuadrilla_id || ''
  selectedInstrumento.value = nv?.instrumento_id || ''
  rolEspecifico.value = nv?.rol_especifico || ''
  observaciones.value = nv?.observaciones || ''
}, { immediate: true, deep: true })

// Métodos
const onCategoriaChange = async () => {
  // Limpiar selecciones dependientes
  selectedCuadrilla.value = ''
  selectedInstrumento.value = ''
  
  if (!selectedCategoria.value) return
  
  const categoria = categoriaSeleccionadaInfo.value
  if (!categoria) return

  // Usar los computed showCuadrilla/showInstrumento (incluyen fallback por nombre)
  if (showCuadrilla.value) {
    await getCuadrillas(selectedCategoria.value)
  }

  if (showInstrumento.value) {
    await getInstrumentos(selectedCategoria.value)
  }
}

// Inicialización
onMounted(async () => {
  await getCategorias()
  
  // Si hay una categoría preseleccionada, cargar sus dependencias
  if (selectedCategoria.value) {
    await onCategoriaChange()
  }
})
</script>