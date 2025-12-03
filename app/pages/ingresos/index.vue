<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-purple-100 to-indigo-100 p-6 ">
    <!-- Header -->
    <div class="mb-8">
      <div class="flex justify-between items-center">
        <div>
          <h1 class="text-2xl font-semibold text-gray-900">Gestión de Ingresos</h1>
          <p class="text-gray-600 mt-1">Administra las ventas, boletas y facturas del sistema</p>
        </div>
        <NuxtLink
          to="/ingresos/crear"
          class="bg-purple-600 hover:bg-purple-700 text-white px-6 py-3 rounded-lg font-medium transition-colors shadow-sm flex items-center gap-2"
        >
          <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"></path>
          </svg>
          Nuevo Ingreso
        </NuxtLink>
      </div>
    </div>

    <!-- Mini Dashboard - Actualizado según diseño -->
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
      <!-- Total Pagado (Soles) -->
      <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
        <div class="flex items-center justify-between">
          <h3 class="text-sm font-medium text-gray-600 uppercase">Total Pagado (Soles)</h3>
          <div class="w-10 h-10 bg-green-100 rounded-lg flex items-center justify-center">
            <svg class="w-5 h-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"></path>
            </svg>
          </div>
        </div>
        <p class="text-2xl font-bold text-gray-900 mt-2">{{ formatearNumero(estadisticas.totalPagado, 'PEN') }}</p>
        <p class="text-sm flex items-center mt-1" :class="estadisticas.porcentajeCambio >= 0 ? 'text-green-500' : 'text-red-500'">
          <svg v-if="estadisticas.porcentajeCambio >= 0" class="w-4 h-4 mr-1" fill="currentColor" viewBox="0 0 20 20">
            <path fill-rule="evenodd" d="M5.293 9.707a1 1 0 010-1.414l4-4a1 1 0 011.414 0l4 4a1 1 0 01-1.414 1.414L11 7.414V15a1 1 0 11-2 0V7.414L6.707 9.707a1 1 0 01-1.414 0z" clip-rule="evenodd"></path>
          </svg>
          <svg v-else class="w-4 h-4 mr-1" fill="currentColor" viewBox="0 0 20 20">
            <path fill-rule="evenodd" d="M14.707 10.293a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0l-4-4a1 1 0 111.414-1.414L9 12.586V5a1 1 0 012 0v7.586l2.293-2.293a1 1 0 011.414 0z" clip-rule="evenodd"></path>
          </svg>
          {{ Math.abs(estadisticas.porcentajeCambio) }}% vs mes anterior
        </p>
      </div>

      <!-- Total Pagado (Dólares) -->
      <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
        <div class="flex items-center justify-between">
          <h3 class="text-sm font-medium text-gray-600 uppercase">Total Pagado (Dólares)</h3>
          <div class="w-10 h-10 bg-blue-100 rounded-lg flex items-center justify-center">
            <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"></path>
            </svg>
          </div>
        </div>
        <p class="text-2xl font-bold text-gray-900 mt-2">{{ formatearNumero(estadisticas.totalPagadoDolares, 'USD') }}</p>
        <p class="text-sm text-gray-500 flex items-center mt-1">
          <span class="text-xs">Equivalente aprox.</span>
        </p>
      </div>

      <!-- Pendiente de Pago -->
      <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
        <div class="flex items-center justify-between">
          <h3 class="text-sm font-medium text-gray-600 uppercase">Pendiente de Pago</h3>
          <div class="w-10 h-10 bg-orange-100 rounded-lg flex items-center justify-center">
            <svg class="w-5 h-5 text-orange-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
            </svg>
          </div>
        </div>
        <p class="text-2xl font-bold text-gray-900 mt-2">{{ formatearNumero(estadisticas.totalPendiente, 'PEN') }}</p>
        <p class="text-sm text-gray-500 mt-1">En {{ ventasPendientes.length }} transacciones</p>
      </div>

      <!-- Ingresos por Tipo -->
      <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6">
        <div class="flex items-center justify-between">
          <h3 class="text-sm font-medium text-gray-600 uppercase">Ingresos por Tipo</h3>
          <div class="w-10 h-10 bg-yellow-100 rounded-lg flex items-center justify-center">
            <svg class="w-5 h-5 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10"></path>
            </svg>
          </div>
        </div>
        <div class="mt-2 space-y-1">
          <div class="flex justify-between text-sm">
            <span class="text-gray-600">Cuotas</span>
            <span class="font-semibold text-gray-900">{{ formatearNumero(estadisticas.cuotasOrdinarias, 'PEN') }}</span>
          </div>
          <div class="flex justify-between text-sm">
            <span class="text-gray-600">Ofrendas</span>
            <span class="font-semibold text-gray-900">{{ formatearNumero(estadisticas.ofrendas, 'PEN') }}</span>
          </div>
          <div class="flex justify-between text-sm">
            <span class="text-gray-600">Ventas</span>
            <span class="font-semibold text-gray-900">{{ formatearNumero(estadisticas.ventas, 'PEN') }}</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Filtros - Actualizados según diseño -->
    <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6 mb-8">
      <div class="flex flex-wrap items-center justify-between gap-4 mb-6">
        <!-- Selectores de periodo rápido -->
        <div class="flex gap-2">
          <button
            @click="seleccionarPeriodo('hoy')"
            :class="[
              'px-4 py-2 rounded-full text-sm font-semibold transition-colors',
              periodoSeleccionado === 'hoy'
                ? 'bg-purple-600 text-white'
                : 'bg-gray-200 text-gray-700 hover:bg-gray-300'
            ]"
          >
            Día
          </button>
          <button
            @click="seleccionarPeriodo('semana_actual')"
            :class="[
              'px-4 py-2 rounded-full text-sm font-semibold transition-colors',
              periodoSeleccionado === 'semana_actual'
                ? 'bg-purple-600 text-white'
                : 'bg-gray-200 text-gray-700 hover:bg-gray-300'
            ]"
          >
            Semana
          </button>
          <button
            @click="seleccionarPeriodo('mes_actual')"
            :class="[
              'px-4 py-2 rounded-full text-sm font-semibold transition-colors',
              periodoSeleccionado === 'mes_actual'
                ? 'bg-purple-600 text-white'
                : 'bg-gray-200 text-gray-700 hover:bg-gray-300'
            ]"
          >
            Mes
          </button>
          <button
            @click="seleccionarPeriodo('ano_actual')"
            :class="[
              'px-4 py-2 rounded-full text-sm font-semibold transition-colors',
              periodoSeleccionado === 'ano_actual'
                ? 'bg-purple-600 text-white'
                : 'bg-gray-200 text-gray-700 hover:bg-gray-300'
            ]"
          >
            Año
          </button>
        </div>

        <!-- Buscador -->
        <div class="relative w-full sm:w-64">
          <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
            <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path>
            </svg>
          </div>
          <input
            v-model="filtros.cliente"
            type="text"
            placeholder="Buscar por cliente o documento..."
            class="w-full pl-10 pr-4 py-2 rounded-lg border border-gray-300 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>

        <!-- Reemplazar el botón Exportar actual -->
