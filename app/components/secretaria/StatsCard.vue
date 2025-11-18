<template>
  <button 
    class="group w-full text-left p-6 rounded-xl border-2 transition-all duration-300 hover:shadow-lg focus:outline-none focus:ring-4 focus:ring-primary-300 focus:ring-opacity-50"
    :class="[
      colorClasses[color]?.bg || 'bg-primary-50',
      colorClasses[color]?.border || 'border-primary-200',
      colorClasses[color]?.hover || 'hover:bg-primary-100',
      isUrgent ? 'animate-pulse' : ''
    ]"
    @click="emit('click')"
    :aria-label="`${title}: ${value}`"
  >
    <div class="flex items-start justify-between">
      <div class="flex-1">
        <!-- Icon -->
        <div 
          :class="[
            'inline-flex p-3 rounded-xl mb-4 transition-transform duration-300 group-hover:scale-110',
            colorClasses[color]?.iconBg || 'bg-primary-100'
          ]"
        >
          <component 
            v-if="iconComponent" 
            :is="iconComponent" 
            :class="['w-6 h-6', colorClasses[color]?.icon || 'text-primary-600']"
            aria-hidden="true"
          />
          <i 
            v-else 
            :class="['text-2xl', icon, colorClasses[color]?.icon || 'text-primary-600']"
            aria-hidden="true"
          ></i>
        </div>

        <!-- Value -->
        <div 
          class="text-3xl font-bold mb-1 transition-colors duration-300"
          :class="colorClasses[color]?.text || 'text-primary-900'"
        >
          {{ formattedValue }}
        </div>

        <!-- Title -->
        <div class="text-sm font-medium mb-2" :class="colorClasses[color]?.subtitle || 'text-primary-700'">
          {{ title }}
        </div>

        <!-- Trend or Badge -->
        <div v-if="trend || badge" class="mt-3 flex items-center gap-2">
          <span 
            v-if="trend" 
            :class="[
              'inline-flex items-center gap-1 text-xs font-semibold px-2 py-1 rounded-full',
              trendClasses
            ]"
          >
            <svg 
              v-if="trendDirection === 'up'" 
              class="w-3 h-3" 
              fill="none" 
              stroke="currentColor" 
              viewBox="0 0 24 24"
              aria-hidden="true"
            >
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6"/>
            </svg>
            <svg 
              v-else-if="trendDirection === 'down'" 
              class="w-3 h-3" 
              fill="none" 
              stroke="currentColor" 
              viewBox="0 0 24 24"
              aria-hidden="true"
            >
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 17h8m0 0V9m0 8l-8-8-4 4-6-6"/>
            </svg>
            {{ trend }}
          </span>
          <span 
            v-if="badge" 
            class="inline-flex items-center text-xs font-medium px-2 py-1 rounded-full bg-gray-100 text-gray-700"
          >
            {{ badge }}
          </span>
        </div>
      </div>

      <!-- Arrow indicator -->
      <svg 
        class="w-5 h-5 opacity-0 group-hover:opacity-100 transition-opacity duration-300 mt-1"
        :class="colorClasses[color]?.icon || 'text-primary-600'"
        fill="none" 
        stroke="currentColor" 
        viewBox="0 0 24 24"
        aria-hidden="true"
      >
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
      </svg>
    </div>
  </button>
</template>

<script setup lang="ts">
import { computed } from 'vue';

interface Props {
  title: string;
  value: string | number;
  icon?: string;
  iconComponent?: any;
  color?: 'primary' | 'success' | 'warning' | 'danger' | 'gray' | 'blue' | 'purple' | 'green' | 'orange' | 'red';
  trend?: string;
  badge?: string;
  isUrgent?: boolean;
}

const props = withDefaults(defineProps<Props>(), {
  color: 'primary',
  isUrgent: false
});

const emit = defineEmits<{
  click: [];
}>();

