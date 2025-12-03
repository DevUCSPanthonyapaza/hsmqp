<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-purple-100 to-indigo-100 p-4 sm:p-6 lg:p-8">
    <!-- Header Superior -->
    <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center mb-6">
      <div>
        <h1 class="text-2xl sm:text-3xl font-bold text-gray-800">Gestión de Egresos</h1>
        <p class="text-sm sm:text-base text-gray-600 mt-1">
          Administra los gastos y solicitudes de la hermandad
        </p>
      </div>
      <div class="flex flex-col sm:flex-row gap-2 mt-4 sm:mt-0 w-full sm:w-auto">
        <!-- Botón Refrescar -->
        <button
          @click="cargarEstadisticas"
          :disabled="loading"
          class="bg-gray-600 hover:bg-gray-700 text-white font-bold py-2 px-4 rounded-lg flex items-center justify-center w-full sm:w-auto transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
          title="Refrescar estadísticas"
        >
          <span class="mr-2" :class="{ 'animate-spin': loading }">🔄</span>
          Refrescar
        </button>
        
        <!-- Botón para Solicitud Rápida -->
        <NuxtLink 
          to="/egresos/solicitudes/crear"
          class="bg-orange-600 hover:bg-orange-700 text-white font-bold py-2 px-4 rounded-lg flex items-center justify-center w-full sm:w-auto transition-colors"
        >
          <span class="mr-2">📋</span>
          Nueva Solicitud
        </NuxtLink>
        
        <!-- Botón para Egreso Directo -->
        <NuxtLink 
          to="/egresos/crear"
          class="bg-purple-600 hover:bg-purple-700 text-white font-bold py-2 px-4 rounded-lg flex items-center justify-center w-full sm:w-auto transition-colors"
        >
          <span class="mr-2">➕</span>
          Nuevo Egreso
        </NuxtLink>
        
        <!-- Botón para Solicitudes Pendientes -->
        <NuxtLink 
          to="/ingresos/solicitudes"
          class="bg-blue-600 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded-lg flex items-center justify-center w-full sm:w-auto transition-colors"
        >
          <span class="mr-2">📝</span>
          Solicitudes
          <span v-if="stats.solicitudesPendientes > 0" 
                class="ml-2 bg-red-500 text-white text-xs rounded-full h-5 w-5 flex items-center justify-center">
            {{ stats.solicitudesPendientes }}
          </span>
        </NuxtLink>
      </div>
    </div>

    <!-- Tarjetas de Estadísticas Mejoradas -->
    <div v-if="loading" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
      <!-- Loading Skeletons -->
      <div v-for="i in 4" :key="i" class="bg-white p-4 rounded-lg shadow-sm border border-gray-200 animate-pulse">
        <div class="flex items-start justify-between">
          <div class="flex-1 space-y-3">
            <div class="flex items-center mb-2">
              <div class="p-2 rounded-full bg-gray-200 w-10 h-10"></div>
              <div class="ml-2 h-4 bg-gray-200 rounded w-32"></div>
            </div>
            <div class="h-8 bg-gray-200 rounded w-40"></div>
            <div class="h-3 bg-gray-200 rounded w-full"></div>
          </div>
        </div>
      </div>
    </div>

    <!-- Error State -->
    <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-lg p-6 mb-6">
      <div class="flex items-center justify-center text-center">
        <div>
          <svg class="w-12 h-12 text-red-500 mx-auto mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
          </svg>
          <h3 class="text-lg font-semibold text-red-900 mb-2">Error al cargar estadísticas</h3>
          <p class="text-sm text-red-700 mb-4">{{ error }}</p>
          <button 
            @click="cargarEstadisticas"
            class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors"
          >
            Reintentar
          </button>
        </div>
      </div>
    </div>

    <div v-else class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-6">
      <!-- Total Egresos Mes -->
      <div class="bg-white p-4 rounded-lg shadow-sm hover:shadow-md transition-shadow duration-200 border border-gray-200">
        <div class="flex items-start justify-between">
          <div class="flex-1">
            <div class="flex items-center mb-2">
              <div class="p-2 rounded-full bg-purple-100">
                <span class="text-sm text-purple-600">💰</span>
              </div>
              <span class="text-sm font-medium text-gray-600 ml-2">Total Egresos Mes</span>
            </div>
            <p class="text-2xl font-bold text-gray-800 mb-1">{{ stats.totalEgresosMes }}</p>
            <div class="flex items-center justify-between">
              <span class="text-xs text-gray-600">{{ stats.variacionMes > 0 ? '+' : '' }}{{ stats.variacionMes }}% vs mes anterior</span>
              <div class="flex items-center">
                <span class="mr-1" :class="stats.variacionMes >= 0 ? 'text-green-500' : 'text-red-500'">
                  {{ stats.variacionMes >= 0 ? '📈' : '📉' }}
                </span>
                <span class="text-xs font-medium" :class="stats.variacionMes >= 0 ? 'text-green-500' : 'text-red-500'">
                  {{ Math.abs(stats.variacionMes) }}%
                </span>
              </div>
            </div>
            <!-- Monedas adicionales -->
            <div class="mt-2 pt-2 border-t border-gray-100">
              <div class="flex justify-between text-xs">
                <span class="text-gray-500">USD:</span>
                <span class="font-medium text-gray-700">{{ stats.totalEgresosUSD }}</span>
              </div>
              <div class="flex justify-between text-xs mt-1">
                <span class="text-gray-500">EUR:</span>
                <span class="font-medium text-gray-700">{{ stats.totalEgresosEUR }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Pendientes de Pago -->
      <div class="bg-white p-4 rounded-lg shadow-sm hover:shadow-md transition-shadow duration-200 border border-gray-200">
        <div class="flex items-start justify-between">
          <div class="flex-1">
            <div class="flex items-center mb-2">
              <div class="p-2 rounded-full bg-yellow-100">
                <span class="text-sm text-yellow-600">⏰</span>
              </div>
              <span class="text-sm font-medium text-gray-600 ml-2">Pendientes de Pago</span>
            </div>
            <p class="text-2xl font-bold text-gray-800 mb-1">{{ stats.pendientesPago }}</p>
            <div class="flex items-center justify-between">
              <span class="text-xs text-gray-600">{{ stats.cantidadPendientes }} facturas</span>
            </div>
            <!-- Desglose por moneda -->
            <div class="mt-2 pt-2 border-t border-gray-100">
              <div class="flex justify-between text-xs">
                <span class="text-gray-500">USD:</span>
                <span class="font-medium text-gray-700">{{ stats.pendientesUSD }}</span>
              </div>
              <div class="flex justify-between text-xs mt-1">
                <span class="text-gray-500">EUR:</span>
                <span class="font-medium text-gray-700">{{ stats.pendientesEUR }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Solicitudes Pendientes -->
      <div class="bg-white p-4 rounded-lg shadow-sm hover:shadow-md transition-shadow duration-200 border border-gray-200">
        <div class="flex items-start justify-between">
          <div class="flex-1">
            <div class="flex items-center mb-2">
              <div class="p-2 rounded-full bg-orange-100">
                <span class="text-sm text-orange-600">📋</span>
              </div>
              <span class="text-sm font-medium text-gray-600 ml-2">Solicitudes Pendientes</span>
            </div>
            <p class="text-2xl font-bold text-gray-800 mb-1">{{ stats.solicitudesPendientes }}</p>
            <div class="flex items-center justify-between">
              <span class="text-xs text-gray-600">Esperando aprobación</span>
            </div>
          </div>
        </div>
      </div>

      <!-- Presupuesto Restante -->
      <div class="bg-white p-4 rounded-lg shadow-sm hover:shadow-md transition-shadow duration-200 border border-gray-200">
        <div class="flex items-start justify-between">
          <div class="flex-1">
            <div class="flex items-center mb-2">
              <div class="p-2 rounded-full bg-green-100">
                <span class="text-sm text-green-600">💵</span>
              </div>
              <span class="text-sm font-medium text-gray-600 ml-2">Presupuesto Restante</span>
            </div>
            <p class="text-2xl font-bold text-gray-800 mb-1">{{ stats.presupuestoRestante }}</p>
            <div class="flex items-center justify-between">
              <span class="text-xs text-gray-600">{{ stats.porcentajePresupuesto }}% del total</span>
              <div class="flex items-center">
                <span class="mr-1" :class="stats.porcentajePresupuesto > 80 ? 'text-red-500' : 'text-green-500'">
                  {{ stats.porcentajePresupuesto > 80 ? '📉' : '📈' }}
                </span>
                <span class="text-xs font-medium" :class="stats.porcentajePresupuesto > 80 ? 'text-red-500' : 'text-green-500'">
                  {{ stats.porcentajePresupuesto > 80 ? '10' : '5' }}%
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Distribución por Tipo de Gasto -->
    <div class="bg-white p-4 rounded-lg shadow-sm mb-6 border border-gray-200">
      <h3 class="text-lg font-semibold text-gray-800 mb-4 flex items-center">
        <span class="mr-2 text-blue-500">📊</span>
        Tipos de Gastos
      </h3>
      
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div 
          v-for="(gasto, index) in tiposGastos" 
          :key="index"
          class="flex justify-between items-center p-3 rounded-lg border border-gray-200 hover:border-purple-300 hover:bg-purple-50 transition-all duration-200"
        >
          <div class="flex items-center">
            <div class="w-3 h-3 rounded-full mr-3" :class="gasto.color"></div>
            <div>
              <span class="text-sm font-medium text-gray-800 block">{{ gasto.nombre }}</span>
              <span class="text-xs text-gray-600">{{ gasto.porcentaje }}%</span>
            </div>
          </div>
          <div class="text-right">
            <span class="text-sm font-bold text-gray-800 block">{{ gasto.monto }}</span>
            <span class="text-xs text-gray-600">{{ gasto.cantidad }} egresos</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Filtros y Controles -->
    <div class="bg-white p-4 rounded-lg shadow-sm mb-6 border border-gray-200">
      <div class="flex flex-col sm:flex-row justify-between items-start sm:items-center">
        <!-- Botones de Periodo -->
        <div class="flex items-center space-x-2 mb-4 sm:mb-0 overflow-x-auto pb-2">
          <button
            v-for="periodo in periodos"
            :key="periodo"
            @click="setPeriodo(periodo)"
            :class="[
              'py-2 px-4 rounded-full text-sm font-semibold flex-shrink-0 transition-colors',
              filtroPeriodo === periodo
                ? 'bg-purple-600 text-white shadow-sm'
                : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
            ]"
          >
            {{ periodo }}
          </button>
        </div>
        
        <!-- Buscador y Botones -->
        <div class="flex flex-col sm:flex-row items-start sm:items-center space-y-2 sm:space-y-0 sm:space-x-2 w-full sm:w-auto">
          <div class="relative w-full sm:w-64">
            <span class="absolute left-3 top-1/2 -translate-y-1/2 text-gray-400 text-sm">🔍</span>
            <input
              v-model="filtros.proveedor"
              @input="aplicarFiltros"
              class="w-full pl-10 pr-4 py-2 bg-gray-100 border-transparent rounded-lg focus:ring-2 focus:ring-purple-600 focus:border-purple-600 text-sm transition-colors"
              placeholder="Buscar proveedor..."
              type="text"
            />
          </div>
          <button
            @click="mostrarFiltrosAvanzados = !mostrarFiltrosAvanzados"
            class="bg-gray-100 text-gray-700 font-semibold py-2 px-4 rounded-lg flex items-center justify-center w-full sm:w-auto hover:bg-gray-200 transition-colors"
          >
            <span class="mr-2 text-sm">⚙️</span>
            Filtros
          </button>
          <!-- Botón Exportar Mejorado -->
          <button
            @click="mostrarModalExportar = true"
            class="bg-green-600 hover:bg-green-700 text-white font-semibold py-2 px-4 rounded-lg flex items-center justify-center w-full sm:w-auto transition-colors"
          >
            <span class="mr-2 text-sm">📥</span>
            Exportar
          </button>
        </div>
      </div>
      
      <!-- Filtros Avanzados -->
      <div v-if="mostrarFiltrosAvanzados" class="mt-4 pt-4 border-t border-gray-200">
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 mb-4">
          <!-- Fecha -->
          <div class="space-y-2">
            <label class="text-xs font-medium text-gray-600 block">FECHA</label>
            <div class="flex flex-col sm:flex-row gap-2">
              <div class="flex-1 space-y-1">
                <span class="text-xs text-gray-600 block">Desde</span>
                <input
                  type="date"
                  v-model="filtros.fechaInicio"
                  @change="aplicarFiltros"
                  class="w-full px-2 py-1.5 border border-gray-300 rounded text-xs focus:outline-none focus:ring-1 focus:ring-purple-600 focus:border-purple-600 bg-white transition-colors"
                />
              </div>
              <div class="flex-1 space-y-1">
                <span class="text-xs text-gray-600 block">Hasta</span>
                <input
                  type="date"
                  v-model="filtros.fechaFin"
                  @change="aplicarFiltros"
                  class="w-full px-2 py-1.5 border border-gray-300 rounded text-xs focus:outline-none focus:ring-1 focus:ring-purple-600 focus:border-purple-600 bg-white transition-colors"
                />
              </div>
            </div>
          </div>

          <!-- Documento -->
          <div class="space-y-2">
            <label class="text-xs font-medium text-gray-600 block">DOCUMENTO</label>
            <div class="flex flex-col sm:flex-row gap-2">
              <div class="flex-1 space-y-1">
                <span class="text-xs text-gray-600 block">Serie</span>
                <input
                  type="text"
                  v-model="filtros.serie"
                  @input="aplicarFiltros"
                  placeholder="Serie..."
                  class="w-full px-2 py-1.5 border border-gray-300 rounded text-xs focus:outline-none focus:ring-1 focus:ring-purple-600 focus:border-purple-600 bg-white transition-colors"
                />
              </div>
              <div class="flex-1 space-y-1">
                <span class="text-xs text-gray-600 block">Número</span>
                <input
                  type="text"
                  v-model="filtros.numero"
                  @input="aplicarFiltros"
                  placeholder="Número..."
                  class="w-full px-2 py-1.5 border border-gray-300 rounded text-xs focus:outline-none focus:ring-1 focus:ring-purple-600 focus:border-purple-600 bg-white transition-colors"
                />
              </div>
            </div>
          </div>

          <!-- Moneda -->
          <div class="space-y-2">
            <label class="text-xs font-medium text-gray-600 block">MONEDA</label>
            <select
              v-model="filtros.moneda"
              @change="aplicarFiltros"
              class="w-full px-2 py-1.5 border border-gray-300 rounded text-xs focus:outline-none focus:ring-1 focus:ring-purple-600 focus:border-purple-600 bg-white transition-colors"
            >
              <option value="todas">Todas las monedas</option>
              <option value="PEN">Soles (PEN)</option>
              <option value="USD">Dólares (USD)</option>
              <option value="EUR">Euros (EUR)</option>
            </select>
          </div>
          
          <!-- Estado -->
          <div class="space-y-2">
            <label class="text-xs font-medium text-gray-600 block">ESTADO</label>
            <select
              v-model="filtros.estado"
              @change="aplicarFiltros"
              class="w-full px-2 py-1.5 border border-gray-300 rounded text-xs focus:outline-none focus:ring-1 focus:ring-purple-600 focus:border-purple-600 bg-white transition-colors"
            >
              <option value="todos">Todos</option>
              <option value="pagado">Pagado</option>
              <option value="pendiente">Pendiente</option>
              <option value="aprobado">Aprobado</option>
              <option value="rechazado">Rechazado</option>
              <option value="vencido">Vencido</option>
            </select>
          </div>
        </div>
        
        <!-- Categorías -->
        <div class="flex flex-col sm:flex-row sm:items-start gap-4 pt-2">
          <span class="text-xs font-medium text-gray-600 min-w-[90px] pt-1">CATEGORÍA:</span>
          <div class="flex flex-wrap gap-2">
            <button
              v-for="categoria in categoriasPrincipales"
              :key="categoria.id"
              @click="toggleCategoria(categoria.id)"
              :class="[
                'px-3 py-1.5 text-xs rounded-md transition-colors flex-shrink-0 border',
                categoriasSeleccionadas.includes(categoria.id)
                  ? 'bg-purple-600 text-white border-purple-600 shadow-sm'
                  : 'bg-white text-gray-700 border-gray-300 hover:bg-gray-50'
              ]"
            >
              {{ categoria.nombre }}
            </button>
            <button
              @click="mostrarTodasCategorias = true"
              class="px-3 py-1.5 text-xs rounded-md bg-gray-100 text-gray-700 hover:bg-gray-200 transition-colors flex-shrink-0 border border-gray-300"
            >
              <span class="mr-1">➕</span>
              Más categorías
            </button>
          </div>
        </div>
        
        <!-- Botón Aplicar -->
        <div class="mt-4 flex justify-end">
          <button
            @click="aplicarFiltros"
            class="bg-purple-600 hover:bg-purple-700 text-white px-4 py-2 rounded-md text-xs font-medium transition-colors shadow-sm hover:shadow-md flex items-center gap-1"
          >
            <span class="mr-1">✅</span>
            Aplicar Filtros
          </button>
        </div>
      </div>
    </div>

    <!-- Tabla de Egresos -->
    <div class="bg-white rounded-lg shadow-sm overflow-hidden border border-gray-200">
      <div class="overflow-x-auto">
        <table class="w-full">
          <thead class="bg-gray-50 border-b border-gray-200">
            <tr>
              <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Documento</th>
              <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Proveedor</th>
              <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Fecha</th>
              <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Vencimiento</th>
              <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Total</th>
              <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Estado</th>
              <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Saldo</th>
              <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Acciones</th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr 
              v-for="egreso in egresosFiltrados" 
              :key="egreso.id"
              class="hover:bg-gray-50 transition-colors"
            >
              <td class="px-4 py-3 whitespace-nowrap">
                <div class="text-sm font-medium text-gray-900">{{ egreso.documento }}</div>
                <div class="text-xs text-gray-500">{{ egreso.tipo_documento }}</div>
                <div class="text-xs text-gray-400">{{ egreso.categoria }}</div>
              </td>
              <td class="px-4 py-3">
                <div class="text-sm text-gray-900">{{ egreso.proveedor }}</div>
              </td>
              <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-500">
                {{ formatFecha(egreso.fecha) }}
              </td>
              <td class="px-4 py-3 whitespace-nowrap text-sm text-gray-500">
                {{ formatFecha(egreso.fecha_vencimiento) }}
              </td>
              <td class="px-4 py-3 whitespace-nowrap">
                <div class="text-sm font-medium text-gray-900">
                  {{ formatMoneda(egreso.total, egreso.moneda) }}
                </div>
              </td>
              <td class="px-4 py-3 whitespace-nowrap">
                <span 
                  :class="getEstadoClasses(egreso.estado)"
                  class="px-2 py-1 text-xs font-medium rounded-full"
                >
                  {{ getEstadoTexto(egreso.estado) }}
                </span>
              </td>
              <td class="px-4 py-3 whitespace-nowrap text-sm font-medium">
                {{ formatMoneda(egreso.saldo, egreso.moneda) }}
              </td>
              <td class="px-4 py-3 whitespace-nowrap text-sm font-medium">
                <div class="flex items-center space-x-2">
                  <button 
                    @click="verDetalleEgreso(egreso.id)"
                    class="text-blue-600 hover:text-blue-900 transition-colors"
                    title="Ver detalle"
                  >
                    👁️
                  </button>

                  <button 
                    v-if="egreso.estado === 'pendiente'"
                    @click="pagarEgreso(egreso.id)"
                    class="text-purple-600 hover:text-purple-900 transition-colors"
                    title="Pagar"
                  >
                    💳
                  </button>
                  
                  <!-- Botón de eliminar/anular -->
                  <button 
                    v-if="egreso.estado !== 'anulado' && esAdmin"
                    @click="eliminarEgreso(egreso.id, false)"
                    class="text-red-600 hover:text-red-900 transition-colors"
                    title="Anular egreso"
                  >
                    🗑️
                  </button>
                  
                  <!-- Botón de restaurar para egresos anulados -->
                  <button 
                    v-if="egreso.estado === 'anulado'"
                    @click="restaurarEgreso(egreso.id)"
                    class="text-green-600 hover:text-green-900 transition-colors"
                    title="Restaurar egreso"
                  >
                    🔄
                  </button>
                  
                  <!-- Eliminación física (solo para administradores o casos específicos) -->
                  <button 
                    v-if="egreso.estado === 'anulado'"
                    @click="eliminarEgreso(egreso.id, true)"
                    class="text-red-800 hover:text-red-900 transition-colors"
                    title="Eliminar permanentemente"
                  >
                    ⚡
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <!-- Paginación -->
    <div class="flex flex-col sm:flex-row justify-between items-center mt-4">
      <span class="text-sm text-gray-600 mb-2 sm:mb-0">
        Mostrando <span class="font-semibold text-gray-800">{{ paginacion.inicio }}</span>-<span class="font-semibold text-gray-800">{{ paginacion.fin }}</span> de <span class="font-semibold text-gray-800">{{ paginacion.total }}</span>
      </span>
      <div class="inline-flex items-center space-x-1">
        <button 
          @click="paginaAnterior"
          :disabled="paginacion.paginaActual === 1 || loading"
          class="p-2 rounded-md hover:bg-gray-100 disabled:opacity-50 transition-colors"
        >
          <span>◀</span>
        </button>
        <button 
          v-for="pagina in paginasVisibles"
          :key="pagina"
          @click="irAPagina(pagina)"
          :class="[
            'px-4 py-2 text-sm rounded-md transition-colors',
            paginacion.paginaActual === pagina
              ? 'bg-purple-600 text-white shadow-sm'
              : 'hover:bg-gray-100'
          ]"
        >
          {{ pagina }}
        </button>
        <span v-if="paginacion.totalPaginas > 5 && paginacion.paginaActual < paginacion.totalPaginas - 2" 
              class="px-4 py-2 text-sm">...</span>
        <button 
          v-if="paginacion.totalPaginas > 5 && paginacion.paginaActual < paginacion.totalPaginas - 2"
          @click="irAPagina(paginacion.totalPaginas)"
          :class="[
            'px-4 py-2 text-sm rounded-md transition-colors',
            paginacion.paginaActual === paginacion.totalPaginas
              ? 'bg-purple-600 text-white shadow-sm'
              : 'hover:bg-gray-100'
          ]"
        >
          {{ paginacion.totalPaginas }}
        </button>
        <button 
          @click="paginaSiguiente"
          :disabled="paginacion.paginaActual === paginacion.totalPaginas || loading"
          class="p-2 rounded-md hover:bg-gray-100 disabled:opacity-50 transition-colors"
        >
          <span>▶</span>
        </button>
      </div>
    </div>
    <!-- Modal de Exportación -->
    <div v-if="mostrarModalExportar" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-lg shadow-xl max-w-md w-full">
        <!-- Header -->
        <div class="flex items-center justify-between p-6 border-b border-gray-200">
          <h3 class="text-lg font-semibold text-gray-800">Exportar Reporte</h3>
          <button 
            @click="mostrarModalExportar = false"
            class="text-gray-400 hover:text-gray-600 transition-colors"
          >
            <span class="text-xl">×</span>
          </button>
        </div>
        
        <!-- Body -->
        <div class="p-6 space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Formato de exportación
            </label>
            <select
              v-model="formatoExportacion"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500 bg-white transition-colors"
            >
              <option value="excel">Excel (.xlsx)</option>
              <option value="pdf">PDF (.pdf)</option>
              <option value="csv">CSV (.csv)</option>
            </select>
          </div>
          
          <div class="bg-blue-50 border border-blue-200 rounded-lg p-3">
            <div class="flex items-start">
              <span class="text-blue-500 mr-2">ℹ️</span>
              <div class="text-sm text-blue-700">
                <p class="font-medium">Información a exportar:</p>
                <ul class="mt-1 list-disc list-inside space-y-1">
                  <li>{{ egresosFiltrados.length }} registros filtrados</li>
                  <li>Datos completos de egresos</li>
                  <li>Filtros aplicados actualmente</li>
                </ul>
              </div>
            </div>
          </div>
        </div>
        
        <!-- Footer -->
        <div class="flex justify-end space-x-3 p-6 border-t border-gray-200">
          <button
            @click="mostrarModalExportar = false"
            class="px-4 py-2 text-sm font-medium text-gray-700 bg-white border border-gray-300 rounded-lg hover:bg-gray-50 transition-colors"
          >
            Cancelar
          </button>
          <button
            @click="confirmarExportacion"
            class="px-4 py-2 text-sm font-medium text-white bg-green-600 rounded-lg hover:bg-green-700 transition-colors flex items-center"
          >
            <span class="mr-2">📥</span>
            Exportar {{ formatoExportacion.toUpperCase() }}
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, computed, onMounted, watch } from 'vue'