<div class="relative">
  <button 
    @click="mostrarOpcionesExport = !mostrarOpcionesExport"
    class="flex items-center gap-2 bg-green-600 hover:bg-green-700 text-white font-bold py-2 px-4 rounded-lg shadow-md transition-colors"
  >
    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
    </svg>
    Exportar
    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path>
    </svg>
  </button>

  <!-- Dropdown de opciones -->
  <div 
    v-if="mostrarOpcionesExport" 
    class="absolute top-full right-0 mt-2 w-48 bg-white rounded-lg shadow-lg border border-gray-200 z-10"
  >
    <div class="py-1">
      <button
        @click="exportar('excel')"
        class="flex items-center gap-2 w-full px-4 py-2 text-sm text-gray-700 hover:bg-gray-100 transition-colors"
      >
        <svg class="w-4 h-4 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
        </svg>
        Exportar a Excel
      </button>
      <button
        @click="exportar('pdf')"
        class="flex items-center gap-2 w-full px-4 py-2 text-sm text-gray-700 hover:bg-gray-100 transition-colors"
      >
        <svg class="w-4 h-4 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
        </svg>
        Exportar a PDF
      </button>
    </div>
  </div>
</div>

<!-- Agregar este overlay para cerrar el dropdown -->
<div 
  v-if="mostrarOpcionesExport" 
  class="fixed inset-0 z-0" 
  @click="mostrarOpcionesExport = false"
