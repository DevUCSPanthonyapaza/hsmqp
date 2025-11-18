<template>
  <div class="space-y-6">
    <h3 class="text-lg font-semibold text-gray-900">Información del Documento</h3>
    
    <!-- Tipo de Documento -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Tipo de Documento <span class="text-red-500">*</span>
        </label>
        <select
          v-model="formData.tipo_documento_id"
          @change="cargarSerieNumero"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          required
        >
          <option value="">Seleccionar...</option>
          <option 
            v-for="tipo in tiposDocumento" 
            :key="tipo.id" 
            :value="tipo.id"
          >
            {{ tipo.nombre }}
          </option>
        </select>
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Serie <span class="text-red-500">*</span>
        </label>
        <input
          v-model="formData.serie"
          type="text"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg bg-gray-50"
          placeholder="001"
          readonly
        />
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Número <span class="text-red-500">*</span>
        </label>
        <input
          v-model="formData.numero"
          type="text"
          class="w-full px-3 py-2 border border-gray-300 rounded-lg bg-gray-50"
          placeholder="0000001"
          readonly
        />
      </div>
    </div>

    <!-- Tipo de Búsqueda -->
    <div>
      <label class="block text-sm font-medium text-gray-700 mb-2">
        ¿Cómo desea registrar el pago?
      </label>
      <div class="grid grid-cols-1 md:grid-cols-4 gap-3">
        <button
          type="button"
          @click="cambiarTipoBusqueda('hermano')"
          class="px-4 py-3 rounded-lg border-2 transition-all"
          :class="tipoBusqueda === 'hermano' 
            ? 'border-purple-500 bg-purple-50 text-purple-700' 
            : 'border-gray-300 hover:border-gray-400'"
        >
          <div class="flex items-center justify-center space-x-2">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
            </svg>
            <span class="font-medium">Hermano Individual</span>
          </div>
        </button>

        <button
          type="button"
          @click="cambiarTipoBusqueda('cuadrilla')"
          class="px-4 py-3 rounded-lg border-2 transition-all"
          :class="tipoBusqueda === 'cuadrilla' 
            ? 'border-purple-500 bg-purple-50 text-purple-700' 
            : 'border-gray-300 hover:border-gray-400'"
        >
          <div class="flex items-center justify-center space-x-2">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
            </svg>
            <span class="font-medium">Pago por Cuadrilla</span>
          </div>
        </button>

        <button
          type="button"
          @click="cambiarTipoBusqueda('categoria')"
          class="px-4 py-3 rounded-lg border-2 transition-all"
          :class="tipoBusqueda === 'categoria' 
            ? 'border-purple-500 bg-purple-50 text-purple-700' 
            : 'border-gray-300 hover:border-gray-400'"
        >
          <div class="flex items-center justify-center space-x-2">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10"></path>
            </svg>
            <span class="font-medium">Pago por Categoría</span>
          </div>
        </button>

        <button
          type="button"
          @click="cambiarTipoBusqueda('publico')"
          class="px-4 py-3 rounded-lg border-2 transition-all"
          :class="tipoBusqueda === 'publico' 
            ? 'border-purple-500 bg-purple-50 text-purple-700' 
            : 'border-gray-300 hover:border-gray-400'"
        >
          <div class="flex items-center justify-center space-x-2">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z"></path>
            </svg>
            <span class="font-medium">Público General</span>
          </div>
        </button>
      </div>
    </div>

    <!-- Búsqueda Individual -->
    <div v-if="tipoBusqueda === 'hermano'" class="space-y-4">
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Buscar Hermano
        </label>
        <div class="flex space-x-2">
          <div class="flex-1">
            <input
              v-model="busquedaHermano"
              @input="buscarHermanosDinamico"
              type="text"
              placeholder="Buscar por código, DNI o nombre... (mínimo 1 carácter)"
              class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
            />
          </div>
        </div>
      </div>

      <!-- Resultados de búsqueda dinámica -->
      <div v-if="resultadosBusqueda.length > 0" class="border border-gray-300 rounded-lg overflow-hidden max-h-80 overflow-y-auto">
        <div class="bg-gray-50 px-4 py-2 border-b">
          <p class="text-sm font-medium text-gray-700">{{ resultadosBusqueda.length }} hermanos encontrados</p>
        </div>
        <div class="divide-y divide-gray-200">
          <div 
            v-for="hermano in resultadosBusqueda" 
            :key="hermano.id"
            @click="seleccionarHermanoDeBusqueda(hermano)"
            class="px-4 py-3 hover:bg-purple-50 cursor-pointer transition-colors border-l-4"
            :class="getEstadoHermanoClase(hermano.estado_actual)"
          >
            <div class="flex items-center justify-between">
              <div>
                <p class="font-medium text-gray-900">
                  {{ hermano.nombres }} {{ hermano.apellidos }}
                </p>
                <p class="text-sm text-gray-600">
                  Código: {{ hermano.codigo_hermano }} | DNI: {{ hermano.numero_documento }}
                </p>
                <div class="flex items-center space-x-2 mt-1">
                  <span 
                    class="px-2 py-0.5 text-xs font-medium rounded-full"
                    :class="getEstadoBadgeClase(hermano.estado_actual)"
                  >
                    {{ getEstadoTexto(hermano.estado_actual) }}
                  </span>
                  <span class="text-xs text-gray-500">{{ hermano.categorias }}</span>
                </div>
                <!-- Mensaje de estado -->
                <div class="mt-2 text-xs" :class="getEstadoMensajeClase(hermano.estado_actual)">
                  {{ getEstadoMensaje(hermano.estado_actual) }}
                </div>
              </div>
              <svg class="w-5 h-5 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path>
              </svg>
            </div>
          </div>
        </div>
      </div>

      <!-- Hermano Seleccionado -->
      <div v-if="hermanoSeleccionado" class="p-4 border rounded-lg" :class="getEstadoContainerClase(hermanoSeleccionado.estado_actual)">
        <div class="flex items-center justify-between">
          <div class="flex items-center space-x-3">
            <div class="w-12 h-12 rounded-full flex items-center justify-center text-white font-bold" :class="getEstadoAvatarClase(hermanoSeleccionado.estado_actual)">
              {{ hermanoSeleccionado.nombres?.charAt(0) }}{{ hermanoSeleccionado.apellidos?.charAt(0) }}
            </div>
            <div>
              <p class="font-semibold text-gray-900">
                {{ hermanoSeleccionado.nombres }} {{ hermanoSeleccionado.apellidos }}
              </p>
              <p class="text-sm text-gray-600">
                DNI: {{ hermanoSeleccionado.numero_documento }} | 
                Código: {{ hermanoSeleccionado.codigo_hermano }}
              </p>
              <div class="flex items-center space-x-2 mt-1">
                <span 
                  class="px-2 py-0.5 text-xs font-medium rounded-full"
                  :class="getEstadoBadgeClase(hermanoSeleccionado.estado_actual)"
                >
                  {{ getEstadoTexto(hermanoSeleccionado.estado_actual) }}
                </span>
              </div>
            </div>
          </div>
          <button
            type="button"
            @click="limpiarHermano"
            class="text-red-600 hover:text-red-800"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
            </svg>
          </button>
        </div>

        <!-- Sección de aprobación para hermanos suspendidos -->
        <div v-if="hermanoSeleccionado.estado_actual === 'suspendido'" class="mt-4 p-4 bg-red-50 border border-red-200 rounded-lg">
          <div class="flex items-start space-x-3">
            <svg class="w-5 h-5 text-red-600 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
            </svg>
            <div>
              <h4 class="text-sm font-medium text-red-900">Hermano Suspendido</h4>
              <p class="text-sm text-red-700 mt-1">
                No se puede procesar el pago. Este hermano se encuentra suspendido.
              </p>
              <button
                type="button"
                @click="solicitarAprobacionIndividual"
                class="mt-3 px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm"
              >
                Solicitar Aprobación al Mayordomo
              </button>
            </div>
          </div>
        </div>

        <!-- Sección para hermanos que requieren aprobación por otros estados -->
        <div v-else-if="!estadoPermitePago(hermanoSeleccionado.estado_actual)" class="mt-4 p-4 bg-yellow-50 border border-yellow-200 rounded-lg">
          <div class="flex items-start space-x-3">
            <svg class="w-5 h-5 text-yellow-600 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.35 16.5c-.77.833.192 2.5 1.732 2.5z"></path>
            </svg>
            <div class="flex-1">
              <h4 class="text-sm font-medium text-yellow-900 mb-2">Se requiere aprobación del Mayordomo</h4>
              <p class="text-sm text-yellow-700 mb-3">
                Este hermano necesita autorización especial para realizar el pago debido a su estado actual.
              </p>
              <div class="space-y-3">
                <div>
                  <label class="block text-sm font-medium text-yellow-900 mb-1">
                    Justificación para la aprobación:
                  </label>
                  <textarea
                    v-model="justificacionAprobacion"
                    rows="3"
                    placeholder="Explique por qué se requiere la aprobación especial..."
                    class="w-full px-3 py-2 border border-yellow-300 rounded-lg focus:ring-2 focus:ring-yellow-500 focus:border-transparent resize-none"
                  ></textarea>
                </div>
                <div class="flex space-x-3">
                  <button
                    type="button"
                    @click="solicitarAprobacionIndividual"
                    class="px-4 py-2 bg-yellow-600 text-white rounded-lg hover:bg-yellow-700 transition-colors"
                  >
                    Solicitar Aprobación
                  </button>
                  <button
                    type="button"
                    @click="limpiarHermano"
                    class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
                  >
                    Cancelar
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Búsqueda por Cuadrilla -->
    <div v-if="tipoBusqueda === 'cuadrilla'" class="space-y-4">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <!-- Paso 1: Seleccionar Categoría PRINCIPAL -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            1. Seleccionar Categoría <span class="text-red-500">*</span>
          </label>
          <select
            v-model="categoriaSeleccionada"
            @change="cargarCuadrillasPorCategoria"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="">Seleccionar categoría...</option>
            <option 
              v-for="categoria in categoriasPrincipales" 
              :key="categoria.id" 
              :value="categoria.id"
            >
              {{ categoria.nombre }}
            </option>
          </select>
        </div>

        <!-- Paso 2: Seleccionar Cuadrilla (solo visible si hay categoría seleccionada) -->
        <div v-if="categoriaSeleccionada">
          <label class="block text-sm font-medium text-gray-700 mb-2">
            2. Seleccionar Cuadrilla <span class="text-red-500">*</span>
          </label>
          <select
            v-model="cuadrillaSeleccionada"
            @change="cargarHermanosCuadrilla"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
            :disabled="cuadrillasFiltradas.length === 0"
          >
            <option value="">{{ cuadrillasFiltradas.length === 0 ? 'No hay cuadrillas disponibles' : 'Seleccionar cuadrilla...' }}</option>
            <option 
              v-for="cuadrilla in cuadrillasFiltradas" 
              :key="cuadrilla.id" 
              :value="cuadrilla.id"
            >
              Cuadrilla {{ cuadrilla.numero_cuadrilla }} - {{ cuadrilla.nombre }} ({{ cuadrilla.total_hermanos || 0 }} hermanos)
            </option>
          </select>
        </div>

        <!-- Búsqueda en cuadrilla (solo visible si hay hermanos cargados) -->
        <div v-if="hermanosCuadrilla.length > 0" class="md:col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Buscar hermano en la cuadrilla seleccionada
          </label>
          <input
            v-model="busquedaEnCuadrilla"
            type="text"
            placeholder="Buscar por nombre, código o DNI..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>
      </div>

      <!-- Resumen de estados -->
      <div v-if="hermanosCuadrilla.length > 0" class="bg-gray-50 rounded-lg p-4">
        <h4 class="text-sm font-medium text-gray-900 mb-3">Resumen de Estados</h4>
        <div class="grid grid-cols-4 gap-4 text-sm">
          <div class="text-center">
            <div class="text-2xl font-bold text-green-600">{{ contarHermanosPorEstado('HABILITADO') }}</div>
            <div class="text-gray-600">Habilitados</div>
          </div>
          <div class="text-center">
            <div class="text-2xl font-bold text-blue-600">{{ contarHermanosPorEstado('LICENCIA') }}</div>
            <div class="text-gray-600">En Licencia</div>
          </div>
          <div class="text-center">
            <div class="text-2xl font-bold text-yellow-600">{{ contarHermanosPorEstado('requiere_aprobacion') }}</div>
            <div class="text-gray-600">Requieren Aprobación</div>
          </div>
          <div class="text-center">
            <div class="text-2xl font-bold text-red-600">{{ contarHermanosPorEstado('SUSPENDIDO') }}</div>
            <div class="text-gray-600">Suspendidos</div>
          </div>
        </div>
      </div>

      <!-- Tabla de hermanos de la cuadrilla -->
      <div v-if="hermanosCuadrilla.length > 0" class="border border-gray-300 rounded-lg overflow-hidden">
        <div class="overflow-x-auto max-h-96">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50 sticky top-0">
              <tr>
                <th class="px-4 py-3 text-left">
                  <input
                    type="checkbox"
                    @change="seleccionarTodosHabilitados"
                    :checked="todosHabilitadosSeleccionados"
                    class="rounded border-gray-300 text-purple-600 focus:ring-purple-500"
                  />
                </th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Código</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Hermano</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">DNI</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Estado</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Cuadrilla</th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr 
                v-for="hermano in hermanosCuadrillaFiltrados" 
                :key="hermano.id"
                class="hover:bg-gray-50 border-l-4"
                :class="getEstadoHermanoClase(hermano.estado_actual)"
              >
                <td class="px-4 py-3">
                  <input
                    type="checkbox"
                    :value="hermano.id"
                    v-model="hermanosSeleccionados"
                    :disabled="!estadoPermitePago(hermano.estado_actual)"
                    class="rounded border-gray-300 text-purple-600 focus:ring-purple-500 disabled:opacity-50"
                  />
                </td>
                <td class="px-4 py-3 text-sm">{{ hermano.codigo_hermano }}</td>
                <td class="px-4 py-3">
                  <div class="text-sm font-medium text-gray-900">
                    {{ hermano.nombres }} {{ hermano.apellidos }}
                  </div>
                  <div class="text-xs mt-1" :class="getEstadoMensajeClase(hermano.estado_actual)">
                    {{ getEstadoMensaje(hermano.estado_actual) }}
                  </div>
                </td>
                <td class="px-4 py-3 text-sm text-gray-600">{{ hermano.numero_documento }}</td>
                <td class="px-4 py-3">
                  <span 
                    class="px-2 py-1 text-xs font-medium rounded-full"
                    :class="getEstadoBadgeClase(hermano.estado_actual)"
                  >
                    {{ getEstadoTexto(hermano.estado_actual) }}
                  </span>
                </td>
                <td class="px-4 py-3 text-sm text-gray-600">
                  {{ hermano.cuadrilla_nombre || 'N/A' }}
                </td>
              </tr>
            </tbody>
          </table>
        </div>
        <div class="px-4 py-3 bg-gray-50 border-t border-gray-200">
          <p class="text-sm text-gray-600">
            {{ hermanosSeleccionados.length }} de {{ hermanosCuadrillaFiltrados.length }} hermanos seleccionados
          </p>
          <div v-if="contarHermanosRequierenAprobacion > 0" class="mt-2">
            <button
              type="button"
              @click="solicitarAprobacionGrupo"
              class="px-4 py-2 bg-yellow-600 text-white rounded-lg hover:bg-yellow-700 transition-colors text-sm"
            >
              Solicitar Aprobación para {{ contarHermanosRequierenAprobacion }} hermano(s)
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Búsqueda por Categoría -->
    <div v-if="tipoBusqueda === 'categoria'" class="space-y-4">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <!-- Seleccionar Categoría -->
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Seleccionar Categoría <span class="text-red-500">*</span>
          </label>
          <select
            v-model="categoriaSeleccionada"
            @change="cargarHermanosPorCategoria"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="">Seleccionar categoría...</option>
            <option 
              v-for="categoria in categoriasPrincipales" 
              :key="categoria.id" 
              :value="categoria.id"
            >
              {{ categoria.nombre }}
            </option>
          </select>
        </div>

        <!-- Búsqueda en categoría -->
        <div v-if="hermanosCategoria.length > 0">
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Buscar hermano en la categoría
          </label>
          <input
            v-model="busquedaEnCategoria"
            type="text"
            placeholder="Buscar por nombre, código o DNI..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>
      </div>

      <!-- Resumen de estados para categoría -->
      <div v-if="hermanosCategoria.length > 0" class="bg-gray-50 rounded-lg p-4">
        <h4 class="text-sm font-medium text-gray-900 mb-3">Resumen de Estados - {{ nombreCategoriaSeleccionada }}</h4>
        <div class="grid grid-cols-4 gap-4 text-sm">
          <div class="text-center">
            <div class="text-2xl font-bold text-green-600">{{ contarHermanosCategoriaPorEstado('HABILITADO') }}</div>
            <div class="text-gray-600">Habilitados</div>
          </div>
          <div class="text-center">
            <div class="text-2xl font-bold text-blue-600">{{ contarHermanosCategoriaPorEstado('LICENCIA') }}</div>
            <div class="text-gray-600">En Licencia</div>
          </div>
          <div class="text-center">
            <div class="text-2xl font-bold text-yellow-600">{{ contarHermanosCategoriaPorEstado('requiere_aprobacion') }}</div>
            <div class="text-gray-600">Requieren Aprobación</div>
          </div>
          <div class="text-center">
            <div class="text-2xl font-bold text-red-600">{{ contarHermanosCategoriaPorEstado('SUSPENDIDO') }}</div>
            <div class="text-gray-600">Suspendidos</div>
          </div>
        </div>
      </div>

      <!-- Tabla de hermanos por categoría -->
      <div v-if="hermanosCategoria.length > 0" class="border border-gray-300 rounded-lg overflow-hidden">
        <div class="overflow-x-auto max-h-96">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50 sticky top-0">
              <tr>
                <th class="px-4 py-3 text-left">
                  <input
                    type="checkbox"
                    @change="seleccionarTodosHabilitadosCategoria"
                    :checked="todosHabilitadosSeleccionadosCategoria"
                    class="rounded border-gray-300 text-purple-600 focus:ring-purple-500"
                  />
                </th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Código</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Hermano</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">DNI</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Estado</th>
                <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">Cuadrilla</th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr 
                v-for="hermano in hermanosCategoriaFiltrados" 
                :key="hermano.id"
                class="hover:bg-gray-50 border-l-4"
                :class="getEstadoHermanoClase(hermano.estado_actual)"
              >
                <td class="px-4 py-3">
                  <input
                    type="checkbox"
                    :value="hermano.id"
                    v-model="hermanosSeleccionados"
                    :disabled="!estadoPermitePago(hermano.estado_actual)"
                    class="rounded border-gray-300 text-purple-600 focus:ring-purple-500 disabled:opacity-50"
                  />
                </td>
                <td class="px-4 py-3 text-sm">{{ hermano.codigo_hermano }}</td>
                <td class="px-4 py-3">
                  <div class="text-sm font-medium text-gray-900">
                    {{ hermano.nombres }} {{ hermano.apellidos }}
                  </div>
                  <div class="text-xs mt-1" :class="getEstadoMensajeClase(hermano.estado_actual)">
                    {{ getEstadoMensaje(hermano.estado_actual) }}
                  </div>
                </td>
                <td class="px-4 py-3 text-sm text-gray-600">{{ hermano.numero_documento }}</td>
                <td class="px-4 py-3">
                  <span 
                    class="px-2 py-1 text-xs font-medium rounded-full"
                    :class="getEstadoBadgeClase(hermano.estado_actual)"
                  >
                    {{ getEstadoTexto(hermano.estado_actual) }}
                  </span>
                </td>
                <td class="px-4 py-3 text-sm text-gray-600">
                  {{ hermano.cuadrilla_nombre || 'Sin cuadrilla' }}
                </td>
              </tr>
            </tbody>
          </table>
        </div>
        <div class="px-4 py-3 bg-gray-50 border-t border-gray-200">
          <p class="text-sm text-gray-600">
            {{ hermanosSeleccionados.length }} de {{ hermanosCategoriaFiltrados.length }} hermanos seleccionados
          </p>
          <div v-if="contarHermanosRequierenAprobacion > 0" class="mt-2">
            <button
              type="button"
              @click="solicitarAprobacionGrupo"
              class="px-4 py-2 bg-yellow-600 text-white rounded-lg hover:bg-yellow-700 transition-colors text-sm"
            >
              Solicitar Aprobación para {{ contarHermanosRequierenAprobacion }} hermano(s)
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Público General -->
    <div v-if="tipoBusqueda === 'publico'" class="space-y-4">
      <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Tipo de Documento
          </label>
          <select
            v-model="formData.receptor_tipo_documento"
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          >
            <option value="DNI">DNI</option>
            <option value="RUC">RUC</option>
            <option value="CE">Carnet de Extranjería</option>
            <option value="PASAPORTE">Pasaporte</option>
          </select>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Número de Documento
          </label>
          <input
            v-model="formData.receptor_numero_documento"
            type="text"
            placeholder="Ingrese número..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>

        <div class="md:col-span-2">
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Nombre / Razón Social
          </label>
          <input
            v-model="formData.receptor_nombre"
            type="text"
            placeholder="Ingrese nombre..."
            class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
          />
        </div>
      </div>
    </div>

    <!-- Botones de navegación -->
    <div class="flex justify-end pt-4 border-t border-gray-200">
      <button
        type="button"
        @click="siguiente"
        :disabled="!puedeAvanzar"
        class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors"
      >
        Siguiente
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch, onMounted } from 'vue'