// Types
interface Egreso {
  id: number
  documento: string
  serie: string
  numero: string
  tipo_documento: string
  proveedor: string
  fecha: string
  fecha_vencimiento: string
  total: number
  moneda: string
  estado: string
  saldo: number
  tipo_gasto: string
  categoria: string
}

interface Stats {
  totalEgresosMes: string
  totalEgresosUSD: string
  totalEgresosEUR: string
  variacionMes: number
  pendientesPago: string
  pendientesUSD: string
  pendientesEUR: string
  cantidadPendientes: number
  solicitudesPendientes: number
  presupuestoRestante: string
  porcentajePresupuesto: number
}

interface Filtros {
  fechaInicio: string
  fechaFin: string
  proveedor: string
  serie: string
  numero: string
  moneda: string
  estado: string
}

interface Paginacion {
  paginaActual: number
  totalPaginas: number
  total: number
  inicio: number
  fin: number
}

const {user: usuarioActual, hasRole} = useAuth()
const esAdmin = computed(() => hasRole('Superadministrador') || hasRole('CONTADOR'))


// Estado
const mostrarTodasCategorias = ref(false)
const mostrarFiltrosAvanzados = ref(false)
const mostrarModalExportar = ref(false)
const formatoExportacion = ref('excel')
const egresos = ref<Egreso[]>([])
const filtroPeriodo = ref('MES')
const loading = ref(true)
const error = ref<string | null>(null)

