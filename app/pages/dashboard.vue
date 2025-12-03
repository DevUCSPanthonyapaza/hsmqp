<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Loading Global -->
    <div v-if="isLoading" class="fixed inset-0 bg-white bg-opacity-80 z-50 flex items-center justify-center">
      <div class="text-center">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600 mx-auto"></div>
        <p class="mt-4 text-gray-600">Cargando datos...</p>
      </div>
    </div>

    <!-- Navegación Principal -->
    <nav class="bg-white border-b border-gray-200 shadow-sm sticky top-16 z-40">
      <div class="container mx-auto px-4">
        <div class="flex space-x-1 overflow-x-auto nav-scroll">
          <button
            v-for="item in filteredNavigation"
            :key="item.id"
            @click="navigateTo(item.id)"
            :class="[
              'flex items-center space-x-2 px-4 py-3 text-sm font-medium transition-all duration-200 border-b-2 whitespace-nowrap',
              currentSection === item.id
                ? 'text-purple-700 border-amber-400 bg-purple-50'
                : 'text-gray-600 border-transparent hover:text-purple-600 hover:bg-gray-50'
            ]"
          >
            <span class="w-4 h-4" v-html="getIcon(item.icon)"></span>
            <span>{{ item.label }}</span>
            <span 
              v-if="item.notification" 
              class="bg-red-500 text-white text-xs rounded-full px-2 py-1 min-w-6 text-center"
            >
              {{ item.notification }}
            </span>
          </button>
        </div>
      </div>
    </nav>

    <!-- Contenido Principal -->
    <main class="container mx-auto px-4 py-6">
      <!-- Dashboard Principal -->
      <div v-if="currentSection === 'dashboard' && canAccessSection('dashboard')" class="space-y-6">
        <!-- Filtro de Tiempo -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
          <div class="flex items-center justify-between">
            <h3 class="text-lg font-semibold text-gray-900">Filtro de Tiempo</h3>
            <div class="flex space-x-2">
              <button
                v-for="period in timePeriods"
                :key="period.value"
                @click="changeTimePeriod(period.value)"
                :class="[
                  'px-3 py-1 text-sm font-medium rounded-lg transition-colors',
                  currentTimePeriod === period.value
                    ? 'bg-purple-600 text-white'
                    : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                ]"
              >
                {{ period.label }}
              </button>
            </div>
          </div>
        </div>

        <!-- KPIs en Grid -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
          <!-- KPI Card 1: Total Hermanos -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 relative group hover-lift">
            <div class="flex items-start justify-between">
              <div class="flex-1">
                <p class="text-sm font-medium text-gray-600 mb-1">Total Hermanos</p>
                <p class="text-2xl font-bold text-gray-900 mb-2">{{ dashboardStats.totalHermanos }}</p>
                <p class="text-sm font-medium text-green-600">
                  ↗ +{{ dashboardStats.nuevosEsteMes }} este mes
                </p>
              </div>
              <div class="p-3 rounded-lg bg-purple-100 text-purple-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"/>
                </svg>
              </div>
            </div>
          </div>

          <!-- KPI Card 2: Fondos Totales -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 relative group hover-lift">
            <div class="flex items-start justify-between">
              <div class="flex-1">
                <p class="text-sm font-medium text-gray-600 mb-1">Fondos Totales</p>
                <p class="text-2xl font-bold text-gray-900 mb-2">S/. {{ formatCurrency(dashboardStats.fondosTotales) }}</p>
                <p class="text-sm font-medium text-gray-600">
                  Disponible
                </p>
              </div>
              <div class="p-3 rounded-lg bg-amber-100 text-amber-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"/>
                </svg>
              </div>
            </div>
          </div>

          <!-- KPI Card 3: Pendientes -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 relative group hover-lift">
            <div class="flex items-start justify-between">
              <div class="flex-1">
                <p class="text-sm font-medium text-gray-600 mb-1">Pendientes</p>
                <p class="text-2xl font-bold text-gray-900 mb-2">{{ dashboardStats.pendientes }}</p>
                <p class="text-sm font-medium text-amber-600">
                  Por revisar
                </p>
              </div>
              <div class="p-3 rounded-lg bg-red-100 text-red-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 15.5c-.77.833.192 2.5 1.732 2.5z"/>
                </svg>
              </div>
            </div>
          </div>

          <!-- KPI Card 4: Próximo Evento -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 relative group hover-lift">
            <div class="flex items-start justify-between">
              <div class="flex-1">
                <p class="text-sm font-medium text-gray-600 mb-1">Próximo Evento</p>
                <p class="text-2xl font-bold text-gray-900 mb-2">{{ dashboardStats.proximoEvento.nombre }}</p>
                <p class="text-sm font-medium text-blue-600">
                  {{ formatDiasRestantes(dashboardStats.proximoEvento.diasRestantes) }}
                </p>
              </div>
              <div class="p-3 rounded-lg bg-blue-100 text-blue-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                </svg>
              </div>
            </div>
          </div>
        </div>

        <!-- Contenido en Dos Columnas -->
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
          <!-- Columna Principal -->
          <div class="lg:col-span-2 space-y-6">
            <!-- Estado de Hermanos -->
            <div class="bg-white rounded-xl shadow-sm border border-gray-200">
              <div class="px-6 py-4 border-b border-gray-200 flex justify-between items-center">
                <h2 class="text-lg font-semibold text-gray-900">Estado de Hermanos</h2>
                <button 
                  @click="navigateTo('hermanos')"
                  class="text-purple-600 hover:text-purple-700 text-sm font-medium transition-colors"
                >
                  Ver todos →
                </button>
              </div>
              <div class="p-6">
                <!-- Estadísticas -->
                <div class="grid grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
                  <div 
                    v-for="status in estadosHermanos" 
                    :key="status.id"
                    class="text-center p-4 rounded-lg border smooth-transition hover-lift"
                    :class="status.borderColor"
                  >
                    <p class="text-2xl font-bold text-gray-900">{{ status.count }}</p>
                    <p class="text-sm text-gray-600 mt-1">{{ status.label }}</p>
                    <p class="text-xs font-medium mt-1" :class="status.textColor">
                      {{ status.percentage }}%
                    </p>
                  </div>
                </div>

                <!-- Gráfico de Barras -->
                <div class="space-y-3">
                  <div class="flex justify-between text-sm text-gray-600">
                    <span>Distribución de hermanos</span>
                    <span>Total: {{ totalHermanos }}</span>
                  </div>
                  <div class="h-3 bg-gray-200 rounded-full overflow-hidden">
                    <div 
                      v-for="status in estadosHermanos" 
                      :key="status.id"
                      class="h-full float-left transition-all duration-500"
                      :class="status.bgColor"
                      :style="{ width: status.percentage + '%' }"
                    ></div>
                  </div>
                  <div class="flex flex-wrap gap-4 text-xs">
                    <div 
                      v-for="status in estadosHermanos" 
                      :key="status.id"
                      class="flex items-center space-x-2"
                    >
                      <div class="w-3 h-3 rounded" :class="status.bgColor"></div>
                      <span class="text-gray-600">{{ status.label }}</span>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Actividad Reciente -->
            <div class="bg-white rounded-xl shadow-sm border border-gray-200">
              <div class="px-6 py-4 border-b border-gray-200 flex justify-between items-center">
                <h2 class="text-lg font-semibold text-gray-900">Actividad Reciente</h2>
                <button class="text-purple-600 hover:text-purple-700 text-sm font-medium transition-colors">
                  Ver historial →
                </button>
              </div>
              <div class="p-6">
                <div class="space-y-4">
                  <div 
                    v-for="actividad in actividadesRecientes" 
                    :key="actividad.id"
                    class="flex items-start space-x-3 p-3 rounded-lg hover:bg-gray-50 transition-colors smooth-transition"
                  >
                    <div class="w-2 h-2 rounded-full mt-2 flex-shrink-0" :class="actividad.color"></div>
                    <div class="flex-1 min-w-0">
                      <p class="text-sm text-gray-900">{{ actividad.descripcion }}</p>
                      <div class="flex items-center space-x-2 mt-1">
                        <span class="text-xs text-gray-500">{{ actividad.hora }}</span>
                        <span class="text-xs text-purple-600 font-medium">{{ actividad.usuario }}</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Sidebar -->
          <div class="space-y-6">
            <!-- Aprobaciones Pendientes -->
            <div class="bg-white rounded-xl shadow-sm border border-red-200">
              <div class="px-6 py-4 border-b border-red-200 bg-red-50 rounded-t-xl">
                <div class="flex justify-between items-center">
                  <h2 class="text-lg font-semibold text-gray-900">Aprobaciones Pendientes</h2>
                  <span class="bg-red-500 text-white text-sm px-2 py-1 rounded-full">
                    {{ aprobacionesPendientes.length }}
                  </span>
                </div>
              </div>
              <div class="p-6 space-y-4">
                <div 
                  v-for="aprobacion in aprobacionesPendientes" 
                  :key="aprobacion.id"
                  class="flex items-center justify-between p-3 border border-gray-200 rounded-lg hover:border-red-300 transition-colors smooth-transition"
                >
                  <div class="flex-1 min-w-0">
                    <p class="text-sm font-medium text-gray-900">{{ aprobacion.tipo }}</p>
                    <p class="text-sm text-gray-600 truncate">{{ aprobacion.detalles }}</p>
                  </div>
                  <button class="ml-3 px-3 py-1 bg-purple-600 text-white text-sm font-medium rounded-lg hover:bg-purple-700 transition-colors whitespace-nowrap">
                    Revisar
                  </button>
                </div>
              </div>
            </div>

            <!-- Alertas Críticas -->
            <div class="bg-white rounded-xl shadow-sm border border-amber-200">
              <div class="px-6 py-4 border-b border-amber-200 bg-amber-50 rounded-t-xl">
                <h2 class="text-lg font-semibold text-gray-900">Alertas Críticas</h2>
              </div>
              <div class="p-6 space-y-3">
                <div 
                  v-for="alerta in alertasCriticas" 
                  :key="alerta.id"
                  class="flex items-start space-x-3 p-3 bg-amber-50 rounded-lg border border-amber-200 smooth-transition"
                >
                  <span class="text-amber-600 text-lg flex-shrink-0">{{ alerta.icono }}</span>
                  <p class="text-sm text-gray-900 flex-1">{{ alerta.mensaje }}</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Vista de Hermanos -->
      <div v-if="currentSection === 'hermanos' && canAccessSection('hermanos')" class="space-y-6">
        <!-- Filtro de Tiempo -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
          <div class="flex items-center justify-between">
            <h3 class="text-lg font-semibold text-gray-900">Filtro de Tiempo</h3>
            <div class="flex space-x-2">
              <button
                v-for="period in timePeriods"
                :key="period.value"
                @click="changeTimePeriod(period.value)"
                :class="[
                  'px-3 py-1 text-sm font-medium rounded-lg transition-colors',
                  currentTimePeriod === period.value
                    ? 'bg-purple-600 text-white'
                    : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                ]"
              >
                {{ period.label }}
              </button>
            </div>
          </div>
        </div>

        <!-- Estadísticas Rápidas -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Total Hermanos</p>
                <p class="text-2xl font-bold text-gray-900 mt-1">{{ hermanosStats.total }}</p>
              </div>
              <div class="p-3 rounded-lg bg-purple-100 text-purple-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Nuevos este Mes</p>
                <p class="text-2xl font-bold text-gray-900 mt-1">{{ hermanosStats.nuevosEsteMes }}</p>
              </div>
              <div class="p-3 rounded-lg bg-green-100 text-green-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Con Deuda</p>
                <p class="text-2xl font-bold text-gray-900 mt-1">{{ hermanosStats.conDeuda }}</p>
              </div>
              <div class="p-3 rounded-lg bg-red-100 text-red-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Activos</p>
                <p class="text-2xl font-bold text-gray-900 mt-1">{{ hermanosStats.activos }}</p>
              </div>
              <div class="p-3 rounded-lg bg-blue-100 text-blue-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
              </div>
            </div>
          </div>
        </div>

        <!-- Tabla de Hermanos -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200">
          <div class="px-6 py-4 border-b border-gray-200 flex justify-between items-center">
            <h2 class="text-lg font-semibold text-gray-900">Lista de Hermanos</h2>
            <div class="flex space-x-3 flex-1 justify-end">
              <div class="relative flex-grow max-w-md">
                <input 
                  type="text" 
                  placeholder="Buscar hermano..." 
                  class=" w-full pl-10 pr-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500"
                  v-model="busquedaHermano"
                  @input="buscarHermanos"
                >
                <svg class="w-5 h-5 text-gray-400 absolute left-3 top-2.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                </svg>
              </div>
            </div>
          </div>
          <div class="overflow-x-auto">
            <table class="w-full">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Hermano</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">DNI</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Cuadrilla</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Último Pago</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr 
                  v-for="hermano in hermanosFiltrados" 
                  :key="hermano.colegiado_id"
                  class="hover:bg-gray-50 transition-colors smooth-transition"
                >
                  <td class="px-6 py-4 whitespace-nowrap">
                    <div class="flex items-center">
                      <div class="flex-shrink-0 h-10 w-10 bg-purple-100 rounded-full flex items-center justify-center text-purple-600 font-semibold">
                        {{ hermano.iniciales }}
                      </div>
                      <div class="ml-4">
                        <div class="text-sm font-medium text-gray-900">{{ hermano.nombres }} {{ hermano.apellidos }}</div>
                        <div class="text-sm text-gray-500">{{ hermano.email }}</div>
                      </div>
                    </div>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ hermano.dni }}</td>
                  <td class="px-6 py-4 whitespace-nowrap">
                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full" :class="hermano.estadoClase">
                      {{ hermano.estado }}
                    </span>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ hermano.cuadrilla }}</td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ hermano.ultimo_pago }}</td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                    <button class="text-purple-600 hover:text-purple-900 mr-3">Editar</button>
                    <button class="text-red-600 hover:text-red-900">Eliminar</button>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
          <div class="px-6 py-4 border-t border-gray-200 flex justify-between items-center">
            <div class="text-sm text-gray-700">
              Mostrando {{ hermanosFiltrados.length }} de {{ listaHermanos.length }} hermanos
            </div>
            <div class="flex space-x-2">
              <button 
                @click="cambiarPagina(pagination.page - 1)"
                :disabled="pagination.page <= 1"
                class="px-3 py-1 border border-gray-300 rounded-md text-sm hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                Anterior
              </button>
              <button class="px-3 py-1 border border-gray-300 rounded-md text-sm bg-purple-600 text-white">
                {{ pagination.page }}
              </button>
              <button 
                @click="cambiarPagina(pagination.page + 1)"
                :disabled="pagination.page >= Math.ceil(pagination.total / pagination.limit)"
                class="px-3 py-1 border border-gray-300 rounded-md text-sm hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                Siguiente
              </button>
            </div>
          </div>
        </div>
      </div>

      <!-- Vista de Tesorería -->
      <div v-if="currentSection === 'tesoreria' && canAccessSection('tesoreria')" class="space-y-6">
        <!-- Filtro de Tiempo -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
          <div class="flex items-center justify-between">
            <h3 class="text-lg font-semibold text-gray-900">Filtro de Tiempo</h3>
            <div class="flex space-x-2">
              <button
                v-for="period in timePeriods"
                :key="period.value"
                @click="changeTimePeriod(period.value)"
                :class="[
                  'px-3 py-1 text-sm font-medium rounded-lg transition-colors',
                  currentTimePeriod === period.value
                    ? 'bg-purple-600 text-white'
                    : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                ]"
              >
                {{ period.label }}
              </button>
            </div>
          </div>
        </div>

        <!-- Resumen Financiero -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Ingresos del Mes</p>
                <p class="text-2xl font-bold text-green-600 mt-1">S/. {{ formatCurrency(tesoreriaStats.ingresosMes) }}</p>
              </div>
              <div class="p-3 rounded-lg bg-green-100 text-green-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Egresos del Mes</p>
                <p class="text-2xl font-bold text-red-600 mt-1">S/. {{ formatCurrency(tesoreriaStats.egresosMes) }}</p>
              </div>
              <div class="p-3 rounded-lg bg-red-100 text-red-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 13l-3 3m0 0l-3-3m3 3V8m0 13a9 9 0 110-18 9 9 0 010 18z"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Balance Actual</p>
                <p class="text-2xl font-bold text-blue-600 mt-1">S/. {{ formatCurrency(tesoreriaStats.balance) }}</p>
              </div>
              <div class="p-3 rounded-lg bg-blue-100 text-blue-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Deudas Pendientes</p>
                <p class="text-2xl font-bold text-amber-600 mt-1">S/. {{ formatCurrency(tesoreriaStats.deudasPendientes) }}</p>
              </div>
              <div class="p-3 rounded-lg bg-amber-100 text-amber-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
              </div>
            </div>
          </div>
        </div>

        <!-- Gráfico y Transacciones -->
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
          <!-- Gráfico de Flujo de Caja CORREGIDO -->
          <div class="lg:col-span-2 bg-white rounded-xl shadow-sm border border-gray-200 p-6">
            <h3 class="text-lg font-semibold text-gray-900 mb-4">Flujo de Caja - {{ currentTimePeriodLabel }}</h3>
            
            <!-- Gráfico mejorado y corregido -->
            <div class="h-64 flex items-end justify-between px-4">
              <div 
                v-for="(mes, index) in flujoCajaCorregido" 
                :key="mes.mes"
                class="flex flex-col items-center flex-1 mx-1"
              >
                <!-- Contenedor de barras -->
                <div class="flex items-end justify-center space-x-2 h-48 w-full">
                  <!-- Barra de ingresos -->
                  <div class="flex flex-col items-center">
                    <div 
                      class="bg-green-500 rounded-t w-6 transition-all duration-500 hover:bg-green-600 cursor-pointer relative group"
                      :style="{ height: calcularAlturaBarra(mes.ingresos) + 'px' }"
                    >
                      <!-- Tooltip -->
                      <div class="absolute -top-8 left-1/2 transform -translate-x-1/2 bg-gray-900 text-white text-xs px-2 py-1 rounded opacity-0 group-hover:opacity-100 transition-opacity whitespace-nowrap z-10">
                        Ingresos: S/. {{ formatCurrency(mes.ingresos) }}
                      </div>
                    </div>
                    <span class="text-xs text-green-600 mt-1 font-medium">{{ formatCurrencyCompact(mes.ingresos) }}</span>
                  </div>
                  
                  <!-- Barra de egresos -->
                  <div class="flex flex-col items-center">
                    <div 
                      class="bg-red-500 rounded-t w-6 transition-all duration-500 hover:bg-red-600 cursor-pointer relative group"
                      :style="{ height: calcularAlturaBarra(mes.egresos) + 'px' }"
                    >
                      <!-- Tooltip -->
                      <div class="absolute -top-8 left-1/2 transform -translate-x-1/2 bg-gray-900 text-white text-xs px-2 py-1 rounded opacity-0 group-hover:opacity-100 transition-opacity whitespace-nowrap z-10">
                        Egresos: S/. {{ formatCurrency(mes.egresos) }}
                      </div>
                    </div>
                    <span class="text-xs text-red-600 mt-1 font-medium">{{ formatCurrencyCompact(mes.egresos) }}</span>
                  </div>
                </div>
                
                <!-- Mes -->
                <span class="text-xs font-medium text-gray-600 mt-2">{{ mes.mes }}</span>
                
                <!-- Balance del mes -->
                <div class="text-xs mt-1" :class="getBalanceClass(mes.ingresos - mes.egresos)">
                  {{ getBalanceText(mes.ingresos - mes.egresos) }}
                </div>
              </div>
            </div>
            
            <!-- Leyenda mejorada -->
            <div class="flex justify-center space-x-6 mt-6">
              <div class="flex items-center space-x-2">
                <div class="w-3 h-3 bg-green-500 rounded"></div>
                <span class="text-sm text-gray-600">Ingresos</span>
              </div>
              <div class="flex items-center space-x-2">
                <div class="w-3 h-3 bg-red-500 rounded"></div>
                <span class="text-sm text-gray-600">Egresos</span>
              </div>
              <div class="flex items-center space-x-2">
                <div class="w-3 h-3 bg-blue-500 rounded"></div>
                <span class="text-sm text-gray-600">Balance</span>
              </div>
            </div>
          </div>

          <!-- Últimas Transacciones -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200">
            <div class="px-6 py-4 border-b border-gray-200">
              <h3 class="text-lg font-semibold text-gray-900">Últimas Transacciones</h3>
            </div>
            <div class="p-6 space-y-4">
              <div 
                v-for="transaccion in ultimasTransacciones" 
                :key="transaccion.id"
                class="flex items-center justify-between smooth-transition hover:bg-gray-50 p-2 rounded"
              >
                <div class="flex items-center space-x-3">
                  <div class="w-8 h-8 rounded-full flex items-center justify-center" :class="transaccion.bgColor">
                    <span class="text-sm font-semibold" :class="transaccion.textColor">{{ transaccion.tipo.charAt(0) }}</span>
                  </div>
                  <div>
                    <p class="text-sm font-medium text-gray-900">{{ transaccion.descripcion }}</p>
                    <p class="text-xs text-gray-500">{{ transaccion.fecha }}</p>
                  </div>
                </div>
                <div class="text-right">
                  <p class="text-sm font-semibold" :class="transaccion.montoColor">S/. {{ formatCurrency(transaccion.monto) }}</p>
                  <p class="text-xs text-gray-500">{{ transaccion.metodo }}</p>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Tabla de Movimientos -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200">
          <div class="px-6 py-4 border-b border-gray-200 flex justify-between items-center">
            <h3 class="text-lg font-semibold text-gray-900">Movimientos Recientes</h3>
            <div class="flex space-x-3">
              <select class="border border-gray-300 rounded-lg px-3 py-2 focus:ring-2 focus:ring-purple-500">
                <option>Todos los tipos</option>
                <option>Ingresos</option>
                <option>Egresos</option>
              </select>
            </div>
          </div>
          <div class="overflow-x-auto">
            <table class="w-full">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Fecha</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Descripción</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Tipo</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Método</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Monto</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr 
                  v-for="movimiento in movimientosTesoreria" 
                  :key="movimiento.id"
                  class="hover:bg-gray-50 transition-colors smooth-transition"
                >
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ movimiento.fecha }}</td>
                  <td class="px-6 py-4 text-sm text-gray-900">{{ movimiento.descripcion }}</td>
                  <td class="px-6 py-4 whitespace-nowrap">
                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full" :class="movimiento.tipoClase">
                      {{ movimiento.tipo }}
                    </span>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ movimiento.metodo }}</td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm font-semibold" :class="movimiento.montoColor">
                    S/. {{ formatCurrency(movimiento.monto) }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap">
                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full" :class="movimiento.estadoClase">
                      {{ movimiento.estado }}
                    </span>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- Vista de Documentos -->
      <div v-if="currentSection === 'documentos' && canAccessSection('documentos')" class="space-y-6">
        <!-- Filtro de Tiempo -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
          <div class="flex items-center justify-between">
            <h3 class="text-lg font-semibold text-gray-900">Filtro de Tiempo</h3>
            <div class="flex space-x-2">
              <button
                v-for="period in timePeriods"
                :key="period.value"
                @click="changeTimePeriod(period.value)"
                :class="[
                  'px-3 py-1 text-sm font-medium rounded-lg transition-colors',
                  currentTimePeriod === period.value
                    ? 'bg-purple-600 text-white'
                    : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                ]"
              >
                {{ period.label }}
              </button>
            </div>
          </div>
        </div>

        <!-- Resumen Documental -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Total Documentos</p>
                <p class="text-2xl font-bold text-gray-900 mt-1">{{ documentosStats.total }}</p>
              </div>
              <div class="p-3 rounded-lg bg-blue-100 text-blue-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Pendientes</p>
                <p class="text-2xl font-bold text-amber-600 mt-1">{{ documentosStats.pendientes }}</p>
              </div>
              <div class="p-3 rounded-lg bg-amber-100 text-amber-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Aprobados</p>
                <p class="text-2xl font-bold text-green-600 mt-1">{{ documentosStats.aprobados }}</p>
              </div>
              <div class="p-3 rounded-lg bg-green-100 text-green-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Rechazados</p>
                <p class="text-2xl font-bold text-red-600 mt-1">{{ documentosStats.rechazados }}</p>
              </div>
              <div class="p-3 rounded-lg bg-red-100 text-red-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                </svg>
              </div>
            </div>
          </div>
        </div>

        <!-- Tipos de Documentos -->
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
          <!-- Documentos por Tipo -->
          <div class="lg:col-span-2 bg-white rounded-xl shadow-sm border border-gray-200 p-6">
            <h3 class="text-lg font-semibold text-gray-900 mb-4">Documentos por Tipo</h3>
            <div class="space-y-4">
              <div 
                v-for="tipo in documentosPorTipo" 
                :key="tipo.tipo"
                class="flex items-center justify-between p-3 border border-gray-200 rounded-lg hover:bg-gray-50 transition-colors smooth-transition"
              >
                <div class="flex items-center space-x-3">
                  <div class="w-10 h-10 rounded-lg flex items-center justify-center" :class="tipo.color">
                    <span class="text-lg">{{ tipo.icono }}</span>
                  </div>
                  <div>
                    <p class="font-medium text-gray-900">{{ tipo.tipo }}</p>
                    <p class="text-sm text-gray-500">{{ tipo.descripcion }}</p>
                  </div>
                </div>
                <div class="text-right">
                  <p class="font-semibold text-gray-900">{{ tipo.cantidad }} docs</p>
                  <p class="text-sm text-gray-500">{{ tipo.porcentaje }}% del total</p>
                </div>
              </div>
            </div>
          </div>

          <!-- Documentos Recientes -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200">
            <div class="px-6 py-4 border-b border-gray-200">
              <h3 class="text-lg font-semibold text-gray-900">Documentos Recientes</h3>
            </div>
            <div class="p-6 space-y-4">
              <div 
                v-for="doc in documentosRecientes" 
                :key="doc.id"
                class="flex items-start space-x-3 p-3 border border-gray-200 rounded-lg hover:border-purple-300 transition-colors smooth-transition"
              >
                <div class="w-8 h-8 rounded-lg flex items-center justify-center bg-purple-100 text-purple-600 flex-shrink-0">
                  <span class="text-sm">📄</span>
                </div>
                <div class="flex-1 min-w-0">
                  <p class="text-sm font-medium text-gray-900 truncate">{{ doc.nombre }}</p>
                  <div class="flex items-center space-x-2 mt-1">
                    <span class="text-xs text-gray-500">{{ doc.fecha }}</span>
                    <span class="text-xs px-2 py-1 rounded-full" :class="doc.estadoClase">{{ doc.estado }}</span>
                  </div>
                </div>
                <button class="text-purple-600 hover:text-purple-900 text-sm font-medium">
                  Ver
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- Tabla de Documentos -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200">
          <div class="px-6 py-4 border-b border-gray-200 flex justify-between items-center">
            <h3 class="text-lg font-semibold text-gray-900">Todos los Documentos</h3>
            <div class="flex space-x-3">
              <select class="border border-gray-300 rounded-lg px-3 py-2 focus:ring-2 focus:ring-purple-500">
                <option>Todos los estados</option>
                <option>Pendiente</option>
                <option>Aprobado</option>
                <option>Rechazado</option>
              </select>
            </div>
          </div>
          <div class="overflow-x-auto">
            <table class="w-full">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Documento</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Tipo</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Fecha</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Remitente</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr 
                  v-for="documento in listaDocumentos" 
                  :key="documento.id"
                  class="hover:bg-gray-50 transition-colors smooth-transition"
                >
                  <td class="px-6 py-4">
                    <div class="flex items-center">
                      <div class="w-8 h-8 rounded-lg flex items-center justify-center bg-purple-100 text-purple-600 mr-3">
                        <span class="text-sm">📄</span>
                      </div>
                      <div>
                        <div class="text-sm font-medium text-gray-900">{{ documento.nombre }}</div>
                        <div class="text-sm text-gray-500">N° {{ documento.numero }}</div>
                      </div>
                    </div>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ documento.tipo }}</td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ documento.fecha }}</td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ documento.remitente }}</td>
                  <td class="px-6 py-4 whitespace-nowrap">
                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full" :class="documento.estadoClase">
                      {{ documento.estado }}
                    </span>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                    <button class="text-purple-600 hover:text-purple-900 mr-3">Ver</button>
                    <button class="text-blue-600 hover:text-blue-900 mr-3">Descargar</button>
                    <button class="text-red-600 hover:text-red-900">Eliminar</button>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- Vista de Eventos -->
      <div v-if="currentSection === 'eventos' && canAccessSection('eventos')" class="space-y-6">
        <!-- Filtro de Tiempo -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
          <div class="flex items-center justify-between">
            <h3 class="text-lg font-semibold text-gray-900">Filtro de Tiempo</h3>
            <div class="flex space-x-2">
              <button
                v-for="period in timePeriods"
                :key="period.value"
                @click="changeTimePeriod(period.value)"
                :class="[
                  'px-3 py-1 text-sm font-medium rounded-lg transition-colors',
                  currentTimePeriod === period.value
                    ? 'bg-purple-600 text-white'
                    : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                ]"
              >
                {{ period.label }}
              </button>
            </div>
          </div>
        </div>

        <!-- Resumen de Eventos -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Total Eventos</p>
                <p class="text-2xl font-bold text-gray-900 mt-1">{{ eventosStats.total }}</p>
              </div>
              <div class="p-3 rounded-lg bg-blue-100 text-blue-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Próximos</p>
                <p class="text-2xl font-bold text-green-600 mt-1">{{ eventosStats.proximos }}</p>
              </div>
              <div class="p-3 rounded-lg bg-green-100 text-green-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">En Curso</p>
                <p class="text-2xl font-bold text-amber-600 mt-1">{{ eventosStats.enCurso }}</p>
              </div>
              <div class="p-3 rounded-lg bg-amber-100 text-amber-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Finalizados</p>
                <p class="text-2xl font-bold text-purple-600 mt-1">{{ eventosStats.finalizados }}</p>
              </div>
              <div class="p-3 rounded-lg bg-purple-100 text-purple-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
              </div>
            </div>
          </div>
        </div>

        <!-- Calendario y Próximos Eventos -->
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
          <!-- Calendario Mejorado -->
          <div class="lg:col-span-2 bg-white rounded-xl shadow-sm border border-gray-200 p-6">
            <div class="flex justify-between items-center mb-6">
              <h3 class="text-lg font-semibold text-gray-900">Calendario de Eventos</h3>
              <div class="flex space-x-2">
                <button @click="changeMonth(-1)" class="p-2 rounded-lg hover:bg-gray-100">
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
                  </svg>
                </button>
                <span class="font-semibold text-gray-900">{{ currentMonthYear }}</span>
                <button @click="changeMonth(1)" class="p-2 rounded-lg hover:bg-gray-100">
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
                  </svg>
                </button>
              </div>
            </div>
            <div class="grid grid-cols-7 gap-2 mb-4">
              <div class="text-center text-sm font-medium text-gray-500 py-2">Dom</div>
              <div class="text-center text-sm font-medium text-gray-500 py-2">Lun</div>
              <div class="text-center text-sm font-medium text-gray-500 py-2">Mar</div>
              <div class="text-center text-sm font-medium text-gray-500 py-2">Mié</div>
              <div class="text-center text-sm font-medium text-gray-500 py-2">Jue</div>
              <div class="text-center text-sm font-medium text-gray-500 py-2">Vie</div>
              <div class="text-center text-sm font-medium text-gray-500 py-2">Sáb</div>
              
              <div 
                v-for="dia in calendarioMejorado" 
                :key="dia.fecha"
                @click="selectDay(dia)"
                class="text-center p-2 border border-gray-200 rounded-lg transition-all duration-200 cursor-pointer min-h-16"
                :class="{
                  'bg-purple-50 border-purple-200': dia.tieneEvento,
                  'bg-blue-50 border-blue-200': dia.esHoy,
                  'bg-purple-100 border-purple-300': dia.seleccionado,
                  'text-gray-400': !dia.esMesActual,
                  'hover:bg-gray-50': dia.esMesActual && !dia.seleccionado
                }"
              >
                <div class="text-sm font-medium mb-1">{{ dia.dia }}</div>
                <div v-if="dia.tieneEvento" class="space-y-1">
                  <div 
                    v-for="evento in dia.eventosLista" 
                    :key="evento.id"
                    class="text-xs px-1 py-0.5 rounded bg-purple-100 text-purple-700 truncate"
                    :title="evento.nombre"
                  >
                    {{ evento.nombre }}
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Próximos Eventos -->
          <div class="bg-white rounded-xl shadow-sm border border-gray-200">
            <div class="px-6 py-4 border-b border-gray-200">
              <h3 class="text-lg font-semibold text-gray-900">Próximos Eventos</h3>
            </div>
            <div class="p-6 space-y-4">
              <div 
                v-for="evento in proximosEventos" 
                :key="evento.id"
                class="flex items-start space-x-3 p-3 border border-gray-200 rounded-lg hover:border-purple-300 transition-colors smooth-transition"
              >
                <div class="w-12 h-12 rounded-lg flex flex-col items-center justify-center bg-purple-100 text-purple-600 flex-shrink-0">
                  <span class="text-sm font-bold">{{ evento.dia }}</span>
                  <span class="text-xs">{{ evento.mes }}</span>
                </div>
                <div class="flex-1 min-w-0">
                  <p class="text-sm font-medium text-gray-900">{{ evento.nombre }}</p>
                  <div class="flex items-center space-x-2 mt-1">
                    <span class="text-xs text-gray-500">📍 {{ evento.lugar }}</span>
                    <span class="text-xs text-gray-500">⏰ {{ evento.hora }}</span>
                  </div>
                  <div class="flex items-center space-x-2 mt-2">
                    <span class="text-xs px-2 py-1 rounded-full bg-blue-100 text-blue-800">{{ evento.tipo }}</span>
                    <span class="text-xs text-gray-500">{{ evento.asistentes }} asistentes</span>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Lista de Eventos -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200">
          <div class="px-6 py-4 border-b border-gray-200 flex justify-between items-center">
            <h3 class="text-lg font-semibold text-gray-900">Todos los Eventos</h3>
            <div class="flex space-x-3">
              <select class="border border-gray-300 rounded-lg px-3 py-2 focus:ring-2 focus:ring-purple-500">
                <option>Todos los tipos</option>
                <option>Reunión</option>
                <option>Celebración</option>
                <option>Procesión</option>
                <option>Actividad</option>
              </select>
            </div>
          </div>
          <div class="overflow-x-auto">
            <table class="w-full">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Evento</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Fecha</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Lugar</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Tipo</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Asistentes</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr 
                  v-for="evento in listaEventos" 
                  :key="evento.id"
                  class="hover:bg-gray-50 transition-colors smooth-transition"
                >
                  <td class="px-6 py-4">
                    <div class="flex items-center">
                      <div class="w-10 h-10 rounded-lg flex items-center justify-center bg-purple-100 text-purple-600 mr-3">
                        <span class="text-sm">📅</span>
                      </div>
                      <div>
                        <div class="text-sm font-medium text-gray-900">{{ evento.nombre }}</div>
                        <div class="text-sm text-gray-500">{{ evento.descripcion }}</div>
                      </div>
                    </div>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    <div>{{ evento.fecha }}</div>
                    <div class="text-gray-500">{{ evento.hora }}</div>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ evento.lugar }}</td>
                  <td class="px-6 py-4 whitespace-nowrap">
                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full" :class="evento.tipoClase">
                      {{ evento.tipo }}
                    </span>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                    <div class="flex items-center">
                      <div class="w-16 bg-gray-200 rounded-full h-2 mr-2">
                        <div class="bg-green-600 h-2 rounded-full" :style="{ width: evento.porcentajeAsistencia + '%' }"></div>
                      </div>
                      <span>{{ evento.asistentes }}/{{ evento.capacidad }}</span>
                    </div>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap">
                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full" :class="evento.estadoClase">
                      {{ evento.estado }}
                    </span>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                    <button class="text-purple-600 hover:text-purple-900 mr-3">Editar</button>
                    <button class="text-blue-600 hover:text-blue-900 mr-3">Asistentes</button>
                    <button class="text-red-600 hover:text-red-900">Cancelar</button>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- Vista de Reportes -->
      <div v-if="currentSection === 'reportes' && canAccessSection('reportes') && esDesarrollado" class="space-y-6">
        <!-- Filtro de Tiempo -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-4">
          <div class="flex items-center justify-between">
            <h3 class="text-lg font-semibold text-gray-900">Filtro de Tiempo</h3>
            <div class="flex space-x-2">
              <button
                v-for="period in timePeriods"
                :key="period.value"
                @click="changeTimePeriod(period.value)"
                :class="[
                  'px-3 py-1 text-sm font-medium rounded-lg transition-colors',
                  currentTimePeriod === period.value
                    ? 'bg-purple-600 text-white'
                    : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                ]"
              >
                {{ period.label }}
              </button>
            </div>
          </div>
        </div>

        <!-- Estadísticas Generales -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Reportes Generados</p>
                <p class="text-2xl font-bold text-gray-900 mt-1">{{ reportesStats.total }}</p>
              </div>
              <div class="p-3 rounded-lg bg-blue-100 text-blue-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Este Mes</p>
                <p class="text-2xl font-bold text-green-600 mt-1">{{ reportesStats.esteMes }}</p>
              </div>
              <div class="p-3 rounded-lg bg-green-100 text-green-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Programados</p>
                <p class="text-2xl font-bold text-amber-600 mt-1">{{ reportesStats.programados }}</p>
              </div>
              <div class="p-3 rounded-lg bg-amber-100 text-amber-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
              </div>
            </div>
          </div>

          <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6 hover-lift">
            <div class="flex items-center justify-between">
              <div>
                <p class="text-sm font-medium text-gray-600">Completados</p>
                <p class="text-2xl font-bold text-purple-600 mt-1">{{ reportesStats.completados }}</p>
              </div>
              <div class="p-3 rounded-lg bg-purple-100 text-purple-600">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
              </div>
            </div>
          </div>
        </div>

        <!-- Generador de Reportes Dinámico -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200 p-6">
          <h3 class="text-lg font-semibold text-gray-900 mb-4">Generador de Reportes</h3>
          <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
            <!-- Configuración del Reporte -->
            <div class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Tipo de Reporte</label>
                <select v-model="reporteConfig.tipo" class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:ring-2 focus:ring-purple-500">
                  <option value="">Seleccionar tipo</option>
                  <option value="financiero">Reporte Financiero</option>
                  <option value="hermanos">Reporte de Hermanos</option>
                  <option value="eventos">Reporte de Eventos</option>
                  <option value="documentos">Reporte de Documentos</option>
                  <option value="inventario">Reporte de Inventario</option>
                </select>
              </div>

              <div v-if="reporteConfig.tipo">
                <label class="block text-sm font-medium text-gray-700 mb-2">Período</label>
                <select v-model="reporteConfig.periodo" class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:ring-2 focus:ring-purple-500">
                  <option value="personalizado">Personalizado</option>
                  <option value="dia">Hoy</option>
                  <option value="semana">Esta semana</option>
                  <option value="mes">Este mes</option>
                  <option value="semestre">Este semestre</option>
                  <option value="año">Este año</option>
                </select>
              </div>

              <div v-if="reporteConfig.periodo === 'personalizado' && reporteConfig.tipo">
                <div class="grid grid-cols-2 gap-4">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Fecha Inicio</label>
                    <input type="date" v-model="reporteConfig.fechaInicio" class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:ring-2 focus:ring-purple-500">
                  </div>
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Fecha Fin</label>
                    <input type="date" v-model="reporteConfig.fechaFin" class="w-full border border-gray-300 rounded-lg px-3 py-2 focus:ring-2 focus:ring-purple-500">
                  </div>
                </div>
              </div>

              <div v-if="reporteConfig.tipo">
                <label class="block text-sm font-medium text-gray-700 mb-2">Formato</label>
                <div class="flex space-x-4">
                  <label class="flex items-center">
                    <input type="radio" v-model="reporteConfig.formato" value="pdf" class="mr-2">
                    <span>PDF</span>
                  </label>
                  <label class="flex items-center">
                    <input type="radio" v-model="reporteConfig.formato" value="excel" class="mr-2">
                    <span>Excel</span>
                  </label>
                  <label class="flex items-center">
                    <input type="radio" v-model="reporteConfig.formato" value="html" class="mr-2">
                    <span>HTML</span>
                  </label>
                </div>
              </div>

              <button 
                @click="generarReporte" 
                :disabled="!reporteConfig.tipo"
                class="w-full bg-purple-600 text-white py-2 px-4 rounded-lg hover:bg-purple-700 transition-colors disabled:bg-gray-400 disabled:cursor-not-allowed"
              >
                Generar Reporte
              </button>
            </div>

            <!-- Vista Previa -->
            <div class="bg-gray-50 rounded-lg p=4">
              <h4 class="font-semibold text-gray-900 mb-3">Vista Previa</h4>
              <div v-if="reporteConfig.tipo" class="space-y-2 text-sm text-gray-600">
                <p><strong>Tipo:</strong> {{ getReportTypeName(reporteConfig.tipo) }}</p>
                <p><strong>Período:</strong> {{ getPeriodName(reporteConfig.periodo) }}</p>
                <p><strong>Formato:</strong> {{ reporteConfig.formato.toUpperCase() }}</p>
                <p v-if="reporteConfig.periodo === 'personalizado'">
                  <strong>Rango:</strong> {{ reporteConfig.fechaInicio }} a {{ reporteConfig.fechaFin }}
                </p>
                <div class="mt-4 p-3 bg-white rounded border">
                  <p class="font-medium text-gray-900">Resumen del Reporte:</p>
                  <p class="mt-2">{{ getReportSummary(reporteConfig.tipo) }}</p>
                </div>
              </div>
              <div v-else class="text-center text-gray-500 py-8">
                <svg class="w-12 h-12 mx-auto text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                </svg>
                <p class="mt-2">Selecciona un tipo de reporte para ver la vista previa</p>
              </div>
            </div>
          </div>
        </div>

        <!-- Reportes Disponibles según Contrato -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200">
          <div class="px-6 py-4 border-b border-gray-200">
            <h3 class="text-lg font-semibold text-gray-900">Reportes Según Contrato</h3>
          </div>
          <div class="p-6">
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
              <div 
                v-for="reporte in reportesContrato" 
                :key="reporte.id"
                class="border border-gray-200 rounded-lg p-4 hover:border-purple-300 hover:shadow-md transition-all duration-200 smooth-transition"
              >
                <div class="flex items-start justify-between mb-3">
                  <div class="w-10 h-10 rounded-lg flex items-center justify-center" :class="reporte.color">
                    <span class="text-lg">{{ reporte.icono }}</span>
                  </div>
                  <span class="text-xs px-2 py-1 rounded-full" :class="reporte.estadoClase">{{ reporte.estado }}</span>
                </div>
                <h4 class="font-semibold text-gray-900 mb-2">{{ reporte.nombre }}</h4>
                <p class="text-sm text-gray-600 mb-4">{{ reporte.descripcion }}</p>
                <div class="flex justify-between items-center">
                  <span class="text-xs text-gray-500">Módulo: {{ reporte.modulo }}</span>
                  <button 
                    @click="generarReporteContrato(reporte)"
                    class="bg-purple-600 text-white px-3 py-1 rounded text-sm hover:bg-purple-700 transition-colors"
                  >
                    Generar
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Historial de Reportes -->
        <div class="bg-white rounded-xl shadow-sm border border-gray-200">
          <div class="px-6 py-4 border-b border-gray-200">
            <h3 class="text-lg font-semibold text-gray-900">Historial de Reportes</h3>
          </div>
          <div class="overflow-x-auto">
            <table class="w-full">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Reporte</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Generado por</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Fecha</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Tamaño</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr 
                  v-for="reporte in historialReportes" 
                  :key="reporte.id"
                  class="hover:bg-gray-50 transition-colors smooth-transition"
                >
                  <td class="px-6 py-4">
                    <div class="flex items-center">
                      <div class="w-8 h-8 rounded-lg flex items-center justify-center bg-purple-100 text-purple-600 mr-3">
                        <span class="text-sm">📊</span>
                      </div>
                      <div>
                        <div class="text-sm font-medium text-gray-900">{{ reporte.nombre }}</div>
                        <div class="text-sm text-gray-500">{{ reporte.tipo }}</div>
                      </div>
                    </div>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ reporte.generadoPor }}</td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ reporte.fecha }}</td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{{ reporte.tamano }}</td>
                  <td class="px-6 py-4 whitespace-nowrap">
                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full" :class="reporte.estadoClase">
                      {{ reporte.estado }}
                    </span>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                    <button class="text-purple-600 hover:text-purple-900 mr-3">Descargar</button>
                    <button class="text-blue-600 hover:text-blue-900 mr-3">Ver</button>
                    <button class="text-red-600 hover:text-red-900">Eliminar</button>
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- Mensaje de acceso denegado -->
      <div v-if="!canAccessSection(currentSection)" class="bg-white rounded-xl shadow-sm border border-gray-200 p-8 text-center">
        <div class="max-w-md mx-auto">
          <div class="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4">
            <svg class="w-8 h-8 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"/>
            </svg>
          </div>
          <h3 class="text-xl font-bold text-gray-900 mb-2">Acceso Restringido</h3>
          <p class="text-gray-600 mb-6">
            No tienes permisos para acceder a esta sección. Tu rol actual (<strong>{{ usuario123.value?.role?.name }}</strong>) 
            solo te permite acceder a la sección de Tesorería.
          </p>
          <button 
            @click="navigateTo('tesoreria')"
            class="bg-purple-600 text-white px-6 py-2 rounded-lg hover:bg-purple-700 transition-colors"
          >
            Ir a Tesorería
          </button>
        </div>
      </div>
    </main>
  </div>