const emit = defineEmits(['siguiente', 'actualizar-datos', 'solicitar-aprobacion'])

const props = defineProps({
  datosIniciales: {
    type: Object,
    default: () => ({})
  }
})

// Estado reactivo
const formData = ref({
  tipo_documento_id: '',
  serie: '',
  numero: '',
  tipo_receptor: 'hermano',
  receptor_id: null,
  receptor_tipo_documento: 'DNI',
  receptor_numero_documento: '',
  receptor_nombre: '',
  hermanos_ids: [] as string[],
  hermanos_detalles: [] as any[], // NUEVO: Para guardar detalles completos de hermanos
  requiere_aprobacion: false,
  justificacion_aprobacion: ''
})

const tipoBusqueda = ref<'hermano' | 'cuadrilla' | 'categoria' | 'publico'>('hermano')
const busquedaHermano = ref('')
const hermanoSeleccionado = ref<any>(null)
const resultadosBusqueda = ref<any[]>([])
const categoriaSeleccionada = ref('')
const cuadrillaSeleccionada = ref('')
const hermanosCuadrilla = ref<any[]>([])
const hermanosCategoria = ref<any[]>([])
const hermanosSeleccionados = ref<string[]>([])
const busquedaEnCuadrilla = ref('')
const busquedaEnCategoria = ref('')
const justificacionAprobacion = ref('')

