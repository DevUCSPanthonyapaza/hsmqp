<template>
  <Card class="mb-6">
    <template #title>
      <div class="flex items-center">
        <i class="pi pi-bolt text-yellow-500 mr-2"></i>
        ACCIONES RÁPIDAS
      </div>
    </template>
    <template #content>
      <div class="grid grid-cols-2 md:grid-cols-4 gap-4">
        <div 
          v-for="action in actions" 
          :key="action.id"
          class="quick-action-card p-4 text-center rounded-lg border-2 border-dashed border-gray-200 transition-all cursor-pointer hover:border-blue-300 hover:bg-blue-50"
          @click="action.handler"
          @mouseenter="hoveredAction = action.id"
          @mouseleave="hoveredAction = null"
        >
          <div class="quick-action-icon mb-2">
            <i 
              :class="[action.icon, 'text-2xl', 'transition-all', { 'scale-110': hoveredAction === action.id }]"
              :style="{ color: hoveredAction === action.id ? '#3b82f6' : '#6b7280' }"
            ></i>
          </div>
          <div class="text-sm font-medium text-gray-700">
            {{ action.label }}
          </div>
          <div class="text-xs text-gray-500 mt-1">
            Ctrl+{{ action.shortcut }}
          </div>
        </div>
      </div>
    </template>
  </Card>
</template>

<script setup lang="ts">
const { actions } = useQuickActions();

const hoveredAction = ref<string | null>(null);
</script>

<style scoped>
.quick-action-card {
  transition: all 0.3s ease;
}

.quick-action-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.quick-action-icon {
  transition: transform 0.3s ease;
}
</style>