</template>

<script setup>
// Importar el composable
import useDashboardGeneral from '@/composables/useDashboardGeneral'

const { user: usuario123, hasRole } = useAuth()

// Filtro global conectado
const globalFilter = ref({
  periodo: 'mes',
  fechaInicio: '',
  fechaFin: ''
})

const esDesarrollado = ref(false)

// Estado reactivo
const currentSection = ref('dashboard')
const currentTimePeriod = ref('mes')
const busquedaHermano = ref('')
const currentPage = ref(1)

// Configuración de reportes
const reporteConfig = ref({
  tipo: '',
  periodo: 'mes',
  formato: 'pdf',
  fechaInicio: '',
  fechaFin: ''
})

// Filtros de tiempo
const timePeriods = [
  { value: 'dia', label: 'Día' },
  { value: 'semana', label: 'Semana' },
  { value: 'mes', label: 'Mes' },
  { value: 'semestre', label: 'Semestre' },
  { value: 'año', label: 'Año' }
]

// Navegación completa
const mainNavigation = [
  { id: 'dashboard', icon: 'dashboard', label: 'Dashboard', notification: 0 },
  { id: 'hermanos', icon: 'users', label: 'Hermanos', notification: 0 },
  { id: 'tesoreria', icon: 'currency', label: 'Tesorería', notification: 0 },
  { id: 'documentos', icon: 'documents', label: 'Documentos', notification: 0 },
  { id: 'eventos', icon: 'calendar', label: 'Eventos', notification: 0 }
  //{ id: 'reportes', icon: 'chart', label: 'Reportes', notification: 0 }
]