></div>
      </div>

      <hr class="my-6 border-gray-200">

      <!-- Campos de filtro -->
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Fecha Inicio</label>
          <div class="relative">
            <input
              v-model="filtros.fechaInicio"
              type="date"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
            />
            <div class="absolute inset-y-0 right-0 pr-3 flex items-center pointer-events-none">
              <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
              </svg>
            </div>
          </div>
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Fecha Fin</label>
          <div class="relative">
            <input
              v-model="filtros.fechaFin"
              type="date"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
            />
            <div class="absolute inset-y-0 right-0 pr-3 flex items-center pointer-events-none">
              <svg class="h-5 w-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
              </svg>
            </div>
          </div>
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Tipo de Operación</label>
          <select
            v-model="filtros.tipoDocumento"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="">Todos</option>
            <option v-for="tipo in tiposDocumento" :key="tipo.id" :value="tipo.id">
              {{ tipo.codigo }} - {{ tipo.nombre }}
            </option>
          </select>
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Estado de Pago</label>
          <select
            v-model="filtros.estadoPago"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="">Todos</option>
            <option value="PENDIENTE">Pendiente</option>
            <option value="PAGADO">Pagado</option>
          </select>
        </div>
      </div>
      
      <!-- Botones de acción -->
      <div class="flex justify-end gap-3 mt-4">
        <button
          @click="limpiarFiltros"
          class="text-gray-700 font-semibold py-2 px-4 rounded-lg hover:bg-gray-100 transition-colors"
        >
          Refrescar
        </button>
        <div class="text-sm text-gray-500 flex items-center">
          <div v-if="loadingFiltros" class="flex items-center gap-2">
            <div class="animate-spin rounded-full h-4 w-4 border-b-2 border-purple-600"></div>
            <span>Filtrando...</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Tabla de resultados - Actualizada según diseño -->
    <div class="bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden">
      <!-- Loading state -->
      <div v-if="loading" class="p-8 text-center">
        <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-purple-600 mx-auto mb-2"></div>
        <p class="text-gray-600">Cargando ventas...</p>
      </div>

      <!-- Empty state -->
      <div v-else-if="ventas.length === 0" class="p-8 text-center">
        <svg class="w-12 h-12 mx-auto mb-4 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
        </svg>
        <h3 class="text-lg font-medium text-gray-900 mb-2">No hay ventas</h3>
        <p class="text-gray-600 mb-4">No se encontraron ventas con los filtros aplicados</p>
        <NuxtLink
          to="/ingresos/crear"
          class="inline-flex items-center px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors"
        >
          Crear Primera Venta
        </NuxtLink>
      </div>

      <!-- Tabla con datos -->
      <div v-else class="overflow-x-auto">
        <table class="w-full text-sm text-left text-gray-500">
          <thead class="text-xs text-gray-700 uppercase bg-gray-50">
            <tr>
              <th class="px-6 py-3" scope="col">Tipo de Operación</th>
              <th class="px-6 py-3" scope="col">Documento</th>
              <th class="px-6 py-3" scope="col">Cliente</th>
              <th class="px-6 py-3" scope="col">Fecha</th>
              <th class="px-6 py-3" scope="col">Total</th>
              <th class="px-6 py-3" scope="col">Estado</th>
              <th class="px-6 py-3" scope="col"><span class="sr-only">Acciones</span></th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="venta in ventas" :key="venta.idventa" class="bg-white border-b hover:bg-gray-50 transition-colors">
              <td class="px-6 py-4 font-medium text-gray-900">{{ venta.txtTIPO_DOCUMENTO }}</td>
              <td class="px-6 py-4 font-medium text-gray-900">
                <div class="flex items-center gap-2">
                  <svg v-if="venta.estadopago === 'PENDIENTE'" class="w-4 h-4 text-red-500" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd"></path>
                  </svg>
                  {{ venta.txtSERIE }}-{{ venta.txtNUMERO }}
                </div>
              </td>
              <td class="px-6 py-4">
                <div class="font-semibold text-gray-900">{{ venta.cliente?.nombre_razon_social }}</div>
                <div class="text-xs text-gray-500">{{ venta.cliente?.numero_documento }}</div>
              </td>
              <td class="px-6 py-4">{{ formatearFecha(venta.txtFECHA_DOCUMENTO) }}</td>
              <td class="px-6 py-4 font-semibold text-gray-900">{{ formatearMoneda(venta.txtTOTAL, venta.moneda) }}</td>
              <td class="px-6 py-4">
                <span 
                  class="px-2 py-1 text-xs font-semibold rounded-full"
                  :class="{
                    'text-red-800 bg-red-100': venta.estadopago === 'PENDIENTE',
                    'text-green-800 bg-green-100': venta.estadopago === 'PAGADO'
                  }"
                >
                  {{ venta.estadopago }}
                </span>
              </td>
              <td class="px-6 py-4 text-right">
                <div class="flex items-center justify-end gap-2">
                  <NuxtLink
                    :to="`/ingresos/${venta.idventa}`"
                    class="inline-flex items-center gap-1 px-3 py-1.5 text-sm font-medium text-purple-600 bg-purple-50 rounded-lg hover:bg-purple-100 transition-colors"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
                    </svg>
                  </NuxtLink>

                  <NuxtLink
                    v-if="venta.estado !== 'ANULADO' && esAdmin"
                    :to="`/ingresos/${venta.idventa}`"
                    class="inline-flex items-center gap-1 px-3 py-1.5 text-sm font-medium text-blue-600 bg-blue-50 rounded-lg hover:bg-blue-100 transition-colors"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                    </svg>
                  </NuxtLink>

                  <button
                    v-if="venta.estado !== 'ANULADO' && esAdmin"
                    @click="mostrarModalEliminar(venta)"
                    class="inline-flex items-center gap-1 px-3 py-1.5 text-sm font-medium text-red-600 bg-red-50 rounded-lg hover:bg-red-100 transition-colors"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                    </svg>
                   
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Paginación -->
      <div v-if="totalPaginas > 1" class="bg-white px-6 py-4 flex items-center justify-between border-t border-gray-200">
        <div class="flex-1 flex justify-between sm:hidden">
          <button
            @click="paginaAnterior"
            :disabled="paginaActual === 1"
            class="relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-lg text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
          >
            Anterior
          </button>
          <button
            @click="paginaSiguiente"
            :disabled="paginaActual === totalPaginas"
            class="ml-3 relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-lg text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
          >
            Siguiente
          </button>
        </div>
        <div class="hidden sm:flex-1 sm:flex sm:items-center sm:justify-between">
          <div>
            <p class="text-sm text-gray-700">
              Mostrando
              <span class="font-medium">{{ (paginaActual - 1) * limite + 1 }}</span>
              a
              <span class="font-medium">{{ Math.min(paginaActual * limite, total) }}</span>
              de
              <span class="font-medium">{{ total }}</span>
              resultados
            </p>
          </div>
          <div>
            <nav class="relative z-0 inline-flex rounded-lg shadow-sm -space-x-px">
              <button
                @click="paginaAnterior"
                :disabled="paginaActual === 1"
                class="relative inline-flex items-center px-2 py-2 rounded-l-lg border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
              >
                <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
                </svg>
              </button>
              
              <button
                v-for="pagina in paginasVisibles"
                :key="pagina"
                @click="irAPagina(pagina)"
                :class="{
                  'bg-purple-600 text-white border-purple-600': pagina === paginaActual,
                  'bg-white border-gray-300 text-gray-500 hover:bg-gray-50': pagina !== paginaActual
                }"
                class="relative inline-flex items-center px-4 py-2 border text-sm font-medium transition-colors"
              >
                {{ pagina }}
              </button>
              
              <button
                @click="paginaSiguiente"
                :disabled="paginaActual === totalPaginas"
                class="relative inline-flex items-center px-2 py-2 rounded-r-lg border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed transition-colors"
              >
                <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                  <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                </svg>
              </button>
            </nav>
          </div>
        </div>
      </div>

      <!-- Modal de confirmación para eliminar -->
    <div v-if="mostrarModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
      <div class="bg-white rounded-xl shadow-lg max-w-md w-full">
        <div class="p-6">
          <div class="flex items-center gap-3 mb-4">
            <div class="w-10 h-10 bg-red-100 rounded-lg flex items-center justify-center">
              <svg class="w-6 h-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.082 16.5c-.77.833.192 2.5 1.732 2.5z"></path>
              </svg>
            </div>
            <h3 class="text-lg font-semibold text-gray-900">Confirmar Eliminación</h3>
          </div>
          
          <p class="text-gray-600 mb-4">
            ¿Está seguro que desea anular el ingreso 
            <span class="font-semibold">{{ ventaSeleccionada?.txtSERIE }}-{{ ventaSeleccionada?.txtNUMERO }}</span>?
            Esta acción no se puede deshacer.
          </p>

          <div class="mb-4">
            <label class="block text-sm font-medium text-gray-700 mb-2">Motivo de la anulación</label>
            <textarea
              v-model="motivoEliminacion"
              placeholder="Ingrese el motivo de la anulación..."
              rows="3"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent"
            ></textarea>
          </div>

          <div class="flex justify-end gap-3">
            <button
              @click="cerrarModal"
              class="px-4 py-2 text-gray-700 font-medium rounded-lg border border-gray-300 hover:bg-gray-50 transition-colors"
            >
              Cancelar
            </button>
            <button
              @click="confirmarEliminacion"
              :disabled="!motivoEliminacion.trim() || eliminando"
              class="px-4 py-2 bg-red-600 text-white font-medium rounded-lg hover:bg-red-700 disabled:opacity-50 disabled:cursor-not-allowed transition-colors flex items-center gap-2"
            >
              <svg v-if="eliminando" class="w-4 h-4 animate-spin" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 2v4m0 12v4m8-10h-4M6 12H2"></path>
              </svg>
              {{ eliminando ? 'Eliminando...' : 'Confirmar Eliminación' }}
            </button>
          </div>
        </div>
      </div>
    </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, reactive, onMounted, computed, watch, nextTick } from 'vue'