// Color mapping using design tokens
const colorClasses = {
  primary: {
    bg: 'bg-primary-50',
    border: 'border-primary-200',
    hover: 'hover:bg-primary-100',
    iconBg: 'bg-primary-100',
    icon: 'text-primary-600',
    text: 'text-primary-900',
    subtitle: 'text-primary-700'
  },
  blue: {
    bg: 'bg-primary-50',
    border: 'border-primary-200',
    hover: 'hover:bg-primary-100',
    iconBg: 'bg-primary-100',
    icon: 'text-primary-600',
    text: 'text-primary-900',
    subtitle: 'text-primary-700'
  },
  purple: {
    bg: 'bg-primary-50',
    border: 'border-primary-200',
    hover: 'hover:bg-primary-100',
    iconBg: 'bg-primary-100',
    icon: 'text-primary-600',
    text: 'text-primary-900',
    subtitle: 'text-primary-700'
  },
  success: {
    bg: 'bg-success-50',
    border: 'border-success-200',
    hover: 'hover:bg-success-100',
    iconBg: 'bg-success-100',
    icon: 'text-success-600',
    text: 'text-success-900',
    subtitle: 'text-success-700'
  },
  green: {
    bg: 'bg-success-50',
    border: 'border-success-200',
    hover: 'hover:bg-success-100',
    iconBg: 'bg-success-100',
    icon: 'text-success-600',
    text: 'text-success-900',
    subtitle: 'text-success-700'
  },
  warning: {
    bg: 'bg-warning-50',
    border: 'border-warning-200',
    hover: 'hover:bg-warning-100',
    iconBg: 'bg-warning-100',
    icon: 'text-warning-600',
    text: 'text-warning-900',
    subtitle: 'text-warning-700'
  },
  orange: {
    bg: 'bg-warning-50',
    border: 'border-warning-200',
    hover: 'hover:bg-warning-100',
    iconBg: 'bg-warning-100',
    icon: 'text-warning-600',
    text: 'text-warning-900',
    subtitle: 'text-warning-700'
  },
  danger: {
    bg: 'bg-danger-50',
    border: 'border-danger-200',
    hover: 'hover:bg-danger-100',
    iconBg: 'bg-danger-100',
    icon: 'text-danger-600',
    text: 'text-danger-900',
    subtitle: 'text-danger-700'
  },
  red: {
    bg: 'bg-danger-50',
    border: 'border-danger-200',
    hover: 'hover:bg-danger-100',
    iconBg: 'bg-danger-100',
    icon: 'text-danger-600',
    text: 'text-danger-900',
    subtitle: 'text-danger-700'
  },
  gray: {
    bg: 'bg-gray-50',
    border: 'border-gray-200',
    hover: 'hover:bg-gray-100',
    iconBg: 'bg-gray-100',
    icon: 'text-gray-600',
    text: 'text-gray-900',
    subtitle: 'text-gray-700'
  }
};

// Format value with commas for numbers
const formattedValue = computed(() => {
  if (typeof props.value === 'number') {
    return props.value.toLocaleString('es-PE');
  }
  return props.value;
});

// Trend analysis
const trendDirection = computed(() => {
  if (!props.trend) return null;
  if (props.trend.startsWith('+') || props.trend.includes('↑')) return 'up';
  if (props.trend.startsWith('-') || props.trend.includes('↓')) return 'down';
  return null;
});

const trendClasses = computed(() => {
  if (trendDirection.value === 'up') {
    return 'bg-success-100 text-success-700';
  } else if (trendDirection.value === 'down') {
    return 'bg-danger-100 text-danger-700';
  }
  return 'bg-gray-100 text-gray-700';
});
</script>

<style scoped>
@keyframes pulse {
  0%, 100% {
    opacity: 1;
  }
  50% {
    opacity: 0.7;
  }
}

.animate-pulse {
  animation: pulse 2s cubic-bezier(0.4, 0, 0.6, 1) infinite;
}
</style>