// Navegación filtrada según rol
const filteredNavigation = computed(() => {
  const userRole = usuario123.value?.role?.name
  
  if (userRole === 'Tesorero') {
    // Solo mostrar Tesorería para el rol Tesorero
    return mainNavigation.filter(item => item.id === 'tesoreria')
  }
  
  // Para otros roles, mostrar toda la navegación
  return mainNavigation
})

// Función para verificar acceso a sección
const canAccessSection = (section) => {
  const userRole = usuario123.value?.role?.name
  
  if (userRole === 'Tesorero') {
    // Solo permitir acceso a tesorería
    return section === 'tesoreria'
  }
  
  // Para otros roles, permitir acceso a todas las secciones
  return true
}

// Usar el composable
const {
  dashboardData,
  isLoading,
  hasErrors,
  fetchDashboardGeneral,
  fetchHermanos,
  fetchTesoreria,
  fetchDocumentos,
  fetchEventos,
  fetchReportes,
  cargarTodo
} = useDashboardGeneral()

// Computed properties para acceder a los datos de forma más simple
const dashboardStats = computed(() => dashboardData.general?.dashboardStats || {
  totalHermanos: 0,
  nuevosEsteMes: 0,
  fondosTotales: 0,
  pendientes: 0,
  proximoEvento: {
    nombre: 'No hay eventos programados',
    diasRestantes: 0
  }
})