import { useVentas } from '~/composables/useVentas'
import { useRouter } from 'vue-router'
import { debounce } from '~/utils/debounce'
import { useExport } from '~/composables/useExport'

const {user: usuario123, hasRole} = useAuth()
const esAdmin = computed(() => hasRole('Superadministrador') || hasRole('CONTADOR'))
const { fetchVentas, fetchStats, eliminarVenta, anularVenta } = useVentas()
const router = useRouter()
const { exportToExcel, exportToPDF } = useExport()
const mostrarOpcionesExport = ref(false)

// Estado para el modal de eliminación
const mostrarModal = ref(false)
const ventaSeleccionada = ref<any>(null)
const motivoEliminacion = ref('')
const eliminando = ref(false)

// Métodos para eliminar
const mostrarModalEliminar = (venta: any) => {
  ventaSeleccionada.value = venta
  motivoEliminacion.value = ''
  mostrarModal.value = true
}

const cerrarModal = () => {
  mostrarModal.value = false
  ventaSeleccionada.value = null
  motivoEliminacion.value = ''
  eliminando.value = false
}

const confirmarEliminacion = async () => {
  if (!ventaSeleccionada.value || !motivoEliminacion.value.trim()) return

  eliminando.value = true

  try {
    const resultado = await eliminarVenta(
      ventaSeleccionada.value.idventa, 
      motivoEliminacion.value.trim()
    )

    if (resultado.success) {
      // Mostrar mensaje de éxito
      alert('Ingreso anulado correctamente')
      cerrarModal()
      
      // Recargar los datos
      await aplicarFiltrosAutomaticos()
    } else {
      throw new Error(resultado.message)
    }
  } catch (error: any) {
    console.error('Error al eliminar ingreso:', error)
    alert(`Error al eliminar el ingreso: ${error.message}`)
  } finally {
    eliminando.value = false
  }
}
// Método de exportación
// Define the variable
const exportando = ref(false)
const exportar = async (formato: 'excel' | 'pdf') => {
  if (ventas.value.length === 0) {
    alert('No hay datos para exportar')
    return
  }

  exportando.value = true
  mostrarOpcionesExport.value = false

  try {
    let success = false
    const filename = `ingresos_${filtros.fechaInicio || 'todo'}_${filtros.fechaFin || 'hoy'}`

    if (formato === 'excel') {
      success = exportToExcel(ventas.value, filename)
    } else {
      success = exportToPDF(ventas.value, filename)
    }

    if (!success) {
      alert('Error al exportar los datos. Intente nuevamente.')
    }
  } catch (error) {
    console.error('Error en exportación:', error)
    alert('Error al exportar los datos.')
  } finally {
    exportando.value = false
  }
}
// Estado
const ventas = ref<any[]>([])
const estadisticas = ref({
  totalPagado: 0,
  totalPagadoDolares: 0,
  totalPendiente: 0,
  cuotasOrdinarias: 0,
  ofrendas: 0,
  ventas: 0,
  otrosIngresos: 0,
  porcentajeCambio: 0
})
const loading = ref(true)
const loadingFiltros = ref(false)
const total = ref(0)
const paginaActual = ref(1)
const limite = ref(10)
const tiposDocumento = ref<any[]>([])

