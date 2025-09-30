<template>
  <div class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8" :class="hasSearchQuery ? 'py-6' : 'py-12'">
    <!-- Logo/Title Area - Solo visible cuando no hay búsqueda -->
    <Transition
      enter-active-class="transition-all duration-300 ease-out"
      enter-from-class="opacity-0 -translate-y-4"
      enter-to-class="opacity-100 translate-y-0"
      leave-active-class="transition-all duration-300 ease-in"
      leave-from-class="opacity-100 translate-y-0"
      leave-to-class="opacity-0 -translate-y-4"
    >
      <div v-show="!hasSearchQuery" class="text-center mb-8">
        <h2 class="text-4xl font-light text-gray-700 mb-2">Buscar Hermanos</h2>
        <p class="text-gray-500">Encuentra información de hermanos de forma rápida y sencilla</p>
      </div>
    </Transition>
    
    <!-- Search Container -->
    <div class="relative" :class="hasSearchQuery ? 'max-w-3xl mx-auto' : 'max-w-2xl mx-auto'">
      <div class="relative">
        <input
          id="search"
          v-model="searchQuery"
          type="text"
          placeholder="Buscar por código, DNI, nombres o apellidos..."
          :class="[
            'w-full px-12 py-4 text-lg border rounded-full shadow-sm hover:shadow-md focus:shadow-lg focus:outline-none focus:ring-0 transition-all duration-200',
            hasSearchQuery 
              ? 'border-purple-300 focus:border-purple-400 bg-white' 
              : 'border-gray-300 focus:border-gray-400'
          ]"
          @input="onSearchInput"
          @keydown.enter="performSearch"
        >
        
        <!-- Botón de limpiar -->
        <Transition
          enter-active-class="transition-all duration-200 ease-out"
          enter-from-class="opacity-0 scale-75"
          enter-to-class="opacity-100 scale-100"
          leave-active-class="transition-all duration-150 ease-in"
          leave-from-class="opacity-100 scale-100"
          leave-to-class="opacity-0 scale-75"
        >
          <button
            v-if="hasSearchQuery"
            @click="clearSearch"
            class="absolute right-3 top-1/2 transform -translate-y-1/2 p-2 bg-purple-300 text-white hover:text-white transition-colors duration-200 rounded-full hover:bg-purple-500"
            type="button"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
            </svg>
          </button>
        </Transition>
        
        <!-- Search Icon -->
        <div class="absolute inset-y-0 left-0 pl-4 flex items-center pointer-events-none">
          <svg class="h-6 w-6 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
          </svg>
        </div>
        
        <!-- Loading indicator -->
        <div v-if="searchLoading" class="absolute inset-y-0 right-0 pr-4 flex items-center">
          <svg class="animate-spin h-6 w-6 text-purple-500" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
          </svg>
        </div>
        

      </div>
      

      
      <!-- Search suggestions dropdown -->
      <Transition
        enter-active-class="transition-all duration-200 ease-out"
        enter-from-class="opacity-0 scale-95 -translate-y-2"
        enter-to-class="opacity-100 scale-100 translate-y-0"
        leave-active-class="transition-all duration-150 ease-in"
        leave-from-class="opacity-100 scale-100 translate-y-0"
        leave-to-class="opacity-0 scale-95 -translate-y-2"
      >
        <div v-if="searchQuery && searchResults.length > 0 && !selectedColegiado" class="absolute z-50 mt-1 w-full bg-white rounded-lg shadow-xl border border-gray-200 max-h-96 overflow-auto">
          <div class="py-1">
            <div
              v-for="colegiado in searchResults"
              :key="colegiado.id"
              class="cursor-pointer select-none px-4 py-3 hover:bg-purple-50 transition-colors duration-150 border-l-4 border-transparent hover:border-purple-400"
              @click="selectColegiado(colegiado)"
            >
              <div class="flex items-center space-x-3">
                <div class="flex-shrink-0">
                  <div class="h-10 w-10 rounded-full bg-gradient-to-br from-purple-400 to-purple-600 flex items-center justify-center">
                    <span class="text-sm font-semibold text-white">
                      {{ getInitials(formatFullName(colegiado)) }}
                    </span>
                  </div>
                </div>
                <div class="flex-1 min-w-0">
                  <p class="text-sm font-medium text-gray-900 truncate">
                    {{ formatFullName(colegiado) }}
                  </p>
                  <p class="text-sm text-gray-500 truncate">
                    {{ formatIdentification(colegiado) }}
                  </p>
                </div>
                <div class="flex-shrink-0 flex items-center space-x-2">
                  <div :class="[
                    'w-2 h-2 rounded-full',
                    colegiado.estado_activo ? 'bg-green-400' : 'bg-red-400'
                  ]"></div>
                  <span :class="[
                    'text-xs font-medium px-2 py-1 rounded-full',
                    colegiado.estado_activo ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'
                  ]">
                    {{ colegiado.estado_activo ? 'Activo' : 'Inactivo' }}
                  </span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </Transition>
    </div>

    <!-- Empty State -->
    <div v-if="!searchQuery && !selectedColegiado" class="text-center py-16">
      <div class="max-w-md mx-auto">
        <svg class="mx-auto h-16 w-16 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
        </svg>
        <h3 class="mt-6 text-lg font-medium text-gray-900">Comienza tu búsqueda</h3>
        <p class="mt-2 text-gray-500">Ingresa el nombre, código o DNI del hermano que deseas encontrar.</p>
      </div>
    </div>
      
    <!-- No Results -->
    <div v-else-if="searchQuery && searchResults.length === 0 && !searchLoading && !selectedColegiado" class="text-center py-16">
      <div class="max-w-md mx-auto">
        <svg class="mx-auto h-16 w-16 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
        </svg>
        <h3 class="mt-6 text-lg font-medium text-gray-900">No se encontraron resultados</h3>
        <p class="mt-2 text-gray-500">No hay hermanos que coincidan con <span class="font-medium">"{{ searchQuery }}"</span></p>
        <div class="mt-6">
          <button 
            @click="clearSearch"
            class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-purple-700 bg-purple-100 hover:bg-purple-200 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500"
          >
            Limpiar búsqueda
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { ColegiadoBusqueda } from '~/shared/types/colegiado'