// Stats iniciales
const stats = ref<Stats>({
  totalEgresosMes: 'S/ 0.00',
  totalEgresosUSD: '$ 0.00',
  totalEgresosEUR: '€ 0.00',
  variacionMes: 0,
  pendientesPago: 'S/ 0.00',
  pendientesUSD: '$ 0.00',
  pendientesEUR: '€ 0.00',
  cantidadPendientes: 0,
  solicitudesPendientes: 0,
  presupuestoRestante: 'S/ 0.00',
  porcentajePresupuesto: 0
})

// Filtros
const filtros = ref<Filtros>({
  fechaInicio: '',
  fechaFin: '',
  proveedor: '',
  serie: '',
  numero: '',
  moneda: 'todas',
  estado: 'todos'
})

// Paginación - Mostrar 10 registros por página
const paginacion = ref<Paginacion>({
  paginaActual: 1,
  totalPaginas: 10,
  total: 100,
  inicio: 1,
  fin: 10
})

// Datos
const periodos = ['DÍA', 'SEMANA', 'MES', 'TRIMESTRE', 'AÑO']

const tiposGastos = ref([
  { nombre: 'Corriente', monto: 'S/ 0', porcentaje: 0, color: 'bg-blue-500', cantidad: 0 },
  { nombre: 'Capital', monto: 'S/ 0', porcentaje: 0, color: 'bg-green-500', cantidad: 0 },
  { nombre: 'Extraordinario', monto: 'S/ 0', porcentaje: 0, color: 'bg-yellow-500', cantidad: 0 },
  { nombre: 'Festividades', monto: 'S/ 0', porcentaje: 0, color: 'bg-pink-500', cantidad: 0 },
  { nombre: 'Formación', monto: 'S/ 0', porcentaje: 0, color: 'bg-purple-500', cantidad: 0 },
  { nombre: 'Comunicación', monto: 'S/ 0', porcentaje: 0, color: 'bg-red-500', cantidad: 0 }
])

