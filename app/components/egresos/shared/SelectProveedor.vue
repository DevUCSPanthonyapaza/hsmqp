<template>
  <div class="relative">
    <!-- Input de búsqueda -->
    <div class="relative">
      <input
        v-model="busqueda"
        type="text"
        placeholder="Buscar proveedor..."
        class="w-full px-4 py-3 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700 transition-colors pr-10"
        @focus="mostrarOpciones = true"
        @blur="onBlur"
      >
      <div class="absolute right-3 top-1/2 -translate-y-1/2">
        <svg class="w-4 h-4 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"/>
        </svg>
      </div>
    </div>

    <!-- Lista de opciones -->
    <div 
      v-if="mostrarOpciones && proveedoresFiltrados.length > 0"
      class="absolute z-10 w-full mt-1 bg-white dark:bg-gray-800 border border-gray-300 dark:border-gray-600 rounded-lg shadow-lg max-h-60 overflow-auto"
    >
      <div 
        v-for="proveedor in proveedoresFiltrados"
        :key="proveedor.id"
        class="px-4 py-3 hover:bg-gray-50 dark:hover:bg-gray-700 cursor-pointer transition-colors border-b border-gray-100 dark:border-gray-700 last:border-b-0"
        @mousedown="seleccionarProveedor(proveedor)"
      >
        <div class="font-medium text-gray-900 dark:text-white">
          {{ proveedor.nombre }}
        </div>
        <div class="text-sm text-gray-600 dark:text-gray-400 mt-1">
          {{ proveedor.ruc }} • {{ proveedor.contacto }}
        </div>
      </div>
      
      <!-- Opción para agregar nuevo -->
      <div 
        class="px-4 py-3 hover:bg-gray-50 dark:hover:bg-gray-700 cursor-pointer transition-colors border-t border-gray-100 dark:border-gray-700"
        @mousedown="agregarNuevoProveedor"
      >
        <div class="flex items-center text-primary">
          <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
          </svg>
          Agregar nuevo proveedor
        </div>
      </div>
    </div>

    <!-- Proveedor seleccionado -->
    <div 
      v-if="modelValue && !mostrarOpciones"
      class="mt-2 p-3 bg-gray-50 dark:bg-gray-700 rounded-lg border border-gray-200 dark:border-gray-600"
    >
      <div class="flex items-center justify-between">
        <div>
          <div class="font-medium text-gray-900 dark:text-white">
            {{ modelValue.nombre }}
          </div>
          <div class="text-sm text-gray-600 dark:text-gray-400 mt-1">
            {{ modelValue.ruc }} • {{ modelValue.contacto }}
          </div>
        </div>
        <button
          @click="limpiarSeleccion"
          class="p-1 text-gray-400 hover:text-gray-600 dark:hover:text-gray-300 transition-colors"
        >
          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
          </svg>
        </button>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
interface Proveedor {
  id: number
  nombre: string
  ruc: string
  contacto: string
  email?: string
  telefono?: string
}

interface Props {
  modelValue: Proveedor | null
}

interface Emits {
  (e: 'update:modelValue', proveedor: Proveedor | null): void
  (e: 'cambio'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Estado
const busqueda = ref('')
const mostrarOpciones = ref(false)

// Datos de ejemplo
const proveedores: Proveedor[] = [
  { id: 1, nombre: 'Servicios Generales SAC', ruc: '20123456789', contacto: 'Juan Pérez', email: 'juan@servicios.com', telefono: '+51 987654321' },
  { id: 2, nombre: 'Materiales Construcción EIRL', ruc: '20345678901', contacto: 'María García', email: 'maria@materiales.com', telefono: '+51 987654322' },
  { id: 3, nombre: 'Tecnología Avanzada SA', ruc: '20456789012', contacto: 'Carlos López', email: 'carlos@tecnologia.com', telefono: '+51 987654323' },
  { id: 4, nombre: 'Suministros Oficina Perú', ruc: '20567890123', contacto: 'Ana Martínez', email: 'ana@suministros.com', telefono: '+51 987654324' },
  { id: 5, nombre: 'Seguridad Integral SAC', ruc: '20678901234', contacto: 'Pedro Rodríguez', email: 'pedro@seguridad.com', telefono: '+51 987654325' }
]

// Computed
const proveedoresFiltrados = computed(() => {
  if (!busqueda.value) return proveedores
  return proveedores.filter(proveedor =>
    proveedor.nombre.toLowerCase().includes(busqueda.value.toLowerCase()) ||
    proveedor.ruc.includes(busqueda.value) ||
    proveedor.contacto.toLowerCase().includes(busqueda.value.toLowerCase())
  )
})

// Métodos
const seleccionarProveedor = (proveedor: Proveedor) => {
  emit('update:modelValue', proveedor)
  emit('cambio')
  mostrarOpciones.value = false
  busqueda.value = ''
}

const limpiarSeleccion = () => {
  emit('update:modelValue', null)
  emit('cambio')
}

const agregarNuevoProveedor = () => {
  // Lógica para agregar nuevo proveedor
  console.log('Agregar nuevo proveedor')
  mostrarOpciones.value = false
}

const onBlur = () => {
  setTimeout(() => {
    mostrarOpciones.value = false
  }, 200)
}
</script>