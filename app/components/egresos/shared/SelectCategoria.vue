<template>
  <div class="relative">
    <select
      :value="modelValue"
      @change="onChange"
      class="w-full px-3 py-2 border border-gray-300 dark:border-gray-600 rounded-lg focus:ring-2 focus:ring-primary focus:border-primary bg-white dark:bg-gray-700 transition-colors"
    >
      <option value="">Selecciona una categoría</option>
      <option 
        v-for="categoria in categoriasFiltradas"
        :key="categoria.id"
        :value="categoria.id"
      >
        {{ categoria.nombre }}
      </option>
    </select>
  </div>
</template>

<script lang="ts" setup>
interface Categoria {
  id: string
  nombre: string
  tipoGasto: string
  descripcion: string
}

interface Props {
  modelValue: string
  tipoGasto: string
}

interface Emits {
  (e: 'update:modelValue', value: string): void
  (e: 'cambio'): void
}

const props = defineProps<Props>()
const emit = defineEmits<Emits>()

// Categorías según el contrato y tipos de gasto
const categorias: Categoria[] = [
  // Gastos Corrientes
  { id: 'corriente-sueldos', nombre: 'Sueldos y Salarios', tipoGasto: 'corriente', descripcion: 'Remuneraciones del personal' },
  { id: 'corriente-servicios', nombre: 'Servicios Básicos', tipoGasto: 'corriente', descripcion: 'Luz, agua, teléfono, internet' },
  { id: 'corriente-mantenimiento', nombre: 'Mantenimiento', tipoGasto: 'corriente', descripcion: 'Reparaciones y conservación' },
  
  // Gastos de Capital
  { id: 'capital-infraestructura', nombre: 'Infraestructura', tipoGasto: 'capital', descripcion: 'Construcción y remodelación' },
  { id: 'capital-equipos', nombre: 'Equipos y Maquinaria', tipoGasto: 'capital', descripcion: 'Adquisición de equipos' },
  { id: 'capital-tecnologia', nombre: 'Tecnología', tipoGasto: 'capital', descripcion: 'Equipos tecnológicos y software' },
  
  // Gastos Extraordinarios
  { id: 'extraordinario-legal', nombre: 'Asesoría Legal', tipoGasto: 'extraordinario', descripcion: 'Servicios legales y consultoría' },
  { id: 'extraordinario-emergencia', nombre: 'Emergencias', tipoGasto: 'extraordinario', descripcion: 'Gastos imprevistos y urgentes' },
  
  // Formación y Capacitación
  { id: 'formacion-cursos', nombre: 'Cursos y Talleres', tipoGasto: 'formacion', descripcion: 'Capacitaciones y desarrollo' },
  { id: 'formacion-material', nombre: 'Material Educativo', tipoGasto: 'formacion', descripcion: 'Libros y recursos educativos' },
  
  // Comunicación y Difusión
  { id: 'comunicacion-publicidad', nombre: 'Publicidad', tipoGasto: 'comunicacion', descripcion: 'Campañas publicitarias' },
  { id: 'comunicacion-diseno', nombre: 'Diseño Gráfico', tipoGasto: 'comunicacion', descripcion: 'Material gráfico y diseño' }
]

// Computed
const categoriasFiltradas = computed(() => {
  if (!props.tipoGasto) return []
  return categorias.filter(categoria => categoria.tipoGasto === props.tipoGasto)
})

// Métodos
const onChange = (event: Event) => {
  const target = event.target as HTMLSelectElement
  emit('update:modelValue', target.value)
  emit('cambio')
}
</script>