const estadosHermanos = computed(() => dashboardData.general?.estadosHermanos || [])
const actividadesRecientes = computed(() => dashboardData.general?.actividadesRecientes || [])
const aprobacionesPendientes = computed(() => dashboardData.general?.aprobacionesPendientes || [])
const alertasCriticas = computed(() => dashboardData.general?.alertasCriticas || [])
const accionesRapidas = computed(() => dashboardData.general?.accionesRapidas || [])

const hermanosStats = computed(() => dashboardData.hermanos?.hermanosStats || {
  total: 0,
  nuevosEsteMes: 0,
  conDeuda: 0,
  activos: 0
})

const listaHermanos = computed(() => dashboardData.hermanos?.listaHermanos || [])
const pagination = computed(() => dashboardData.hermanos?.pagination || {
  page: 1,
  limit: 10,
  total: 0
})

const tesoreriaStats = computed(() => dashboardData.tesoreria?.tesoreriaStats || {
  ingresosMes: 0,
  egresosMes: 0,
  balance: 0,
  deudasPendientes: 0,
  maxValor: 10000
})

const flujoCaja = computed(() => dashboardData.tesoreria?.flujoCaja || [])
const ultimasTransacciones = computed(() => dashboardData.tesoreria?.ultimasTransacciones || [])
const movimientosTesoreria = computed(() => dashboardData.tesoreria?.movimientosTesoreria || [])