const categoriasPrincipales = ref([
  { id: 'Corriente', nombre: 'Corriente' },
  { id: 'Capital', nombre: 'Capital' },
  { id: 'Extraordinario', nombre: 'Extraordinario' },
  { id: 'Festividades', nombre: 'Festividades' },
  { id: 'Formación', nombre: 'Formación' },
  { id: 'Comunicación', nombre: 'Comunicación' }
])

const categoriasSeleccionadas = ref<string[]>(['Corriente', 'Capital', 'Festividades','Extraordinario', 'Formación', 'Comunicación'])

// Computed
const egresosFiltrados = computed(() => {
  return egresos.value
})

const paginasVisibles = computed(() => {
  const total = paginacion.value.totalPaginas
  const actual = paginacion.value.paginaActual
  
  if (total <= 5) {
    return Array.from({ length: total }, (_, i) => i + 1)
  }
  
  if (actual <= 3) {
    return [1, 2, 3, 4, 5]
  }
  
  if (actual >= total - 2) {
    return [total - 4, total - 3, total - 2, total - 1, total]
  }
  
  return [actual - 2, actual - 1, actual, actual + 1, actual + 2]
})

// Métodos
const setPeriodo = (periodo: string) => {
  filtroPeriodo.value = periodo
  const today = new Date()
  let startDate = new Date()
  const endDate = new Date()

  switch (periodo) {
    case 'DÍA':
      startDate = today
      break
    case 'SEMANA':
      startDate.setDate(today.getDate() - today.getDay())
      break
    case 'MES':
      startDate = new Date(today.getFullYear(), today.getMonth(), 1)
      break
    case 'TRIMESTRE':
      startDate = new Date(today.getFullYear(), today.getMonth() - 2, 1)
      break
    case 'AÑO':
      startDate = new Date(today.getFullYear(), 0, 1)
      break
  }
  
  const fechaInicio = startDate.toISOString().split('T')[0]
  const fechaFin = endDate.toISOString().split('T')[0]
  
  if (fechaInicio && fechaFin) {
    filtros.value.fechaInicio = fechaInicio
    filtros.value.fechaFin = fechaFin
  }
  
  // Aplicar filtros automáticamente al cambiar período
  aplicarFiltros()
}