// Datos de catálogos
const tiposDocumento = ref<any[]>([])
const categoriasPrincipales = ref<any[]>([])
const cuadrillas = ref<any[]>([])
const cuadrillasFiltradas = ref<any[]>([])

// Computed
const hermanosCuadrillaFiltrados = computed(() => {
  if (!busquedaEnCuadrilla.value) return hermanosCuadrilla.value
  
  const busqueda = busquedaEnCuadrilla.value.toLowerCase()
  return hermanosCuadrilla.value.filter(h => 
    h.nombres?.toLowerCase().includes(busqueda) ||
    h.apellidos?.toLowerCase().includes(busqueda) ||
    h.codigo_hermano?.toLowerCase().includes(busqueda) ||
    h.numero_documento?.toLowerCase().includes(busqueda)
  )
})

const hermanosCategoriaFiltrados = computed(() => {
  if (!busquedaEnCategoria.value) return hermanosCategoria.value
  
  const busqueda = busquedaEnCategoria.value.toLowerCase()
  return hermanosCategoria.value.filter(h => 
    h.nombres?.toLowerCase().includes(busqueda) ||
    h.apellidos?.toLowerCase().includes(busqueda) ||
    h.codigo_hermano?.toLowerCase().includes(busqueda) ||
    h.numero_documento?.toLowerCase().includes(busqueda)
  )
})

