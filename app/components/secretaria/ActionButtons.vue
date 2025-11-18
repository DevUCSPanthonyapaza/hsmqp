<template>
  <button
    :class="[
      'flex flex-col items-center justify-center p-4 rounded-lg transition-all',
      'hover:scale-105 hover:shadow-md',
      getColorClass(action.color)
    ]"
    @click="emit('click', action)"
  >
    <i :class="['text-2xl mb-2', action.icon]"></i>
    <span class="text-sm font-medium text-center">{{ action.label }}</span>
  </button>
</template>

<script setup lang="ts">
interface Action {
  id: string;
  icon: string;
  label: string;
  color: string;
}

interface Props {
  action: Action;
}

const props = defineProps<Props>();

const emit = defineEmits<{
  click: [action: Action];
}>();

const getColorClass = (color: string) => {
  const colors: Record<string, string> = {
    'purple': 'bg-purple-100 text-purple-700 hover:bg-purple-200',
    'green': 'bg-green-100 text-green-700 hover:bg-green-200',
    'blue': 'bg-blue-100 text-blue-700 hover:bg-blue-200',
    'yellow': 'bg-yellow-100 text-yellow-700 hover:bg-yellow-200',
    'red': 'bg-red-100 text-red-700 hover:bg-red-200',
    'gray': 'bg-gray-100 text-gray-700 hover:bg-gray-200'
  };
  return colors[color] || colors['gray'];
};
</script>
