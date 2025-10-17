<template>
  <div class="flex items-center justify-center w-8 h-8 rounded-full" :class="iconClasses.bg">
    <span class="text-sm font-medium" :class="iconClasses.text">
      {{ iconClasses.symbol }}
    </span>
  </div>
</template>

<script setup lang="ts">
interface Props {
  type: string
}

const props = defineProps<Props>()

const iconClasses = computed(() => {
  const types: any = {
    'BOLETA': { 
      symbol: '🎫', 
      bg: 'bg-purple-100', 
      text: 'text-purple-600' 
    },
    'FACTURA': { 
      symbol: '📄', 
      bg: 'bg-green-100', 
      text: 'text-green-600' 
    },
    'NOTA_CREDITO': { 
      symbol: '📈', 
      bg: 'bg-blue-100', 
      text: 'text-blue-600' 
    },
    'NOTA_DEBITO': { 
      symbol: '📉', 
      bg: 'bg-red-100', 
      text: 'text-red-600' 
    }
  }
  
  return types[props.type] || { 
    symbol: '📋', 
    bg: 'bg-gray-100', 
    text: 'text-gray-600' 
  }
})
</script>