const nombreCategoriaSeleccionada = computed(() => {
  if (!categoriaSeleccionada.value) return ''
  const categoria = categoriasPrincipales.value.find(c => c.id === categoriaSeleccionada.value)
  return categoria?.nombre || ''
})

const todosHabilitadosSeleccionados = computed(() => {
  const hermanosHabilitados = hermanosCuadrillaFiltrados.value.filter(h => 
    estadoPermitePago(h.estado_actual)
  )
  return hermanosHabilitados.length > 0 && 
         hermanosSeleccionados.value.length === hermanosHabilitados.length
})

const todosHabilitadosSeleccionadosCategoria = computed(() => {
  const hermanosHabilitados = hermanosCategoriaFiltrados.value.filter(h => 
    estadoPermitePago(h.estado_actual)
  )
  return hermanosHabilitados.length > 0 && 
         hermanosSeleccionados.value.length === hermanosHabilitados.length
})

const contarHermanosRequierenAprobacion = computed(() => {
  if (tipoBusqueda.value === 'cuadrilla') {
    return hermanosCuadrilla.value.filter(h => 
      hermanosSeleccionados.value.includes(h.id) && 
      !estadoPermitePago(h.estado_actual)
    ).length
  } else if (tipoBusqueda.value === 'categoria') {
    return hermanosCategoria.value.filter(h => 
      hermanosSeleccionados.value.includes(h.id) && 
      !estadoPermitePago(h.estado_actual)
    ).length
  }
  return 0
})