const documentosStats = computed(() => dashboardData.documentos?.documentosStats || {
  total: 0,
  pendientes: 0,
  aprobados: 0,
  rechazados: 0
})

const documentosPorTipo = computed(() => dashboardData.documentos?.documentosPorTipo || [])
const documentosRecientes = computed(() => dashboardData.documentos?.documentosRecientes || [])
const listaDocumentos = computed(() => dashboardData.documentos?.listaDocumentos || [])

const eventosStats = computed(() => dashboardData.eventos?.eventosStats || {
  total: 0,
  proximos: 0,
  enCurso: 0,
  finalizados: 0
})

const proximosEventos = computed(() => dashboardData.eventos?.proximosEventos || [])
const listaEventos = computed(() => dashboardData.eventos?.listaEventos || [])
const calendarioMejorado = computed(() => dashboardData.eventos?.calendarioMejorado || [])

const reportesStats = computed(() => dashboardData.reportes?.reportesStats || {
  total: 0,
  esteMes: 0,
  programados: 0,
  completados: 0
})

const reportesContrato = computed(() => dashboardData.reportes?.reportesContrato || [])
const historialReportes = computed(() => dashboardData.reportes?.historialReportes || [])

// Computed adicionales
const totalHermanos = computed(() => estadosHermanos.value.reduce((sum, status) => sum + status.count, 0))