const totalPaginas = computed(() => Math.ceil(total.value / limite.value))

const filtros = reactive({
  fechaInicio: '',
  fechaFin: '',
  tipoDocumento: '',
  estadoPago: '',
  cliente: '',
})

const periodoSeleccionado = ref('mes_actual')

// Watch para filtros automáticos
watch(
  () => [
    filtros.fechaInicio,
    filtros.fechaFin,
    filtros.tipoDocumento,
    filtros.estadoPago,
    filtros.cliente
  ],
  () => {
    // Solo aplicar filtros si no estamos en la carga inicial
    if (!loading.value) {
      aplicarFiltrosAutomaticos()
    }
  },
  { deep: true }
)

// Watch específico para el buscador con debounce
watch(
  () => filtros.cliente,
  debounce(() => {
    if (!loading.value) {
      aplicarFiltrosAutomaticos()
    }
  }, 500) // 500ms de delay
)

// Métodos de carga de datos
const loadVentas = async () => {
  loading.value = true
  try {
    const response = await fetchVentas({
      ...filtros,
      limit: limite.value,
      page: paginaActual.value
    })
    if (response.success) {
      ventas.value = response.data
      total.value = (response as any).total || response.data?.length || 0
    } else {
      console.error('Error al cargar ventas:', (response as any).message || 'Error desconocido')
      ventas.value = []
      total.value = 0
    }
  } catch (error) {
    console.error('Error fatal al cargar ventas:', error)
  } finally {
    loading.value = false
    loadingFiltros.value = false
  }
}