const puedeAvanzar = computed(() => {
  // Verificar tipo de documento
  if (!formData.value.tipo_documento_id) {
    console.log('❌ No puede avanzar: falta tipo_documento_id')
    return false
  }
  
  // Verificar según tipo de búsqueda
  if (tipoBusqueda.value === 'hermano') {
    const puede = !!hermanoSeleccionado.value && estadoPermitePago(hermanoSeleccionado.value.estado_actual)
    console.log('🔍 Hermano individual:', puede, hermanoSeleccionado.value)
    return puede
  } else if (tipoBusqueda.value === 'cuadrilla' || tipoBusqueda.value === 'categoria') {
    const puede = hermanosSeleccionados.value.length > 0
    console.log('👥 Grupo:', tipoBusqueda.value, puede, 'Seleccionados:', hermanosSeleccionados.value.length)
    return puede
  } else if (tipoBusqueda.value === 'publico') {
    const puede = !!formData.value.receptor_numero_documento && !!formData.value.receptor_nombre
    console.log('🌍 Público:', puede, formData.value.receptor_numero_documento, formData.value.receptor_nombre)
    return puede
  }
  
  return false
})

// Métodos de utilidad para estados
const estadoPermitePago = (estado: string) => {
  const estadosPermitidos = ['HABILITADO', 'LICENCIA']
  return estadosPermitidos.includes(estado)
}

const getEstadoTexto = (estado: string) => {
  const estados: { [key: string]: string } = {
    'HABILITADO': 'HABILITADO',
    'LICENCIA': 'EN LICENCIA',
    'SUSPENDIDO': 'SUSPENDIDO',
    'SEPARADO': 'SEPARADO',
    'INACTIVO': 'INACTIVO',
    'EXPULSADO': 'EXPULSADO',
    'FALLECIDO': 'FALLECIDO',
    'RETIRADO': 'RETIRADO'
  }
  return estados[estado] || 'DESCONOCIDO'
}