const hermanosFiltrados = computed(() => {
  if (!busquedaHermano.value) return listaHermanos.value
  return listaHermanos.value.filter(hermano => 
    hermano.nombres.toLowerCase().includes(busquedaHermano.value.toLowerCase()) ||
    hermano.apellidos.toLowerCase().includes(busquedaHermano.value.toLowerCase()) ||
    hermano.dni.includes(busquedaHermano.value)
  )
})

const currentTimePeriodLabel = computed(() => {
  const period = timePeriods.find(p => p.value === globalFilter.value.periodo)
  return period ? period.label : 'Mes'
})

// Calendario
const currentMonth = ref(new Date().getMonth())
const currentYear = ref(new Date().getFullYear())
const selectedDay = ref(null)

const currentMonthYear = computed(() => {
  const date = new Date(currentYear.value, currentMonth.value)
  return date.toLocaleDateString('es-ES', { month: 'long', year: 'numeric' })
})

// Métodos
const navigateTo = async (section) => {
  // Verificar permisos antes de navegar
  if (!canAccessSection(section)) {
    // Si no tiene acceso, redirigir a tesorería si es tesorero
    if (usuario123.value?.role?.name === 'Tesorero') {
      currentSection.value = 'tesoreria'
      await fetchTesoreria()
    } else {
      currentSection.value = section
    }
    return
  }
  
  currentSection.value = section
  
  // Cargar datos específicos cuando se navega a una sección
  switch (section) {
    case 'hermanos':
      await fetchHermanos()
      break
    case 'tesoreria':
      await fetchTesoreria(currentTimePeriod.value)
      break
    case 'documentos':
      await fetchDocumentos()
      break
    case 'eventos':
      await fetchEventos()
      break
    case 'reportes':
      await fetchReportes()
      break
  }
}

