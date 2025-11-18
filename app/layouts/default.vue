<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Sidebar -->
    <ClientOnly>
      <AppSidebar 
        v-if="isLoggedIn" 
        @sidebar-state-change="handleSidebarStateChange"
      />
    </ClientOnly>
    
    <!-- Header -->
    <ClientOnly>
      <AppHeader 
        v-if="isLoggedIn" 
        :sidebar-expanded="sidebarExpanded"
      />
    </ClientOnly>
    
    <!-- Main content -->
    <ClientOnly>
      <main 
        class="transition-all duration-500 ease-in-out min-h-screen"
        :class="[
          isLoggedIn ? 'pt-16' : '',
          isLoggedIn && sidebarExpanded ? 'ml-72' : isLoggedIn ? 'ml-20' : ''
        ]"
      >
        <div class="min-h-screen ">
          <slot />
        </div>
      </main>
      <template #fallback>
        <main class="min-h-screen pt-16">
          <div class="p-6">
            <slot />
          </div>
        </main>
      </template>
    </ClientOnly>
  </div>
</template>

<script setup lang="ts">
import { useAuth } from '~/composables/useAuth'
const { isLoggedIn } = useAuth()

const { isInitializing } = useAuth()

// Estado reactivo para sidebar
const sidebarExpanded = ref(false)

// Función para manejar cambios de estado del sidebar
const handleSidebarStateChange = (expanded: boolean) => {
  sidebarExpanded.value = expanded
}
</script>