const getEstadoBadgeClase = (estado: string) => {
  const clases: { [key: string]: string } = {
    'HABILITADO': 'bg-green-100 text-green-800',
    'LICENCIA': 'bg-blue-100 text-blue-800',
    'SUSPENDIDO': 'bg-red-100 text-red-800',
    'SEPARADO': 'bg-orange-100 text-orange-800',
    'INACTIVO': 'bg-gray-100 text-gray-800',
    'EXPULSADO': 'bg-red-100 text-red-800',
    'FALLECIDO': 'bg-gray-100 text-gray-800',
    'RETIRADO': 'bg-gray-100 text-gray-800'
  }
  return clases[estado] || 'bg-gray-100 text-gray-800'
}

const getEstadoHermanoClase = (estado: string) => {
  const clases: { [key: string]: string } = {
    'HABILITADO': 'border-green-500',
    'LICENCIA': 'border-blue-500',
    'SUSPENDIDO': 'border-red-500',
    'SEPARADO': 'border-orange-500'
  }
  return clases[estado] || 'border-gray-300'
}

const getEstadoContainerClase = (estado: string) => {
  const clases: { [key: string]: string } = {
    'HABILITADO': 'bg-green-50 border-green-200',
    'LICENCIA': 'bg-blue-50 border-blue-200',
    'SUSPENDIDO': 'bg-red-50 border-red-200',
    'SEPARADO': 'bg-orange-50 border-orange-200'
  }
  return clases[estado] || 'bg-gray-50 border-gray-200'
}

const getEstadoAvatarClase = (estado: string) => {
  const clases: { [key: string]: string } = {
    'HABILITADO': 'bg-green-600',
    'LICENCIA': 'bg-blue-600',
    'SUSPENDIDO': 'bg-red-600',
    'SEPARADO': 'bg-orange-600'
  }
  return clases[estado] || 'bg-gray-600'
}

const getEstadoMensajeClase = (estado: string) => {
  const clases: { [key: string]: string } = {
    'HABILITADO': 'text-green-600',
    'LICENCIA': 'text-blue-600',
    'SUSPENDIDO': 'text-red-600',
    'SEPARADO': 'text-orange-600'
  }
  return clases[estado] || 'text-gray-600'
}

const getEstadoMensaje = (estado: string) => {
  const mensajes: { [key: string]: string } = {
    'HABILITADO': 'Puede realizar el pago normalmente',
    'LICENCIA': 'Puede realizar el pago - En licencia',
    'SUSPENDIDO': 'No puede realizar pagos - Contacte al mayordomo',
    'SEPARADO': 'No puede realizar pagos - Separado temporalmente',
    'INACTIVO': 'No puede realizar pagos - Inactivo',
    'EXPULSADO': 'No puede realizar pagos - Expulsado',
    'FALLECIDO': 'No puede realizar pagos - Fallecido',
    'RETIRADO': 'No puede realizar pagos - Retirado'
  }
  return mensajes[estado] || 'Estado desconocido'
}

const contarHermanosPorEstado = (estado: string) => {
  return hermanosCuadrilla.value.filter(h => h.estado_actual === estado).length
}

const contarHermanosCategoriaPorEstado = (estado: string) => {
  return hermanosCategoria.value.filter(h => h.estado_actual === estado).length
}

// Métodos principales
const cargarTiposDocumento = async () => {
  try {
    const response = await $fetch('/api/tipos-documento-ingreso', {
      query: { estado: 1 }
    })
    
    if (response.success) {
      tiposDocumento.value = response.data
      console.log(`✅ ${tiposDocumento.value.length} tipos de documento cargados`)
    }
  } catch (error) {
    console.error('Error al cargar tipos de documento:', error)
    tiposDocumento.value = [
      { id: '1', codigo: 'BOL', nombre: 'Boleta' },
      { id: '2', codigo: 'TIC', nombre: 'Ticket' }
    ]
  }
}

const cargarCategoriasPrincipales = async () => {
  try {
    const response = await $fetch('/api/categorias/principales') as any
    if (response.success) {
      categoriasPrincipales.value = response.data || []
      console.log('Categorías principales cargadas:', categoriasPrincipales.value)
    }
  } catch (error) {
    console.error('Error al cargar categorías principales:', error)
  }
}

const cargarCuadrillas = async () => {
  try {
    const response = await $fetch('/api/hermanos/cuadrillas', {
      query: { activo: 1 }
    }) as any
    if (response.success) {
      cuadrillas.value = response.data || []
      console.log('Cuadrillas cargadas:', cuadrillas.value.length)
    }
  } catch (error) {
    console.error('Error al cargar cuadrillas:', error)
  }
}

const cargarCuadrillasPorCategoria = () => {
  if (!categoriaSeleccionada.value) {
    cuadrillasFiltradas.value = []
    cuadrillaSeleccionada.value = ''
    hermanosCuadrilla.value = []
    hermanosSeleccionados.value = []
    return
  }
  
  cuadrillasFiltradas.value = cuadrillas.value.filter(c => {
    return String(c.categoria_id) === String(categoriaSeleccionada.value)
  })
  
  cuadrillaSeleccionada.value = ''
  hermanosCuadrilla.value = []
  hermanosSeleccionados.value = []
}

const cargarHermanosPorCategoria = async () => {
  if (!categoriaSeleccionada.value) {
    hermanosCategoria.value = []
    hermanosSeleccionados.value = []
    return
  }
  
  console.log('🔄 Cargando hermanos por categoría:', categoriaSeleccionada.value)
  
  try {
    const response = await $fetch('/api/hermanos/por-categoria', {
      query: { categoria_id: categoriaSeleccionada.value }
    }) as any
    
    console.log('✅ Respuesta hermanos categoría:', response)
    
    if (response.success) {
      hermanosCategoria.value = response.data || []
      // Seleccionar automáticamente solo los hermanos que permiten pago
      hermanosSeleccionados.value = hermanosCategoria.value
        .filter((h: any) => estadoPermitePago(h.estado_actual))
        .map((h: any) => h.id)
      console.log(`✅ ${hermanosCategoria.value.length} hermanos cargados por categoría`)
    } else {
      console.error('❌ Error en respuesta:', response.message)
    }
  } catch (error) {
    console.error('❌ Error al cargar hermanos por categoría:', error)
  }
}