// Computed properties corregidas para el gráfico
const flujoCajaCorregido = computed(() => {
  const datos = flujoCaja.value || []
  
  // Si no hay datos, retornar array vacío
  if (datos.length === 0) {
    return Array(6).fill().map((_, index) => {
      const fecha = new Date()
      fecha.setMonth(fecha.getMonth() - (5 - index))
      return {
        mes: fecha.toLocaleDateString('es-ES', { month: 'short' }),
        ingresos: 0,
        egresos: 0,
        balance: 0
      }
    })
  }
  
  return datos
})

// Calcular el valor máximo para escalar las barras
const maxValorGrafico = computed(() => {
  const datos = flujoCajaCorregido.value
  if (datos.length === 0) return 1000 // Valor por defecto
  
  const maxIngresos = Math.max(...datos.map(mes => mes.ingresos || 0))
  const maxEgresos = Math.max(...datos.map(mes => mes.egresos || 0))
  const maxValor = Math.max(maxIngresos, maxEgresos)
  
  // Asegurar un mínimo y evitar división por cero
  return Math.max(maxValor, 1000)
})

// Función para calcular altura de barras corregida
const calcularAlturaBarra = (valor) => {
  if (!valor || valor === 0) return 5 // Altura mínima para barras con valor 0
  
  const maxValor = maxValorGrafico.value
  const alturaMaxima = 160 // Altura máxima en píxeles (ajustada de 180 a 160)
  
  // Calcular porcentaje con un mínimo del 5% para valores muy pequeños
  const porcentaje = Math.max((valor / maxValor) * 100, 5)
  
  return (porcentaje / 100) * alturaMaxima
}

