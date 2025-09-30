<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div>
            <h1 class="text-3xl font-bold text-gray-900">Gestión de Documentos</h1>
            <p class="mt-1 text-sm text-gray-600">
              Administra documentos emitidos y recepcionados
            </p>
          </div>
          <div class="flex space-x-3">
            <NuxtLink
              to="/documentos/emitidos/crear"
              class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
            >
              <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
              </svg>
              Nuevo Emitido
            </NuxtLink>
            <NuxtLink
              to="/documentos/recepcionados/crear"
              class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-green-600 hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500"
            >
              <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
              </svg>
              Nuevo Recepcionado
            </NuxtLink>
          </div>
        </div>
      </div>
    </div>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Pestañas -->
      <div class="border-b border-gray-200 mb-6">
        <nav class="-mb-px flex space-x-8">
          <button
            @click="pestanaActiva = 'emitidos'"
            :class="[
              'py-2 px-1 border-b-2 font-medium text-sm',
              pestanaActiva === 'emitidos'
                ? 'border-blue-500 text-blue-600'
                : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
            ]"
          >
            Documentos Emitidos
            <span
              v-if="estadisticasEmitidos"
              :class="[
                'ml-2 py-0.5 px-2 rounded-full text-xs font-medium',
                pestanaActiva === 'emitidos'
                  ? 'bg-blue-100 text-blue-600'
                  : 'bg-gray-100 text-gray-900'
              ]"
            >
              {{ estadisticasEmitidos.total }}
            </span>
          </button>
          <button
            @click="pestanaActiva = 'recepcionados'"
            :class="[
              'py-2 px-1 border-b-2 font-medium text-sm',
              pestanaActiva === 'recepcionados'
                ? 'border-green-500 text-green-600'
                : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
            ]"
          >
            Documentos Recepcionados
            <span
              v-if="estadisticasRecibidos"
              :class="[
                'ml-2 py-0.5 px-2 rounded-full text-xs font-medium',
                pestanaActiva === 'recepcionados'
                  ? 'bg-green-100 text-green-600'
                  : 'bg-gray-100 text-gray-900'
              ]"
            >
              {{ estadisticasRecibidos.total }}
            </span>
          </button>
        </nav>
      </div>

      <!-- Contenido de Documentos Emitidos -->
      <div v-if="pestanaActiva === 'emitidos'" class="space-y-6">
        <!-- Estadísticas Emitidos -->
        <div class="grid grid-cols-1 md:grid-cols-5 gap-4">
          <div class="bg-white overflow-hidden shadow rounded-lg">
            <div class="p-5">
              <div class="flex items-center">
                <div class="flex-shrink-0">
                  <div class="w-8 h-8 bg-gray-100 rounded-full flex items-center justify-center">
                    <svg class="w-4 h-4 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                    </svg>
                  </div>
                </div>
                <div class="ml-5 w-0 flex-1">
                  <dl>
                    <dt class="text-sm font-medium text-gray-500 truncate">Borrador</dt>
                    <dd class="text-lg font-medium text-gray-900">{{ documentosBorrador.length }}</dd>
                  </dl>
                </div>
              </div>
            </div>
          </div>

          <div class="bg-white overflow-hidden shadow rounded-lg">
            <div class="p-5">
              <div class="flex items-center">
                <div class="flex-shrink-0">
                  <div class="w-8 h-8 bg-yellow-100 rounded-full flex items-center justify-center">
                    <svg class="w-4 h-4 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                    </svg>
                  </div>
                </div>
                <div class="ml-5 w-0 flex-1">
                  <dl>
                    <dt class="text-sm font-medium text-gray-500 truncate">Pendiente Firma</dt>
                    <dd class="text-lg font-medium text-gray-900">{{ documentosPendienteFirma.length }}</dd>
                  </dl>
                </div>
              </div>
            </div>
          </div>

          <div class="bg-white overflow-hidden shadow rounded-lg">
            <div class="p-5">
              <div class="flex items-center">
                <div class="flex-shrink-0">
                  <div class="w-8 h-8 bg-blue-100 rounded-full flex items-center justify-center">
                    <svg class="w-4 h-4 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                    </svg>
                  </div>
                </div>
                <div class="ml-5 w-0 flex-1">
                  <dl>
                    <dt class="text-sm font-medium text-gray-500 truncate">Firmados</dt>
                    <dd class="text-lg font-medium text-gray-900">{{ documentosFirmados.length }}</dd>
                  </dl>
                </div>
              </div>
            </div>
          </div>

          <div class="bg-white overflow-hidden shadow rounded-lg">
            <div class="p-5">
              <div class="flex items-center">
                <div class="flex-shrink-0">
                  <div class="w-8 h-8 bg-purple-100 rounded-full flex items-center justify-center">
                    <svg class="w-4 h-4 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 19l9 2-9-18-9 18 9-2zm0 0v-8" />
                    </svg>
                  </div>
                </div>
                <div class="ml-5 w-0 flex-1">
                  <dl>
                    <dt class="text-sm font-medium text-gray-500 truncate">Enviados</dt>
                    <dd class="text-lg font-medium text-gray-900">{{ documentosEnviados.length }}</dd>
                  </dl>
                </div>
              </div>
            </div>
          </div>

          <div class="bg-white overflow-hidden shadow rounded-lg">
            <div class="p-5">
              <div class="flex items-center">
                <div class="flex-shrink-0">
                  <div class="w-8 h-8 bg-green-100 rounded-full flex items-center justify-center">
                    <svg class="w-4 h-4 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                    </svg>
                  </div>
                </div>
                <div class="ml-5 w-0 flex-1">
                  <dl>
                    <dt class="text-sm font-medium text-gray-500 truncate">Entregados</dt>
                    <dd class="text-lg font-medium text-gray-900">{{ documentosEntregados.length }}</dd>
                  </dl>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Filtros Emitidos -->
        <div class="bg-white shadow rounded-lg p-6">
          <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
            <div>
              <label for="busqueda-emitidos" class="block text-sm font-medium text-gray-700 mb-1">
                Buscar
              </label>
              <input
                id="busqueda-emitidos"
                v-model="filtrosEmitidos.busqueda"
                @input="manejarBusquedaEmitidos"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                placeholder="Número, destinatario, asunto..."
              />
            </div>

            <div>
              <label for="estado-emitidos" class="block text-sm font-medium text-gray-700 mb-1">
                Estado
              </label>
              <select
                id="estado-emitidos"
                v-model="filtrosEmitidos.estado"
                @change="aplicarFiltrosEmitidos"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Todos los estados</option>
                <option value="Borrador">Borrador</option>
                <option value="Pendiente Firma">Pendiente Firma</option>
                <option value="Firmado">Firmado</option>
                <option value="Enviado">Enviado</option>
                <option value="Entregado">Entregado</option>
              </select>
            </div>

            <div>
              <label for="fecha-desde-emitidos" class="block text-sm font-medium text-gray-700 mb-1">
                Desde
              </label>
              <input
                id="fecha-desde-emitidos"
                v-model="filtrosEmitidos.fecha_desde"
                @change="aplicarFiltrosEmitidos"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              />
            </div>

            <div>
              <label for="fecha-hasta-emitidos" class="block text-sm font-medium text-gray-700 mb-1">
                Hasta
              </label>
              <input
                id="fecha-hasta-emitidos"
                v-model="filtrosEmitidos.fecha_hasta"
                @change="aplicarFiltrosEmitidos"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              />
            </div>
          </div>
        </div>

        <!-- Tabla Emitidos -->
        <div class="bg-white shadow rounded-lg overflow-hidden">
          <div v-if="loadingEmitidos" class="p-8 text-center">
            <div class="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
            <p class="mt-2 text-gray-600">Cargando documentos emitidos...</p>
          </div>

          <div v-else-if="errorEmitidos" class="p-8 text-center">
            <div class="text-red-600 mb-2">
              <svg class="w-12 h-12 mx-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <p class="text-gray-900 font-medium">Error al cargar documentos emitidos</p>
            <p class="text-gray-600 mt-1">{{ errorEmitidos }}</p>
            <button
              @click="cargarDocumentosEmitidos"
              class="mt-4 inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700"
            >
              Reintentar
            </button>
          </div>

          <div v-else-if="!hayDocumentosEmitidos" class="p-8 text-center">
            <div class="text-gray-400 mb-4">
              <svg class="w-12 h-12 mx-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
              </svg>
            </div>
            <p class="text-gray-900 font-medium">No hay documentos emitidos</p>
            <p class="text-gray-600 mt-1">Comienza creando tu primer documento emitido</p>
            <NuxtLink
              to="/documentos/emitidos/crear"
              class="mt-4 inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700"
            >
              Crear Documento Emitido
            </NuxtLink>
          </div>

          <div v-else>
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Documento
                  </th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Destinatario
                  </th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Asunto
                  </th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Estado
                  </th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Fecha
                  </th>
                  <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Acciones
                  </th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="documento in documentosEmitidos" :key="documento.id" class="hover:bg-gray-50">
                  <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm font-medium text-gray-900">{{ documento.nro_documento }}</div>
                    <div class="text-sm text-gray-500">{{ documento.tipo_nombre }}</div>
                  </td>
                  <td class="px-6 py-4">
                    <div class="text-sm text-gray-900">{{ documento.destinatario }}</div>
                  </td>
                  <td class="px-6 py-4">
                    <div class="text-sm text-gray-900">{{ documento.asunto }}</div>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap">
                    <span :class="getEstadoClaseEmitidos(documento.estado)" class="inline-flex px-2 py-1 text-xs font-semibold rounded-full">
                      {{ documento.estado }}
                    </span>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                    {{ formatearFecha(documento.fecha_emision) }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                    <div class="flex justify-end space-x-2">
                      <NuxtLink
                        :to="`/documentos/emitidos/${documento.id}`"
                        class="text-blue-600 hover:text-blue-900"
                        title="Editar"
                      >
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                        </svg>
                      </NuxtLink>
                      <button
                        @click="eliminarDocumentoEmitido(documento.id)"
                        class="text-red-600 hover:text-red-900"
                        title="Eliminar"
                      >
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                        </svg>
                      </button>
                    </div>
                  </td>
                </tr>
              </tbody>
            </table>

            <!-- Paginación Emitidos -->
            <div class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200 sm:px-6">
              <div class="flex-1 flex justify-between sm:hidden">
                <button
                  @click="paginaAnteriorEmitidos"
                  :disabled="paginacionEmitidos.page <= 1"
                  class="relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  Anterior
                </button>
                <button
                  @click="paginaSiguienteEmitidos"
                  :disabled="paginacionEmitidos.page >= totalPaginasEmitidos"
                  class="ml-3 relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  Siguiente
                </button>
              </div>
              <div class="hidden sm:flex-1 sm:flex sm:items-center sm:justify-between">
                <div>
                  <p class="text-sm text-gray-700">
                    Mostrando
                    <span class="font-medium">{{ ((paginacionEmitidos.page - 1) * paginacionEmitidos.limit) + 1 }}</span>
                    a
                    <span class="font-medium">{{ Math.min(paginacionEmitidos.page * paginacionEmitidos.limit, paginacionEmitidos.total) }}</span>
                    de
                    <span class="font-medium">{{ paginacionEmitidos.total }}</span>
                    resultados
                  </p>
                </div>
                <div>
                  <nav class="relative z-0 inline-flex rounded-md shadow-sm -space-x-px">
                    <button
                      @click="paginaAnteriorEmitidos"
                      :disabled="paginacionEmitidos.page <= 1"
                      class="relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                    >
                      <span class="sr-only">Anterior</span>
                      <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
                      </svg>
                    </button>
                    <button
                      @click="paginaSiguienteEmitidos"
                      :disabled="paginacionEmitidos.page >= totalPaginasEmitidos"
                      class="relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                    >
                      <span class="sr-only">Siguiente</span>
                      <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                      </svg>
                    </button>
                  </nav>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Contenido de Documentos Recepcionados -->
      <div v-if="pestanaActiva === 'recepcionados'" class="space-y-6">
        <!-- Estadísticas Recibidos -->
        <div class="grid grid-cols-1 md:grid-cols-5 gap-4">
          <div class="bg-white overflow-hidden shadow rounded-lg">
            <div class="p-5">
              <div class="flex items-center">
                <div class="flex-shrink-0">
                  <div class="w-8 h-8 bg-yellow-100 rounded-full flex items-center justify-center">
                    <svg class="w-4 h-4 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                    </svg>
                  </div>
                </div>
                <div class="ml-5 w-0 flex-1">
                  <dl>
                    <dt class="text-sm font-medium text-gray-500 truncate">Pendientes</dt>
                    <dd class="text-lg font-medium text-gray-900">{{ documentosPendientes.length }}</dd>
                  </dl>
                </div>
              </div>
            </div>
          </div>

          <div class="bg-white overflow-hidden shadow rounded-lg">
            <div class="p-5">
              <div class="flex items-center">
                <div class="flex-shrink-0">
                  <div class="w-8 h-8 bg-blue-100 rounded-full flex items-center justify-center">
                    <svg class="w-4 h-4 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
                    </svg>
                  </div>
                </div>
                <div class="ml-5 w-0 flex-1">
                  <dl>
                    <dt class="text-sm font-medium text-gray-500 truncate">En Revisión</dt>
                    <dd class="text-lg font-medium text-gray-900">{{ documentosEnRevision.length }}</dd>
                  </dl>
                </div>
              </div>
            </div>
          </div>

          <div class="bg-white overflow-hidden shadow rounded-lg">
            <div class="p-5">
              <div class="flex items-center">
                <div class="flex-shrink-0">
                  <div class="w-8 h-8 bg-purple-100 rounded-full flex items-center justify-center">
                    <svg class="w-4 h-4 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 16H6a2 2 0 01-2-2V6a2 2 0 012-2h8a2 2 0 012 2v2m-6 12h8a2 2 0 002-2v-8a2 2 0 00-2-2h-8a2 2 0 00-2 2v8a2 2 0 002 2z" />
                    </svg>
                  </div>
                </div>
                <div class="ml-5 w-0 flex-1">
                  <dl>
                    <dt class="text-sm font-medium text-gray-500 truncate">Derivados</dt>
                    <dd class="text-lg font-medium text-gray-900">{{ documentosDerivados.length }}</dd>
                  </dl>
                </div>
              </div>
            </div>
          </div>

          <div class="bg-white overflow-hidden shadow rounded-lg">
            <div class="p-5">
              <div class="flex items-center">
                <div class="flex-shrink-0">
                  <div class="w-8 h-8 bg-green-100 rounded-full flex items-center justify-center">
                    <svg class="w-4 h-4 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                    </svg>
                  </div>
                </div>
                <div class="ml-5 w-0 flex-1">
                  <dl>
                    <dt class="text-sm font-medium text-gray-500 truncate">Atendidos</dt>
                    <dd class="text-lg font-medium text-gray-900">{{ documentosAtendidos.length }}</dd>
                  </dl>
                </div>
              </div>
            </div>
          </div>

          <div class="bg-white overflow-hidden shadow rounded-lg">
            <div class="p-5">
              <div class="flex items-center">
                <div class="flex-shrink-0">
                  <div class="w-8 h-8 bg-gray-100 rounded-full flex items-center justify-center">
                    <svg class="w-4 h-4 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 8h14M5 8a2 2 0 110-4h14a2 2 0 110 4M5 8v10a2 2 0 002 2h10a2 2 0 002-2V8m-9 4h4" />
                    </svg>
                  </div>
                </div>
                <div class="ml-5 w-0 flex-1">
                  <dl>
                    <dt class="text-sm font-medium text-gray-500 truncate">Archivados</dt>
                    <dd class="text-lg font-medium text-gray-900">{{ documentosArchivados.length }}</dd>
                  </dl>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Filtros Recibidos -->
        <div class="bg-white shadow rounded-lg p-6">
          <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
            <div>
              <label for="busqueda-recibidos" class="block text-sm font-medium text-gray-700 mb-1">
                Buscar
              </label>
              <input
                id="busqueda-recibidos"
                v-model="filtrosRecibidos.busqueda"
                @input="manejarBusquedaRecibidos"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-green-500 focus:border-green-500"
                placeholder="Número, remitente, asunto..."
              />
            </div>

            <div>
              <label for="estado-recibidos" class="block text-sm font-medium text-gray-700 mb-1">
                Estado
              </label>
              <select
                id="estado-recibidos"
                v-model="filtrosRecibidos.estado"
                @change="aplicarFiltrosRecibidos"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-green-500 focus:border-green-500"
              >
                <option value="">Todos los estados</option>
                <option value="Pendiente">Pendiente</option>
                <option value="En Revisión">En Revisión</option>
                <option value="Derivado">Derivado</option>
                <option value="Atendido">Atendido</option>
                <option value="Archivado">Archivado</option>
              </select>
            </div>

            <div>
              <label for="fecha-desde-recibidos" class="block text-sm font-medium text-gray-700 mb-1">
                Desde
              </label>
              <input
                id="fecha-desde-recibidos"
                v-model="filtrosRecibidos.fecha_desde"
                @change="aplicarFiltrosRecibidos"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-green-500 focus:border-green-500"
              />
            </div>

            <div>
              <label for="fecha-hasta-recibidos" class="block text-sm font-medium text-gray-700 mb-1">
                Hasta
              </label>
              <input
                id="fecha-hasta-recibidos"
                v-model="filtrosRecibidos.fecha_hasta"
                @change="aplicarFiltrosRecibidos"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-green-500 focus:border-green-500"
              />
            </div>
          </div>
        </div>

        <!-- Tabla Recibidos -->
        <div class="bg-white shadow rounded-lg overflow-hidden">
          <div v-if="loadingRecibidos" class="p-8 text-center">
            <div class="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-green-600"></div>
            <p class="mt-2 text-gray-600">Cargando documentos recepcionados...</p>
          </div>

          <div v-else-if="errorRecibidos" class="p-8 text-center">
            <div class="text-red-600 mb-2">
              <svg class="w-12 h-12 mx-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
            </div>
            <p class="text-gray-900 font-medium">Error al cargar documentos recepcionados</p>
            <p class="text-gray-600 mt-1">{{ errorRecibidos }}</p>
            <button
              @click="cargarDocumentosRecibidos"
              class="mt-4 inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-green-600 hover:bg-green-700"
            >
              Reintentar
            </button>
          </div>

          <div v-else-if="!hayDocumentosRecibidos" class="p-8 text-center">
            <div class="text-gray-400 mb-4">
              <svg class="w-12 h-12 mx-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
              </svg>
            </div>
            <p class="text-gray-900 font-medium">No hay documentos recepcionados</p>
            <p class="text-gray-600 mt-1">Comienza registrando tu primer documento recepcionado</p>
            <NuxtLink
              to="/documentos/recepcionados/crear"
              class="mt-4 inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-green-600 hover:bg-green-700"
            >
              Registrar Documento Recepcionado
            </NuxtLink>
          </div>

          <div v-else>
            <table class="min-w-full divide-y divide-gray-200">
              <thead class="bg-gray-50">
                <tr>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Documento
                  </th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Remitente
                  </th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Asunto
                  </th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Estado
                  </th>
                  <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Fecha
                  </th>
                  <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                    Acciones
                  </th>
                </tr>
              </thead>
              <tbody class="bg-white divide-y divide-gray-200">
                <tr v-for="documento in documentosRecibidos" :key="documento.id" class="hover:bg-gray-50">
                  <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm font-medium text-gray-900">{{ documento.nro_documento }}</div>
                    <div class="text-sm text-gray-500">{{ documento.tipo_nombre }}</div>
                  </td>
                  <td class="px-6 py-4">
                    <div class="text-sm text-gray-900">{{ documento.remitente }}</div>
                  </td>
                  <td class="px-6 py-4">
                    <div class="text-sm text-gray-900">{{ documento.asunto }}</div>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap">
                    <span :class="getEstadoClaseRecibidos(documento.estado)" class="inline-flex px-2 py-1 text-xs font-semibold rounded-full">
                      {{ documento.estado }}
                    </span>
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                    {{ documento.fecha_recepcion }}
                  </td>
                  <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                    <div class="flex justify-end space-x-2">
                      <NuxtLink
                        :to="`/documentos/recepcionados/${documento.id}`"
                        class="text-green-600 hover:text-green-900"
                        title="Editar"
                      >
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                        </svg>
                      </NuxtLink>
                      <button
                        @click="eliminarDocumentoRecibido(documento.id)"
                        class="text-red-600 hover:text-red-900"
                        title="Eliminar"
                      >
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                        </svg>
                      </button>
                    </div>
                  </td>
                </tr>
              </tbody>
            </table>

            <!-- Paginación Recibidos -->
            <div class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200 sm:px-6">
              <div class="flex-1 flex justify-between sm:hidden">
                <button
                  @click="paginaAnteriorRecibidos"
                  :disabled="paginacionRecibidos.page <= 1"
                  class="relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  Anterior
                </button>
                <button
                  @click="paginaSiguienteRecibidos"
                  :disabled="paginacionRecibidos.page >= totalPaginasRecibidos"
                  class="ml-3 relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                >
                  Siguiente
                </button>
              </div>
              <div class="hidden sm:flex-1 sm:flex sm:items-center sm:justify-between">
                <div>
                  <p class="text-sm text-gray-700">
                    Mostrando
                    <span class="font-medium">{{ ((paginacionRecibidos.page - 1) * paginacionRecibidos.limit) + 1 }}</span>
                    a
                    <span class="font-medium">{{ Math.min(paginacionRecibidos.page * paginacionRecibidos.limit, paginacionRecibidos.total) }}</span>
                    de
                    <span class="font-medium">{{ paginacionRecibidos.total }}</span>
                    resultados
                  </p>
                </div>
                <div>
                  <nav class="relative z-0 inline-flex rounded-md shadow-sm -space-x-px">
                    <button
                      @click="paginaAnteriorRecibidos"
                      :disabled="paginacionRecibidos.page <= 1"
                      class="relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                    >
                      <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
                      </svg>
                    </button>
                    <button
                      @click="paginaSiguienteRecibidos"
                      :disabled="paginacionRecibidos.page >= totalPaginasRecibidos"
                      class="relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
                    >
                      <svg class="h-5 w-5" fill="currentColor" viewBox="0 0 20 20">
                        <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                      </svg>
                    </button>
                  </nav>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { useDocumentosEmitidos } from '~/composables/useDocumentosEmitidos'
import { useDocumentosRecibidos } from '~/composables/useDocumentosRecibidos'

// Composables
const {
  documentosEmitidos,
  loading: loadingEmitidos,
  error: errorEmitidos,
  paginacion: paginacionEmitidos,
  totalPaginas: totalPaginasEmitidos,
  hayDocumentosEmitidos,
  documentosBorrador,
  documentosPendienteFirma,
  documentosFirmados,
  documentosEnviados,
  documentosEntregados,
  estadisticas: estadisticasEmitidos,
  obtenerDocumentosEmitidos,
  eliminarDocumentoEmitido,
  buscarDocumentos: buscarDocumentosEmitidos,
  filtrarPorEstado: filtrarPorEstadoEmitidos,
  filtrarPorFechas: filtrarPorFechasEmitidos,
  limpiarError: limpiarErrorEmitidos
} = useDocumentosEmitidos()

const {
  documentosRecibidos,
  loading: loadingRecibidos,
  error: errorRecibidos,
  paginacion: paginacionRecibidos,
  totalPaginas: totalPaginasRecibidos,
  hayDocumentosRecibidos,
  documentosPendientes,
  documentosEnRevision,
  documentosDerivados,
  documentosAtendidos,
  documentosArchivados,
  estadisticas: estadisticasRecibidos,
  obtenerDocumentosRecibidos,
  eliminarDocumentoRecibido,
  buscarDocumentos: buscarDocumentosRecibidos,
  filtrarPorEstado: filtrarPorEstadoRecibidos,
  filtrarPorFechas: filtrarPorFechasRecibidos,
  limpiarError: limpiarErrorRecibidos
} = useDocumentosRecibidos()

// Estado reactivo
const pestanaActiva = ref<'emitidos' | 'recepcionados'>('emitidos')
const terminoBusquedaEmitidos = ref('')
const terminoBusquedaRecibidos = ref('')
const filtrosEmitidos = ref({
  busqueda: '',
  estado: '',
  fecha_desde: '',
  fecha_hasta: ''
})
const filtrosRecibidos = ref({
  busqueda: '',
  estado: '',
  fecha_desde: '',
  fecha_hasta: ''
})

// Debounce para búsqueda
let timeoutBusquedaEmitidos: NodeJS.Timeout | null = null
let timeoutBusquedaRecibidos: NodeJS.Timeout | null = null

const manejarBusquedaEmitidos = (evento: Event) => {
  const target = evento.target as HTMLInputElement
  filtrosEmitidos.value.busqueda = target.value
  
  if (timeoutBusquedaEmitidos) {
    clearTimeout(timeoutBusquedaEmitidos)
  }
  
  timeoutBusquedaEmitidos = setTimeout(() => {
    buscarDocumentosEmitidos(filtrosEmitidos.value.busqueda)
  }, 300)
}

const manejarBusquedaRecibidos = (evento: Event) => {
  const target = evento.target as HTMLInputElement
  filtrosRecibidos.value.busqueda = target.value
  
  if (timeoutBusquedaRecibidos) {
    clearTimeout(timeoutBusquedaRecibidos)
  }
  
  timeoutBusquedaRecibidos = setTimeout(() => {
    buscarDocumentosRecibidos(filtrosRecibidos.value.busqueda)
  }, 300)
}

// Métodos para documentos emitidos
const aplicarFiltrosEmitidos = () => {
  if (filtrosEmitidos.value.estado) {
    filtrarPorEstadoEmitidos(filtrosEmitidos.value.estado as any)
  }
  if (filtrosEmitidos.value.fecha_desde && filtrosEmitidos.value.fecha_hasta) {
    filtrarPorFechasEmitidos(filtrosEmitidos.value.fecha_desde, filtrosEmitidos.value.fecha_hasta)
  }
}

const limpiarFiltrosEmitidos = () => {
  filtrosEmitidos.value = {
    busqueda: '',
    estado: '',
    fecha_desde: '',
    fecha_hasta: ''
  }
  obtenerDocumentosEmitidos()
}

const cargarDocumentosEmitidos = () => {
  obtenerDocumentosEmitidos()
}



// Métodos para documentos recibidos
const aplicarFiltrosRecibidos = () => {
  if (filtrosRecibidos.value.estado) {
    filtrarPorEstadoRecibidos(filtrosRecibidos.value.estado as any)
  }
  if (filtrosRecibidos.value.fecha_desde && filtrosRecibidos.value.fecha_hasta) {
    filtrarPorFechasRecibidos(filtrosRecibidos.value.fecha_desde, filtrosRecibidos.value.fecha_hasta)
  }
}

const limpiarFiltrosRecibidos = () => {
  filtrosRecibidos.value = {
    busqueda: '',
    estado: '',
    fecha_desde: '',
    fecha_hasta: ''
  }
  obtenerDocumentosRecibidos()
}

const cargarDocumentosRecibidos = () => {
  obtenerDocumentosRecibidos()
}





// Funciones de utilidad adicionales
const formatearFecha = (fecha: string) => {
  if (!fecha) return ''
  return new Date(fecha).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: '2-digit',
    day: '2-digit'
  })
}

