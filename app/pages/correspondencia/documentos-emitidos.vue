<template>
  <div class="p-6 bg-gray-50 min-h-screen">
    <!-- Header -->
    <div class="mb-6">
      <h1 class="text-3xl font-bold text-gray-900 mb-2">Documentos Emitidos</h1>
      <p class="text-gray-600">Gestión de documentos emitidos por la institución</p>
    </div>

    <!-- Estadísticas -->
    <div class="grid grid-cols-1 md:grid-cols-5 gap-4 mb-6">
      <div class="bg-white p-4 rounded-lg shadow">
        <div class="flex items-center">
          <div class="p-2 bg-blue-100 rounded-lg">
            <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
            </svg>
          </div>
          <div class="ml-4">
            <p class="text-sm font-medium text-gray-600">Total</p>
            <p class="text-2xl font-semibold text-gray-900">{{ totalDocumentos }}</p>
          </div>
        </div>
      </div>

      <div class="bg-white p-4 rounded-lg shadow">
        <div class="flex items-center">
          <div class="p-2 bg-yellow-100 rounded-lg">
            <svg class="w-6 h-6 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
            </svg>
          </div>
          <div class="ml-4">
            <p class="text-sm font-medium text-gray-600">Borradores</p>
            <p class="text-2xl font-semibold text-gray-900">{{ documentosBorrador.length }}</p>
          </div>
        </div>
      </div>

      <div class="bg-white p-4 rounded-lg shadow">
        <div class="flex items-center">
          <div class="p-2 bg-orange-100 rounded-lg">
            <svg class="w-6 h-6 text-orange-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
            </svg>
          </div>
          <div class="ml-4">
            <p class="text-sm font-medium text-gray-600">Pendiente Firma</p>
            <p class="text-2xl font-semibold text-gray-900">{{ documentosPendienteFirma.length }}</p>
          </div>
        </div>
      </div>

      <div class="bg-white p-4 rounded-lg shadow">
        <div class="flex items-center">
          <div class="p-2 bg-purple-100 rounded-lg">
            <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 16H6a2 2 0 01-2-2V6a2 2 0 012-2h8a2 2 0 012 2v2m-6 12h8a2 2 0 002-2v-8a2 2 0 00-2-2h-8a2 2 0 00-2 2v8a2 2 0 002 2z"></path>
            </svg>
          </div>
          <div class="ml-4">
            <p class="text-sm font-medium text-gray-600">Enviados</p>
            <p class="text-2xl font-semibold text-gray-900">{{ documentosEnviados.length }}</p>
          </div>
        </div>
      </div>

      <div class="bg-white p-4 rounded-lg shadow">
        <div class="flex items-center">
          <div class="p-2 bg-green-100 rounded-lg">
            <svg class="w-6 h-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
            </svg>
          </div>
          <div class="ml-4">
            <p class="text-sm font-medium text-gray-600">Entregados</p>
            <p class="text-2xl font-semibold text-gray-900">{{ documentosEntregados.length }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Formulario de Documento -->
    <div class="bg-white rounded-lg shadow mb-6">
      <div class="px-6 py-4 border-b border-gray-200">
        <h2 class="text-lg font-semibold text-gray-900">
          {{ modoEdicion ? 'Editar Documento' : 'Nuevo Documento Emitido' }}
        </h2>
      </div>
      
      <form @submit.prevent="guardarDocumento" class="p-6">
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          <!-- Número de Documento -->
          <div>
            <label for="nro_documento" class="block text-sm font-medium text-gray-700 mb-2">
              Número de Documento *
            </label>
            <input
              id="nro_documento"
              v-model="formularioDocumento.nro_documento"
              type="text"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              placeholder="Ej: DOC-2024-001"
            />
          </div>

          <!-- Fecha de Emisión -->
          <div>
            <label for="fecha_emision" class="block text-sm font-medium text-gray-700 mb-2">
              Fecha de Emisión *
            </label>
            <input
              id="fecha_emision"
              v-model="formularioDocumento.fecha_emision"
              type="date"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
            />
          </div>

          <!-- Destinatario -->
          <div>
            <label for="destinatario" class="block text-sm font-medium text-gray-700 mb-2">
              Destinatario *
            </label>
            <input
              id="destinatario"
              v-model="formularioDocumento.destinatario"
              type="text"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              placeholder="Nombre del destinatario"
            />
          </div>

          <!-- Tipo de Documento -->
          <div>
            <label for="tipo_codigo" class="block text-sm font-medium text-gray-700 mb-2">
              Tipo de Documento *
            </label>
            <select
              id="tipo_codigo"
              v-model="formularioDocumento.tipo_codigo"
              required
              @change="actualizarTipoNombre"
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="">Seleccionar tipo</option>
              <option
                v-for="tipo in tiposEmitidos"
                :key="tipo.codigo"
                :value="tipo.codigo"
              >
                {{ tipo.codigo }} - {{ tipo.nombre }}
              </option>
            </select>
          </div>

          <!-- Estado -->
          <div>
            <label for="estado" class="block text-sm font-medium text-gray-700 mb-2">
              Estado
            </label>
            <select
              id="estado"
              v-model="formularioDocumento.estado"
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="Borrador">Borrador</option>
              <option value="Pendiente Firma">Pendiente Firma</option>
              <option value="Firmado">Firmado</option>
              <option value="Enviado">Enviado</option>
              <option value="Entregado">Entregado</option>
            </select>
          </div>

          <!-- URL del Archivo -->
          <div>
            <label for="archivo_url" class="block text-sm font-medium text-gray-700 mb-2">
              URL del Archivo
            </label>
            <input
              id="archivo_url"
              v-model="formularioDocumento.archivo_url"
              type="url"
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              placeholder="https://ejemplo.com/archivo.pdf"
            />
          </div>
        </div>

        <!-- Asunto -->
        <div class="mt-6">
          <label for="asunto" class="block text-sm font-medium text-gray-700 mb-2">
            Asunto *
          </label>
          <input
            id="asunto"
            v-model="formularioDocumento.asunto"
            type="text"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
            placeholder="Asunto del documento"
          />
        </div>

        <!-- Observaciones -->
        <div class="mt-6">
          <label for="observaciones" class="block text-sm font-medium text-gray-700 mb-2">
            Observaciones
          </label>
          <textarea
            id="observaciones"
            v-model="formularioDocumento.observaciones"
            rows="3"
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
            placeholder="Observaciones adicionales..."
          ></textarea>
        </div>

        <!-- Botones -->
        <div class="mt-6 flex justify-end space-x-3">
          <button
            v-if="modoEdicion"
            type="button"
            @click="cancelarEdicion"
            class="px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            Cancelar
          </button>
          <button
            type="submit"
            :disabled="loading"
            class="px-4 py-2 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50"
          >
            {{ loading ? 'Guardando...' : (modoEdicion ? 'Actualizar' : 'Crear') }}
          </button>
        </div>
      </form>
    </div>

    <!-- Filtros de Búsqueda -->
    <div class="bg-white rounded-lg shadow mb-6">
      <div class="px-6 py-4 border-b border-gray-200">
        <h3 class="text-lg font-semibold text-gray-900">Filtros de Búsqueda</h3>
      </div>
      
      <div class="p-6">
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-4">
          <!-- Búsqueda General -->
          <div>
            <label for="busqueda" class="block text-sm font-medium text-gray-700 mb-2">
              Búsqueda General
            </label>
            <input
              id="busqueda"
              v-model="filtrosBusqueda.busqueda"
              @input="manejarBusqueda"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              placeholder="Buscar por número, destinatario, asunto..."
            />
          </div>

          <!-- Filtro por Estado -->
          <div>
            <label for="filtro_estado" class="block text-sm font-medium text-gray-700 mb-2">
              Estado
            </label>
            <select
              id="filtro_estado"
              v-model="filtrosBusqueda.estado"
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

          <!-- Filtro por Tipo -->
          <div>
            <label for="filtro_tipo" class="block text-sm font-medium text-gray-700 mb-2">
              Tipo de Documento
            </label>
            <select
              id="filtro_tipo"
              v-model="filtrosBusqueda.tipo_codigo"
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
            >
              <option value="">Todos los tipos</option>
              <option
                v-for="tipo in tiposEmitidos"
                :key="tipo.codigo"
                :value="tipo.codigo"
              >
                {{ tipo.codigo }} - {{ tipo.nombre }}
              </option>
            </select>
          </div>

          <!-- Fecha Desde -->
          <div>
            <label for="fecha_desde" class="block text-sm font-medium text-gray-700 mb-2">
              Fecha Desde
            </label>
            <input
              id="fecha_desde"
              v-model="filtrosBusqueda.fecha_desde"
              type="date"
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
            />
          </div>

          <!-- Fecha Hasta -->
          <div>
            <label for="fecha_hasta" class="block text-sm font-medium text-gray-700 mb-2">
              Fecha Hasta
            </label>
            <input
              id="fecha_hasta"
              v-model="filtrosBusqueda.fecha_hasta"
              type="date"
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
            />
          </div>
        </div>

        <!-- Botones de Filtros -->
        <div class="mt-4 flex justify-end space-x-3">
          <button
            @click="limpiarFiltros"
            class="px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            Limpiar Filtros
          </button>
          <button
            @click="aplicarFiltros"
            class="px-4 py-2 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            Aplicar Filtros
          </button>
        </div>
      </div>
    </div>

    <!-- Mensaje de Error -->
    <div v-if="error" class="bg-red-50 border border-red-200 rounded-md p-4 mb-6">
      <div class="flex">
        <div class="flex-shrink-0">
          <svg class="h-5 w-5 text-red-400" viewBox="0 0 20 20" fill="currentColor">
            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
          </svg>
        </div>
        <div class="ml-3">
          <h3 class="text-sm font-medium text-red-800">Error</h3>
          <div class="mt-2 text-sm text-red-700">
            <p>{{ error }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Tabla de Documentos -->
    <div class="bg-white rounded-lg shadow">
      <div class="px-6 py-4 border-b border-gray-200">
        <h3 class="text-lg font-semibold text-gray-900">Lista de Documentos Emitidos</h3>
      </div>
      
      <div v-if="loading" class="p-6 text-center">
        <div class="inline-flex items-center px-4 py-2 font-semibold leading-6 text-sm shadow rounded-md text-white bg-blue-500 hover:bg-blue-400 transition ease-in-out duration-150 cursor-not-allowed">
          <svg class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
            <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
            <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
          </svg>
          Cargando documentos...
        </div>
      </div>

      <div v-else-if="!hayDocumentosEmitidos" class="p-6 text-center text-gray-500">
        <svg class="mx-auto h-12 w-12 text-gray-400" stroke="currentColor" fill="none" viewBox="0 0 48 48">
          <path d="M34 40h10v-4a6 6 0 00-10.712-3.714M34 40H14m20 0v-4a9.971 9.971 0 00-.712-3.714M14 40H4v-4a6 6 0 0110.713-3.714M14 40v-4c0-1.313.253-2.566.713-3.714m0 0A10.003 10.003 0 0124 26c4.21 0 7.813 2.602 9.288 6.286M30 14a6 6 0 11-12 0 6 6 0 0112 0zm12 6a4 4 0 11-8 0 4 4 0 018 0zm-28 0a4 4 0 11-8 0 4 4 0 018 0z" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" />
        </svg>
        <h3 class="mt-2 text-sm font-medium text-gray-900">No hay documentos emitidos</h3>
        <p class="mt-1 text-sm text-gray-500">Comience creando un nuevo documento emitido.</p>
      </div>

      <div v-else class="overflow-x-auto">
        <table class="min-w-full divide-y divide-gray-200">
          <thead class="bg-gray-50">
            <tr>
              <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Documento
              </th>
              <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Destinatario
              </th>
              <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Asunto
              </th>
              <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Tipo
              </th>
              <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Estado
              </th>
              <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                Fecha Emisión
              </th>
              <th scope="col" class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase tracking-wider">
                Acciones
              </th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <tr v-for="documento in documentosEmitidos" :key="documento.id" class="hover:bg-gray-50">
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="text-sm font-medium text-gray-900">{{ documento.nro_documento }}</div>
                <div class="text-sm text-gray-500">ID: {{ documento.id.substring(0, 8) }}...</div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="text-sm text-gray-900">{{ documento.destinatario }}</div>
              </td>
              <td class="px-6 py-4">
                <div class="text-sm text-gray-900 max-w-xs truncate" :title="documento.asunto">
                  {{ documento.asunto }}
                </div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <div class="text-sm text-gray-900">{{ documento.tipo_codigo }}</div>
                <div class="text-sm text-gray-500">{{ documento.tipo_nombre }}</div>
              </td>
              <td class="px-6 py-4 whitespace-nowrap">
                <span :class="getEstadoClase(documento.estado)" class="inline-flex px-2 py-1 text-xs font-semibold rounded-full">
                  {{ documento.estado }}
                </span>
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                {{ formatearFecha(documento.fecha_emision) }}
              </td>
              <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                <div class="flex justify-end space-x-2">
                  <button
                    v-if="documento.archivo_url"
                    @click="abrirArchivo(documento.archivo_url)"
                    class="text-green-600 hover:text-green-900"
                    title="Ver archivo"
                  >
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
                    </svg>
                  </button>
                  <button
                    @click="editarDocumento(documento)"
                    class="text-blue-600 hover:text-blue-900"
                    title="Editar"
                  >
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                    </svg>
                  </button>
                  <button
                    @click="eliminarDocumento(documento.id)"
                    class="text-red-600 hover:text-red-900"
                    title="Eliminar"
                  >
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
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
      <div v-if="hayDocumentosEmitidos && totalPaginas > 1" class="bg-white px-4 py-3 flex items-center justify-between border-t border-gray-200 sm:px-6">
        <div class="flex-1 flex justify-between sm:hidden">
          <button
            @click="cambiarPagina(paginacion.page - 1)"
            :disabled="paginacion.page <= 1"
            class="relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Anterior
          </button>
          <button
            @click="cambiarPagina(paginacion.page + 1)"
            :disabled="paginacion.page >= totalPaginas"
            class="ml-3 relative inline-flex items-center px-4 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            Siguiente
          </button>
        </div>
        <div class="hidden sm:flex-1 sm:flex sm:items-center sm:justify-between">
          <div>
            <p class="text-sm text-gray-700">
              Mostrando
              <span class="font-medium">{{ (paginacion.page - 1) * paginacion.limit + 1 }}</span>
              a
              <span class="font-medium">{{ Math.min(paginacion.page * paginacion.limit, paginacion.total) }}</span>
              de
              <span class="font-medium">{{ paginacion.total }}</span>
              resultados
            </p>
          </div>
          <div>
            <nav class="relative z-0 inline-flex rounded-md shadow-sm -space-x-px" aria-label="Pagination">
              <button
                @click="cambiarPagina(paginacion.page - 1)"
                :disabled="paginacion.page <= 1"
                class="relative inline-flex items-center px-2 py-2 rounded-l-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <span class="sr-only">Anterior</span>
                <svg class="h-5 w-5" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true">
                  <path fill-rule="evenodd" d="M12.707 5.293a1 1 0 010 1.414L9.414 10l3.293 3.293a1 1 0 01-1.414 1.414l-4-4a1 1 0 010-1.414l4-4a1 1 0 011.414 0z" clip-rule="evenodd" />
                </svg>
              </button>
              
              <template v-for="pagina in Array.from({length: Math.min(5, totalPaginas)}, (_, i) => i + Math.max(1, paginacion.page - 2))" :key="pagina">
                <button
                  v-if="pagina <= totalPaginas"
                  @click="cambiarPagina(pagina)"
                  :class="[
                    pagina === paginacion.page
                      ? 'z-10 bg-blue-500 border-blue-500 text-blue-600'
                      : 'bg-white border-gray-300 text-gray-500 hover:bg-gray-50',
                    'relative inline-flex items-center px-4 py-2 border text-sm font-medium'
                  ]"
                >
                  {{ pagina }}
                </button>
              </template>
              
              <button
                @click="cambiarPagina(paginacion.page + 1)"
                :disabled="paginacion.page >= totalPaginas"
                class="relative inline-flex items-center px-2 py-2 rounded-r-md border border-gray-300 bg-white text-sm font-medium text-gray-500 hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
              >
                <span class="sr-only">Siguiente</span>
                <svg class="h-5 w-5" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor" aria-hidden="true">
                  <path fill-rule="evenodd" d="M7.293 14.707a1 1 0 010-1.414L10.586 10 7.293 6.707a1 1 0 011.414-1.414l4 4a1 1 0 010 1.414l-4 4a1 1 0 01-1.414 0z" clip-rule="evenodd" />
                </svg>
              </button>
            </nav>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import type { DocumentoEmitido } from '~/composables/useDocumentosEmitidos'
import { useDocumentosEmitidos } from '~/composables/useDocumentosEmitidos'
import { useDocumentosTipos } from '~/composables/useDocumentosTipos'

// Composables
const {
  documentosEmitidos,
  loading,
  error,
  paginacion,
  totalPaginas,
  hayDocumentosEmitidos,
  documentosBorrador,
  documentosPendienteFirma,
  documentosFirmados,
  documentosEnviados,
  documentosEntregados,
  estadisticas,
  obtenerDocumentosEmitidos,
  crearDocumentoEmitido,
  actualizarDocumentoEmitido,
  eliminarDocumentoEmitido,
  buscarDocumentos,
  filtrarPorEstado,
  filtrarPorFechas,
  limpiarError
} = useDocumentosEmitidos()

const {
  tiposEmitidos,
  obtenerDocumentosTipos
} = useDocumentosTipos()

// Estado reactivo
const modoEdicion = ref(false)
const documentoEditando = ref<string | null>(null)

const formularioDocumento = ref<{
  nro_documento: string
  fecha_emision: string
  destinatario: string
  asunto: string
  tipo_codigo: string
  tipo_nombre: string
  archivo_url: string
  estado: 'Borrador' | 'Pendiente Firma' | 'Firmado' | 'Enviado' | 'Entregado'
  observaciones: string
}>({
  nro_documento: '',
  fecha_emision: '',
  destinatario: '',
  asunto: '',
  tipo_codigo: '',
  tipo_nombre: '',
  archivo_url: '',
  estado: 'Borrador',
  observaciones: ''
})

const filtrosBusqueda = ref({
  busqueda: '',
  estado: '' as '' | 'Borrador' | 'Pendiente Firma' | 'Firmado' | 'Enviado' | 'Entregado',
  tipo_codigo: '',
  fecha_desde: '',
  fecha_hasta: ''
})

// Computed
const totalDocumentos = computed(() => paginacion.value.total)

// Métodos
const cargarDocumentos = async () => {
  await obtenerDocumentosEmitidos()
}

const cargarTipos = async () => {
  await obtenerDocumentosTipos()
}

const actualizarTipoNombre = () => {
  const tipoSeleccionado = tiposEmitidos.value.find(
    tipo => tipo.codigo === formularioDocumento.value.tipo_codigo
  )
  if (tipoSeleccionado) {
    formularioDocumento.value.tipo_nombre = tipoSeleccionado.nombre
  }
}

const guardarDocumento = async () => {
  try {
    limpiarError()
    
    if (modoEdicion.value && documentoEditando.value) {
      await actualizarDocumentoEmitido(documentoEditando.value, formularioDocumento.value)
    } else {
      await crearDocumentoEmitido(formularioDocumento.value)
    }
    
    limpiarFormulario()
    await cargarDocumentos()
  } catch (err) {
    console.error('Error al guardar documento:', err)
  }
}

const editarDocumento = (documento: DocumentoEmitido) => {
  modoEdicion.value = true
  documentoEditando.value = documento.id
  
  formularioDocumento.value = {
    nro_documento: documento.nro_documento || '',
    fecha_emision: documento.fecha_emision || '',
    destinatario: documento.destinatario || '',
    asunto: documento.asunto || '',
    tipo_codigo: documento.tipo_codigo || '',
    tipo_nombre: documento.tipo_nombre || '',
    archivo_url: documento.archivo_url || '',
    estado: documento.estado || 'Borrador',
    observaciones: documento.observaciones || ''
  }
}

const eliminarDocumento = async (id: string) => {
  if (confirm('¿Está seguro de que desea eliminar este documento?')) {
    try {
      await eliminarDocumentoEmitido(id)
      await cargarDocumentos()
    } catch (err) {
      console.error('Error al eliminar documento:', err)
    }
  }
}

const cancelarEdicion = () => {
  modoEdicion.value = false
  documentoEditando.value = null
  limpiarFormulario()
}

const limpiarFormulario = () => {
  formularioDocumento.value = {
    nro_documento: '',
    fecha_emision: '',
    destinatario: '',
    asunto: '',
    tipo_codigo: '',
    tipo_nombre: '',
    archivo_url: '',
    estado: 'Borrador',
    observaciones: ''
  }
}

// Implementación simple de debounce sin dependencias externas
let timeoutId: NodeJS.Timeout | null = null
const buscarDocumentosDebounced = (callback: () => Promise<void>) => {
  if (timeoutId) {
    clearTimeout(timeoutId)
  }
  timeoutId = setTimeout(callback, 300)
}

const manejarBusqueda = () => {
  buscarDocumentosDebounced(async () => {
    if (filtrosBusqueda.value.busqueda.trim()) {
      await buscarDocumentos(filtrosBusqueda.value.busqueda)
    } else {
      await cargarDocumentos()
    }
  })
}

const aplicarFiltros = async () => {
  const filtros: any = {}
  
  if (filtrosBusqueda.value.estado) {
    filtros.estado = filtrosBusqueda.value.estado
  }
  
  if (filtrosBusqueda.value.tipo_codigo) {
    filtros.tipo_codigo = filtrosBusqueda.value.tipo_codigo
  }
  
  if (filtrosBusqueda.value.fecha_desde) {
    filtros.fecha_desde = filtrosBusqueda.value.fecha_desde
  }
  
  if (filtrosBusqueda.value.fecha_hasta) {
    filtros.fecha_hasta = filtrosBusqueda.value.fecha_hasta
  }
  
  await obtenerDocumentosEmitidos({ filtros })
}

const limpiarFiltros = async () => {
  filtrosBusqueda.value = {
    busqueda: '',
    estado: '',
    tipo_codigo: '',
    fecha_desde: '',
    fecha_hasta: ''
  }
  await cargarDocumentos()
}

const cambiarPagina = async (nuevaPagina: number) => {
  if (nuevaPagina >= 1 && nuevaPagina <= totalPaginas.value) {
    await obtenerDocumentosEmitidos({ page: nuevaPagina })
  }
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return 'Sin fecha'
  return new Date(fecha).toLocaleDateString('es-ES')
}

const getEstadoClase = (estado: string) => {
  const clases = {
    'Borrador': 'bg-gray-100 text-gray-800',
    'Pendiente Firma': 'bg-yellow-100 text-yellow-800',
    'Firmado': 'bg-orange-100 text-orange-800',
    'Enviado': 'bg-blue-100 text-blue-800',
    'Entregado': 'bg-green-100 text-green-800'
  }
  return clases[estado as keyof typeof clases] || 'bg-gray-100 text-gray-800'
}

const abrirArchivo = (url: string) => {
  window.open(url, '_blank')
}

// Inicialización
onMounted(async () => {
  await Promise.all([
    cargarDocumentos(),
    cargarTipos()
  ])
})
</script>