const toggleCategoria = (categoriaId: string) => {
  const index = categoriasSeleccionadas.value.indexOf(categoriaId)
  if (index > -1) {
    categoriasSeleccionadas.value.splice(index, 1)
  } else {
    categoriasSeleccionadas.value.push(categoriaId)
  }
  aplicarFiltros()
}

const aplicarFiltros = async () => {
  paginacion.value.paginaActual = 1
  
  // Preparar parámetros para ambas llamadas
  const params: any = {
    page: paginacion.value.paginaActual.toString(),
    limit: '10'
  }

  // Solo agregar filtros si tienen valor
  if (filtros.value.fechaInicio) params.fechaInicio = filtros.value.fechaInicio
  if (filtros.value.fechaFin) params.fechaFin = filtros.value.fechaFin
  if (filtros.value.proveedor) params.proveedor = filtros.value.proveedor
  if (filtros.value.serie) params.serie = filtros.value.serie
  if (filtros.value.numero) params.numero = filtros.value.numero
  if (filtros.value.moneda !== 'todas') params.moneda = filtros.value.moneda
  if (filtros.value.estado !== 'todos') params.estado = filtros.value.estado

  // Agregar categorías seleccionadas
  if (categoriasSeleccionadas.value.length > 0) {
    params.categorias = categoriasSeleccionadas.value
  }

  await cargarEgresos(1, params)
  await cargarEstadisticas(params)
}

const formatFecha = (fecha: string) => {
  return new Date(fecha).toLocaleDateString('es-ES')
}

const formatMoneda = (monto: number, moneda: string) => {
  const formatter = new Intl.NumberFormat('es-PE', {
    style: 'currency',
    currency: moneda,
    minimumFractionDigits: 2
  })
  return formatter.format(monto)
}

const getEstadoClasses = (estado: string) => {
  const classes = {
    pendiente: 'bg-yellow-100 text-yellow-800',
    pagado: 'bg-green-100 text-green-800',
    aprobado: 'bg-blue-100 text-blue-800',
    rechazado: 'bg-red-100 text-red-800',
    vencido: 'bg-gray-100 text-gray-800',
    anulado: 'bg-gray-300 text-gray-600 line-through'
  }
  return classes[estado as keyof typeof classes] || 'bg-gray-100 text-gray-800'
}

