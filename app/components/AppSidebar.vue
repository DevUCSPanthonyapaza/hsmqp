<template>
  <div class="flex">
    <!-- Sidebar -->
    <div 
      @mouseenter="handleMouseEnter"
      @mouseleave="handleMouseLeave"
      :class="[
        'fixed top-0 left-0 h-screen bg-white shadow-lg border-r border-gray-200 transition-all duration-300 z-30 flex flex-col',
        isHovered || !autoCollapse ? 'w-64' : 'w-16'
      ]"
    >
      <!-- Logo Section -->
      <div class="flex items-center justify-center p-4 border-b border-gray-200 flex-shrink-0 relative">
        <div v-show="isHovered || !autoCollapse" class="flex items-center space-x-3">
          <!-- Logo HSMA -->
           <div class="bg-gray-200 p-2 rounded-xl">
             <div class="flex-shrink-0">
               <img src="/assets/img/escudo_hsma.png" alt="Escudo HSMA" class="h-10 w-10 object-contain">
             </div>
           </div>
          <!-- Logo Text -->
          <div class="text-black">
            <h1 class="text-lg font-bold">HSMA</h1>
            <p class="text-xs text-gray-600">Sistema de Hermandad</p>
          </div>
        </div>
        <div v-show="!isHovered && autoCollapse" class="flex items-center justify-center">
          <img src="/assets/img/escudo_hsma.png" alt="Escudo HSMA" class="h-8 w-8 object-contain">
        </div>
        
        <!-- Toggle Button - Floating in top right corner -->
        <button 
          @click="toggleAutoCollapse"
          class="absolute top-2 right-2 p-1.5 rounded-md hover:bg-gray-100 focus:outline-none focus:ring-2 focus:ring-purple-500 transition-all duration-200"
          :title="autoCollapse ? 'Desactivar auto-collapse' : 'Activar auto-collapse'"
        >
          <svg 
            :class="['h-3 w-3 text-gray-500 hover:text-gray-700 transition-colors duration-200']"
            fill="none" 
            stroke="currentColor" 
            viewBox="0 0 24 24"
          >
            <path v-if="autoCollapse" stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z" />
            <path v-else stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 19l-7-7 7-7m8 14l-7-7 7-7" />
          </svg>
        </button>
      </div>

      <!-- Navigation Menu -->
      <nav class="mt-4 px-2 flex-1 overflow-y-auto">
        <ul class="space-y-2 pb-4">
          <!-- Dashboard -->
          <li>
            <NuxtLink 
              to="/dashboard"
              :class="[
                'flex items-center px-3 py-2 rounded-md text-sm font-medium transition-colors',
                $route.path === '/dashboard' 
                  ? 'bg-purple-100 text-purple-700' 
                  : 'text-gray-700 hover:bg-gray-100'
              ]"
            >
              <svg class="h-5 w-5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 7v10a2 2 0 002 2h14a2 2 0 002-2V9a2 2 0 00-2-2H5a2 2 0 00-2-2z" />
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 5a2 2 0 012-2h4a2 2 0 012 2v6H8V5z" />
              </svg>
              <span v-show="isHovered || !autoCollapse">Dashboard</span>
            </NuxtLink>
          </li>

          <!-- Certificación -->
          <!-- <li>
            <div>
              <button 
                @click="toggleSubmenu('certificacion')"
                :class="[
                  'flex items-center w-full px-3 py-2 rounded-md text-sm font-medium transition-colors',
                  $route.path.startsWith('/certificacion') 
                    ? 'bg-purple-100 text-purple-700' 
                    : 'text-gray-700 hover:bg-gray-100'
                ]"
              >
                <svg class="h-5 w-5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4M7.835 4.697a3.42 3.42 0 001.946-.806 3.42 3.42 0 014.438 0 3.42 3.42 0 001.946.806 3.42 3.42 0 013.138 3.138 3.42 3.42 0 00.806 1.946 3.42 3.42 0 010 4.438 3.42 3.42 0 00-.806 1.946 3.42 3.42 0 01-3.138 3.138 3.42 3.42 0 00-1.946.806 3.42 3.42 0 01-4.438 0 3.42 3.42 0 00-1.946-.806 3.42 3.42 0 01-3.138-3.138 3.42 3.42 0 00-.806-1.946 3.42 3.42 0 010-4.438 3.42 3.42 0 00.806-1.946 3.42 3.42 0 013.138-3.138z" />
                </svg>
                <span v-show="!isCollapsed" class="flex-1 text-left">Certificación</span>
                <svg 
                  v-show="!isCollapsed"
                  :class="['h-4 w-4 transition-transform duration-200', openSubmenus.certificacion ? 'rotate-90' : '']"
                  fill="none" 
                  stroke="currentColor" 
                  viewBox="0 0 24 24"
                >
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                </svg>
              </button>
              
              x
              <Transition
                enter-active-class="transition-all duration-200 ease-out"
                enter-from-class="opacity-0 max-h-0"
                enter-to-class="opacity-100 max-h-96"
                leave-active-class="transition-all duration-200 ease-in"
                leave-from-class="opacity-100 max-h-96"
                leave-to-class="opacity-0 max-h-0"
              >
                <ul v-show="openSubmenus.certificacion && !isCollapsed" class="mt-2 ml-6 space-y-1 overflow-hidden">
                  <li>
                    <NuxtLink 
                      to="/certificacion/solicitudes"
                      :class="[
                        'flex items-center px-3 py-2 rounded-md text-sm transition-colors',
                        $route.path === '/certificacion/solicitudes' 
                          ? 'bg-purple-50 text-purple-600' 
                          : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
                      ]"
                    >
                      Solicitudes
                    </NuxtLink>
                  </li>
                  <li>
                    <NuxtLink 
                      to="/certificacion/certificados"
                      :class="[
                        'flex items-center px-3 py-2 rounded-md text-sm transition-colors',
                        $route.path === '/certificacion/certificados' 
                          ? 'bg-purple-50 text-purple-600' 
                          : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
                      ]"
                    >
                      Certificados
                    </NuxtLink>
                  </li>
                </ul>
              </Transition>
            </div>
          </li>-->

          <!-- Hermandad -->
          <li>
            <div>
              <button 
                @click="toggleSubmenu('hermandad')"
                :class="[
                  'flex items-center w-full px-3 py-2 rounded-md text-sm font-medium transition-colors',
                  $route.path.startsWith('/colegiados') 
                    ? 'bg-purple-100 text-purple-700' 
                    : 'text-gray-700 hover:bg-gray-100'
                ]"
              >
                <svg class="h-5 w-5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
                </svg>
                <span v-show="isHovered || !autoCollapse" class="flex-1 text-left">Hermandad</span>
                <svg 
                  v-show="isHovered || !autoCollapse"
                  class="h-4 w-4 transition-transform duration-200 rotate-90"
                  fill="none" 
                  stroke="currentColor" 
                  viewBox="0 0 24 24"
                >
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                </svg>
              </button>
              
              <!-- Submenu Hermandad -->
              <Transition
                enter-active-class="transition-all duration-200 ease-out"
                enter-from-class="opacity-0 max-h-0"
                enter-to-class="opacity-100 max-h-96"
                leave-active-class="transition-all duration-200 ease-in"
                leave-from-class="opacity-100 max-h-96"
                leave-to-class="opacity-0 max-h-0"
              >
                <ul v-show="(isHovered || !autoCollapse) && openSubmenus.hermandad" class="mt-2 ml-6 space-y-1 overflow-hidden">
                  <li>
                    <NuxtLink 
                      to="/colegiados/crear"
                      :class="[
                        'flex items-center px-3 py-2 rounded-md text-sm transition-colors',
                        $route.path === '/colegiados/crear' 
                          ? 'bg-purple-50 text-purple-600' 
                          : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
                      ]"
                    >
                      Registro
                    </NuxtLink>
                  </li>
                  <li>
                    <NuxtLink 
                      to="/colegiados"
                      :class="[
                        'flex items-center px-3 py-2 rounded-md text-sm transition-colors',
                        $route.path === '/colegiados' 
                          ? 'bg-purple-50 text-purple-600' 
                          : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
                      ]"
                    >
                      Búsqueda
                    </NuxtLink>
                  </li>
                </ul>
              </Transition>
            </div>
          </li>

          <!-- Asistencia -->
          <li>
            <div>
              <button 
                @click="toggleSubmenu('asistencia')"
                :class="[
                  'flex items-center w-full px-3 py-2 rounded-md text-sm font-medium transition-colors',
                  $route.path.startsWith('/eventos') || $route.path.startsWith('/asistencias')
                    ? 'bg-purple-100 text-purple-700' 
                    : 'text-gray-700 hover:bg-gray-100'
                ]"
              >
                <svg class="h-5 w-5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3a2 2 0 012-2h4a2 2 0 012 2v4m-6 0V6a2 2 0 012-2h4a2 2 0 012 2v1m-6 0h8m-8 0H6a2 2 0 00-2 2v10a2 2 0 002 2h12a2 2 0 002-2V9a2 2 0 00-2-2h-2m-8 0V7a2 2 0 012-2h4a2 2 0 012 2v0" />
                </svg>
                <span v-show="isHovered || !autoCollapse" class="flex-1 text-left">Asistencia</span>
                <svg 
                  v-show="isHovered || !autoCollapse"
                  class="h-4 w-4 transition-transform duration-200 rotate-90"
                  fill="none" 
                  stroke="currentColor" 
                  viewBox="0 0 24 24"
                >
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                </svg>
              </button>
              
              <!-- Submenu Asistencia -->
              <Transition
                enter-active-class="transition-all duration-200 ease-out"
                enter-from-class="opacity-0 max-h-0"
                enter-to-class="opacity-100 max-h-96"
                leave-active-class="transition-all duration-200 ease-in"
                leave-from-class="opacity-100 max-h-96"
                leave-to-class="opacity-0 max-h-0"
              >
                <ul v-show="(isHovered || !autoCollapse) && openSubmenus.asistencia" class="mt-2 ml-6 space-y-1 overflow-hidden">
                  <li>
                    <NuxtLink 
                      to="/eventos"
                      :class="[
                        'flex items-center px-3 py-2 rounded-md text-sm transition-colors',
                        $route.path.startsWith('/eventos') 
                          ? 'bg-purple-50 text-purple-600' 
                          : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
                      ]"
                    >
                      Eventos
                    </NuxtLink>
                  </li>
                  <li>
                    <NuxtLink 
                      to="/asistencias"
                      :class="[
                        'flex items-center px-3 py-2 rounded-md text-sm transition-colors',
                        $route.path === '/asistencias' 
                          ? 'bg-purple-50 text-purple-600' 
                          : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
                      ]"
                    >
                      Asistencias
                    </NuxtLink>
                  </li>
                </ul>
              </Transition>
            </div>
          </li>

          <!-- Tesorería -->
          <li>
            <div>
              <button 
                @click="toggleSubmenu('tesoreria')"
                :class="[
                  'flex items-center w-full px-3 py-2 rounded-md text-sm font-medium transition-colors',
                  $route.path.startsWith('/ingresos') || $route.path.startsWith('/egresos') || $route.path.startsWith('/inventarios')
                    ? 'bg-purple-100 text-purple-700' 
                    : 'text-gray-700 hover:bg-gray-100'
                ]"
              >
                <svg class="h-5 w-5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                </svg>
                <span v-show="isHovered || !autoCollapse" class="flex-1 text-left">Tesorería</span>
                <svg 
                  v-show="isHovered || !autoCollapse"
                  class="h-4 w-4 transition-transform duration-200 rotate-90"
                  fill="none" 
                  stroke="currentColor" 
                  viewBox="0 0 24 24"
                >
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                </svg>
              </button>
              
              <!-- Submenu Tesorería -->
              <Transition
                enter-active-class="transition-all duration-200 ease-out"
                enter-from-class="opacity-0 max-h-0"
                enter-to-class="opacity-100 max-h-96"
                leave-active-class="transition-all duration-200 ease-in"
                leave-from-class="opacity-100 max-h-96"
                leave-to-class="opacity-0 max-h-0"
              >
                <ul v-show="(isHovered || !autoCollapse) && openSubmenus.tesoreria" class="mt-2 ml-6 space-y-1 overflow-hidden">
                  <li>
                    <NuxtLink 
                      to="/ingresos"
                      :class="[
                        'flex items-center px-3 py-2 rounded-md text-sm transition-colors',
                        $route.path.startsWith('/ingresos') 
                          ? 'bg-purple-50 text-purple-600' 
                          : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
                      ]"
                    >
                      Ingresos
                    </NuxtLink>
                  </li>
                  <li>
                    <NuxtLink 
                      to="/egresos"
                      :class="[
                        'flex items-center px-3 py-2 rounded-md text-sm transition-colors',
                        $route.path.startsWith('/egresos') 
                          ? 'bg-purple-50 text-purple-600' 
                          : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
                      ]"
                    >
                      Egresos
                    </NuxtLink>
                  </li>
                  <li>
                    <NuxtLink 
                      to="/inventarios"
                      :class="[
                        'flex items-center px-3 py-2 rounded-md text-sm transition-colors',
                        $route.path.startsWith('/inventarios') 
                          ? 'bg-purple-50 text-purple-600' 
                          : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
                      ]"
                    >
                      Inventarios
                    </NuxtLink>
                  </li>
                </ul>
              </Transition>
            </div>
          </li>

          <!-- Secretaría -->
          <li>
            <div>
              <button 
                @click="toggleSubmenu('secretaria')"
                :class="[
                  'flex items-center w-full px-3 py-2 rounded-md text-sm font-medium transition-colors',
                  $route.path.startsWith('/documentos') || $route.path.startsWith('/requerimientos')
                    ? 'bg-purple-100 text-purple-700' 
                    : 'text-gray-700 hover:bg-gray-100'
                ]"
              >
                <svg class="h-5 w-5 mr-3 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                </svg>
                <span v-show="isHovered || !autoCollapse" class="flex-1 text-left">Secretaría</span>
                <svg 
                  v-show="isHovered || !autoCollapse"
                  class="h-4 w-4 transition-transform duration-200 rotate-90"
                  fill="none" 
                  stroke="currentColor" 
                  viewBox="0 0 24 24"
                >
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                </svg>
              </button>
              
              <!-- Submenu Secretaría -->
              <Transition
                enter-active-class="transition-all duration-200 ease-out"
                enter-from-class="opacity-0 max-h-0"
                enter-to-class="opacity-100 max-h-96"
                leave-active-class="transition-all duration-200 ease-in"
                leave-from-class="opacity-100 max-h-96"
                leave-to-class="opacity-0 max-h-0"
              >
                <ul v-show="(isHovered || !autoCollapse) && openSubmenus.secretaria" class="mt-2 ml-6 space-y-1 overflow-hidden">
                  <li>
                    <NuxtLink 
                      to="/documentos"
                      :class="[
                        'flex items-center px-3 py-2 rounded-md text-sm transition-colors',
                        $route.path.startsWith('/documentos') 
                          ? 'bg-purple-50 text-purple-600' 
                          : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
                      ]"
                    >
                      Documentos
                    </NuxtLink>
                  </li>
                  <li>
                    <NuxtLink 
                      to="/requerimientos"
                      :class="[
                        'flex items-center px-3 py-2 rounded-md text-sm transition-colors',
                        $route.path.startsWith('/requerimientos') 
                          ? 'bg-purple-50 text-purple-600' 
                          : 'text-gray-600 hover:bg-gray-50 hover:text-gray-900'
                      ]"
                    >
                      Requerimientos
                    </NuxtLink>
                  </li>
                </ul>
              </Transition>
            </div>
          </li>
        </ul>
      </nav>
    </div>

    <!-- Overlay for mobile -->
    <div 
      v-if="(!isHovered && autoCollapse) && isMobile"
      @click="closeSidebar"
      class="fixed inset-0 bg-black bg-opacity-50 z-20 lg:hidden"
    ></div>
  </div>