// Función auxiliar para formato compacto de moneda CORREGIDA
const formatCurrencyCompact = (amount) => {
  if (!amount && amount !== 0) return 'S/. 0'
  
  const numAmount = Number(amount)
  if (isNaN(numAmount)) return 'S/. 0'
  
  if (numAmount >= 1000000) {
    return 'S/. ' + (numAmount / 1000000).toFixed(1) + 'M'
  } else if (numAmount >= 1000) {
    return 'S/. ' + (numAmount / 1000).toFixed(1) + 'K'
  } else if (numAmount === 0) {
    return 'S/. 0'
  }
  return 'S/. ' + numAmount.toString()
}

const executeAction = (actionId) => {
  console.log('Ejecutando acción:', actionId)
  // Aquí puedes agregar la lógica para cada acción
}

// Función para cambiar período globalmente
const changeTimePeriod = async (period) => {
  globalFilter.value.periodo = period
  currentTimePeriod.value = period
  
  // Aplicar filtro según la sección actual
  switch (currentSection.value) {
    case 'tesoreria':
      await fetchTesoreria(period)
      break
    case 'hermanos':
      await fetchHermanos({ periodo: period })
      break
    case 'documentos':
      await fetchDocumentos({ periodo: period })
      break
    case 'eventos':
      await fetchEventos({ periodo: period })
      break
    case 'reportes':
      await fetchReportes({ periodo: period })
      break
    default:
      await fetchDashboardGeneral()
  }
}

const buscarHermanos = () => {
  fetchHermanos({ 
    search: busquedaHermano.value,
    page: currentPage.value,
    limit: 10
  })
}

const cambiarPagina = (nuevaPagina) => {
  if (nuevaPagina >= 1 && nuevaPagina <= Math.ceil(pagination.value.total / pagination.value.limit)) {
    currentPage.value = nuevaPagina
    fetchHermanos({ 
      search: busquedaHermano.value,
      page: nuevaPagina,
      limit: 10
    })
  }
}

const changeMonth = (direction) => {
  if (direction === 1) {
    if (currentMonth.value === 11) {
      currentMonth.value = 0
      currentYear.value += 1
    } else {
      currentMonth.value += 1
    }
  } else {
    if (currentMonth.value === 0) {
      currentMonth.value = 11
      currentYear.value -= 1
    } else {
      currentMonth.value -= 1
    }
  }
}

const selectDay = (day) => {
  if (day.esMesActual) {
    selectedDay.value = day.dia
    // Aquí puedes agregar lógica para mostrar eventos del día seleccionado
  }
}

const formatCurrency = (amount) => {
  return new Intl.NumberFormat('es-PE', {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2
  }).format(amount)
}

const formatDiasRestantes = (dias) => {
  if (dias === 0) return 'Hoy'
  if (dias === 1) return 'Mañana'
  if (dias > 1) return `en ${dias} días`
  if (dias < 0) return 'Pasado'
  return 'Próximamente'
}

const generarReporte = () => {
  // Simular generación de reporte
  console.log('Generando reporte:', reporteConfig.value)
  alert(`Reporte ${getReportTypeName(reporteConfig.value.tipo)} generado exitosamente en formato ${reporteConfig.value.formato.toUpperCase()}`)
}

const generarReporteContrato = (reporte) => {
  console.log('Generando reporte del contrato:', reporte)
  alert(`Reporte "${reporte.nombre}" generado exitosamente`)
}

const getReportTypeName = (type) => {
  const types = {
    financiero: 'Financiero',
    hermanos: 'de Hermanos',
    eventos: 'de Eventos',
    documentos: 'de Documentos',
    inventario: 'de Inventario'
  }
  return types[type] || type
}

const getPeriodName = (period) => {
  const periods = {
    personalizado: 'Personalizado',
    dia: 'Hoy',
    semana: 'Esta semana',
    mes: 'Este mes',
    semestre: 'Este semestre',
    año: 'Este año'
  }
  return periods[period] || period
}

const getReportSummary = (type) => {
  const summaries = {
    financiero: 'Este reporte incluye todos los movimientos financieros, ingresos, egresos, balances y estados de cuenta del período seleccionado.',
    hermanos: 'Reporte detallado de la membresía, incluyendo estados, categorías, cuadrillas y estadísticas de crecimiento.',
    eventos: 'Resumen completo de eventos programados, asistencia, costos y participación de hermanos.',
    documentos: 'Estado de todos los documentos del sistema, incluyendo pendientes, aprobados y tiempos de procesamiento.',
    inventario: 'Inventario completo del patrimonio, movimientos de stock, valores y estado de los activos.'
  }
  return summaries[type] || 'Resumen del reporte seleccionado.'
}

// Clases para balance
const getBalanceClass = (balance) => {
  if (balance > 0) return 'text-green-600 font-semibold'
  if (balance < 0) return 'text-red-600 font-semibold'
  return 'text-gray-600'
}

const getBalanceText = (balance) => {
  if (balance > 0) return `+S/. ${formatCurrencyCompact(balance)}`
  if (balance < 0) return `-S/. ${formatCurrencyCompact(Math.abs(balance))}`
  return 'S/. 0'
}

// Función para obtener iconos SVG
const getIcon = (iconName) => {
  const icons = {
    dashboard: `<svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"/></svg>`,
    users: `<svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m13.5-9a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z"/></svg>`,
    currency: `<svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"/></svg>`,
    documents: `<svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/></svg>`,
    calendar: `<svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"/></svg>`,
    chart: `<svg fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"/></svg>`
  }
  return icons[iconName] || ''
}

// Cargar datos iniciales
onMounted(() => {
  cargarTodo()
  console.log('Usuario actual:', usuario123.value, usuario123.value?.role?.name)
  
  // Si el usuario es Tesorero, forzar navegación a tesorería
  if (usuario123.value?.role?.name === 'Tesorero') {
    currentSection.value = 'tesoreria'
    fetchTesoreria()
  }
})
</script>

<style scoped>
/* Estilos personalizados adicionales */
.smooth-transition {
  transition: all 0.3s ease-in-out;
}

.hover-lift:hover {
  transform: translateY(-2px);
}

/* Custom scrollbar para navegación */
.nav-scroll::-webkit-scrollbar {
  height: 4px;
}

.nav-scroll::-webkit-scrollbar-track {
  background: #f1f1f1;
  border-radius: 2px;
}

.nav-scroll::-webkit-scrollbar-thumb {
  background: #c1c1c1;
  border-radius: 2px;
}

.nav-scroll::-webkit-scrollbar-thumb:hover {
  background: #a1a1a1;
}

/* Estilos para el gráfico corregido */
.grafico-contenedor {
  min-height: 300px;
  position: relative;
}

.barra-grafico {
  min-height: 5px;
  max-height: 160px;
  transition: height 0.3s ease;
}

/* Prevenir desbordamientos en tooltips */
.tooltip-grafico {
  z-index: 50;
  pointer-events: none;
}

/* Asegurar que las barras no se salgan del contenedor */
.barra-contenedor {
  position: relative;
  height: 200px;
  overflow: visible;
}
</style>