<template>
  <div>
    <!-- Sidebar Modernizado con colores pasteles -->
    <div 
      @mouseenter="handleMouseEnter"
      @mouseleave="handleMouseLeave"
      :class="[
        'fixed top-0 left-0 h-screen bg-gradient-to-b from-purple-100 via-purple-50 to-indigo-50 shadow-lg transition-all duration-300 z-40 flex flex-col',
        'lg:translate-x-0', // Siempre visible en desktop
        (isHovered || !autoCollapse || isSidebarOpen) && !isMobile ? 'w-72' : 'w-20',
        isMobile ? (isSidebarOpen ? 'w-72 translate-x-0' : '-translate-x-full w-72') : ''
      ]"
    >
      <!-- Logo Section Mejorada con colores suaves -->
      <div class="flex items-center justify-between p-4 border-b border-purple-200/50 flex-shrink-0 relative overflow-hidden">
        <!-- Efecto de fondo sutil -->
        <div class="absolute inset-0 bg-gradient-to-r from-purple-100/30 to-indigo-100/20"></div>
        
        <div v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile" class="flex items-center space-x-3 z-10">
          <!-- Logo HSMA con mejor diseño -->
          <div class="bg-white/60 backdrop-blur-sm p-2 rounded-xl border border-purple-200/50 shadow-sm">
            <div class="flex-shrink-0">
              <img src="/assets/img/escudo_hsma.png" alt="Escudo HSMA" class="h-8 w-8 object-contain">
            </div>
          </div>
          <!-- Logo Text Mejorado -->
          <div class="text-gray-800">
            <h1 class="text-lg font-bold tracking-tight">HSMA</h1>
            <p class="text-xs text-purple-600 font-medium">Señor de los Milagros</p>
          </div>
        </div>
        
        <div v-show="(!isHovered && autoCollapse && !isSidebarOpen) && !isMobile" class="flex items-center justify-center z-10">
          <div class="bg-white/60 backdrop-blur-sm p-2 rounded-lg border border-purple-200/50">
            <img src="/assets/img/escudo_hsma.png" alt="Escudo HSMA" class="h-6 w-6 object-contain">
          </div>
        </div>

        <!-- Mostrar logo compacto en móvil cuando está abierto -->
        <div v-if="isMobile && isSidebarOpen" class="flex items-center space-x-3 z-10">
          <div class="bg-white/60 backdrop-blur-sm p-2 rounded-xl border border-purple-200/50 shadow-sm">
            <img src="/assets/img/escudo_hsma.png" alt="Escudo HSMA" class="h-8 w-8 object-contain">
          </div>
          <div class="text-gray-800">
            <h1 class="text-lg font-bold tracking-tight">HSMA</h1>
            <p class="text-xs text-purple-600 font-medium">Señor de los Milagros</p>
          </div>
        </div>
        
        <!-- Toggle Button Mejorado -->
        <button 
          v-if="!isMobile"
          @click="toggleAutoCollapse"
          class="p-2 rounded-lg bg-white/60 backdrop-blur-sm border border-purple-200/50 hover:bg-white/80 transition-all duration-300 focus:outline-none focus:ring-2 focus:ring-purple-300"
          :title="autoCollapse ? 'Expandir sidebar' : 'Contraer sidebar'"
        >
          <svg 
            :class="['h-4 w-4 text-purple-600 transition-transform duration-300', autoCollapse ? 'rotate-0' : 'rotate-180']"
            fill="none" 
            stroke="currentColor" 
            viewBox="0 0 24 24"
          >
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 19l-7-7 7-7m8 14l-7-7 7-7" />
          </svg>
        </button>

        <!-- Close button para móvil -->
        <button 
          v-if="isMobile"
          @click="closeSidebar"
          class="p-2 rounded-lg bg-white/60 backdrop-blur-sm border border-purple-200/50 hover:bg-white/80 transition-all duration-300 focus:outline-none focus:ring-2 focus:ring-purple-300"
        >
          <svg class="h-5 w-5 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>

      <!-- Navigation Menu Mejorado -->
      <nav class="mt-4 px-3 flex-1 overflow-y-auto custom-scrollbar">
        <ul class="space-y-1 pb-6">
          <!-- Dashboard Mejorado -->
          <li v-if="canAccess('dashboard')">
            <NuxtLink 
              to="/dashboard"
              @click="handleMobileLinkClick"
              :class="[
                'group flex items-center px-3 py-3 rounded-xl text-sm font-semibold transition-all duration-300 relative overflow-hidden',
                $route.path === '/dashboard' 
                  ? 'bg-purple-200/60 text-purple-800 shadow-sm' 
                  : 'text-gray-700 hover:bg-purple-100/50 hover:text-purple-700'
              ]"
            >
              <!-- Efecto de brillo en active -->
              <div v-if="$route.path === '/dashboard'" class="absolute inset-0 bg-gradient-to-r from-purple-200/30 to-transparent"></div>
              
              <div class="flex items-center z-10">
                <div :class="[
                  'p-2 rounded-lg mr-3 transition-all duration-300',
                  $route.path === '/dashboard' 
                    ? 'bg-purple-300/50' 
                    : 'bg-purple-100/50 group-hover:bg-purple-200/50'
                ]">
                  <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 7v10a2 2 0 002 2h14a2 2 0 002-2V9a2 2 0 00-2-2H5a2 2 0 00-2-2z" />
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 5a2 2 0 012-2h4a2 2 0 012 2v6H8V5z" />
                  </svg>
                </div>
                <span v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile" class="font-medium text-sm">Dashboard</span>
                <span v-if="isMobile && isSidebarOpen" class="font-medium text-sm">Dashboard - {{ usuario.name }} - {{ usuario?.role?.name }}</span>
              </div>
              
              <!-- Indicador activo -->
              <div v-if="$route.path === '/dashboard'" class="absolute right-3 w-2 h-2 bg-purple-600 rounded-full"></div>
            </NuxtLink>
          </li>

          <!-- Hermandad Mejorado -->
          <li v-if="canAccess('hermandad')">
            <div>
              <button 
                @click="toggleSubmenu('hermandad')"
                :class="[
                  'group flex items-center w-full px-3 py-3 rounded-xl text-sm font-semibold transition-all duration-300 relative overflow-hidden',
                  $route.path.startsWith('/hermanos') 
                    ? 'bg-purple-200/60 text-purple-800 shadow-sm' 
                    : 'text-gray-700 hover:bg-purple-100/50 hover:text-purple-700'
                ]"
              >
                <!-- Efecto de fondo -->
                <div v-if="$route.path.startsWith('/hermanos')" class="absolute inset-0 bg-gradient-to-r from-purple-200/30 to-transparent"></div>
                
                <div class="flex items-center z-10 flex-1">
                  <div :class="[
                    'p-2 rounded-lg mr-3 transition-all duration-300',
                    $route.path.startsWith('/hermanos') 
                      ? 'bg-purple-300/50' 
                      : 'bg-purple-100/50 group-hover:bg-purple-200/50'
                  ]">
                    <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z" />
                    </svg>
                  </div>
                  <span v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile" class="flex-1 text-left font-medium text-sm">Hermandad</span>
                  <span v-if="isMobile && isSidebarOpen" class="flex-1 text-left font-medium text-sm">Hermandad</span>
                  <svg 
                    v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile"
                    class="h-4 w-4 transition-transform duration-300 flex-shrink-0"
                    :class="openSubmenus.hermandad ? 'rotate-90' : 'rotate-0'"
                    fill="none" 
                    stroke="currentColor" 
                    viewBox="0 0 24 24"
                  >
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                  </svg>
                  <svg 
                    v-if="isMobile && isSidebarOpen"
                    class="h-4 w-4 transition-transform duration-300 flex-shrink-0"
                    :class="openSubmenus.hermandad ? 'rotate-90' : 'rotate-0'"
                    fill="none" 
                    stroke="currentColor" 
                    viewBox="0 0 24 24"
                  >
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                  </svg>
                </div>
                
                <!-- Indicador activo -->
                <div v-if="$route.path.startsWith('/hermanos')" class="absolute right-3 w-2 h-2 bg-purple-600 rounded-full"></div>
              </button>
              
              <!-- Submenu Hermandad Mejorado -->
              <Transition
                enter-active-class="transition-all duration-300 ease-out"
                enter-from-class="opacity-0 max-h-0 -translate-y-2"
                enter-to-class="opacity-100 max-h-96 translate-y-0"
                leave-active-class="transition-all duration-250 ease-in"
                leave-from-class="opacity-100 max-h-96 translate-y-0"
                leave-to-class="opacity-0 max-h-0 -translate-y-2"
              >
                <ul v-show="((isHovered || !autoCollapse || isSidebarOpen) && !isMobile || isSidebarOpen) && openSubmenus.hermandad" class="mt-1 ml-3 space-y-1 overflow-hidden">
                  <li v-if="canAccess('hermandad_registro')">
                    <NuxtLink 
                      to="/hermanos/crear"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300 relative',
                        $route.path === '/hermanos/crear' 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Registro
                    </NuxtLink>
                  </li>
                  <li v-if="canAccess('hermandad_busqueda')">
                    <NuxtLink 
                      to="/hermanos"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300 relative',
                        $route.path === '/hermanos' 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Búsqueda
                    </NuxtLink>
                  </li>
                </ul>
              </Transition>
            </div>
          </li>

          <!-- Tesorería Mejorado -->
          <li v-if="canAccess('tesoreria')">
            <div>
              <button 
                @click="toggleSubmenu('tesoreria')"
                :class="[
                  'group flex items-center w-full px-3 py-3 rounded-xl text-sm font-semibold transition-all duration-300 relative overflow-hidden',
                  $route.path.startsWith('/ingresos') || $route.path.startsWith('/egresos') || $route.path.startsWith('/inventarios')
                    ? 'bg-purple-200/60 text-purple-800 shadow-sm' 
                    : 'text-gray-700 hover:bg-purple-100/50 hover:text-purple-700'
                ]"
              >
                <div v-if="$route.path.startsWith('/ingresos') || $route.path.startsWith('/egresos') || $route.path.startsWith('/inventarios')" class="absolute inset-0 bg-gradient-to-r from-purple-200/30 to-transparent"></div>
                
                <div class="flex items-center z-10 flex-1">
                  <div :class="[
                    'p-2 rounded-xl mr-3 transition-all duration-300',
                    $route.path.startsWith('/ingresos') || $route.path.startsWith('/egresos') || $route.path.startsWith('/inventarios')
                      ? 'bg-purple-300/50' 
                      : 'bg-purple-100/50 group-hover:bg-purple-200/50'
                  ]">
                    <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                    </svg>
                  </div>
                  <span v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile" class="flex-1 text-left font-medium text-sm">Tesorería</span>
                  <span v-if="isMobile && isSidebarOpen" class="flex-1 text-left font-medium text-sm">Tesorería</span>
                  <svg 
                    v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile"
                    class="h-4 w-4 transition-transform duration-300 flex-shrink-0"
                    :class="openSubmenus.tesoreria ? 'rotate-90' : 'rotate-0'"
                    fill="none" 
                    stroke="currentColor" 
                    viewBox="0 0 24 24"
                  >
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                  </svg>
                  <svg 
                    v-if="isMobile && isSidebarOpen"
                    class="h-4 w-4 transition-transform duration-300 flex-shrink-0"
                    :class="openSubmenus.tesoreria ? 'rotate-90' : 'rotate-0'"
                    fill="none" 
                    stroke="currentColor" 
                    viewBox="0 0 24 24"
                  >
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                  </svg>
                </div>
                
                <div v-if="$route.path.startsWith('/ingresos') || $route.path.startsWith('/egresos') || $route.path.startsWith('/inventarios')" class="absolute right-3 w-2 h-2 bg-purple-600 rounded-full"></div>
              </button>
              
              <!-- Submenu Tesorería Mejorado -->
              <Transition
                enter-active-class="transition-all duration-300 ease-out"
                enter-from-class="opacity-0 max-h-0 -translate-y-2"
                enter-to-class="opacity-100 max-h-96 translate-y-0"
                leave-active-class="transition-all duration-250 ease-in"
                leave-from-class="opacity-100 max-h-96 translate-y-0"
                leave-to-class="opacity-0 max-h-0 -translate-y-2"
              >
                <ul v-show="((isHovered || !autoCollapse || isSidebarOpen) && !isMobile || isSidebarOpen) && openSubmenus.tesoreria" class="mt-1 ml-3 space-y-1 overflow-hidden">
                  <li v-if="canAccess('tesoreria_ingresos')">
                    <NuxtLink 
                      to="/ingresos"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path.startsWith('/ingresos') 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Ingresos
                    </NuxtLink>
                  </li>
                  <li v-if="canAccess('tesoreria_egresos')">
                    <NuxtLink 
                      to="/egresos"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path.startsWith('/egresos') 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Egresos
                    </NuxtLink>
                  </li>
                  <li v-if="canAccess('tesoreria_solicitudes')">
                    <NuxtLink 
                      to="/ingresos/solicitudes"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path.startsWith('/ingresos/solicitudes') 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Solicitudes
                    </NuxtLink>
                  </li>
                  <li v-if="canAccess('tesoreria_kardex')">
                    <NuxtLink 
                      to="/inventory"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path.startsWith('/inventory') 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Kardex
                    </NuxtLink>
                  </li>

                  <li v-if="canAccess('tesoreria_inventarios')">
                    <NuxtLink 
                      to="/inventory/goods"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path.startsWith('/inventory/goods') 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Inventarios
                    </NuxtLink>
                  </li>
                </ul>
              </Transition>
            </div>
          </li>

          <!-- Secretaría Mejorado -->
          <li v-if="canAccess('secretaria')">
            <div>
              <button 
                @click="toggleSubmenu('secretaria')"
                :class="[
                  'group flex items-center w-full px-3 py-3 rounded-xl text-sm font-semibold transition-all duration-300 relative overflow-hidden',
                  $route.path.startsWith('/secretaria/activos') || $route.path.startsWith('/activos') || $route.path.startsWith('/requerimientos')
                    ? 'bg-purple-200/60 text-purple-800 shadow-sm' 
                    : 'text-gray-700 hover:bg-purple-100/50 hover:text-purple-700'
                ]"
              >
                <div v-if="$route.path.startsWith('/secretaria/activos') || $route.path.startsWith('/activos') || $route.path.startsWith('/requerimientos')" class="absolute inset-0 bg-gradient-to-r from-purple-200/30 to-transparent"></div>
                
                <div class="flex items-center z-10 flex-1">
                  <div :class="[
                    'p-2 rounded-xl mr-3 transition-all duration-300',
                    $route.path.startsWith('/secretaria/activos') || $route.path.startsWith('/activos') || $route.path.startsWith('/requerimientos')
                      ? 'bg-purple-300/50' 
                      : 'bg-purple-100/50 group-hover:bg-purple-200/50'
                  ]">
                    <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                    </svg>
                  </div>
                  <span v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile" class="flex-1 text-left font-medium text-sm">Secretaría</span>
                  <span v-if="isMobile && isSidebarOpen" class="flex-1 text-left font-medium text-sm">Secretaría</span>
                  <svg 
                    v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile"
                    class="h-4 w-4 transition-transform duration-300 flex-shrink-0"
                    :class="openSubmenus.secretaria ? 'rotate-90' : 'rotate-0'"
                    fill="none" 
                    stroke="currentColor" 
                    viewBox="0 0 24 24"
                  >
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                  </svg>
                  <svg 
                    v-if="isMobile && isSidebarOpen"
                    class="h-4 w-4 transition-transform duration-300 flex-shrink-0"
                    :class="openSubmenus.secretaria ? 'rotate-90' : 'rotate-0'"
                    fill="none" 
                    stroke="currentColor" 
                    viewBox="0 0 24 24"
                  >
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                  </svg>
                </div>
                
                <div v-if="$route.path.startsWith('/secretaria/activos') || $route.path.startsWith('/documentos') || $route.path.startsWith('/requerimientos')" class="absolute right-3 w-2 h-2 bg-purple-600 rounded-full"></div>
              </button>
              
              <!-- Submenu Secretaría Mejorado -->
              <Transition
                enter-active-class="transition-all duration-300 ease-out"
                enter-from-class="opacity-0 max-h-0 -translate-y-2"
                enter-to-class="opacity-100 max-h-96 translate-y-0"
                leave-active-class="transition-all duration-250 ease-in"
                leave-from-class="opacity-100 max-h-96 translate-y-0"
                leave-to-class="opacity-0 max-h-0 -translate-y-2"
              >
                <ul v-show="((isHovered || !autoCollapse || isSidebarOpen) && !isMobile || isSidebarOpen) && openSubmenus.secretaria" class="mt-1 ml-3 space-y-1 overflow-hidden">
                  <li v-if="canAccess('secretaria_gestion')">
                    <NuxtLink 
                      to="/secretaria/activos"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path.startsWith('/secretaria/activos') 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Gestión documentaria
                    </NuxtLink>
                  </li>
                  <li v-if="canAccess('secretaria_crear')">
                    <NuxtLink 
                      to="/secretaria/activos/nuevo"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path === '/secretaria/buscar' 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Crear nuevo Documento
                    </NuxtLink>
                  </li>
                  <li v-if="canAccess('secretaria_configuracion')">
                    <NuxtLink 
                      to="/secretaria/PlantillaFlujos"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path === '/secretaria/PlantillaFlujos' 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Configuración
                    </NuxtLink>
                  </li>
                </ul>
              </Transition>
            </div>
          </li>

          <!-- Asistencia Mejorado -->
          <li v-if="canAccess('asistencia')">
            <div>
              <button 
                @click="toggleSubmenu('asistencia')"
                :class="[
                  'group flex items-center w-full px-3 py-3 rounded-xl text-sm font-semibold transition-all duration-300 relative overflow-hidden',
                  $route.path.startsWith('/eventos') || $route.path.startsWith('/asistencias')
                    ? 'bg-purple-200/60 text-purple-800 shadow-sm' 
                    : 'text-gray-700 hover:bg-purple-100/50 hover:text-purple-700'
                ]"
              >
                <div v-if="$route.path.startsWith('/eventos') || $route.path.startsWith('/asistencias')" class="absolute inset-0 bg-gradient-to-r from-purple-200/30 to-transparent"></div>
                
                <div class="flex items-center z-10 flex-1">
                  <div :class="[
                    'p-2 rounded-xl mr-3 transition-all duration-300',
                    $route.path.startsWith('/eventos') || $route.path.startsWith('/asistencias')
                      ? 'bg-purple-300/50' 
                      : 'bg-purple-100/50 group-hover:bg-purple-200/50'
                  ]">
                    <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3a2 2 0 012-2h4a2 2 0 012 2v4m-6 0V6a2 2 0 012-2h4a2 2 0 012 2v1m-6 0h8m-8 0H6a2 2 0 00-2 2v10a2 2 0 002 2h12a2 2 0 002-2V9a2 2 0 00-2-2h-2m-8 0V7a2 2 0 012-2h4a2 2 0 012 2v0" />
                    </svg>
                  </div>
                  <span v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile" class="flex-1 text-left font-medium text-sm">Asistencia</span>
                  <span v-if="isMobile && isSidebarOpen" class="flex-1 text-left font-medium text-sm">Asistencia</span>
                  <svg 
                    v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile"
                    class="h-4 w-4 transition-transform duration-300 flex-shrink-0"
                    :class="openSubmenus.asistencia ? 'rotate-90' : 'rotate-0'"
                    fill="none" 
                    stroke="currentColor" 
                    viewBox="0 0 24 24"
                  >
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                  </svg>
                  <svg 
                    v-if="isMobile && isSidebarOpen"
                    class="h-4 w-4 transition-transform duration-300 flex-shrink-0"
                    :class="openSubmenus.asistencia ? 'rotate-90' : 'rotate-0'"
                    fill="none" 
                    stroke="currentColor" 
                    viewBox="0 0 24 24"
                  >
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                  </svg>
                </div>
                
                <div v-if="$route.path.startsWith('/eventos') || $route.path.startsWith('/asistencias')" class="absolute right-3 w-2 h-2 bg-purple-600 rounded-full"></div>
              </button>
              
              <!-- Submenu Asistencia Mejorado -->
              <Transition
                enter-active-class="transition-all duration-300 ease-out"
                enter-from-class="opacity-0 max-h-0 -translate-y-2"
                enter-to-class="opacity-100 max-h-96 translate-y-0"
                leave-active-class="transition-all duration-250 ease-in"
                leave-from-class="opacity-100 max-h-96 translate-y-0"
                leave-to-class="opacity-0 max-h-0 -translate-y-2"
              >
                <ul v-show="((isHovered || !autoCollapse || isSidebarOpen) && !isMobile || isSidebarOpen) && openSubmenus.asistencia" class="mt-1 ml-3 space-y-1 overflow-hidden">
                  <li v-if="canAccess('asistencia_eventos')">
                    <NuxtLink 
                      to="/eventos"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path.startsWith('/eventos') 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Eventos
                    </NuxtLink>
                  </li>
                  <li v-if="canAccess('asistencia_salas')">
                    <NuxtLink 
                      to="/eventos/salones"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path === '/eventos/salones' 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Gestión de salas
                    </NuxtLink>
                  </li>
                  <li v-if="canAccess('asistencia_solicitudes')">
                    <NuxtLink 
                      to="/eventos/solicitudes"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path === '/eventos/solicitudes' 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Ver Solicitudes
                    </NuxtLink>
                  </li>
                </ul>
              </Transition>
            </div>
          </li>

          <!-- Fiscalización -->
          <li v-if="canAccess('fiscalizacion')">
            <div>
              <button 
                @click="toggleSubmenu('fiscalizacion')"
                :class="[
                  'group flex items-center w-full px-3 py-3 rounded-xl text-sm font-semibold transition-all duration-300 relative overflow-hidden',
                  $route.path.startsWith('/fiscalizacion') || $route.path.startsWith('/fiscalizacion')
                    ? 'bg-purple-200/60 text-purple-800 shadow-sm' 
                    : 'text-gray-700 hover:bg-purple-100/50 hover:text-purple-700'
                ]"
              >
                <div v-if="$route.path.startsWith('/fiscalizacion') || $route.path.startsWith('/fiscalizacion')" class="absolute inset-0 bg-gradient-to-r from-purple-200/30 to-transparent"></div>
                
                <div class="flex items-center z-10 flex-1">
                  <div :class="[
                    'p-2 rounded-xl mr-3 transition-all duration-300',
                    $route.path.startsWith('/fiscalizacion') || $route.path.startsWith('/fiscalizacion')
                      ? 'bg-purple-300/50' 
                      : 'bg-purple-100/50 group-hover:bg-purple-200/50'
                  ]">
                    <svg class="h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3a2 2 0 012-2h4a2 2 0 012 2v4m-6 0V6a2 2 0 012-2h4a2 2 0 012 2v1m-6 0h8m-8 0H6a2 2 0 00-2 2v10a2 2 0 002 2h12a2 2 0 002-2V9a2 2 0 00-2-2h-2m-8 0V7a2 2 0 012-2h4a2 2 0 012 2v0" />
                    </svg>
                  </div>
                  <span v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile" class="flex-1 text-left font-medium text-sm">Fiscalización</span>
                  <span v-if="isMobile && isSidebarOpen" class="flex-1 text-left font-medium text-sm">Fiscalización</span>
                  <svg 
                    v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile"
                    class="h-4 w-4 transition-transform duration-300 flex-shrink-0"
                    :class="openSubmenus.fiscalizacion ? 'rotate-90' : 'rotate-0'"
                    fill="none" 
                    stroke="currentColor" 
                    viewBox="0 0 24 24"
                  >
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                  </svg>
                  <svg 
                    v-if="isMobile && isSidebarOpen"
                    class="h-4 w-4 transition-transform duration-300 flex-shrink-0"
                    :class="openSubmenus.fiscalizacion ? 'rotate-90' : 'rotate-0'"
                    fill="none" 
                    stroke="currentColor" 
                    viewBox="0 0 24 24"
                  >
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                  </svg>
                </div>
                
                <div v-if="$route.path.startsWith('/fiscalizacion') || $route.path.startsWith('/fiscalizacion')" class="absolute right-3 w-2 h-2 bg-purple-600 rounded-full"></div>
              </button>
              
              <!-- Submenu Fiscalización Mejorado -->
              <Transition
                enter-active-class="transition-all duration-300 ease-out"
                enter-from-class="opacity-0 max-h-0 -translate-y-2"
                enter-to-class="opacity-100 max-h-96 translate-y-0"
                leave-active-class="transition-all duration-250 ease-in"
                leave-from-class="opacity-100 max-h-96 translate-y-0"
                leave-to-class="opacity-0 max-h-0 -translate-y-2"
              >
                <ul v-show="((isHovered || !autoCollapse || isSidebarOpen) && !isMobile || isSidebarOpen) && openSubmenus.fiscalizacion" class="mt-1 ml-3 space-y-1 overflow-hidden">
                  <li v-if="canAccess('fiscalizacion_dashboard')">
                    <NuxtLink 
                      to="/fiscalizacion"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path.startsWith('/fiscalizacion') 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Dashboard
                    </NuxtLink>
                  </li>
                  <li v-if="canAccess('fiscalizacion_nuevo')">
                    <NuxtLink 
                      to="/fiscalizacion/nuevo"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path === '/fiscalizacion/nuevo' 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Nuevo Caso
                    </NuxtLink>
                  </li>
                  <li v-if="canAccess('fiscalizacion_casos')">
                    <NuxtLink 
                      to="/fiscalizacion/casos"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path === '/fiscalizacion/casos' 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Gestión de casos
                    </NuxtLink>
                  </li>
                  <li v-if="canAccess('fiscalizacion_sanciones')">
                    <NuxtLink 
                      to="/fiscalizacion/sanciones"
                      @click="handleMobileLinkClick"
                      :class="[
                        'group flex items-center px-3 py-2 rounded-lg text-sm transition-all duration-300',
                        $route.path === '/fiscalizacion/sanciones' 
                          ? 'bg-purple-100/70 text-purple-800 shadow-sm' 
                          : 'text-gray-600 hover:bg-purple-50 hover:text-purple-700'
                      ]"
                    >
                      <div class="w-1.5 h-1.5 rounded-full bg-purple-400 mr-3 opacity-70 group-hover:opacity-100 transition-opacity"></div>
                      Gestión de sanciones
                    </NuxtLink>
                  </li>
                </ul>
              </Transition>
            </div>
          </li>

        </ul>
      </nav>

      <!-- Footer del Sidebar -->
      <div class="p-3 border-t border-purple-200/50 mt-auto">
        <div v-show="(isHovered || !autoCollapse || isSidebarOpen) && !isMobile" class="text-center">
          <p class="text-xs text-gray-600 font-medium">Hermandad del Señor</p>
          <p class="text-xs text-gray-500">de los Milagros</p>
        </div>
        <div v-if="isMobile && isSidebarOpen" class="text-center">
          <p class="text-xs text-gray-600 font-medium">Hermandad del Señor</p>
          <p class="text-xs text-gray-500">de los Milagros</p>
        </div>
      </div>
    </div>

    <!-- Overlay for mobile mejorado -->
    <div 
      v-if="isMobile && isSidebarOpen"
      @click="closeSidebar"
      class="fixed inset-0 bg-black/40 backdrop-blur-sm z-30 lg:hidden transition-all duration-300"
    ></div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted, onUnmounted, nextTick } from 'vue'