const getEstadoClaseEmitidos = (estado: string) => {
  const clases = {
    'Borrador': 'bg-gray-100 text-gray-800',
    'Pendiente Firma': 'bg-yellow-100 text-yellow-800',
    'Firmado': 'bg-blue-100 text-blue-800',
    'Enviado': 'bg-purple-100 text-purple-800',
    'Entregado': 'bg-green-100 text-green-800'
  }
  return clases[estado as keyof typeof clases] || 'bg-gray-100 text-gray-800'
}

const getEstadoClaseRecibidos = (estado: string) => {
  const clases = {
    'Pendiente': 'bg-yellow-100 text-yellow-800',
    'En Revisión': 'bg-blue-100 text-blue-800',
    'Derivado': 'bg-purple-100 text-purple-800',
    'Atendido': 'bg-green-100 text-green-800',
    'Archivado': 'bg-gray-100 text-gray-800'
  }
  return clases[estado as keyof typeof clases] || 'bg-gray-100 text-gray-800'
}

// Funciones de paginación corregidas
const paginaAnteriorEmitidos = () => {
  if (paginacionEmitidos.value.page > 1) {
    obtenerDocumentosEmitidos({
      ...filtrosEmitidos.value,
      page: paginacionEmitidos.value.page - 1,
      limit: paginacionEmitidos.value.limit
    })
  }
}