const cargarSerieNumero = async () => {
  if (!formData.value.tipo_documento_id) return
  
  try {
    const response = await $fetch('/api/ingresos/siguiente-numero', {
      query: { tipo_documento_id: formData.value.tipo_documento_id }
    }) as any
    
    if (response.success) {
      formData.value.serie = response.data.serie
      formData.value.numero = response.data.numero
    }
  } catch (error) {
    console.error('Error al cargar serie/número:', error)
  }
}

const buscarHermanosDinamico = async () => {
  if (!busquedaHermano.value || busquedaHermano.value.length < 1) {
    resultadosBusqueda.value = []
    return
  }
  
  try {
    console.log("Buscando hermanos para:", busquedaHermano.value)
    const response = await $fetch('/api/hermanos/buscar', {
      query: { q: busquedaHermano.value }
    }) as any
    
    if (response.success && response.data) {
      resultadosBusqueda.value = Array.isArray(response.data) ? response.data : [response.data]
    } else {
      resultadosBusqueda.value = []
    }
  } catch (error) {
    console.error('Error al buscar hermanos:', error)
    resultadosBusqueda.value = []
  }
}

const seleccionarHermanoDeBusqueda = (hermano: any) => {
  if (!estadoPermitePago(hermano.estado_actual)) {
    // Si no permite pago, mostrar mensaje pero permitir seleccionar para solicitar aprobación
    hermanoSeleccionado.value = hermano
    formData.value.receptor_id = hermano.id
    formData.value.tipo_receptor = 'hermano'
    resultadosBusqueda.value = []
    busquedaHermano.value = `${hermano.codigo_hermano} - ${hermano.nombres} ${hermano.apellidos}`
    formData.value.requiere_aprobacion = true
    return
  }
  
  hermanoSeleccionado.value = hermano
  formData.value.receptor_id = hermano.id
  formData.value.tipo_receptor = 'hermano'
  resultadosBusqueda.value = []
  busquedaHermano.value = `${hermano.codigo_hermano} - ${hermano.nombres} ${hermano.apellidos}`
  formData.value.requiere_aprobacion = false
}

const limpiarHermano = () => {
  hermanoSeleccionado.value = null
  busquedaHermano.value = ''
  resultadosBusqueda.value = []
  formData.value.receptor_id = null
  formData.value.requiere_aprobacion = false
  justificacionAprobacion.value = ''
}

const cargarHermanosCuadrilla = async () => {
  if (!cuadrillaSeleccionada.value) {
    console.log('⚠️ No hay cuadrilla seleccionada')
    return
  }
  
  console.log('🔄 Cargando hermanos de cuadrilla:', cuadrillaSeleccionada.value)
  
  try {
    const response = await $fetch('/api/hermanos/por-cuadrilla', {
      query: { cuadrilla_id: cuadrillaSeleccionada.value }
    }) as any
    
    console.log('✅ Respuesta hermanos cuadrilla:', response)
    
    if (response.success) {
      hermanosCuadrilla.value = response.data || []
      // Seleccionar automáticamente solo los hermanos que permiten pago
      hermanosSeleccionados.value = hermanosCuadrilla.value
        .filter((h: any) => estadoPermitePago(h.estado_actual))
        .map((h: any) => h.id)
      console.log(`✅ ${hermanosCuadrilla.value.length} hermanos cargados`)
    } else {
      console.error('❌ Error en respuesta:', response.message)
    }
  } catch (error) {
    console.error('❌ Error al cargar hermanos de cuadrilla:', error)
  }
}

const seleccionarTodosHabilitados = () => {
  if (todosHabilitadosSeleccionados.value) {
    hermanosSeleccionados.value = []
  } else {
    hermanosSeleccionados.value = hermanosCuadrillaFiltrados.value
      .filter(h => estadoPermitePago(h.estado_actual))
      .map(h => h.id)
  }
}

const seleccionarTodosHabilitadosCategoria = () => {
  if (todosHabilitadosSeleccionadosCategoria.value) {
    hermanosSeleccionados.value = []
  } else {
    hermanosSeleccionados.value = hermanosCategoriaFiltrados.value
      .filter(h => estadoPermitePago(h.estado_actual))
      .map(h => h.id)
  }
}

const solicitarAprobacionIndividual = () => {
  if (!justificacionAprobacion.value.trim() && hermanoSeleccionado.value.estado_actual !== 'suspendido') {
    alert('Por favor, ingrese una justificación para la solicitud de aprobación.')
    return
  }
  
  const solicitud = {
    tipo: 'individual',
    hermano_id: hermanoSeleccionado.value.id,
    hermano_nombre: `${hermanoSeleccionado.value.nombres} ${hermanoSeleccionado.value.apellidos}`,
    hermano_documento: hermanoSeleccionado.value.numero_documento,
    hermano_estado: hermanoSeleccionado.value.estado_actual,
    justificacion: justificacionAprobacion.value || `Solicitud de aprobación para hermano en estado: ${hermanoSeleccionado.value.estado_actual}`,
    fecha_solicitud: new Date().toISOString(),
    datos_documento: {
      tipo_documento_id: formData.value.tipo_documento_id,
      serie: formData.value.serie,
      numero: formData.value.numero
    }
  }
  
  formData.value.justificacion_aprobacion = justificacionAprobacion.value
  formData.value.requiere_aprobacion = true
  
  emit('solicitar-aprobacion', solicitud)
}