const getEstadoTexto = (estado: string) => {
  const textos = {
    pendiente: 'Pendiente',
    pagado: 'Pagado',
    aprobado: 'Aprobado',
    rechazado: 'Rechazado',
    vencido: 'Vencido',
    anulado: 'Anulado'
  }
  return textos[estado as keyof typeof textos] || estado
}

const cargarEgresos = async (pagina: number = paginacion.value.paginaActual, customParams: any = {}) => {
  try {
    loading.value = true
    error.value = null
    
    console.log('🔄 Cargando egresos...', { pagina, customParams })

    const queryParams: any = {
      page: pagina.toString(),
      limit: '10',
      ...customParams
    }

    console.log('📤 Parámetros de consulta:', queryParams)

    const response: any = await $fetch('/api/egresos', {
      query: queryParams,
      timeout: 30000
    })
    
    if (response.success) {
      console.log('✅ Egresos cargados:', response.data.egresos.length)
      egresos.value = response.data.egresos
      
      // Actualizar paginación con datos del backend
      paginacion.value = {
        paginaActual: response.data.pagination.page,
        totalPaginas: response.data.pagination.pages,
        total: response.data.pagination.total,
        inicio: (response.data.pagination.page - 1) * response.data.pagination.limit + 1,
        fin: Math.min(response.data.pagination.page * response.data.pagination.limit, response.data.pagination.total)
      }
      
      console.log('📄 Estado de paginación:', paginacion.value)
    } else {
      throw new Error(response.message || 'Error en la respuesta del servidor')
    }

  } catch (err: any) {
    console.error('❌ Error al cargar egresos:', err)
    error.value = err.data?.message || err.message || 'Error al cargar los egresos'
  } finally {
    loading.value = false
  }
}

// Corrige la función cargarEstadisticas para que acepte parámetros
const cargarEstadisticas = async (customParams: any = {}) => {
  try {
    loading.value = true
    error.value = null
    
    const response: any = await $fetch('/api/egresos/stats', {
      query: customParams
    })
    
    if (!response.success) {
      throw new Error(response.message || 'Error en la respuesta del servidor')
    }
    
    const data = response.data
    console.log('✅ Estadísticas cargadas:', data)
    // Formatear montos
    const formatMoneda = (monto: number, moneda: string) => {
      const formatter = new Intl.NumberFormat('es-PE', {
        style: 'currency',
        currency: moneda,
        minimumFractionDigits: 2
      })
      return formatter.format(monto)
    }

    // Actualizar stats
    stats.value = {
      totalEgresosMes: formatMoneda(data.totales.totalSoles, 'PEN'),
      totalEgresosUSD: formatMoneda(data.totales.totalDolares, 'USD'),
      totalEgresosEUR: formatMoneda(data.totales.totalEuros, 'EUR'),
      variacionMes: data.ultimoMes.variacionPorcentaje,
      pendientesPago: formatMoneda(data.pendientes.monto, 'PEN'),
      pendientesUSD: formatMoneda(data.pendientes.montoDolares, 'USD'),
      pendientesEUR: formatMoneda(data.pendientes.montoEuros, 'EUR'),
      cantidadPendientes: data.pendientes.facturas,
      solicitudesPendientes: data.solicitudes.pendientes,
      presupuestoRestante: formatMoneda(data.presupuesto.restante, 'PEN'),
      porcentajePresupuesto: data.presupuesto.porcentaje
    }
    
    // Actualizar tipos de gastos
    if (data.tiposGastos && data.tiposGastos.length > 0) {
      const colores = ['bg-blue-500', 'bg-green-500', 'bg-yellow-500', 'bg-purple-500', 'bg-red-500', 'bg-pink-500']
      
      tiposGastos.value = data.tiposGastos.map((tipo: any, index: number) => ({
        nombre: tipo.tipo_gasto,
        monto: formatMoneda(tipo.monto, 'PEN'),
        porcentaje: tipo.porcentaje,
        color: colores[index] || 'bg-gray-500',
        cantidad: tipo.cantidad
      }))
    }
    
  } catch (err: any) {
    console.error('Error al cargar estadísticas:', err)
    error.value = err.data?.message || err.message || 'Error al cargar estadísticas'
    
    // Valores por defecto en caso de error
    stats.value = {
      totalEgresosMes: 'S/ 0.00',
      totalEgresosUSD: '$ 0.00',
      totalEgresosEUR: '€ 0.00',
      variacionMes: 0,
      pendientesPago: 'S/ 0.00',
      pendientesUSD: '$ 0.00',
      pendientesEUR: '€ 0.00',
      cantidadPendientes: 0,
      solicitudesPendientes: 0,
      presupuestoRestante: 'S/ 0.00',
      porcentajePresupuesto: 0
    }
  } finally {
    loading.value = false
  }
}

const verDetalleEgreso = (id: number) => {
  console.log('Ver detalle del egreso:', id)
  navigateTo(`/egresos/${id}`)
}

const editarEgreso = (id: number) => {
  console.log('Editar egreso:', id)
  navigateTo(`/egresos/${id}`)
}

const pagarEgreso = (id: number) => {
  console.log('Pagar egreso:', id)
  // Lógica de pago
}

const eliminarEgreso = async (id: number, eliminacionFisica: boolean = false) => {
  try {
    const mensajeConfirmacion = eliminacionFisica 
      ? '¿Estás seguro de que deseas eliminar PERMANENTEMENTE este egreso? Esta acción NO se puede deshacer.'
      : '¿Estás seguro de que deseas anular este egreso? Podrás restaurarlo más tarde si es necesario.';
    
    const confirmar = confirm(mensajeConfirmacion);
    
    if (!confirmar) {
      return;
    }

    console.log(`🗑️ ${eliminacionFisica ? 'Eliminando' : 'Anulando'} egreso:`, id);

    const response: any = await $fetch(`/api/egresos/${id}${eliminacionFisica ? '?tipo=fisica' : ''}`, {
      method: 'DELETE'
    });

    if (response.success) {
      const mensajeExito = eliminacionFisica 
        ? 'Egreso eliminado permanentemente'
        : 'Egreso anulado exitosamente';
      
      mostrarNotificacion('success', mensajeExito);
      
      // Recargar los datos
      await cargarEgresos(paginacion.value.paginaActual);
      await cargarEstadisticas();
    } else {
      throw new Error(response.message || `Error al ${eliminacionFisica ? 'eliminar' : 'anular'} el egreso`);
    }

  } catch (err: any) {
    console.error('❌ Error al procesar egreso:', err);
    const mensajeError = err.data?.message || err.message || 'Error al procesar el egreso';
    mostrarNotificacion('error', mensajeError);
  }
}