const paginaSiguienteEmitidos = () => {
  if (paginacionEmitidos.value.page < totalPaginasEmitidos.value) {
    obtenerDocumentosEmitidos({
      ...filtrosEmitidos.value,
      page: paginacionEmitidos.value.page + 1,
      limit: paginacionEmitidos.value.limit
    })
  }
}

const paginaAnteriorRecibidos = () => {
  if (paginacionRecibidos.value.page > 1) {
    obtenerDocumentosRecibidos({
      ...filtrosRecibidos.value,
      page: paginacionRecibidos.value.page - 1,
      limit: paginacionRecibidos.value.limit
    })
  }
}

const paginaSiguienteRecibidos = () => {
  if (paginacionRecibidos.value.page < totalPaginasRecibidos.value) {
    obtenerDocumentosRecibidos({
      ...filtrosRecibidos.value,
      page: paginacionRecibidos.value.page + 1,
      limit: paginacionRecibidos.value.limit
    })
  }
}

// Cargar datos iniciales
onMounted(async () => {
  await Promise.all([
    obtenerDocumentosEmitidos(),
    obtenerDocumentosRecibidos()
  ])
})

// Limpiar timeouts al desmontar
onUnmounted(() => {
  if (timeoutBusquedaEmitidos) {
    clearTimeout(timeoutBusquedaEmitidos)
  }
  if (timeoutBusquedaRecibidos) {
    clearTimeout(timeoutBusquedaRecibidos)
  }
})
</script>