const loadStats = async (filtrosActuales?: any) => {
  try {
    const filtrosParaStats = filtrosActuales || filtros
    const response = await fetchStats(filtrosParaStats)
    if (response.success) {
      estadisticas.value = response.data || {
        totalPagado: 0,
        totalPagadoDolares: 0,
        totalPendiente: 0,
        cuotasOrdinarias: 0,
        ofrendas: 0,
        ventas: 0,
        otrosIngresos: 0,
        porcentajeCambio: 0
      }
    }
  } catch (error) {
    console.error('Error al cargar estadísticas:', error)
  }
}

const loadTiposDocumento = async () => {
  try {
    const response = await $fetch('/api/tipos-documento-ingreso', {
      query: { estado: 1, limit: 100 }
    })
    if (response.success) {
      tiposDocumento.value = response.data
    }
  } catch (error) {
    console.error('Error al cargar tipos de documento:', error)
  }
}

// Filtros y Paginación
const aplicarFiltrosAutomaticos = () => {
  loadingFiltros.value = true
  paginaActual.value = 1
  
  // Cargar tanto ventas como estadísticas con los mismos filtros
  Promise.all([
    loadVentas(),
    loadStats(filtros)
  ]).finally(() => {
    loadingFiltros.value = false
  })
}

const aplicarFiltros = () => {
  // Este método ahora es redundante pero lo mantenemos por si acaso
  aplicarFiltrosAutomaticos()
}