</template>

<script setup lang="ts">
// Emits
const emit = defineEmits<{
  'sidebar-state-change': [expanded: boolean]
  'update:modelValue': [value: boolean]
}>()

// Props
interface Props {
  modelValue?: boolean
}

const props = withDefaults(defineProps<Props>(), {
  modelValue: false
})

// Reactive state
const isCollapsed = defineModel<boolean>({ default: false })
const isHovered = ref(false)
const autoCollapse = ref(true)
const openSubmenus = ref({
  certificacion: true, // Siempre desplegado
  hermandad: true,     // Nueva sección
  asistencia: true,    // Nueva sección
  tesoreria: true,     // Nueva sección
  secretaria: true,    // Nueva sección
  sistema: true,       // Mantenido por compatibilidad
  reportes: true       // Siempre desplegado
})
const isMobile = ref(false)

// Check screen size and adjust sidebar
const checkScreenSize = () => {
  if (process.client) {
    isMobile.value = window.innerWidth < 1024
    if (window.innerWidth < 768) {
      autoCollapse.value = true
      isHovered.value = false
      emit('sidebar-state-change', false)
    } else {
      // En desktop, emitir el estado actual
      const currentExpanded = !autoCollapse.value || isHovered.value
      emit('sidebar-state-change', currentExpanded)
    }
  }
}