const solicitarAprobacionGrupo = () => {
  let hermanosRequierenAprobacion: any[] = []
  
  if (tipoBusqueda.value === 'cuadrilla') {
    hermanosRequierenAprobacion = hermanosCuadrilla.value
      .filter(h => !estadoPermitePago(h.estado_actual) && hermanosSeleccionados.value.includes(h.id))
  } else if (tipoBusqueda.value === 'categoria') {
    hermanosRequierenAprobacion = hermanosCategoria.value
      .filter(h => !estadoPermitePago(h.estado_actual) && hermanosSeleccionados.value.includes(h.id))
  }
  
  if (hermanosRequierenAprobacion.length === 0) {
    alert('No hay hermanos que requieran aprobación seleccionados.')
    return
  }
  
  const solicitud = {
    tipo: 'grupo',
    categoria_id: categoriaSeleccionada.value,
    categoria_nombre: nombreCategoriaSeleccionada.value,
    cuadrilla_id: tipoBusqueda.value === 'cuadrilla' ? cuadrillaSeleccionada.value : undefined,
    hermanos: hermanosRequierenAprobacion.map(h => ({
      id: h.id,
      nombre: `${h.nombres} ${h.apellidos}`,
      documento: h.numero_documento,
      estado: h.estado_actual
    })),
    fecha_solicitud: new Date().toISOString(),
    datos_documento: {
      tipo_documento_id: formData.value.tipo_documento_id,
      serie: formData.value.serie,
      numero: formData.value.numero
    }
  }
  
  formData.value.requiere_aprobacion = true
  
  emit('solicitar-aprobacion', solicitud)
}

// NUEVO: Método para cambiar tipo de búsqueda
const cambiarTipoBusqueda = (nuevoTipo: 'hermano' | 'cuadrilla' | 'categoria' | 'publico') => {
  tipoBusqueda.value = nuevoTipo
  
  // Limpiar selecciones anteriores
  hermanoSeleccionado.value = null
  hermanosSeleccionados.value = []
  formData.value.hermanos_ids = []
  formData.value.hermanos_detalles = []
  
  // Resetear datos del receptor según el tipo
  if (nuevoTipo === 'publico') {
    formData.value.tipo_receptor = 'publico'
    formData.value.receptor_id = null
    formData.value.receptor_nombre = ''
    formData.value.receptor_numero_documento = ''
  } else if (nuevoTipo === 'hermano') {
    formData.value.tipo_receptor = 'hermano'
    formData.value.receptor_id = null
  } else {
    formData.value.tipo_receptor = 'grupo'
    formData.value.receptor_id = null
  }
}

const siguiente = () => {
  // Preparar datos según tipo de búsqueda
  if (tipoBusqueda.value === 'hermano') {
    formData.value.tipo_receptor = 'hermano'
    formData.value.hermanos_ids = [hermanoSeleccionado.value.id]
    formData.value.hermanos_detalles = [hermanoSeleccionado.value] // NUEVO: Guardar detalles completos
    formData.value.receptor_id = hermanoSeleccionado.value.id
    formData.value.receptor_nombre = `${hermanoSeleccionado.value.nombres} ${hermanoSeleccionado.value.apellidos}`
    formData.value.receptor_numero_documento = hermanoSeleccionado.value.numero_documento || hermanoSeleccionado.value.dni
  } else if (tipoBusqueda.value === 'cuadrilla' || tipoBusqueda.value === 'categoria') {
    formData.value.tipo_receptor = 'grupo'
    formData.value.hermanos_ids = hermanosSeleccionados.value
    
    // NUEVO: Guardar detalles completos de los hermanos seleccionados
    const hermanosSeleccionadosDetalles = tipoBusqueda.value === 'cuadrilla' 
      ? hermanosCuadrilla.value.filter(h => hermanosSeleccionados.value.includes(h.id))
      : hermanosCategoria.value.filter(h => hermanosSeleccionados.value.includes(h.id))
    
    formData.value.hermanos_detalles = hermanosSeleccionadosDetalles
    formData.value.receptor_nombre = `Grupo de ${hermanosSeleccionados.value.length} hermanos (${tipoBusqueda.value === 'cuadrilla' ? 'Cuadrilla' : 'Categoría'})`
  } else {
    formData.value.tipo_receptor = 'publico'
    formData.value.hermanos_ids = []
    formData.value.hermanos_detalles = []
  }
  
  console.log('📤 Enviando datos al paso siguiente:', formData.value)
  emit('actualizar-datos', formData.value)
  emit('siguiente')
}

// Lifecycle
onMounted(() => {
  cargarTiposDocumento()
  cargarCategoriasPrincipales()
  cargarCuadrillas()
  
  // Cargar datos iniciales si existen
  if (props.datosIniciales) {
    Object.assign(formData.value, props.datosIniciales)
    
    // Si hay hermanos_detalles en los datos iniciales, restaurar la selección
    if (props.datosIniciales.hermanos_detalles && props.datosIniciales.hermanos_detalles.length > 0) {
      if (props.datosIniciales.tipo_receptor === 'hermano') {
        hermanoSeleccionado.value = props.datosIniciales.hermanos_detalles[0]
        tipoBusqueda.value = 'hermano'
      } else if (props.datosIniciales.tipo_receptor === 'grupo') {
        hermanosSeleccionados.value = props.datosIniciales.hermanos_ids || []
        // Determinar si es cuadrilla o categoría basado en los datos disponibles
        if (props.datosIniciales.cuadrilla_id) {
          tipoBusqueda.value = 'cuadrilla'
          cuadrillaSeleccionada.value = props.datosIniciales.cuadrilla_id
        } else {
          tipoBusqueda.value = 'categoria'
          categoriaSeleccionada.value = props.datosIniciales.categoria_id || ''
        }
      }
    }
  }
})
</script>