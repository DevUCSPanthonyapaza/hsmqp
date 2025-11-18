<template>
  <div class="bg-card-light dark:bg-card-dark p-4 rounded-lg shadow-sm hover:shadow-md transition-shadow duration-200">
    <div class="flex items-start justify-between">
      <div class="flex-1">
        <!-- Icono y Título -->
        <div class="flex items-center mb-2">
          <div class="p-2 rounded-full" :class="colorClasses.bg">
            <span class="material-icons text-sm" :class="colorClasses.text">{{ icono }}</span>
          </div>
          <span class="text-sm font-medium text-subtext-light dark:text-subtext-dark ml-2">{{ titulo }}</span>
        </div>
        
        <!-- Valor Principal -->
        <p class="text-2xl font-bold text-text-light dark:text-text-dark mb-1">{{ valor }}</p>
        
        <!-- Subtítulo y Tendencia -->
        <div class="flex items-center justify-between">
          <span class="text-xs text-subtext-light dark:text-subtext-dark">{{ subtitulo }}</span>
          <div v-if="tendencia !== undefined" class="flex items-center">
            <span 
              class="material-icons text-xs mr-1"
              :class="tendencia >= 0 ? 'text-green-500' : 'text-red-500'"
            >
              {{ tendencia >= 0 ? 'trending_up' : 'trending_down' }}
            </span>
            <span 
              class="text-xs font-medium"
              :class="tendencia >= 0 ? 'text-green-500' : 'text-red-500'"
            >
              {{ Math.abs(tendencia) }}%
            </span>
          </div>
        </div>
      </div>
      
      <!-- Indicador de Estado -->
      <div v-if="estado" class="ml-2">
        <span 
          class="inline-flex items-center px-2 py-1 rounded-full text-xs font-medium"
          :class="estadoClasses"
        >
          {{ estado }}
        </span>
      </div>
    </div>
    
    <!-- Barra de Progreso (opcional) -->
    <div v-if="progreso !== undefined" class="mt-3">
      <div class="w-full bg-gray-200 dark:bg-gray-700 rounded-full h-1.5">
        <div 
          class="h-1.5 rounded-full transition-all duration-300"
          :class="colorClasses.progress"
          :style="{ width: `${Math.min(progreso, 100)}%` }"
        ></div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
interface Props {
  titulo: string
  valor: string
  subtitulo?: string
  tendencia?: number
  icono: string
  color: 'purple' | 'blue' | 'green' | 'yellow' | 'red' | 'orange'
  estado?: string
  progreso?: number
}

const props = withDefaults(defineProps<Props>(), {
  subtitulo: '',
  tendencia: undefined,
  estado: '',
  progreso: undefined
})

// Clases de color basadas en la prop color
const colorClasses = computed(() => {
  const classes = {
    purple: {
      bg: 'bg-purple-100 dark:bg-purple-900',
      text: 'text-purple-600 dark:text-purple-300',
      progress: 'bg-purple-600'
    },
    blue: {
      bg: 'bg-blue-100 dark:bg-blue-900',
      text: 'text-blue-600 dark:text-blue-300',
      progress: 'bg-blue-600'
    },
    green: {
      bg: 'bg-green-100 dark:bg-green-900',
      text: 'text-green-600 dark:text-green-300',
      progress: 'bg-green-600'
    },
    yellow: {
      bg: 'bg-yellow-100 dark:bg-yellow-900',
      text: 'text-yellow-600 dark:text-yellow-300',
      progress: 'bg-yellow-600'
    },
    red: {
      bg: 'bg-red-100 dark:bg-red-900',
      text: 'text-red-600 dark:text-red-300',
      progress: 'bg-red-600'
    },
    orange: {
      bg: 'bg-orange-100 dark:bg-orange-900',
      text: 'text-orange-600 dark:text-orange-300',
      progress: 'bg-orange-600'
    }
  }
  
  return classes[props.color]
})

// Clases para el estado
const estadoClasses = computed(() => {
  switch (props.estado?.toLowerCase()) {
    case 'crítico':
      return 'bg-red-100 text-red-800 dark:bg-red-900 dark:text-red-300'
    case 'alto':
      return 'bg-orange-100 text-orange-800 dark:bg-orange-900 dark:text-orange-300'
    case 'medio':
      return 'bg-yellow-100 text-yellow-800 dark:bg-yellow-900 dark:text-yellow-300'
    case 'bajo':
      return 'bg-green-100 text-green-800 dark:bg-green-900 dark:text-green-300'
    default:
      return 'bg-gray-100 text-gray-800 dark:bg-gray-900 dark:text-gray-300'
  }
})
</script>