const { user: usuario, hasRole } = useAuth()

// Emits
const emit = defineEmits<{
  'sidebar-state-change': [expanded: boolean]
}>()

// Reactive state
const isHovered = ref(false)
const autoCollapse = ref(true)
const isSidebarOpen = ref(false)
const isMobile = ref(false)

const openSubmenus = ref({
  hermandad: true,
  asistencia: true,
  tesoreria: true,
  secretaria: true,
  fiscalizacion: true
})

// Sistema de permisos (mantener igual)
const userPermissions = ref({
  // Superadministrador - Acceso completo
  Superadministrador: {
    dashboard: true,
    hermandad: true,
    hermandad_registro: true,
    hermandad_busqueda: true,
    tesoreria: true,
    tesoreria_ingresos: true,
    tesoreria_egresos: true,
    tesoreria_solicitudes: true,
    tesoreria_kardex: true,
    tesoreria_inventarios: true,
    secretaria: true,
    secretaria_gestion: true,
    secretaria_crear: true,
    secretaria_configuracion: true,
    asistencia: true,
    asistencia_eventos: true,
    asistencia_salas: true,
    asistencia_solicitudes: true,
    fiscalizacion: true,
    fiscalizacion_dashboard: true,
    fiscalizacion_nuevo: true,
    fiscalizacion_casos: true,
    fiscalizacion_sanciones: true
  },
  // Mayordomo - Acceso completo
  Mayordomo: {
    dashboard: true,
    hermandad: true,
    hermandad_registro: true,
    hermandad_busqueda: true,
    tesoreria: true,
    tesoreria_ingresos: true,
    tesoreria_egresos: true,
    tesoreria_solicitudes: true,
    tesoreria_kardex: true,
    tesoreria_inventarios: true,
    secretaria: true,
    secretaria_gestion: true,
    secretaria_crear: true,
    secretaria_configuracion: true,
    asistencia: true,
    asistencia_eventos: true,
    asistencia_salas: true,
    asistencia_solicitudes: true,
    fiscalizacion: true,
    fiscalizacion_dashboard: true,
    fiscalizacion_nuevo: true,
    fiscalizacion_casos: true,
    fiscalizacion_sanciones: true
  },
  // Tesorero - Solo dashboard y tesorería
  Tesorero: {
    dashboard: true,
    hermandad: false,
    hermandad_registro: false,
    hermandad_busqueda: false,
    tesoreria: true,
    tesoreria_ingresos: true,
    tesoreria_egresos: true,
    tesoreria_solicitudes: true,
    tesoreria_kardex: true,
    tesoreria_inventarios: true,
    secretaria: false,
    secretaria_gestion: false,
    secretaria_crear: false,
    secretaria_configuracion: false,
    asistencia: false,
    asistencia_eventos: false,
    asistencia_salas: false,
    asistencia_solicitudes: false,
    fiscalizacion: false,
    fiscalizacion_dashboard: false,
    fiscalizacion_nuevo: false,
    fiscalizacion_casos: false,
    fiscalizacion_sanciones: false
  },
  // Secretaria - Dashboard, secretaría, eventos y hermandad
  Secretaria: {
    dashboard: false,
    hermandad: true,
    hermandad_registro: true,
    hermandad_busqueda: true,
    tesoreria: false,
    tesoreria_ingresos: false,
    tesoreria_egresos: false,
    tesoreria_solicitudes: false,
    tesoreria_kardex: false,
    tesoreria_inventarios: false,
    secretaria: true,
    secretaria_gestion: true,
    secretaria_crear: true,
    secretaria_configuracion: true,
    asistencia: true,
    asistencia_eventos: true,
    asistencia_salas: true,
    asistencia_solicitudes: true,
    fiscalizacion: false,
    fiscalizacion_dashboard: false,
    fiscalizacion_nuevo: false,
    fiscalizacion_casos: false,
    fiscalizacion_sanciones: false
  },
  // Fiscalizador - Solo dashboard y fiscalización
  Fiscalizador: {
    dashboard: false,
    hermandad: false,
    hermandad_registro: false,
    hermandad_busqueda: false,
    tesoreria: false,
    tesoreria_ingresos: false,
    tesoreria_egresos: false,
    tesoreria_solicitudes: false,
    tesoreria_kardex: false,
    tesoreria_inventarios: false,
    secretaria: false,
    secretaria_gestion: false,
    secretaria_crear: false,
    secretaria_configuracion: false,
    asistencia: false,
    asistencia_eventos: false,
    asistencia_salas: false,
    asistencia_solicitudes: false,
    fiscalizacion: true,
    fiscalizacion_dashboard: true,
    fiscalizacion_nuevo: true,
    fiscalizacion_casos: true,
    fiscalizacion_sanciones: true
  }
})