const limpiarFiltros = () => {
  Object.assign(filtros, {
    fechaInicio: '',
    fechaFin: '',
    tipoDocumento: '',
    estadoPago: '',
    cliente: '',
  })
  seleccionarPeriodo('mes_actual') // Vuelve al periodo por defecto
}

const seleccionarPeriodo = (periodo: string) => {
  periodoSeleccionado.value = periodo
  const hoy = new Date()
  let inicio = new Date()
  let fin = new Date()

  switch (periodo) {
    case 'hoy':
      inicio = new Date(hoy.setHours(0, 0, 0, 0))
      fin = new Date(hoy.setHours(23, 59, 59, 999))
      break
    case 'semana_actual':
      const primerDiaSemana = hoy.getDate() - hoy.getDay()
      inicio = new Date(hoy.setDate(primerDiaSemana))
      inicio.setHours(0, 0, 0, 0)
      fin = new Date(inicio)
      fin.setDate(inicio.getDate() + 6)
      fin.setHours(23, 59, 59, 999)
      break
    case 'mes_actual':
      inicio = new Date(hoy.getFullYear(), hoy.getMonth(), 1)
      fin = new Date(hoy.getFullYear(), hoy.getMonth() + 1, 0, 23, 59, 59, 999)
      break
    case 'ano_actual':
      inicio = new Date(hoy.getFullYear(), 0, 1)
      fin = new Date(hoy.getFullYear(), 11, 31, 23, 59, 59, 999)
      break
  }
  
  const fechaInicio = inicio.toISOString().split('T')[0]
  const fechaFin = fin.toISOString().split('T')[0]
  
  if (fechaInicio && fechaFin) {
    filtros.fechaInicio = fechaInicio
    filtros.fechaFin = fechaFin
  }
  
  // No llamamos aplicarFiltrosAutomaticos aquí porque el watch se encargará
}

const paginaAnterior = () => {
  if (paginaActual.value > 1) {
    paginaActual.value--
    loadVentas()
  }
}

const paginaSiguiente = () => {
  if (paginaActual.value < totalPaginas.value) {
    paginaActual.value++
    loadVentas()
  }
}

const irAPagina = (pagina: number) => {
  paginaActual.value = pagina
  loadVentas()
}

// Computed para paginación visible
const paginasVisibles = computed(() => {
  const paginas = []
  const maxPaginasVisibles = 5
  let inicio = Math.max(1, paginaActual.value - Math.floor(maxPaginasVisibles / 2))
  let fin = inicio + maxPaginasVisibles - 1

  if (fin > totalPaginas.value) {
    fin = totalPaginas.value
    inicio = Math.max(1, fin - maxPaginasVisibles + 1)
  }

  for (let i = inicio; i <= fin; i++) {
    paginas.push(i)
  }
  return paginas
})

const ventasPendientes = computed(() => {
  return ventas.value.filter(v => v.estadopago === 'PENDIENTE' || v.estadopago === 'PARCIAL')
})

