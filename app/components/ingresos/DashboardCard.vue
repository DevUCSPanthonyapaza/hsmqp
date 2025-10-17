<template>
  <div class="bg-white rounded-lg shadow-sm p-6 border border-gray-100 hover:shadow-md transition-shadow">
    <div class="flex items-center justify-between mb-2">
      <h3 class="text-sm font-medium text-gray-600">{{ title }}</h3>
      <div class="p-2 rounded-full" :class="colorClasses.bg">
        <svg class="w-4 h-4" :class="colorClasses.text" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"></path>
        </svg>
      </div>
    </div>
    <div class="space-y-1">
      <p class="text-2xl font-bold text-gray-900">S/ {{ formatCurrency(amount) }}</p>
      <p v-if="usdAmount" class="text-sm text-gray-500">US$ {{ formatCurrency(usdAmount) }}</p>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Props {
  title: string
  amount: number
  usdAmount?: number
  color: 'green' | 'orange' | 'purple' | 'blue'
}

const props = defineProps<Props>()

const colorClasses = computed(() => {
  const classes = {
    green: { bg: 'bg-green-100', text: 'text-green-600' },
    orange: { bg: 'bg-orange-100', text: 'text-orange-600' },
    purple: { bg: 'bg-purple-100', text: 'text-purple-600' },
    blue: { bg: 'bg-blue-100', text: 'text-blue-600' }
  }
  return classes[props.color] || classes.purple
})

const formatCurrency = (amount: number) => {
  return new Intl.NumberFormat('es-PE').format(amount)
}
</script>