// Detectar tamaño de pantalla
onMounted(() => {
  if (process.client) {
    checkScreenSize()
    window.addEventListener('resize', checkScreenSize)
    
    // Emitir estado inicial
    nextTick(() => {
      const initialExpanded = !autoCollapse.value || isHovered.value
      emit('sidebar-state-change', initialExpanded)
    })
    
    onUnmounted(() => {
      window.removeEventListener('resize', checkScreenSize)
    })
  }
})

// Funciones
const handleMouseEnter = () => {
  if (autoCollapse.value && !isMobile.value) {
    isHovered.value = true
    emit('sidebar-state-change', true)
  }
}

const handleMouseLeave = () => {
  if (autoCollapse.value && !isMobile.value) {
    isHovered.value = false
    emit('sidebar-state-change', false)
  }
}

const toggleAutoCollapse = () => {
  autoCollapse.value = !autoCollapse.value
  if (!autoCollapse.value) {
    isHovered.value = false
    emit('sidebar-state-change', true)
  } else {
    emit('sidebar-state-change', false)
  }
}

const toggleSidebar = () => {
  isCollapsed.value = !isCollapsed.value
}

const closeSidebar = () => {
  if (isMobile.value) {
    autoCollapse.value = true
    isHovered.value = false
  }
}

const toggleSubmenu = (menu: 'certificacion' | 'hermandad' | 'asistencia' | 'tesoreria' | 'secretaria' | 'sistema' | 'reportes') => {
  // Los menús ya no se pueden colapsar, siempre están desplegados
  // Esta función se mantiene por compatibilidad pero no hace nada
}
</script>

<style scoped>
.max-h-0 {
  max-height: 0;
}

.max-h-96 {
  max-height: 24rem;
}

/* Transiciones suaves para el hover */
.transition-all {
  transition-property: all;
  transition-timing-function: cubic-bezier(0.4, 0, 0.2, 1);
}

/* Mejora la transición del sidebar */
.sidebar-transition {
  transition: width 0.3s ease-in-out, transform 0.3s ease-in-out;
}

/* Animación suave para el contenido del sidebar */
.sidebar-content {
  transition: opacity 0.2s ease-in-out;
}
</style>