// Helpers y Acciones
const formatearMoneda = (valor: number, moneda: string = 'PEN') => {
  // Mapeo completo de monedas soportadas
  const monedasSoportadas = {
    'PEN': { currency: 'PEN', locale: 'es-PE', simbolo: 'S/ ' },
    'USD': { currency: 'USD', locale: 'en-US', simbolo: '$ ' },
    'EUR': { currency: 'EUR', locale: 'de-DE', simbolo: '€ ' },
    'GBP': { currency: 'GBP', locale: 'en-GB', simbolo: '£ ' },
    'JPY': { currency: 'JPY', locale: 'ja-JP', simbolo: '¥ ' },
    'MXN': { currency: 'MXN', locale: 'es-MX', simbolo: '$ ' },
    'CAD': { currency: 'CAD', locale: 'en-CA', simbolo: '$ ' },
    'AUD': { currency: 'AUD', locale: 'en-AU', simbolo: '$ ' },
    'CHF': { currency: 'CHF', locale: 'de-CH', simbolo: 'CHF ' },
    'CNY': { currency: 'CNY', locale: 'zh-CN', simbolo: '¥ ' },
    'BRL': { currency: 'BRL', locale: 'pt-BR', simbolo: 'R$ ' },
    'ARS': { currency: 'ARS', locale: 'es-AR', simbolo: '$ ' },
    'CLP': { currency: 'CLP', locale: 'es-CL', simbolo: '$ ' },
    'COP': { currency: 'COP', locale: 'es-CO', simbolo: '$ ' }
  }
  
  const config = monedasSoportadas[moneda] || monedasSoportadas['PEN']
  
  try {
    // Intentar formato nativo
    return new Intl.NumberFormat(config.locale, {
      style: 'currency',
      currency: config.currency
    }).format(valor || 0)
  } catch (error) {
    console.warn(`No se pudo formatear moneda ${moneda}, usando fallback:`, error)
    
    // Fallback: símbolo + formato numérico básico
    const numeroFormateado = new Intl.NumberFormat('es-PE', {
      minimumFractionDigits: 2,
      maximumFractionDigits: 2
    }).format(valor || 0)
    
    return config.simbolo + numeroFormateado
  }
}

const formatearNumero = (valor: number, moneda: string = 'PEN') => {
  const configuraciones = {
    'PEN': { simbolo: 'S/ ' },
    'USD': { simbolo: '$ ' },
    'EUR': { simbolo: '€ ' }
  }
  
  const config = configuraciones[moneda] || configuraciones['PEN']
  const numero = new Intl.NumberFormat('es-PE', { 
    minimumFractionDigits: 2, 
    maximumFractionDigits: 2 
  }).format(valor || 0)
  
  return config.simbolo + numero
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return 'N/A'
  const date = new Date(fecha)
  return date.toLocaleDateString('es-PE', { day: '2-digit', month: '2-digit', year: 'numeric' })
}

const registrarPago = (venta: any) => {
  // Lógica para registrar pago, posiblemente abrir un modal
  console.log('Registrar pago para:', venta.idventa)
  router.push(`/ingresos/${venta.idventa}`)
}

// Hook de ciclo de vida
onMounted(async () => {
  await loadStats()
  await loadTiposDocumento()
  seleccionarPeriodo('mes_actual')
  // Esperamos un tick para que los watchers no se activen durante la carga inicial
  await nextTick()
  loading.value = false
})
</script>

<style scoped>
/* Estilos adicionales para mejorar la experiencia visual */
.table-responsive {
  overflow-x: auto;
}

@media (max-width: 768px) {
  .grid-cols-1 {
    grid-template-columns: 1fr;
  }
  
  .md\:grid-cols-2 {
    grid-template-columns: 1fr;
  }
  
  .lg\:grid-cols-5 {
    grid-template-columns: 1fr;
  }
  
  .flex-wrap {
    flex-wrap: wrap;
  }
}
</style>