// Función para restaurar egresos anulados
const restaurarEgreso = async (id: number) => {
  try {
    const confirmar = confirm('¿Estás seguro de que deseas restaurar este egreso?');
    
    if (!confirmar) {
      return;
    }

    console.log('🔄 Restaurando egreso:', id);

    const response: any = await $fetch(`/api/egresos/${id}/restore`, {
      method: 'POST'
    });

    if (response.success) {
      mostrarNotificacion('success', response.message || 'Egreso restaurado exitosamente');
      
      // Recargar los datos
      await cargarEgresos(paginacion.value.paginaActual);
      await cargarEstadisticas();
    } else {
      throw new Error(response.message || 'Error al restaurar el egreso');
    }

  } catch (err: any) {
    console.error('❌ Error al restaurar egreso:', err);
    const mensajeError = err.data?.message || err.message || 'Error al restaurar el egreso';
    mostrarNotificacion('error', mensajeError);
  }
}

const confirmarExportacion = () => {
  mostrarModalExportar.value = false
  
  switch (formatoExportacion.value) {
    case 'excel':
      exportarExcel()
      break
    case 'pdf':
      exportarPDF()
      break
    case 'csv':
      exportarCSV()
      break
  }
}

const exportarExcel = async () => {
  try {
    console.log('📊 Exportando a Excel...', {
      registros: egresosFiltrados.value.length,
      formato: 'xlsx'
    })

    // Importación dinámica para reducir el bundle size
    const XLSX = await import('xlsx')
    
    // Preparar datos
    const datos = egresosFiltrados.value.map(egreso => ({
      'Documento': egreso.documento,
      'Serie': egreso.serie,
      'Número': egreso.numero,
      'Tipo Documento': egreso.tipo_documento,
      'Proveedor': egreso.proveedor,
      'Fecha': formatFecha(egreso.fecha),
      'Vencimiento': formatFecha(egreso.fecha_vencimiento),
      'Total': egreso.total,
      'Moneda': egreso.moneda,
      'Estado': getEstadoTexto(egreso.estado),
      'Saldo': egreso.saldo,
      'Tipo Gasto': egreso.tipo_gasto,
      'Categoría': egreso.categoria
    }))
    
    // Crear workbook y worksheet
    const wb = XLSX.utils.book_new()
    const ws = XLSX.utils.json_to_sheet(datos)
    
    // Ajustar anchos de columnas
    const colWidths = [
      { wch: 15 }, // Documento
      { wch: 8 },  // Serie
      { wch: 10 }, // Número
      { wch: 12 }, // Tipo Documento
      { wch: 25 }, // Proveedor
      { wch: 12 }, // Fecha
      { wch: 12 }, // Vencimiento
      { wch: 12 }, // Total
      { wch: 8 },  // Moneda
      { wch: 12 }, // Estado
      { wch: 12 }, // Saldo
      { wch: 15 }, // Tipo Gasto
      { wch: 15 }  // Categoría
    ]
    ws['!cols'] = colWidths
    
    // Agregar worksheet al workbook
    XLSX.utils.book_append_sheet(wb, ws, 'Egresos')
    
    // Agregar hoja de resumen
    const resumenData = [
      ['REPORTE DE EGRESOS', ''],
      ['Fecha de exportación', new Date().toLocaleDateString('es-ES')],
      ['Total de registros', egresosFiltrados.value.length],
      ['Filtros aplicados', ''],
      ['Período', filtroPeriodo.value],
      ['Proveedor', filtros.value.proveedor || 'Todos'],
      ['Estado', filtros.value.estado !== 'todos' ? filtros.value.estado : 'Todos'],
      ['Moneda', filtros.value.moneda !== 'todas' ? filtros.value.moneda : 'Todas'],
      ['', ''],
      ['ESTADÍSTICAS', ''],
      ['Total Egresos Mes', stats.value.totalEgresosMes],
      ['Pendientes de Pago', stats.value.pendientesPago],
      ['Solicitudes Pendientes', stats.value.solicitudesPendientes]
    ]
    
    const wsResumen = XLSX.utils.aoa_to_sheet(resumenData)
    XLSX.utils.book_append_sheet(wb, wsResumen, 'Resumen')
    
    // Generar archivo y descargar
    const fecha = new Date().toISOString().split('T')[0]
    XLSX.writeFile(wb, `egresos_${fecha}.xlsx`)
    
    mostrarNotificacion('success', `Exportación exitosa: ${egresosFiltrados.value.length} registros exportados a Excel`)
    
  } catch (error) {
    console.error('Error al exportar a Excel:', error)
    mostrarNotificacion('error', 'Error al exportar a Excel')
  }
}

const exportarPDF = async () => {
  try {
    console.log('📊 Exportando a PDF...', {
      registros: egresosFiltrados.value.length,
      formato: 'pdf'
    })

    // Importación dinámica
    const { jsPDF } = await import('jspdf')
    await import('jspdf-autotable')
    
    // Crear PDF
    const doc = new jsPDF()
    
    // Configuración
    const pageWidth = doc.internal.pageSize.getWidth()
    const pageHeight = doc.internal.pageSize.getHeight()
    
    // Título
    doc.setFontSize(16)
    doc.setFont('helvetica', 'bold')
    doc.text('REPORTE DE EGRESOS', pageWidth / 2, 20, { align: 'center' })
    
    // Información del reporte
    doc.setFontSize(10)
    doc.setFont('helvetica', 'normal')
    doc.text(`Fecha de exportación: ${new Date().toLocaleDateString('es-ES')}`, 14, 30)
    doc.text(`Total de registros: ${egresosFiltrados.value.length}`, 14, 37)
    
    // Preparar datos para la tabla
    const tableData = egresosFiltrados.value.map(egreso => [
      egreso.documento,
      egreso.proveedor.substring(0, 20) + (egreso.proveedor.length > 20 ? '...' : ''),
      formatFecha(egreso.fecha),
      formatMoneda(egreso.total, egreso.moneda),
      getEstadoTexto(egreso.estado),
      formatMoneda(egreso.saldo, egreso.moneda)
    ])
    
    // Crear tabla
    ;(doc as any).autoTable({
      startY: 45,
      head: [['Documento', 'Proveedor', 'Fecha', 'Total', 'Estado', 'Saldo']],
      body: tableData,
      styles: { fontSize: 8 },
      headStyles: { fillColor: [79, 70, 229] }, // Color purple-600
      alternateRowStyles: { fillColor: [249, 250, 251] }, // Color gray-50
      margin: { top: 45 }
    })
    
    // Agregar resumen en páginas siguientes si hay muchos datos
    const finalY = (doc as any).lastAutoTable.finalY || 45
    
    if (finalY < pageHeight - 50) {
      // Agregar resumen en la misma página
      doc.setFontSize(12)
      doc.setFont('helvetica', 'bold')
      doc.text('RESUMEN', 14, finalY + 20)
      
      doc.setFontSize(10)
      doc.setFont('helvetica', 'normal')
      doc.text(`• Total Egresos Mes: ${stats.value.totalEgresosMes}`, 14, finalY + 30)
      doc.text(`• Pendientes de Pago: ${stats.value.pendientesPago}`, 14, finalY + 37)
      doc.text(`• Solicitudes Pendientes: ${stats.value.solicitudesPendientes}`, 14, finalY + 44)
      doc.text(`• Filtro Período: ${filtroPeriodo.value}`, 14, finalY + 51)
    }
    
    // Número de página
    const pageCount = doc.getNumberOfPages()
    for (let i = 1; i <= pageCount; i++) {
      doc.setPage(i)
      doc.setFontSize(8)
      doc.text(
        `Página ${i} de ${pageCount}`,
        pageWidth / 2,
        pageHeight - 10,
        { align: 'center' }
      )
    }
    
    // Descargar PDF
    const fecha = new Date().toISOString().split('T')[0]
    doc.save(`egresos_${fecha}.pdf`)
    
    mostrarNotificacion('success', `Exportación exitosa: ${egresosFiltrados.value.length} registros exportados a PDF`)
    
  } catch (error) {
    console.error('Error al exportar a PDF:', error)
    mostrarNotificacion('error', 'Error al exportar a PDF')
  }
}

