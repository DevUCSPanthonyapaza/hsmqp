<template>
  <div class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
    <div class="bg-white dark:bg-gray-800 rounded-lg shadow-xl max-w-md w-full max-h-[80vh] overflow-hidden">
      <!-- Header -->
      <div class="flex items-center justify-between p-6 border-b border-gray-200 dark:border-gray-700">
        <h2 class="text-xl font-bold text-text-light dark:text-text-dark">
          Seleccionar Categorías
        </h2>
        <button 
          @click="$emit('cerrar')"
          class="p-2 hover:bg-gray-100 dark:hover:bg-gray-700 rounded-full transition-colors"
        >
          <span class="material-icons text-text-light dark:text-text-dark">close</span>
        </button>
      </div>
      
      <!-- Contenido -->
      <div class="p-6 overflow-y-auto">
        <div class="space-y-3">
          <div 
            v-for="categoria in todasLasCategorias"
            :key="categoria.id"
            class="flex items-center p-3 hover:bg-gray-50 dark:hover:bg-gray-700 rounded-lg transition-colors"
          >
            <input 
              :id="`categoria-${categoria.id}`"
              type="checkbox" 
              :value="categoria.id"
              v-model="seleccionadas"
              class="w-4 h-4 text-primary border-gray-300 rounded focus:ring-primary"
            >
            <label 
              :for="`categoria-${categoria.id}`"
              class="ml-3 text-sm font-medium text-text-light dark:text-text-dark cursor-pointer flex-1"
            >
              {{ categoria.nombre }}
            </label>
            <span class="text-xs text-subtext-light dark:text-subtext-dark">
              {{ categoria.cantidad }} egresos
            </span>
          </div>
        </div>
      </div>
      
      <!-- Footer -->
      <div class="flex justify-end space-x-3 p-6 border-t border-gray-200 dark:border-gray-700 bg-gray-50 dark:bg-gray-700">
        <button 
          @click="seleccionarTodas"
          class="px-4 py-2 text-sm font-medium text-primary hover:text-purple-700 transition-colors"
        >
          Seleccionar todas
        </button>
        <button 
          @click="aplicarSeleccion"
          class="px-4 py-2 text-sm font-medium text-white bg-primary hover:bg-purple-700 rounded-lg transition-colors"
        >
          Aplicar
        </button>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
interface Categoria {
  id: string
  nombre: string
  cantidad: number
}

interface Props {
  categoriasSeleccionadas: string[]
}

const props = defineProps<Props>()

const emit = defineEmits<{
  cerrar: []
  'categorias-seleccionadas': [categorias: string[]]
}>()

// Todas las categorías disponibles
const todasLasCategorias: Categoria[] = [
  { id: 'corriente', nombre: 'Corriente', cantidad: 45 },
  { id: 'capital', nombre: 'Capital', cantidad: 23 },
  { id: 'extraordinario', nombre: 'Extraordinario', cantidad: 15 },
  { id: 'formacion', nombre: 'Formación', cantidad: 8 },
  { id: 'comunicacion', nombre: 'Comunicación', cantidad: 12 },
  { id: 'festividades', nombre: 'Festividades', cantidad: 18 },
  { id: 'marketing', nombre: 'Marketing', cantidad: 7 },
  { id: 'mantenimiento', nombre: 'Mantenimiento', cantidad: 22 },
  { id: 'servicios', nombre: 'Servicios', cantidad: 31 },
  { id: 'suministros', nombre: 'Suministros', cantidad: 14 },
  { id: 'honorarios', nombre: 'Honorarios', cantidad: 9 },
  { id: 'otros', nombre: 'Otros', cantidad: 5 }
]

// Categorías seleccionadas
const seleccionadas = ref<string[]>([])

// Inicializar con las categorías pasadas como prop
watchEffect(() => {
  seleccionadas.value = [...props.categoriasSeleccionadas]
})

// Métodos
const seleccionarTodas = () => {
  seleccionadas.value = todasLasCategorias.map(cat => cat.id)
}

const aplicarSeleccion = () => {
  emit('categorias-seleccionadas', seleccionadas.value)
  emit('cerrar')
}
</script>

<style scoped>
.material-icons {
  font-family: 'Material Icons';
  font-weight: normal;
  font-style: normal;
  font-size: 24px;
  line-height: 1;
  letter-spacing: normal;
  text-transform: none;
  display: inline-block;
  white-space: nowrap;
  word-wrap: normal;
  direction: ltr;
  -webkit-font-feature-settings: 'liga';
  -webkit-font-smoothing: antialiased;
}
</style>