// Props
interface Props {
  modelValue: string
  selectedColegiado?: ColegiadoBusqueda | null
}

// Emits
interface Emits {
  'update:modelValue': [value: string]
  'colegiado-selected': [colegiado: ColegiadoBusqueda]
  'search-cleared': []
}

const props = withDefaults(defineProps<Props>(), {
  selectedColegiado: null
})

const emit = defineEmits<Emits>()

// Composables
const { 
  searchResults, 
  searchLoading, 
  searchColegiados, 
  formatFullName, 
  formatIdentification 
} = useColegiados()

// Estado local
const searchTimeout = ref<NodeJS.Timeout | null>(null)

// Computed para v-model
const searchQuery = computed({
  get: () => props.modelValue,
  set: (value: string) => emit('update:modelValue', value)
})

// Computed para detectar si hay búsqueda activa o colegiado seleccionado
const hasSearchQuery = computed(() => searchQuery.value.length > 0 || !!props.selectedColegiado)

// Métodos
const onSearchInput = () => {
  if (searchTimeout.value) {
    clearTimeout(searchTimeout.value)
  }
  
  searchTimeout.value = setTimeout(async () => {
    if (searchQuery.value.length >= 2) {
      await searchColegiados(searchQuery.value, 8)
    }
  }, 300)
}

const performSearch = async () => {
  if (searchQuery.value.length >= 2) {
    await searchColegiados(searchQuery.value, 8)
  }
}

const selectColegiado = (colegiado: ColegiadoBusqueda) => {
    searchQuery.value = ''
    emit('colegiado-selected', colegiado)
  }
  
  const clearSearch = () => {
    searchQuery.value = ''
    emit('search-cleared')
  }

  const getInitials = (name: string): string => {
  return name
    .split(' ')
    .map(word => word.charAt(0))
    .join('')
    .toUpperCase()
    .slice(0, 2)
}


</script>