// Función para verificar permisos
const canAccess = (permission: string): boolean => {
  const userRole = usuario.value?.role?.name
  if (!userRole || !userPermissions.value[userRole]) {
    return false
  }
  return userPermissions.value[userRole][permission] || false
}

// Check screen size and adjust sidebar
const checkScreenSize = () => {
  if (process.client) {
    isMobile.value = window.innerWidth < 1024
    
    if (isMobile.value) {
      // En móvil, el sidebar está cerrado por defecto
      isSidebarOpen.value = false
      autoCollapse.value = true
      isHovered.value = false
      emit('sidebar-state-change', false)
    } else {
      // En desktop, restaurar estado anterior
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
    
    nextTick(() => {
      const initialExpanded = !isMobile.value && (!autoCollapse.value || isHovered.value)
      emit('sidebar-state-change', initialExpanded)
    })
  }
})

onUnmounted(() => {
  if (process.client) {
    window.removeEventListener('resize', checkScreenSize)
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

const closeSidebar = () => {
  if (isMobile.value) {
    isSidebarOpen.value = false
    emit('sidebar-state-change', false)
  }
}

const openSidebar = () => {
  if (isMobile.value) {
    isSidebarOpen.value = true
    emit('sidebar-state-change', true)
  }
}

const toggleSidebar = () => {
  if (isMobile.value) {
    isSidebarOpen.value = !isSidebarOpen.value
    emit('sidebar-state-change', isSidebarOpen.value)
  }
}

const toggleSubmenu = (menu: 'hermandad' | 'asistencia' | 'tesoreria' | 'secretaria' | 'fiscalizacion') => {
  // Los menús ya no se pueden colapsar, siempre están desplegados
  // Esta función se mantiene por compatibilidad pero no hace nada
}

const handleMobileLinkClick = () => {
  if (isMobile.value) {
    closeSidebar()
  }
}

// Exponer métodos para que el header pueda controlar el sidebar
defineExpose({
  openSidebar,
  closeSidebar,
  toggleSidebar
})
</script>

<style scoped>
/* Scrollbar personalizado */
.custom-scrollbar::-webkit-scrollbar {
  width: 4px;
}

.custom-scrollbar::-webkit-scrollbar-track {
  background: rgba(255, 255, 255, 0.05);
  border-radius: 10px;
}

.custom-scrollbar::-webkit-scrollbar-thumb {
  background: rgba(255, 255, 255, 0.2);
  border-radius: 10px;
}

.custom-scrollbar::-webkit-scrollbar-thumb:hover {
  background: rgba(255, 255, 255, 0.3);
}

/* Transiciones mejoradas */
.max-h-0 {
  max-height: 0;
}

.max-h-96 {
  max-height: 24rem;
}

/* Efectos de glassmorphism */
.glass-effect {
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(10px);
  border: 1px solid rgba(255, 255, 255, 0.2);
}

/* Sombras suaves */
.shadow-glow {
  box-shadow: 0 0 20px rgba(147, 51, 234, 0.15);
}

/* Animaciones fluidas */
.smooth-transition {
  transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
}

/* Efecto de brillo en hover */
.hover-glow:hover {
  box-shadow: 0 0 15px rgba(255, 255, 255, 0.1);
}

/* Mejora en la transición del sidebar */
.sidebar-transition {
  transition: width 0.4s cubic-bezier(0.4, 0, 0.2, 1), transform 0.4s cubic-bezier(0.4, 0, 0.2, 1);
}

/* Animación suave para el contenido del sidebar */
.sidebar-content {
  transition: opacity 0.3s ease-in-out, transform 0.3s ease-in-out;
}
</style>