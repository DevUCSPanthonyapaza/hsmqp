<template>
  <div class="space-y-2">
    <div 
      v-for="(step, index) in steps" 
      :key="index"
      :class="[
        'flex items-center gap-3',
        vertical ? 'flex-row' : 'flex-col md:flex-row'
      ]"
    >
      <!-- Step Number/Icon -->
      <div :class="[
        'flex items-center justify-center rounded-full text-sm font-bold text-white flex-shrink-0',
        getStepClass(step.status),
        vertical ? 'w-8 h-8' : 'w-10 h-10'
      ]">
        <i v-if="step.status === 'Completado'" class="pi pi-check"></i>
        <i v-else-if="step.status === 'En Proceso'" class="pi pi-spin pi-spinner"></i>
        <span v-else>{{ index + 1 }}</span>
      </div>

      <!-- Connector Line (Solo en horizontal) -->
      <div 
        v-if="!vertical && index < steps.length - 1"
        :class="[
          'hidden md:flex flex-1 h-0.5',
          step.status === 'Completado' ? 'bg-green-500' : 'bg-gray-300'
        ]"
      ></div>

      <!-- Step Info -->
      <div :class="['flex-1', vertical ? '' : 'text-center md:text-left']">
        <p :class="[
          'font-medium',
          step.status === 'Completado' ? 'text-green-700' :
          step.status === 'En Proceso' ? 'text-yellow-700' :
          'text-gray-600'
        ]">
          {{ step.name }}
        </p>
        <p v-if="step.role" class="text-xs text-gray-500">{{ step.role }}</p>
      </div>

      <!-- Status Badge -->
      <Badge 
        v-if="vertical"
        :label="getStatusLabel(step.status)" 
        :severity="getStatusSeverity(step.status)"
        class="flex-shrink-0"
      />
    </div>
  </div>
</template>

<script setup lang="ts">
interface Step {
  name: string;
  role?: string;
  status: string;
}

interface Props {
  steps: Step[];
  currentStep?: number;
  vertical?: boolean;
}

const props = withDefaults(defineProps<Props>(), {
  currentStep: 0,
  vertical: false
});

const getStepClass = (status: string) => {
  const classes: Record<string, string> = {
    'Completado': 'bg-green-500',
    'En Proceso': 'bg-yellow-500',
    'Pendiente': 'bg-gray-300'
  };
  return classes[status] || 'bg-gray-300';
};

const getStatusLabel = (status: string) => {
  const labels: Record<string, string> = {
    'Completado': 'Completado',
    'En Proceso': 'En Proceso',
    'Pendiente': 'Pendiente'
  };
  return labels[status] || 'Pendiente';
};

const getStatusSeverity = (status: string) => {
  const severities: Record<string, any> = {
    'Completado': 'success',
    'En Proceso': 'warning',
    'Pendiente': 'secondary'
  };
  return severities[status] || 'secondary';
};
</script>
