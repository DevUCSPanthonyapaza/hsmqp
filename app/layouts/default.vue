<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Sidebar -->
    <ClientOnly>
      <AppSidebar 
        v-if="isLoggedIn" 
        @sidebar-state-change="handleSidebarStateChange"
        ref="sidebarRef"
      />
    </ClientOnly>
    
    <!-- Header -->
    <ClientOnly>
      <AppHeader 
        v-if="isLoggedIn" 
        :sidebar-expanded="sidebarExpanded"
        @toggle-sidebar="toggleSidebar"
      />
    </ClientOnly>
    
    <!-- Main content -->
    <ClientOnly>
      <main 
        class="transition-all duration-300 ease-in-out min-h-screen"
        :class="[
          isLoggedIn ? 'pt-16' : '',
          isLoggedIn && sidebarExpanded && !isMobile ? 'lg:ml-72' : 
          isLoggedIn && !isMobile ? 'lg:ml-20' : 
          isLoggedIn ? 'ml-0' : ''
        ]"
      >
        <div class="min-h-screen">
          <slot />
        </div>
      </main>
      <template #fallback>
        <main class="min-h-screen pt-16">
          <div class="p-4 lg:p-6">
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

// Estado reactivo para sidebar
const sidebarExpanded = ref(false)
const isMobile = ref(false)
const sidebarRef = ref()

// Detectar si es móvil
const checkMobile = () => {
  if (process.client) {
    isMobile.value = window.innerWidth < 1024
  }
}

// Función para manejar cambios de estado del sidebar
const handleSidebarStateChange = (expanded: boolean) => {
  sidebarExpanded.value = expanded
}

// Toggle sidebar desde header (mobile)
const toggleSidebar = () => {
  if (isMobile.value && sidebarRef.value) {
    sidebarRef.value.toggleSidebar()
  }
}

onMounted(() => {
  if (process.client) {
    checkMobile()
    window.addEventListener('resize', checkMobile)
  }
})

onUnmounted(() => {
  if (process.client) {
    window.removeEventListener('resize', checkMobile)
  }
})
</script>