const exportarCSV = () => {
  try {
    console.log('📊 Exportando a CSV...', {
      registros: egresosFiltrados.value.length,
      formato: 'csv'
    })
    
    // Encabezados
    const headers = [
      'Documento',
      'Serie', 
      'Número',
      'Tipo Documento',
      'Proveedor',
      'Fecha',
      'Fecha Vencimiento',
      'Total',
      'Moneda',
      'Estado',
      'Saldo',
      'Tipo Gasto',
      'Categoría'
    ]
    
    // Datos
    const csvData = egresosFiltrados.value.map(egreso => [
      egreso.documento,
      egreso.serie,
      egreso.numero,
      egreso.tipo_documento,
      egreso.proveedor,
      formatFecha(egreso.fecha),
      formatFecha(egreso.fecha_vencimiento),
      egreso.total.toString(),
      egreso.moneda,
      egreso.estado,
      egreso.saldo.toString(),
      egreso.tipo_gasto,
      egreso.categoria
    ])
    
    // Crear contenido CSV
    const csvContent = [headers, ...csvData]
      .map(row => row.map(field => `"${String(field).replace(/"/g, '""')}"`).join(','))
      .join('\n')
    
    // Agregar metadatos como comentarios
    const metadata = [
      '# REPORTE DE EGRESOS',
      `# Fecha de exportación: ${new Date().toLocaleDateString('es-ES')}`,
      `# Total de registros: ${egresosFiltrados.value.length}`,
      `# Filtro período: ${filtroPeriodo.value}`,
      `# Filtro proveedor: ${filtros.value.proveedor || 'Todos'}`,
      '#',
      ''
    ].join('\n')
    
    const csvFinal = metadata + csvContent
    
    // Crear y descargar archivo
    const blob = new Blob([csvFinal], { type: 'text/csv;charset=utf-8;' })
    const link = document.createElement('a')
    const url = URL.createObjectURL(blob)
    
    link.setAttribute('href', url)
    link.setAttribute('download', `egresos_${new Date().toISOString().split('T')[0]}.csv`)
    link.style.visibility = 'hidden'
    
    document.body.appendChild(link)
    link.click()
    document.body.removeChild(link)
    
    // Liberar URL
    setTimeout(() => URL.revokeObjectURL(url), 100)
    
    mostrarNotificacion('success', `Exportación exitosa: ${egresosFiltrados.value.length} registros exportados a CSV`)
    
  } catch (error) {
    console.error('Error al exportar a CSV:', error)
    mostrarNotificacion('error', 'Error al exportar a CSV')
  }
}

const mostrarNotificacion = (tipo: 'success' | 'error', mensaje: string) => {
  // Crear elemento de notificación
  const notification = document.createElement('div')
  notification.className = `fixed top-4 right-4 z-50 px-6 py-4 rounded-lg shadow-lg border-l-4 transform transition-all duration-300 ${
    tipo === 'success' 
      ? 'bg-green-50 border-green-500 text-green-800' 
      : 'bg-red-50 border-red-500 text-red-800'
  }`
  
  notification.innerHTML = `
    <div class="flex items-center">
      <span class="text-lg mr-3">${tipo === 'success' ? '✅' : '❌'}</span>
      <span class="font-medium">${mensaje}</span>
      <button onclick="this.parentElement.parentElement.remove()" class="ml-4 text-gray-500 hover:text-gray-700">
        ×
      </button>
    </div>
  `
  
  // Agregar al DOM
  document.body.appendChild(notification)
  
  // Auto-eliminar después de 5 segundos
  setTimeout(() => {
    if (notification.parentElement) {
      notification.remove()
    }
  }, 5000)
}

const paginaAnterior = async () => {
  if (paginacion.value.paginaActual > 1) {
    const nuevaPagina = paginacion.value.paginaActual - 1
    paginacion.value.paginaActual = nuevaPagina
    await cargarEgresos(nuevaPagina)
  }
}

const paginaSiguiente = async () => {
  if (paginacion.value.paginaActual < paginacion.value.totalPaginas) {
    const nuevaPagina = paginacion.value.paginaActual + 1
    paginacion.value.paginaActual = nuevaPagina
    await cargarEgresos(nuevaPagina)
  }
}

const irAPagina = async (pagina: number) => {
  paginacion.value.paginaActual = pagina
  await cargarEgresos(pagina)
}

const onCategoriasSeleccionadas = (categorias: string[]) => {
  categoriasSeleccionadas.value = categorias
  mostrarTodasCategorias.value = false
}

// Watchers
watch(() => paginacion.value.paginaActual, async (nuevaPagina, paginaAnterior) => {
  if (nuevaPagina !== paginaAnterior) {
    await cargarEgresos(nuevaPagina)
  }
})

// Lifecycle
onMounted(async () => {
  setPeriodo('MES')
  await cargarEstadisticas()
  await cargarEgresos()
})
</script>