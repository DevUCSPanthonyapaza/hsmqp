<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Componente de Búsqueda -->
    <BuscadorColegiado
      v-model="searchQuery"
      :selected-colegiado="selectedColegiado"
      @colegiado-selected="onColegiadoSelected"
      @search-cleared="onSearchCleared"
    />
    
    <!-- Componente de Resultados - Solo visible cuando hay un colegiado seleccionado -->
    <Transition
      enter-active-class="transition-all duration-300 ease-out"
      enter-from-class="opacity-0 translate-y-4"
      enter-to-class="opacity-100 translate-y-0"
      leave-active-class="transition-all duration-200 ease-in"
      leave-from-class="opacity-100 translate-y-0"
      leave-to-class="opacity-0 translate-y-4"
    >
      <ResultadoColegiado
        v-if="selectedColegiado"
        :colegiado="selectedColegiado"
        :search-query="searchQuery"
        @action-clicked="onActionClicked"
      />
    </Transition>
  </div>
</template>

<script setup lang="ts">
import type { ColegiadoBusqueda } from '~/shared/types/colegiado'

// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Estado local con persistencia
const searchQuery = ref('')
const selectedColegiado = ref<ColegiadoBusqueda | null>(null)

// Clave para sessionStorage
const SEARCH_STATE_KEY = 'colegiados_search_state'

// Métodos para manejar eventos de los componentes
const onColegiadoSelected = (colegiado: ColegiadoBusqueda) => {
  selectedColegiado.value = colegiado
  saveSearchState()
}

const onSearchCleared = () => {
  searchQuery.value = ''
  selectedColegiado.value = null
  if (process.client) {
    sessionStorage.removeItem(SEARCH_STATE_KEY)
  }
}

const onActionClicked = (action: string) => {
  // Manejar acciones específicas según el tipo
  console.log('Acción solicitada:', action)
  // Aquí se pueden implementar las acciones específicas
}

// Funciones de persistencia
const saveSearchState = () => {
  if (process.client) {
    const state = {
      searchQuery: searchQuery.value,
      selectedColegiado: selectedColegiado.value,
      timestamp: Date.now()
    }
    sessionStorage.setItem(SEARCH_STATE_KEY, JSON.stringify(state))
  }
}

const restoreSearchState = () => {
  if (process.client) {
    try {
      const savedState = sessionStorage.getItem(SEARCH_STATE_KEY)
      if (savedState) {
        const state = JSON.parse(savedState)
        // Solo restaurar si el estado es reciente (menos de 1 hora)
        if (Date.now() - state.timestamp < 3600000) {
          searchQuery.value = state.searchQuery || ''
          selectedColegiado.value = state.selectedColegiado || null
        } else {
          // Limpiar estado expirado
          sessionStorage.removeItem(SEARCH_STATE_KEY)
        }
      }
    } catch (error) {
      console.warn('Error al restaurar estado de búsqueda:', error)
      sessionStorage.removeItem(SEARCH_STATE_KEY)
    }
  }
}

// Restaurar estado al montar el componente
onMounted(() => {
  // Primero verificar si hay parámetro de búsqueda en la URL
  const route = useRoute()
  const urlSearchParam = route.query.search as string
  
  if (urlSearchParam) {
    // Si hay parámetro en la URL, usarlo
    searchQuery.value = decodeURIComponent(urlSearchParam)
    selectedColegiado.value = null
  } else {
    // Si no hay parámetro en la URL, restaurar desde sessionStorage
    restoreSearchState()
  }
})
</script>