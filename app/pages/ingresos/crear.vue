<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-purple-100 to-indigo-100 p-6">
    <div class="max-w-6xl mx-auto">
      <!-- Header -->
      <div class="mb-8">
        <div class="flex justify-between items-center">
          <div>
            <h1 class="text-2xl font-semibold text-gray-900">Nuevo Ingreso</h1>
            <p class="text-gray-600 mt-1">Complete la información para registrar un nuevo ingreso</p>
          </div>
          <NuxtLink
            to="/ingresos"
            class="text-gray-600 hover:text-gray-900 flex items-center space-x-2"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"></path>
            </svg>
            <span>Volver a Ingresos</span>
          </NuxtLink>
        </div>
      </div>

      <!-- Progreso -->
      <div class="mb-8">
        <div class="flex items-center justify-between">
          <div 
            v-for="(paso, index) in pasos" 
            :key="index"
            class="flex items-center"
          >
            <div class="flex flex-col items-center">
              <div 
                class="w-10 h-10 rounded-full flex items-center justify-center text-sm font-semibold transition-colors"
                :class="getClasePaso(index)"
              >
                {{ index + 1 }}
              </div>
              <span class="text-xs mt-2 text-gray-600">{{ paso.nombre }}</span>
            </div>
            <div 
              v-if="index < pasos.length - 1"
              class="w-16 h-1 mx-2"
              :class="index < pasoActual ? 'bg-purple-600' : 'bg-gray-300'"
            ></div>
          </div>
        </div>
      </div>

      <!-- Contenido del paso actual -->
      <div class="bg-white rounded-xl shadow-sm border border-gray-100 p-6 mb-8">
        <!-- Paso 1: Documento y Receptor -->
        <div v-if="pasoActual === 0" class="space-y-6">
          <h3 class="text-lg font-semibold text-gray-900">Información del Documento</h3>
          
          <!-- Tipo de Documento -->
          <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Tipo de Documento <span class="text-red-500">*</span>
              </label>
              <select
                v-model="datosFormulario.tipo_documento_id"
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
                v-model="datosFormulario.serie"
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
                v-model="datosFormulario.numero"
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
                          v-model="hermanosSeleccionadosIds"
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
                  {{ hermanosSeleccionadosIds.length }} de {{ hermanosCuadrillaFiltrados.length }} hermanos seleccionados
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
                  <tbody class="bg-white dividey divide-gray-200">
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
                          v-model="hermanosSeleccionadosIds"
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
                  {{ hermanosSeleccionadosIds.length }} de {{ hermanosCategoriaFiltrados.length }} hermanos seleccionados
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
                  v-model="datosFormulario.receptor_tipo_documento"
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
                  v-model="datosFormulario.receptor_numero_documento"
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
                  v-model="datosFormulario.receptor_nombre"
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
              @click="siguientePaso"
              :disabled="!puedeAvanzarPaso1"
              class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors"
            >
              Siguiente
            </button>
          </div>
        </div>

        <!-- Paso 2: Configuración -->
        <div v-if="pasoActual === 1" class="space-y-6">
          <h3 class="text-lg font-semibold text-gray-900">Configuración de la Venta</h3>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Fecha de Emisión -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Fecha de Emisión <span class="text-red-500">*</span>
              </label>
              <input
                v-model="datosFormulario.fecha_emision"
                type="date"
                :max="fechaMaxima"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                required
              />
              <p class="mt-1 text-xs text-gray-500">La fecha no puede ser futura</p>
            </div>

            <!-- Método de Pago -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Método de Pago <span class="text-red-500">*</span>
              </label>
              <select
                v-model="datosFormulario.metodo_pago_id"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                required
              >
                <option value="">Seleccionar...</option>
                <option 
                  v-for="metodo in metodosPago" 
                  :key="metodo.id" 
                  :value="metodo.id"
                >
                  {{ metodo.nombre }}
                </option>
              </select>
            </div>

            <!-- Tipo de Pago -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Tipo de Pago <span class="text-red-500">*</span>
              </label>
              <select
                v-model="datosFormulario.tipo_pago"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                required
              >
                <option value="">Seleccionar...</option>
                <option value="CONTADO">Contado</option>
                <option value="CREDITO">Crédito</option>
              </select>
            </div>

            <!-- Tipo de Operación -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Tipo de Operación <span class="text-red-500">*</span>
              </label>
              <select
                v-model="datosFormulario.tipo_operacion"
                class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                required
              >
                <option value="">Seleccionar...</option>
                <option value="VENTA">Venta</option>
                <option value="DONACION">Donación</option>
                <option value="CUOTA">Cuota</option>
                <option value="APORTE">Aporte</option>
              </select>
            </div>
          </div>

          <!-- Moneda -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Moneda <span class="text-red-500">*</span>
            </label>
            <div class="grid grid-cols-3 gap-3">
              <button
                type="button"
                @click="datosFormulario.moneda = 'PEN'"
                class="px-4 py-3 rounded-lg border-2 transition-all"
                :class="datosFormulario.moneda === 'PEN' 
                  ? 'border-purple-500 bg-purple-50 text-purple-700' 
                  : 'border-gray-300 hover:border-gray-400'"
              >
                <div class="text-center">
                  <div class="text-2xl font-bold">S/</div>
                  <div class="text-xs mt-1">Soles</div>
                </div>
              </button>

              <button
                type="button"
                @click="datosFormulario.moneda = 'USD'"
                class="px-4 py-3 rounded-lg border-2 transition-all"
                :class="datosFormulario.moneda === 'USD' 
                  ? 'border-purple-500 bg-purple-50 text-purple-700' 
                  : 'border-gray-300 hover:border-gray-400'"
              >
                <div class="text-center">
                  <div class="text-2xl font-bold">$</div>
                  <div class="text-xs mt-1">Dólares</div>
                </div>
              </button>

              <button
                type="button"
                @click="datosFormulario.moneda = 'EUR'"
                class="px-4 py-3 rounded-lg border-2 transition-all"
                :class="datosFormulario.moneda === 'EUR' 
                  ? 'border-purple-500 bg-purple-50 text-purple-700' 
                  : 'border-gray-300 hover:border-gray-400'"
              >
                <div class="text-center">
                  <div class="text-2xl font-bold">€</div>
                  <div class="text-xs mt-1">Euros</div>
                </div>
              </button>
            </div>
          </div>

          <!-- Tipo de Cambio (solo si no es PEN) -->
          <div v-if="datosFormulario.moneda !== 'PEN'" class="bg-blue-50 border border-blue-200 rounded-lg p-4">
            <div class="flex items-start space-x-3">
              <svg class="w-5 h-5 text-blue-600 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
              </svg>
              <div class="flex-1">
                <h4 class="text-sm font-medium text-blue-900 mb-2">Tipo de Cambio</h4>
                <div class="grid grid-cols-2 gap-4">
                  <div>
                    <label class="block text-xs text-blue-700 mb-1">
                      Compra (S/)
                    </label>
                    <input
                      v-model.number="datosFormulario.tipo_cambio_compra"
                      type="number"
                      step="0.001"
                      min="0"
                      placeholder="3.750"
                      class="w-full px-3 py-2 border border-blue-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                    />
                  </div>
                  <div>
                    <label class="block text-xs text-blue-700 mb-1">
                      Venta (S/)
                    </label>
                    <input
                      v-model.number="datosFormulario.tipo_cambio_venta"
                      type="number"
                      step="0.001"
                      min="0"
                      placeholder="3.780"
                      class="w-full px-3 py-2 border border-blue-300 rounded-lg focus:ring-2 focus:ring-blue-500 focus:border-transparent"
                    />
                  </div>
                </div>
                <p class="text-xs text-blue-600 mt-2">
                  El documento se emitirá en {{ nombreMoneda }}, pero también se mostrará el equivalente en Soles
                </p>
              </div>
            </div>
          </div>

          <!-- Observaciones -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Observaciones (Opcional)
            </label>
            <textarea
              v-model="datosFormulario.observaciones"
              rows="3"
              placeholder="Ingrese observaciones adicionales..."
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent resize-none"
            ></textarea>
          </div>

          <!-- Botones de navegación -->
          <div class="flex justify-between pt-4 border-t border-gray-200">
            <button
              type="button"
              @click="anteriorPaso"
              class="px-6 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
            >
              Anterior
            </button>
            <button
              type="button"
              @click="siguientePaso"
              :disabled="!formularioValidoPaso2"
              class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors"
            >
              Siguiente
            </button>
          </div>
        </div>

        <!-- Paso 3: Detalle de Venta -->
        <div v-if="pasoActual === 2" class="space-y-6">
          <div class="flex items-center justify-between">
            <h3 class="text-lg font-semibold text-gray-900">Detalle de la Venta</h3>
            <button
              type="button"
              @click="aplicarConceptoGeneral"
              class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors flex items-center space-x-2"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
              </svg>
              <span>Aplicar Concepto General</span>
            </button>
          </div>

          <!-- Lista de hermanos seleccionados -->
          <div v-if="hermanosSeleccionadosDetalles.length > 0" class="space-y-4">
            <div class="flex items-center justify-between">
              <h4 class="font-semibold text-gray-900">
                Hermanos Seleccionados ({{ hermanosSeleccionadosDetalles.length }})
              </h4>
              <div class="flex space-x-2">
                <button
                  type="button"
                  @click="limpiarTodosConceptos"
                  class="px-3 py-1 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm"
                >
                  Limpiar Todos
                </button>
              </div>
            </div>

            <!-- Tabla de hermanos -->
            <div class="border border-gray-300 rounded-lg overflow-hidden">
              <div class="overflow-x-auto">
                <table class="min-w-full divide-y divide-gray-200">
                  <thead class="bg-gray-50">
                    <tr>
                      <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                        Código
                      </th>
                      <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                        Hermano
                      </th>
                      <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                        DNI
                      </th>
                      <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                        Conceptos
                      </th>
                      <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                        Total
                      </th>
                      <th class="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                        Acciones
                      </th>
                    </tr>
                  </thead>
                  <tbody class="bg-white divide-y divide-gray-200">
                    <tr 
                      v-for="(hermano, index) in hermanosSeleccionadosDetalles" 
                      :key="hermano.id"
                      class="hover:bg-gray-50 transition-colors"
                    >
                      <!-- Código -->
                      <td class="px-4 py-3 text-sm text-gray-900">
                        {{ hermano.codigo_hermano }}
                      </td>
                      
                      <!-- Nombre -->
                      <td class="px-4 py-3">
                        <div class="flex items-center space-x-3">
                          <div class="w-8 h-8 bg-purple-100 rounded-full flex items-center justify-center text-purple-600 font-bold text-sm">
                            {{ getIniciales(hermano) }}
                          </div>
                          <div>
                            <p class="font-medium text-gray-900">
                              {{ hermano.nombres }} {{ hermano.apellidos }}
                            </p>
                            <p class="text-xs text-gray-500">
                              {{ hermano.cuadrilla_nombre || 'Sin cuadrilla' }}
                            </p>
                          </div>
                        </div>
                      </td>
                      
                      <!-- DNI -->
                      <td class="px-4 py-3 text-sm text-gray-600">
                        {{ hermano.numero_documento }}
                      </td>
                      
                      <!-- Conceptos -->
                      <td class="px-4 py-3">
                        <div class="space-y-2">
                          <!-- Conceptos existentes -->
                          <div 
                            v-for="(concepto, conceptoIndex) in hermano.conceptos || []" 
                            :key="conceptoIndex"
                            class="flex items-center justify-between bg-gray-50 rounded-lg px-3 py-2"
                          >
                            <div class="flex-1">
                              <select
                                v-model="concepto.concepto_id"
                                @change="actualizarConcepto(hermano.id, conceptoIndex, $event)"
                                class="w-full text-sm border-0 bg-transparent focus:ring-1 focus:ring-purple-500 rounded"
                              >
                                <option value="">Seleccionar concepto...</option>
                                <optgroup 
                                  v-for="(conceptosGrupo, categoria) in conceptosPorCategoria" 
                                  :key="categoria"
                                  :label="categoria"
                                >
                                  <option 
                                    v-for="conceptoOpt in conceptosGrupo" 
                                    :key="conceptoOpt.id" 
                                    :value="conceptoOpt.id"
                                    :selected="concepto.concepto_id === conceptoOpt.id"
                                  >
                                    {{ conceptoOpt.codigo }} - {{ conceptoOpt.nombre }} ({{ formatearMoneda(conceptoOpt.precio) }})
                                  </option>
                                </optgroup>
                              </select>
                              <div v-if="concepto.concepto_id" class="flex items-center space-x-2 mt-1 text-xs text-gray-600">
                                <span>Cantidad: {{ concepto.cantidad || 1 }}</span>
                                <span>P.Unit: {{ formatearMoneda(concepto.precio_unitario || 0) }}</span>
                                <span class="font-medium">Total: {{ formatearMoneda(calcularTotalConcepto(concepto)) }}</span>
                              </div>
                            </div>
                            <button
                              type="button"
                              @click="eliminarConceptoIndividual(hermano.id, conceptoIndex)"
                              class="ml-2 p-1 text-red-600 hover:bg-red-100 rounded transition-colors"
                            >
                              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                              </svg>
                            </button>
                          </div>
                          
                          <!-- Mensaje cuando no hay conceptos -->
                          <div 
                            v-if="!hermano.conceptos || hermano.conceptos.length === 0" 
                            class="text-center py-2 text-gray-500 text-sm bg-yellow-50 rounded-lg border border-yellow-200"
                          >
                            No hay conceptos asignados
                          </div>
                        </div>
                      </td>
                      
                      <!-- Total -->
                      <td class="px-4 py-3 text-sm font-semibold text-purple-600">
                        {{ formatearMoneda(calcularTotalHermano(hermano)) }}
                      </td>
                      
                      <!-- Acciones -->
                      <td class="px-4 py-3">
                        <div class="flex space-x-1">
                          <button
                            type="button"
                            @click="agregarConceptoIndividual(hermano.id)"
                            class="px-3 py-1 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm flex items-center space-x-1"
                          >
                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
                            </svg>
                            <span>Agregar</span>
                          </button>
                          
                          <button
                            type="button"
                            @click="editarHermano(hermano.id)"
                            class="px-3 py-1 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors text-sm flex items-center space-x-1"
                          >
                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                            </svg>
                            <span>Editar</span>
                          </button>
                        </div>
                      </td>
                    </tr>
                  </tbody>
                </table>
              </div>
            </div>
          </div>

          <!-- Mensaje cuando no hay hermanos -->
          <div v-else class="text-center py-12 bg-gray-50 rounded-lg border-2 border-dashed border-gray-300">
            <svg class="w-16 h-16 mx-auto text-gray-400 mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
            </svg>
            <p class="text-gray-600">No hay hermanos seleccionados</p>
            <p class="text-sm text-gray-500 mt-1">Regrese al paso 1 para seleccionar hermanos</p>
          </div>

          <!-- Resumen de totales -->
          <div v-if="hermanosSeleccionadosDetalles.length > 0" class="bg-gradient-to-r from-purple-50 to-indigo-50 rounded-lg p-6 border border-purple-200">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <!-- Columna en moneda original -->
              <div>
                <h4 class="text-sm font-semibold text-gray-700 mb-3">Totales en {{ nombreMoneda }}</h4>
                <div class="space-y-2">
                  <div class="flex justify-between text-sm">
                    <span class="text-gray-600">Subtotal:</span>
                    <span class="font-medium">{{ formatearMoneda(subtotal) }}</span>
                  </div>
                  <div class="flex justify-between text-lg font-bold pt-2 border-t border-purple-300">
                    <span class="text-gray-900">Total:</span>
                    <span class="text-purple-600">{{ formatearMoneda(total) }}</span>
                  </div>
                </div>
              </div>

              <!-- Columna en soles (si es moneda extranjera) -->
              <div v-if="datosFormulario.moneda !== 'PEN'" class="border-l border-purple-300 pl-6">
                <h4 class="text-sm font-semibold text-gray-700 mb-3">Equivalente en Soles</h4>
                <div class="space-y-2">
                  <div class="flex justify-between text-sm">
                    <span class="text-gray-600">Subtotal:</span>
                    <span class="font-medium">S/ {{ formatearNumero(subtotalSoles) }}</span>
                  </div>
                  <div class="flex justify-between text-lg font-bold pt-2 border-t border-purple-300">
                    <span class="text-gray-900">Total:</span>
                    <span class="text-green-600">S/ {{ formatearNumero(totalSoles) }}</span>
                  </div>
                </div>
                <p class="text-xs text-gray-500 mt-3">
                  T.C. Venta: S/ {{ (datosFormulario.tipo_cambio_venta || 1).toFixed(3) }}
                </p>
              </div>
            </div>
          </div>

          <!-- Modal para aplicar concepto general -->
          <div v-if="mostrarModalGeneral" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
            <div class="bg-white rounded-lg max-w-md w-full">
              <div class="border-b border-gray-200 px-6 py-4 flex items-center justify-between">
                <h3 class="text-lg font-semibold">Aplicar Concepto General</h3>
                <button
                  type="button"
                  @click="cerrarModalGeneral"
                  class="text-gray-500 hover:text-gray-700"
                >
                  <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                  </svg>
                </button>
              </div>

              <div class="p-6 space-y-4">
                <!-- Seleccionar concepto -->
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Concepto <span class="text-red-500">*</span>
                  </label>
                  <select
                    v-model="conceptoGeneralSeleccionado"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                  >
                    <option value="">Seleccionar...</option>
                    <optgroup 
                      v-for="(conceptosGrupo, categoria) in conceptosPorCategoria" 
                      :key="categoria"
                      :label="categoria"
                    >
                      <option 
                        v-for="concepto in conceptosGrupo" 
                        :key="concepto.id" 
                        :value="concepto.id"
                      >
                        {{ concepto.codigo }} - {{ concepto.nombre }} ({{ formatearMoneda(concepto.precio) }})
                      </option>
                    </optgroup>
                  </select>
                </div>

                <!-- Precio -->
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Precio Unitario ({{ nombreMoneda }}) <span class="text-red-500">*</span>
                  </label>
                  <input
                    v-model.number="precioGeneral"
                    type="number"
                    min="0"
                    step="0.01"
                    placeholder="0.00"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                  />
                </div>

                <div class="bg-blue-50 border border-blue-200 rounded-lg p-3">
                  <p class="text-sm text-blue-700">
                    Este concepto se aplicará a todos los {{ hermanosSeleccionadosDetalles.length }} hermanos seleccionados.
                  </p>
                </div>
              </div>

              <div class="border-t border-gray-200 px-6 py-4 flex justify-end space-x-3">
                <button
                  type="button"
                  @click="cerrarModalGeneral"
                  class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50"
                >
                  Cancelar
                </button>
                <button
                  type="button"
                  @click="confirmarConceptoGeneral"
                  :disabled="!conceptoGeneralValido"
                  class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed"
                >
                  Aplicar a Todos
                </button>
              </div>
            </div>
          </div>

          <!-- Modal para editar hermano individual -->
          <div v-if="mostrarModalIndividual && hermanoEditando" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
            <div class="bg-white rounded-lg max-w-2xl w-full max-h-[90vh] overflow-y-auto">
              <div class="border-b border-gray-200 px-6 py-4 flex items-center justify-between">
                <h3 class="text-lg font-semibold">Editar Conceptos - {{ hermanoEditando.nombres }} {{ hermanoEditando.apellidos }}</h3>
                <button
                  type="button"
                  @click="cerrarModalIndividual"
                  class="text-gray-500 hover:text-gray-700"
                >
                  <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                  </svg>
                </button>
              </div>

              <div class="p-6 space-y-4">
                <!-- Información del hermano -->
                <div class="bg-gray-50 rounded-lg p-4">
                  <div class="flex items-center space-x-3">
                    <div class="w-12 h-12 bg-purple-100 rounded-full flex items-center justify-center text-purple-600 font-bold">
                      {{ getIniciales(hermanoEditando) }}
                    </div>
                    <div>
                      <p class="font-semibold text-gray-900">
                        {{ hermanoEditando.nombres }} {{ hermanoEditando.apellidos }}
                      </p>
                      <p class="text-sm text-gray-600">
                        DNI: {{ hermanoEditando.numero_documento }} | 
                        Código: {{ hermanoEditando.codigo_hermano }}
                      </p>
                    </div>
                  </div>
                </div>

                <!-- Lista de conceptos del hermano -->
                <div class="space-y-3">
                  <div class="flex items-center justify-between">
                    <h4 class="font-medium text-gray-900">Conceptos Asignados</h4>
                    <button
                      type="button"
                      @click="agregarConceptoEnModal"
                      class="px-3 py-1 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm flex items-center space-x-1"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
                      </svg>
                      <span>Agregar Concepto</span>
                    </button>
                  </div>

                  <div 
                    v-for="(concepto, index) in conceptosTemporales" 
                    :key="index"
                    class="border border-gray-200 rounded-lg p-4 space-y-3"
                  >
                    <div class="grid grid-cols-2 gap-4">
                      <!-- Concepto -->
                      <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                          Concepto <span class="text-red-500">*</span>
                        </label>
                        <select
                          v-model="concepto.concepto_id"
                          @change="actualizarPrecioConcepto(index, $event)"
                          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                        >
                          <option value="">Seleccionar...</option>
                          <optgroup 
                            v-for="(conceptosGrupo, categoria) in conceptosPorCategoria" 
                            :key="categoria"
                            :label="categoria"
                          >
                            <option 
                              v-for="conceptoOpt in conceptosGrupo" 
                              :key="conceptoOpt.id" 
                              :value="conceptoOpt.id"
                            >
                              {{ conceptoOpt.codigo }} - {{ conceptoOpt.nombre }} ({{ formatearMoneda(conceptoOpt.precio) }})
                            </option>
                          </optgroup>
                        </select>
                      </div>

                      <!-- Cantidad -->
                      <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                          Cantidad <span class="text-red-500">*</span>
                        </label>
                        <input
                          v-model.number="concepto.cantidad"
                          type="number"
                          min="1"
                          step="1"
                          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                        />
                      </div>
                    </div>

                    <div class="grid grid-cols-2 gap-4">
                      <!-- Precio Unitario -->
                      <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                          Precio Unitario ({{ nombreMoneda }}) <span class="text-red-500">*</span>
                        </label>
                        <input
                          v-model.number="concepto.precio_unitario"
                          type="number"
                          min="0"
                          step="0.01"
                          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent"
                        />
                      </div>

                      <!-- Total -->
                      <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                          Total
                        </label>
                        <div class="px-3 py-2 bg-gray-50 rounded-lg border border-gray-300">
                          <p class="font-semibold text-purple-600">
                            {{ formatearMoneda(calcularTotalConcepto(concepto)) }}
                          </p>
                        </div>
                      </div>
                    </div>

                    <!-- Observación -->
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">
                        Observación (Opcional)
                      </label>
                      <textarea
                        v-model="concepto.observacion"
                        rows="2"
                        placeholder="Detalles adicionales..."
                        class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent resize-none"
                      ></textarea>
                    </div>

                    <!-- Botón eliminar -->
                    <div class="flex justify-end">
                      <button
                        type="button"
                        @click="eliminarConceptoTemporal(index)"
                        class="px-3 py-1 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm flex items-center space-x-1"
                      >
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path>
                        </svg>
                        <span>Eliminar</span>
                      </button>
                    </div>
                  </div>

                  <!-- Mensaje cuando no hay conceptos -->
                  <div 
                    v-if="conceptosTemporales.length === 0" 
                    class="text-center py-8 text-gray-500 bg-gray-50 rounded-lg border-2 border-dashed border-gray-300"
                  >
                    <svg class="w-12 h-12 mx-auto text-gray-400 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
                    </svg>
                    <p>No hay conceptos asignados</p>
                    <p class="text-sm mt-1">Agregue al menos un concepto</p>
                  </div>
                </div>

                <!-- Total del hermano -->
                <div class="bg-purple-50 rounded-lg p-4 border border-purple-200">
                  <div class="flex justify-between items-center">
                    <span class="text-lg font-semibold text-purple-900">Total del hermano:</span>
                    <span class="text-2xl font-bold text-purple-600">
                      {{ formatearMoneda(calcularTotalTemporal) }}
                    </span>
                  </div>
                </div>
              </div>

              <div class="border-t border-gray-200 px-6 py-4 flex justify-end space-x-3">
                <button
                  type="button"
                  @click="cerrarModalIndividual"
                  class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50"
                >
                  Cancelar
                </button>
                <button
                  type="button"
                  @click="guardarConceptosIndividuales"
                  class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700"
                >
                  Guardar Cambios
                </button>
              </div>
            </div>
          </div>

          <!-- Toggle IGV -->
          <div class="bg-blue-50 border border-blue-200 rounded-lg p-4">
            <div class="flex items-center justify-between">
              <div class="flex-1">
                <h4 class="text-sm font-semibold text-blue-900 mb-1">Incluir IGV (18%)</h4>
                <p class="text-xs text-blue-700">
                  {{ datosFormulario.aplicaIGV ? 'El total incluye IGV' : 'Operación sin IGV - Total no incluye impuestos' }}
                </p>
                <div v-if="datosFormulario.aplicaIGV" class="mt-2 text-xs text-blue-600">
                  <div class="flex justify-between">
                    <span>Base Imponible:</span>
                    <span>{{ formatearMoneda(baseImponible) }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span>IGV (18%):</span>
                    <span>{{ formatearMoneda(igvCalculado) }}</span>
                  </div>
                </div>
              </div>
              <button
                type="button"
                @click="datosFormulario.aplicaIGV = !datosFormulario.aplicaIGV"
                class="ml-4 relative inline-flex h-6 w-11 flex-shrink-0 cursor-pointer rounded-full border-2 border-transparent transition-colors duration-200 ease-in-out focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2"
                :class="datosFormulario.aplicaIGV ? 'bg-blue-600' : 'bg-gray-200'"
              >
                <span class="sr-only">Incluir IGV</span>
                <span
                  aria-hidden="true"
                  class="pointer-events-none inline-block h-5 w-5 transform rounded-full bg-white shadow ring-0 transition duration-200 ease-in-out"
                  :class="datosFormulario.aplicaIGV ? 'translate-x-5' : 'translate-x-0'"
                />
              </button>
            </div>
          </div>

          <!-- Botones de navegación -->
          <div class="flex justify-between pt-4 border-t border-gray-200">
            <button
              type="button"
              @click="anteriorPaso"
              class="px-6 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
            >
              Anterior
            </button>
            <button
              type="button"
              @click="siguientePaso"
              :disabled="!puedeAvanzarPaso3"
              class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 disabled:bg-gray-300 disabled:cursor-not-allowed transition-colors"
            >
              Siguiente
            </button>
          </div>
        </div>

        <!-- Paso 4: Resumen -->
        <div v-if="pasoActual === 3" class="space-y-8">
          <div>
            <h3 class="text-xl font-bold text-gray-900 mb-4 text-center">Resumen y Confirmación de Ingreso</h3>
            <p class="text-center text-gray-600">
              Por favor, revise cuidadosamente los detalles de la transacción antes de confirmar.
            </p>
          </div>

          <!-- Información del Documento -->
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="bg-white border border-gray-200 rounded-lg p-6">
              <h4 class="font-semibold text-gray-800 mb-4">Información del Documento</h4>
              <div class="space-y-3">
                <div class="flex justify-between">
                  <span class="text-gray-600">Tipo de Documento:</span>
                  <span class="font-medium">{{ tipoDocumentoNombre || 'No especificado' }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Serie y Número:</span>
                  <span class="font-medium text-purple-600">{{ datosFormulario.serie }} - {{ datosFormulario.numero }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Fecha de Emisión:</span>
                  <span class="font-medium">{{ formatearFecha(datosFormulario.fecha_emision) }}</span>
                </div>
              </div>
            </div>

            <div class="bg-white border border-gray-200 rounded-lg p-6">
              <h4 class="font-semibold text-gray-800 mb-4">Información de Pago</h4>
              <div class="space-y-3">
                <div class="flex justify-between">
                  <span class="text-gray-600">Método de Pago:</span>
                  <span class="font-medium">{{ metodoPagoNombre || 'No especificado' }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Tipo de Pago:</span>
                  <span class="font-medium">{{ datosFormulario.tipo_pago }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Tipo de Operación:</span>
                  <span class="font-medium">{{ datosFormulario.tipo_operacion }}</span>
                </div>
              </div>
            </div>
          </div>

          <!-- Información del Receptor -->
          <div class="bg-white border border-gray-200 rounded-lg p-6">
            <h4 class="font-semibold text-gray-800 mb-4">Información del Receptor</h4>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <span class="text-gray-600">Nombre:</span>
                <p class="font-medium">{{ receptorNombre }}</p>
              </div>
              <div>
                <span class="text-gray-600">Documento:</span>
                <p class="font-medium">{{ receptorDocumento }} ({{ datosFormulario.receptor_tipo_documento }})</p>
              </div>
              <div v-if="receptorCodigo">
                <span class="text-gray-600">Código:</span>
                <p class="font-medium">{{ receptorCodigo }}</p>
              </div>
              <div v-if="receptorTelefono">
                <span class="text-gray-600">Teléfono:</span>
                <p class="font-medium">{{ receptorTelefono }}</p>
              </div>
            </div>
          </div>

          <!-- Detalle de Conceptos -->
          <div class="border border-gray-200 rounded-lg p-6 space-y-6 bg-gray-50">
            <h4 class="font-semibold text-gray-800 text-lg">Detalle de Conceptos</h4>
            
            <div v-if="!tieneConceptos" class="text-center py-8 text-gray-500">
              <svg class="w-16 h-16 mx-auto text-gray-400 mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
              </svg>
              <p>No hay conceptos asignados</p>
            </div>
            
            <div v-else class="max-h-80 overflow-y-auto space-y-4 pr-4">
              <!-- Concepto General -->
              <div v-if="datosFormulario.concepto_general" class="bg-white p-4 rounded-lg shadow-sm border">
                <div class="flex justify-between items-center mb-3">
                  <div>
                    <p class="font-bold text-purple-700">CONCEPTO GENERAL</p>
                    <p class="text-sm text-gray-600">Aplicado a todos los hermanos</p>
                  </div>
                  <span class="text-lg font-semibold text-purple-600">
                    {{ formatearMoneda(calcularTotalConceptoGeneral()) }}
                  </span>
                </div>
                
                <div class="border-t border-gray-200 pt-3">
                  <div class="flex justify-between items-center text-sm">
                    <span class="text-gray-700">{{ datosFormulario.concepto_general.concepto?.nombre || 'Concepto general' }} (1x)</span>
                    <span class="font-medium text-gray-800">
                      {{ formatearMoneda(datosFormulario.concepto_general.precio_unitario) }}
                    </span>
                  </div>
                  <p class="text-xs text-gray-500 mt-2">
                    Aplicado a {{ totalHermanos }} hermano(s)
                  </p>
                </div>
              </div>

              <!-- Detalles por Hermano -->
              <div 
                v-for="hermano in hermanoDetalles" 
                :key="hermano.hermano?.id || hermano.id" 
                class="bg-white p-4 rounded-lg shadow-sm border"
              >
                <div class="flex justify-between items-center mb-3">
                  <div>
                    <p class="font-bold text-purple-700">{{ obtenerNombreHermano(hermano) }}</p>
                    <p class="text-sm text-gray-600">DNI: {{ obtenerDocumentoHermano(hermano) }}</p>
                  </div>
                  <span class="text-lg font-semibold text-purple-600">
                    {{ formatearMoneda(calcularTotalHermanoResumen(hermano)) }}
                  </span>
                </div>
                
                <div v-if="tieneConceptosHermano(hermano)" class="border-t border-gray-200 pt-3 space-y-2">
                  <div 
                    v-for="(concepto, index) in obtenerConceptosHermano(hermano)" 
                    :key="index"
                    class="flex justify-between items-center text-sm"
                  >
                    <span class="text-gray-700">{{ obtenerNombreConcepto(concepto) }} ({{ concepto.cantidad || 1 }}x)</span>
                    <span class="font-medium text-gray-800">
                      {{ formatearMoneda(calcularTotalConcepto(concepto)) }}
                    </span>
                  </div>
                </div>
                
                <div v-else class="border-t border-gray-200 pt-3 text-center text-gray-500 text-sm">
                  Sin conceptos asignados
                </div>
              </div>
            </div>
          </div>

          <!-- Resumen de Totales -->
          <div class="bg-gradient-to-r from-purple-50 to-indigo-50 rounded-lg p-6 border border-purple-200">
            <h4 class="text-lg font-bold text-gray-800 mb-4 text-center">Total General</h4>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6" :class="{ 'md:grid-cols-1': datosFormulario.moneda === 'PEN' }">
              
              <div>
                <h4 class="text-sm font-semibold text-gray-700 mb-3 text-center">Total en {{ nombreMoneda }}</h4>
                <div class="space-y-2 text-center">
                  <div class="text-3xl font-bold text-purple-600">
                    {{ formatearMoneda(datosFormulario.total || 0) }}
                  </div>
                  <div class="text-sm text-gray-600">
                    Subtotal: {{ formatearMoneda(datosFormulario.subtotal || 0) }}
                  </div>
                </div>
              </div>

              <div v-if="datosFormulario.moneda !== 'PEN'" class="border-t md:border-t-0 md:border-l border-purple-300 pt-4 md:pt-0 md:pl-6">
                <h4 class="text-sm font-semibold text-gray-700 mb-3 text-center">Equivalente en Soles (PEN)</h4>
                 <div class="space-y-2 text-center">
                  <div class="text-3xl font-bold text-green-600">
                    S/ {{ (datosFormulario.total_soles || 0).toFixed(2) }}
                  </div>
                  <div class="text-sm text-gray-600">
                    Subtotal: S/ {{ (datosFormulario.subtotal_soles || 0).toFixed(2) }}
                  </div>
                  <p class="text-xs text-gray-500 mt-2">
                    Tipo de Cambio (Venta): S/ {{ (datosFormulario.tipo_cambio_venta || 1).toFixed(3) }}
                  </p>
                </div>
              </div>
            </div>
          </div>

          <!-- Observaciones -->
          <div v-if="datosFormulario.observaciones" class="bg-yellow-50 border border-yellow-200 rounded-lg p-4">
            <h4 class="text-sm font-semibold text-yellow-800 mb-2">Observaciones</h4>
            <p class="text-sm text-yellow-700">{{ datosFormulario.observaciones }}</p>
          </div>

          <!-- Botones de navegación -->
          <div class="flex justify-between items-center pt-6 border-t">
            <button
              @click="anteriorPaso"
              class="px-6 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-100 transition-colors"
            >
              Anterior
            </button>
            <button
              @click="procesarVenta"
              class="px-8 py-3 bg-green-600 text-white font-semibold rounded-lg hover:bg-green-700 transition-colors shadow-md"
            >
              Confirmar y Generar Ingreso
            </button>
          </div>
        </div>

        <!-- Paso 5: Confirmación y Ticketera -->
        <div v-if="pasoActual === 4" class="space-y-6">
          <!-- Icono de éxito -->
          <div class="text-center">
            <div class="mx-auto w-20 h-20 bg-green-100 rounded-full flex items-center justify-center mb-4">
              <svg class="w-12 h-12 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
              </svg>
            </div>
            
            <h2 class="text-2xl font-bold text-gray-900 mb-2">¡Ingreso Registrado Exitosamente!</h2>
            <p class="text-gray-600 mb-6">
              El documento ha sido generado y guardado en el sistema
            </p>
          </div>

          <!-- Ticketera en VISTA PREVIA -->
          <div class="max-w-2xl mx-auto bg-white border border-gray-300 rounded-lg p-4 mb-6">
            <div 
              v-if="vistaPreviaTicketera" 
              v-html="vistaPreviaTicketera"
              class="ticketera-preview"
            ></div>
            <div v-else class="text-center py-8">
              <p class="text-gray-500">Generando vista previa del comprobante...</p>
            </div>
          </div>

          <!-- Información del documento -->
          <div class="max-w-md mx-auto bg-white border border-gray-200 rounded-lg p-6 mb-6">
            <div class="space-y-3 text-sm">
              <div class="flex justify-between">
                <span class="text-gray-600">Tipo de Documento:</span>
                <span class="font-medium">{{ tipoDocumentoNombre }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Número:</span>
                <span class="font-medium text-purple-600">{{ datosFormulario.serie }} - {{ datosFormulario.numero }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Fecha:</span>
                <span class="font-medium">{{ formatearFecha(datosFormulario.fecha_emision) }}</span>
              </div>
              <div class="flex justify-between">
                <span class="text-gray-600">Receptor:</span>
                <span class="font-medium text-right">{{ receptorNombre }}</span>
              </div>
              <div class="flex justify-between text-lg font-bold pt-3 border-t border-gray-200">
                <span class="text-gray-900">Total:</span>
                <span class="text-purple-600">{{ formatearMoneda(datosFormulario.total) }}</span>
              </div>
            </div>
          </div>

          <!-- Acciones de impresión y descarga -->
          <div class="max-w-md mx-auto space-y-3 mb-8">
            <!-- Imprimir en impresora térmica -->
            <button
              type="button"
              @click="imprimirTicketeraTermica"
              class="w-full px-6 py-3 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors flex items-center justify-center space-x-2"
              :disabled="imprimiendo"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z"></path>
              </svg>
              <span v-if="!imprimiendo">Imprimir en Impresora Térmica</span>
              <span v-else>Imprimiendo...</span>
            </button>
            
            <!-- Descargar PDF -->
            <button
              type="button"
              @click="descargarPDF"
              class="w-full px-6 py-3 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors flex items-center justify-center space-x-2"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
              </svg>
              <span>Descargar PDF</span>
            </button>
            
            <!-- Ver detalle del ingreso -->
            <button
              type="button"
              @click="verDocumento"
              class="w-full px-6 py-3 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors flex items-center justify-center space-x-2"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path>
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"></path>
              </svg>
              <span>Ver Detalle del Ingreso</span>
            </button>
          </div>

          <!-- Mensaje adicional para pagos grupales -->
          <div v-if="hermanosActualizados > 0" class="max-w-md mx-auto bg-green-50 border border-green-200 rounded-lg p-4 mb-6">
            <div class="flex items-start space-x-3">
              <svg class="w-5 h-5 text-green-600 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
              </svg>
              <div class="text-left">
                <p class="text-sm font-medium text-green-900">Estados Actualizados</p>
                <p class="text-xs text-green-700 mt-1">
                  Se actualizó el estado de pago de {{ hermanosActualizados }} hermano(s)
                </p>
              </div>
            </div>
          </div>

          <!-- Botones de navegación -->
          <div class="flex justify-center space-x-3 pt-6 border-t border-gray-200">
            <button
              type="button"
              @click="reiniciar"
              class="px-6 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors"
            >
              Nueva Venta
            </button>
            <button
              type="button"
              @click="irAIngresos"
              class="px-6 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
            >
              Ver Todos los Ingresos
            </button>
          </div>
        </div>
      </div>

      <!-- Modal de Solicitud de Aprobación -->
      <div v-if="mostrarModalAprobacion" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 p-4">
        <div class="bg-white rounded-lg max-w-md w-full">
          <div class="p-6">
            <h3 class="text-lg font-semibold text-gray-900 mb-4">Solicitud de Aprobación Enviada</h3>
            <p class="text-gray-600 mb-6">
              Se ha enviado una solicitud de aprobación al Mayordomo. 
              Podrá continuar con el proceso una vez que la solicitud sea aprobada.
            </p>
            <div class="flex justify-end">
              <button
                @click="mostrarModalAprobacion = false"
                class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700"
              >
                Aceptar
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
// Composables
import { useAprobaciones } from '~/composables/useAprobaciones'
import { useTicketeraEngine } from '~/composables/useTicketeraEngine'

const { crearSolicitudAprobacion } = useAprobaciones()
const { 
  generarVistaPreviaHTML, 
  descargarPDF: descargarPDFEngine,
  generarTextoTermica,
  formatearFecha: formatearFechaUtil
} = useTicketeraEngine()

// Estado
const pasoActual = ref(0)
const datosFormulario = ref({
  // Paso 1
  tipo_documento_id: '',
  serie: '',
  numero: '',
  tipo_receptor: 'hermano',
  receptor_id: null,
  receptor_tipo_documento: 'DNI',
  receptor_numero_documento: '',
  receptor_nombre: '',
  hermanos_ids: [] as string[],
  hermanos_detalles: [] as any[],
  requiere_aprobacion: false,
  justificacion_aprobacion: '',
  
  // Paso 2
  fecha_emision: new Date().toISOString().split('T')[0],
  metodo_pago_id: '',
  tipo_pago: 'CONTADO',
  tipo_operacion: 'CUOTA',
  moneda: 'PEN',
  tipo_cambio_compra: 0,
  tipo_cambio_venta: 0,
  observaciones: '',
  
  // Paso 3
  concepto_general: null as any,
  detalles_por_hermano: [] as any[],
  subtotal: 0,
  total: 0,
  subtotal_soles: 0,
  total_soles: 0,
  aplicaIGV: true
})

const mostrarModalAprobacion = ref(false)
const vistaPreviaTicketera = ref<string>('')
const imprimiendo = ref(false)

// Definición de pasos
const pasos = [
  { nombre: 'Documento y Receptor' },
  { nombre: 'Configuración' },
  { nombre: 'Conceptos' },
  { nombre: 'Resumen' },
  { nombre: 'Confirmación' }
]

// Variables para el Paso 1
const tipoBusqueda = ref<'hermano' | 'cuadrilla' | 'categoria' | 'publico'>('hermano')
const busquedaHermano = ref('')
const hermanoSeleccionado = ref<any>(null)
const resultadosBusqueda = ref<any[]>([])
const categoriaSeleccionada = ref('')
const cuadrillaSeleccionada = ref('')
const hermanosCuadrilla = ref<any[]>([])
const hermanosCategoria = ref<any[]>([])
const hermanosSeleccionadosIds = ref<string[]>([])
const busquedaEnCuadrilla = ref('')
const busquedaEnCategoria = ref('')
const justificacionAprobacion = ref('')

// Variables para el Paso 2
const metodosPago = ref<any[]>([])

// Variables para el Paso 3
const conceptos = ref<any[]>([])
const mostrarModalGeneral = ref(false)
const mostrarModalIndividual = ref(false)
const conceptoGeneralSeleccionado = ref('')
const precioGeneral = ref(0)
const hermanoEditando = ref<any>(null)
const conceptosTemporales = ref<any[]>([])

// Variables para el Paso 4
const ingresoCreado = ref<any>(null)
const requiereAprobacion = ref(false)

// Variables para el Paso 5
const hermanosActualizados = ref(0)

// Datos de catálogos
const tiposDocumento = ref<any[]>([])
const categoriasPrincipales = ref<any[]>([])
const cuadrillas = ref<any[]>([])
const cuadrillasFiltradas = ref<any[]>([])

// Computed properties generales
const getClasePaso = (index: number) => {
  if (index === pasoActual.value) {
    return 'bg-purple-600 text-white border-2 border-purple-600'
  } else if (index < pasoActual.value) {
    return 'bg-green-500 text-white border-2 border-green-500'
  } else {
    return 'bg-gray-200 text-gray-500 border-2 border-gray-300'
  }
}

// Computed properties para el Paso 1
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
         hermanosSeleccionadosIds.value.length === hermanosHabilitados.length
})

const todosHabilitadosSeleccionadosCategoria = computed(() => {
  const hermanosHabilitados = hermanosCategoriaFiltrados.value.filter(h => 
    estadoPermitePago(h.estado_actual)
  )
  return hermanosHabilitados.length > 0 && 
         hermanosSeleccionadosIds.value.length === hermanosHabilitados.length
})

const contarHermanosRequierenAprobacion = computed(() => {
  if (tipoBusqueda.value === 'cuadrilla') {
    return hermanosCuadrilla.value.filter(h => 
      hermanosSeleccionadosIds.value.includes(h.id) && 
      !estadoPermitePago(h.estado_actual)
    ).length
  } else if (tipoBusqueda.value === 'categoria') {
    return hermanosCategoria.value.filter(h => 
      hermanosSeleccionadosIds.value.includes(h.id) && 
      !estadoPermitePago(h.estado_actual)
    ).length
  }
  return 0
})

const puedeAvanzarPaso1 = computed(() => {
  // Verificar tipo de documento
  if (!datosFormulario.value.tipo_documento_id) {
    return false
  }
  
  // Verificar según tipo de búsqueda
  if (tipoBusqueda.value === 'hermano') {
    return !!hermanoSeleccionado.value && estadoPermitePago(hermanoSeleccionado.value.estado_actual)
  } else if (tipoBusqueda.value === 'cuadrilla' || tipoBusqueda.value === 'categoria') {
    return hermanosSeleccionadosIds.value.length > 0
  } else if (tipoBusqueda.value === 'publico') {
    // Para público general, solo requerimos documento y nombre
    return !!datosFormulario.value.receptor_numero_documento && 
           !!datosFormulario.value.receptor_nombre
  }
  
  return false
})

// Computed properties para el Paso 2
const fechaMaxima = computed(() => {
  return new Date().toISOString().split('T')[0]
})

const nombreMoneda = computed(() => {
  const monedas: { [key: string]: string } = {
    'PEN': 'Soles',
    'USD': 'Dólares',
    'EUR': 'Euros'
  }
  return monedas[datosFormulario.value.moneda] || 'Soles'
})

const formularioValidoPaso2 = computed(() => {
  if (!datosFormulario.value.fecha_emision) return false
  if (!datosFormulario.value.metodo_pago_id) return false
  if (!datosFormulario.value.tipo_pago) return false
  if (!datosFormulario.value.tipo_operacion) return false
  if (!datosFormulario.value.moneda) return false
  
  // Si es moneda extranjera, validar tipo de cambio
  if (datosFormulario.value.moneda !== 'PEN') {
    if (!datosFormulario.value.tipo_cambio_compra || datosFormulario.value.tipo_cambio_compra <= 0) return false
    if (!datosFormulario.value.tipo_cambio_venta || datosFormulario.value.tipo_cambio_venta <= 0) return false
  }
  
  return true
})

// Computed properties para el Paso 3
const conceptosPorCategoria = computed(() => {
  const categorias: { [key: string]: any[] } = {}
  conceptos.value.forEach(concepto => {
    const categoria = concepto.categoria?.nombre || 'Otros'
    if (!categorias[categoria]) {
      categorias[categoria] = []
    }
    categorias[categoria].push(concepto)
  })
  return categorias
})

const hermanosSeleccionadosDetalles = computed(() => {
  // Para búsqueda individual
  if (tipoBusqueda.value === 'hermano' && hermanoSeleccionado.value) {
    return [hermanoSeleccionado.value]
  }
  
  // Para búsqueda por cuadrilla
  if (tipoBusqueda.value === 'cuadrilla') {
    return hermanosCuadrilla.value.filter(h => hermanosSeleccionadosIds.value.includes(h.id))
  }
  
  // Para búsqueda por categoría
  if (tipoBusqueda.value === 'categoria') {
    return hermanosCategoria.value.filter(h => hermanosSeleccionadosIds.value.includes(h.id))
  }
  
  // Para público general
  if (tipoBusqueda.value === 'publico') {
    if (!datosFormulario.value.hermanos_detalles || datosFormulario.value.hermanos_detalles.length === 0) {
      datosFormulario.value.hermanos_detalles = [{
        id: 'publico_general',
        tipo: 'publico',
        nombres: datosFormulario.value.receptor_nombre || 'Público General',
        apellidos: 'General',
        numero_documento: datosFormulario.value.receptor_numero_documento || '',
        codigo_hermano: 'PUBLICO',
        estado_actual: 'HABILITADO',
        conceptos: []
      }]
    }
    return datosFormulario.value.hermanos_detalles
  }
  
  return []
})

const subtotal = computed(() => {
  let total = 0
  hermanosSeleccionadosDetalles.value.forEach(hermano => {
    total += calcularTotalHermano(hermano)
  })
  return total
})

// Modifica la computed property total para incluir IGV
const total = computed(() => {
  return datosFormulario.value.aplicaIGV ? subtotal.value : subtotal.value
})

const subtotalSoles = computed(() => {
  if (datosFormulario.value.moneda === 'PEN') return subtotal.value
  return subtotal.value * (datosFormulario.value.tipo_cambio_venta || 1)
})

const totalSoles = computed(() => {
  if (datosFormulario.value.moneda === 'PEN') return total.value
  return total.value * (datosFormulario.value.tipo_cambio_venta || 1)
})

const conceptoGeneralValido = computed(() => {
  return conceptoGeneralSeleccionado.value && precioGeneral.value > 0
})

const calcularTotalTemporal = computed(() => {
  return conceptosTemporales.value.reduce((total, concepto) => {
    return total + (concepto.cantidad || 1) * (concepto.precio_unitario || 0)
  }, 0)
})

const puedeAvanzarPaso3 = computed(() => {
  if (tipoBusqueda.value === 'publico') {
    // Para público general, solo necesita tener al menos un concepto
    return total.value > 0
  }
  return hermanosSeleccionadosDetalles.value.length > 0 && total.value > 0
})

// Computed properties para el Paso 4
const tipoDocumentoNombre = computed(() => {
  const tipo = tiposDocumento.value.find(t => t.id === datosFormulario.value.tipo_documento_id)
  return tipo ? `${tipo.codigo} - ${tipo.nombre}` : ''
})

const metodoPagoNombre = computed(() => {
  const metodo = metodosPago.value.find(m => m.id === datosFormulario.value.metodo_pago_id)
  return metodo?.nombre || ''
})

const receptorNombre = computed(() => {
  if (datosFormulario.value.tipo_receptor === 'hermano') {
    const hermano = datosFormulario.value.hermanos_detalles?.[0]
    if (hermano) {
      return `${hermano.nombres} ${hermano.apellidos || ''}`
    }
  } else if (datosFormulario.value.tipo_receptor === 'grupo') {
    const cantidad = datosFormulario.value.hermanos_detalles?.length || 0
    return `Grupo de ${cantidad} hermano(s)`
  }
  
  return datosFormulario.value.receptor_nombre || 'Sin nombre'
})

const receptorDocumento = computed(() => {
  if (datosFormulario.value.tipo_receptor === 'hermano') {
    const hermano = datosFormulario.value.hermanos_detalles?.[0]
    if (hermano) {
      return hermano.numero_documento || hermano.dni || ''
    }
  } else if (datosFormulario.value.tipo_receptor === 'grupo') {
    const primerHermano = datosFormulario.value.hermanos_detalles?.[0]
    return primerHermano?.numero_documento || 'Varios documentos'
  }
  return datosFormulario.value.receptor_numero_documento || ''
})

const receptorCodigo = computed(() => {
  if (datosFormulario.value.tipo_receptor === 'hermano') {
    const hermano = datosFormulario.value.hermanos_detalles?.[0]
    return hermano?.codigo_hermano || hermano?.codigo || ''
  }
  return ''
})

const receptorTelefono = computed(() => {
  if (datosFormulario.value.tipo_receptor === 'hermano') {
    const hermano = datosFormulario.value.hermanos_detalles?.[0]
    return hermano?.celular || hermano?.telefono || ''
  }
  return ''
})

const receptorEmail = computed(() => {
  if (datosFormulario.value.tipo_receptor === 'hermano') {
    const hermano = datosFormulario.value.hermanos_detalles?.[0]
    return hermano?.email || ''
  }
  return ''
})

const receptorDireccion = computed(() => {
  if (datosFormulario.value.tipo_receptor === 'hermano') {
    const hermano = datosFormulario.value.hermanos_detalles?.[0]
    return hermano?.direccion || ''
  }
  return ''
})

const hermanoDetalles = computed(() => {
  return datosFormulario.value.hermanos_detalles || []
})

const detallesPorHermano = computed(() => {
  return datosFormulario.value.detalles_por_hermano || datosFormulario.value.hermanos_detalles || []
})

const totalHermanos = computed(() => {
  return detallesPorHermano.value.length
})

const tieneConceptos = computed(() => {
  if (datosFormulario.value.concepto_general) return true
  if (datosFormulario.value.detalles_por_hermano && datosFormulario.value.detalles_por_hermano.length > 0) {
    return datosFormulario.value.hermanos_detalles.some((hermano: any) => {
      return tieneConceptosHermano(hermano)
    })
  }
  
  return detallesPorHermano.value.some((hermano: any) => {
    return tieneConceptosHermano(hermano)
  })
})

// Computed properties para IGV
const baseImponible = computed(() => {
  if (!datosFormulario.value.aplicaIGV) return subtotal.value
  return subtotal.value / 1.18
})

const igvCalculado = computed(() => {
  if (!datosFormulario.value.aplicaIGV) return 0
  return subtotal.value - baseImponible.value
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

// Métodos generales
const siguientePaso = () => {
  if (pasoActual.value < pasos.length - 1) {
    // Preparar datos para el siguiente paso
    if (pasoActual.value === 0) {
      // Al pasar del paso 1 al 2, preparar los datos de hermanos
      if (tipoBusqueda.value === 'hermano' && hermanoSeleccionado.value) {
        datosFormulario.value.hermanos_ids = [hermanoSeleccionado.value.id]
        datosFormulario.value.hermanos_detalles = [hermanoSeleccionado.value]
        datosFormulario.value.receptor_id = hermanoSeleccionado.value.id
        datosFormulario.value.receptor_nombre = `${hermanoSeleccionado.value.nombres} ${hermanoSeleccionado.value.apellidos}`
        datosFormulario.value.receptor_numero_documento = hermanoSeleccionado.value.numero_documento || hermanoSeleccionado.value.dni
      } else if ((tipoBusqueda.value === 'cuadrilla' || tipoBusqueda.value === 'categoria') && hermanosSeleccionadosIds.value.length > 0) {
        datosFormulario.value.hermanos_ids = hermanosSeleccionadosIds.value
        
        const hermanosSeleccionadosDetalles = tipoBusqueda.value === 'cuadrilla' 
          ? hermanosCuadrilla.value.filter(h => hermanosSeleccionadosIds.value.includes(h.id))
          : hermanosCategoria.value.filter(h => hermanosSeleccionadosIds.value.includes(h.id))
        
        datosFormulario.value.hermanos_detalles = hermanosSeleccionadosDetalles
        datosFormulario.value.receptor_nombre = `Grupo de ${hermanosSeleccionadosIds.value.length} hermanos (${tipoBusqueda.value === 'cuadrilla' ? 'Cuadrilla' : 'Categoría'})`
      } else if (tipoBusqueda.value === 'publico') {
        datosFormulario.value.hermanos_ids = []
        datosFormulario.value.hermanos_detalles = [{
          id: 'publico_general',
          tipo: 'publico',
          nombres: datosFormulario.value.receptor_nombre || 'Público General',
          apellidos: 'General',
          numero_documento: datosFormulario.value.receptor_numero_documento || '',
          codigo_hermano: 'PUBLICO',
          estado_actual: 'HABILITADO',
          conceptos: []
        }]
      }
    } else if (pasoActual.value === 2) {
      // Al pasar del paso 3 al 4, preparar los detalles para el resumen
      datosFormulario.value.detalles_por_hermano = hermanosSeleccionadosDetalles.value
      datosFormulario.value.subtotal = subtotal.value
      datosFormulario.value.total = total.value
      datosFormulario.value.subtotal_soles = subtotalSoles.value
      datosFormulario.value.total_soles = totalSoles.value
      prepararDatosPaso3()
    }
    
    pasoActual.value++
  }
}


const anteriorPaso = () => {
  if (pasoActual.value > 0) {
    pasoActual.value--
  }
}

// Métodos para el Paso 1
const cargarTiposDocumento = async () => {
  try {
    const response = await $fetch('/api/tipos-documento-ingreso', {
      query: { estado: 1 }
    })
    
    if (response.success) {
      tiposDocumento.value = response.data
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
    hermanosSeleccionadosIds.value = []
    return
  }
  
  cuadrillasFiltradas.value = cuadrillas.value.filter(c => {
    return String(c.categoria_id) === String(categoriaSeleccionada.value)
  })
  
  cuadrillaSeleccionada.value = ''
  hermanosCuadrilla.value = []
  hermanosSeleccionadosIds.value = []
}

const cargarHermanosPorCategoria = async () => {
  if (!categoriaSeleccionada.value) {
    hermanosCategoria.value = []
    hermanosSeleccionadosIds.value = []
    return
  }
  
  try {
    const response = await $fetch('/api/hermanos/por-categoria', {
      query: { categoria_id: categoriaSeleccionada.value }
    }) as any
    
    if (response.success) {
      hermanosCategoria.value = response.data || []
      // Seleccionar automáticamente solo los hermanos que permiten pago
      hermanosSeleccionadosIds.value = hermanosCategoria.value
        .filter((h: any) => estadoPermitePago(h.estado_actual))
        .map((h: any) => h.id)
    }
  } catch (error) {
    console.error('Error al cargar hermanos por categoría:', error)
  }
}

const cargarSerieNumero = async () => {
  if (!datosFormulario.value.tipo_documento_id) return
  
  try {
    const response = await $fetch('/api/ingresos/siguiente-numero', {
      query: { tipo_documento_id: datosFormulario.value.tipo_documento_id }
    }) as any
    
    if (response.success) {
      datosFormulario.value.serie = response.data.serie
      datosFormulario.value.numero = response.data.numero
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
    datosFormulario.value.receptor_id = hermano.id
    datosFormulario.value.tipo_receptor = 'hermano'
    resultadosBusqueda.value = []
    busquedaHermano.value = `${hermano.codigo_hermano} - ${hermano.nombres} ${hermano.apellidos}`
    datosFormulario.value.requiere_aprobacion = true
    return
  }
  
  hermanoSeleccionado.value = hermano
  datosFormulario.value.receptor_id = hermano.id
  datosFormulario.value.tipo_receptor = 'hermano'
  resultadosBusqueda.value = []
  busquedaHermano.value = `${hermano.codigo_hermano} - ${hermano.nombres} ${hermano.apellidos}`
  datosFormulario.value.requiere_aprobacion = false
}

const limpiarHermano = () => {
  hermanoSeleccionado.value = null
  busquedaHermano.value = ''
  resultadosBusqueda.value = []
  datosFormulario.value.receptor_id = null
  datosFormulario.value.requiere_aprobacion = false
  justificacionAprobacion.value = ''
}

const cargarHermanosCuadrilla = async () => {
  if (!cuadrillaSeleccionada.value) {
    return
  }
  
  try {
    const response = await $fetch('/api/hermanos/por-cuadrilla', {
      query: { cuadrilla_id: cuadrillaSeleccionada.value }
    }) as any
    
    if (response.success) {
      hermanosCuadrilla.value = response.data || []
      // Seleccionar automáticamente solo los hermanos que permiten pago
      hermanosSeleccionadosIds.value = hermanosCuadrilla.value
        .filter((h: any) => estadoPermitePago(h.estado_actual))
        .map((h: any) => h.id)
    }
  } catch (error) {
    console.error('Error al cargar hermanos de cuadrilla:', error)
  }
}

const seleccionarTodosHabilitados = () => {
  if (todosHabilitadosSeleccionados.value) {
    hermanosSeleccionadosIds.value = []
  } else {
    hermanosSeleccionadosIds.value = hermanosCuadrillaFiltrados.value
      .filter(h => estadoPermitePago(h.estado_actual))
      .map(h => h.id)
  }
}

const seleccionarTodosHabilitadosCategoria = () => {
  if (todosHabilitadosSeleccionadosCategoria.value) {
    hermanosSeleccionadosIds.value = []
  } else {
    hermanosSeleccionadosIds.value = hermanosCategoriaFiltrados.value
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
      tipo_documento_id: datosFormulario.value.tipo_documento_id,
      serie: datosFormulario.value.serie,
      numero: datosFormulario.value.numero
    }
  }
  
  datosFormulario.value.justificacion_aprobacion = justificacionAprobacion.value
  datosFormulario.value.requiere_aprobacion = true
  
  manejarSolicitudAprobacion(solicitud)
}

const solicitarAprobacionGrupo = () => {
  let hermanosRequierenAprobacion: any[] = []
  
  if (tipoBusqueda.value === 'cuadrilla') {
    hermanosRequierenAprobacion = hermanosCuadrilla.value
      .filter(h => !estadoPermitePago(h.estado_actual) && hermanosSeleccionadosIds.value.includes(h.id))
  } else if (tipoBusqueda.value === 'categoria') {
    hermanosRequierenAprobacion = hermanosCategoria.value
      .filter(h => !estadoPermitePago(h.estado_actual) && hermanosSeleccionadosIds.value.includes(h.id))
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
      tipo_documento_id: datosFormulario.value.tipo_documento_id,
      serie: datosFormulario.value.serie,
      numero: datosFormulario.value.numero
    }
  }
  
  datosFormulario.value.requiere_aprobacion = true
  
  manejarSolicitudAprobacion(solicitud)
}

const cambiarTipoBusqueda = (nuevoTipo: 'hermano' | 'cuadrilla' | 'categoria' | 'publico') => {
  tipoBusqueda.value = nuevoTipo
  
  // Limpiar selecciones anteriores
  hermanoSeleccionado.value = null
  hermanosSeleccionadosIds.value = []
  datosFormulario.value.hermanos_ids = []
  
  // Resetear datos del receptor según el tipo
  if (nuevoTipo === 'publico') {
    datosFormulario.value.tipo_receptor = 'publico'
    datosFormulario.value.receptor_id = null
    datosFormulario.value.receptor_nombre = ''
    datosFormulario.value.receptor_numero_documento = ''
    
    // CREAR ARRAY VACÍO PARA PÚBLICO GENERAL
    datosFormulario.value.hermanos_detalles = [{
      id: 'publico_general',
      tipo: 'publico',
      nombres: 'Público',
      apellidos: 'General',
      numero_documento: '',
      codigo_hermano: 'PUBLICO',
      estado_actual: 'HABILITADO',
      conceptos: []
    }]
  } else if (nuevoTipo === 'hermano') {
    datosFormulario.value.tipo_receptor = 'hermano'
    datosFormulario.value.receptor_id = null
    datosFormulario.value.hermanos_detalles = [] // Limpiar array
  } else {
    datosFormulario.value.tipo_receptor = 'grupo'
    datosFormulario.value.receptor_id = null
    datosFormulario.value.hermanos_detalles = [] // Limpiar array
  }
}

// Métodos para el Paso 2
const cargarMetodosPago = async () => {
  try {
    const response: any = await $fetch('/api/metodos-pago', {
      query: { activo: 1 }
    })
    if (response.success && response.data) {
      metodosPago.value = response.data
      
      // Seleccionar "Efectivo" por defecto si existe
      const efectivo = metodosPago.value.find(m => 
        m.nombre.toLowerCase().includes('efectivo')
      )
      if (efectivo && !datosFormulario.value.metodo_pago_id) {
        datosFormulario.value.metodo_pago_id = efectivo.id
      }
    }
  } catch (error) {
    console.error('Error al cargar métodos de pago:', error)
  }
}

// Métodos para el Paso 3
const prepararDatosPaso3 = () => {
  if (tipoBusqueda.value === 'publico') {
    // Para público general, crear una estructura especial
    datosFormulario.value.detalles_por_hermano = [{
      id: 'publico_general',
      tipo: 'publico',
      receptor_nombre: datosFormulario.value.receptor_nombre,
      receptor_documento: datosFormulario.value.receptor_numero_documento,
      conceptos: datosFormulario.value.concepto_general ? 
        [{
          concepto_id: datosFormulario.value.concepto_general.concepto_id,
          concepto: conceptos.value.find(c => c.id === datosFormulario.value.concepto_general.concepto_id),
          cantidad: 1,
          precio_unitario: datosFormulario.value.concepto_general.precio_unitario,
          observacion: 'Concepto general para público'
        }] : []
    }]
  } else {
    // Para hermanos, usar la estructura normal
    datosFormulario.value.detalles_por_hermano = hermanosSeleccionadosDetalles.value.map(hermano => ({
      hermano_id: hermano.id,
      conceptos: (hermano.conceptos || []).map((concepto: any) => ({
        concepto_id: concepto.concepto_id,
        concepto: conceptos.value.find(c => c.id === concepto.concepto_id),
        cantidad: concepto.cantidad || 1,
        precio_unitario: concepto.precio_unitario || 0,
        observacion: concepto.observacion || ''
      })).filter((concepto: any) => concepto.concepto_id && concepto.precio_unitario > 0)
    }))
  }
  
  // Calcular totales
  datosFormulario.value.subtotal = subtotal.value
  datosFormulario.value.total = total.value
  datosFormulario.value.subtotal_soles = subtotalSoles.value
  datosFormulario.value.total_soles = totalSoles.value
}

const cargarConceptos = async () => {
  try {
    const response = await $fetch('/api/conceptos', {
      query: { activo: 1 }
    }) as any
    
    if (response.success) {
      conceptos.value = response.data || []
    }
  } catch (error) {
    console.error('Error al cargar conceptos:', error)
  }
}

const getIniciales = (hermano: any) => {
  const nombres = hermano.nombres || ''
  const apellidos = hermano.apellidos || ''
  return `${nombres.charAt(0)}${apellidos.charAt(0)}`.toUpperCase()
}

const formatearMoneda = (valor: any) => {
  // Convertir a número y manejar casos edge
  let numero = 0
  
  if (typeof valor === 'number') {
    numero = valor
  } else if (typeof valor === 'string') {
    numero = parseFloat(valor) || 0
  } else if (valor === undefined || valor === null) {
    numero = 0
  } else {
    // Para cualquier otro tipo, intentar convertirlo
    numero = Number(valor) || 0
  }
  
  const simbolos: { [key: string]: string } = {
    'PEN': 'S/',
    'USD': '$',
    'EUR': '€'
  }
  
  const simbolo = simbolos[datosFormulario.value.moneda] || 'S/'
  return `${simbolo} ${numero.toFixed(2)}`
}

const formatearNumero = (valor: number | undefined) => {
  if (valor === undefined || valor === null) return '0.00'
  return valor.toFixed(2)
}

const calcularTotalConcepto = (concepto: any) => {
  if (!concepto) return 0
  const cantidad = concepto.cantidad || 1
  const precio = concepto.precio_unitario || 0
  return cantidad * precio
}

const calcularTotalHermano = (hermano: any) => {
  if (!hermano || !hermano.conceptos) return 0
  return hermano.conceptos.reduce((total: number, concepto: any) => {
    return total + calcularTotalConcepto(concepto)
  }, 0)
}

const agregarConceptoIndividual = (hermanoId: string) => {
  const hermano = hermanosSeleccionadosDetalles.value.find(h => h.id === hermanoId)
  if (hermano) {
    if (!hermano.conceptos) {
      hermano.conceptos = []
    }
    hermano.conceptos.push({
      concepto_id: '',
      cantidad: 1,
      precio_unitario: 0,
      observacion: ''
    })
  }
}

const eliminarConceptoIndividual = (hermanoId: string, conceptoIndex: number) => {
  const hermano = hermanosSeleccionadosDetalles.value.find(h => h.id === hermanoId)
  if (hermano && hermano.conceptos) {
    hermano.conceptos.splice(conceptoIndex, 1)
  }
}

const actualizarConcepto = (hermanoId: string, conceptoIndex: number, event: Event) => {
  const target = event.target as HTMLSelectElement
  const conceptoId = target.value
  const concepto = conceptos.value.find(c => c.id === conceptoId)
  
  const hermano = hermanosSeleccionadosDetalles.value.find(h => h.id === hermanoId)
  if (hermano && hermano.conceptos && hermano.conceptos[conceptoIndex]) {
    hermano.conceptos[conceptoIndex].concepto_id = conceptoId
    if (concepto) {
      hermano.conceptos[conceptoIndex].precio_unitario = concepto.precio
    }
  }
}

const aplicarConceptoGeneral = () => {
  mostrarModalGeneral.value = true
  conceptoGeneralSeleccionado.value = ''
  precioGeneral.value = 0
}

const cerrarModalGeneral = () => {
  mostrarModalGeneral.value = false
}

const confirmarConceptoGeneral = () => {
  if (!conceptoGeneralValido.value) return
  
  const concepto = conceptos.value.find(c => c.id === conceptoGeneralSeleccionado.value)
  if (!concepto) return
  
  // Aplicar concepto a todos los hermanos
  hermanosSeleccionadosDetalles.value.forEach(hermano => {
    if (!hermano.conceptos) {
      hermano.conceptos = []
    }
    
    // Limpiar conceptos existentes y aplicar el concepto general
    hermano.conceptos = [{
      concepto_id: concepto.id,
      concepto: concepto,
      cantidad: 1,
      precio_unitario: precioGeneral.value,
      observacion: 'Concepto general aplicado'
    }]
  })
  
  // Guardar concepto general en datosFormulario
  datosFormulario.value.concepto_general = {
    concepto_id: concepto.id,
    concepto: concepto,
    precio_unitario: precioGeneral.value
  }
  
  cerrarModalGeneral()
}

const limpiarTodosConceptos = () => {
  hermanosSeleccionadosDetalles.value.forEach(hermano => {
    hermano.conceptos = []
  })
  datosFormulario.value.concepto_general = null
}

const editarHermano = (hermanoId: string) => {
  const hermano = hermanosSeleccionadosDetalles.value.find(h => h.id === hermanoId)
  if (hermano) {
    hermanoEditando.value = hermano
    conceptosTemporales.value = [...(hermano.conceptos || [])]
    mostrarModalIndividual.value = true
  }
}

const cerrarModalIndividual = () => {
  mostrarModalIndividual.value = false
  hermanoEditando.value = null
  conceptosTemporales.value = []
}

const agregarConceptoEnModal = () => {
  conceptosTemporales.value.push({
    concepto_id: '',
    cantidad: 1,
    precio_unitario: 0,
    observacion: ''
  })
}

const eliminarConceptoTemporal = (index: number) => {
  conceptosTemporales.value.splice(index, 1)
}

const actualizarPrecioConcepto = (index: number, event: Event) => {
  const target = event.target as HTMLSelectElement
  const conceptoId = target.value
  const concepto = conceptos.value.find(c => c.id === conceptoId)
  
  if (concepto && conceptosTemporales.value[index]) {
    conceptosTemporales.value[index].precio_unitario = concepto.precio
  }
}

const guardarConceptosIndividuales = () => {
  if (hermanoEditando.value) {
    hermanoEditando.value.conceptos = [...conceptosTemporales.value]
    cerrarModalIndividual()
  }
}

// Métodos para el Paso 4
const formatearFecha = (fecha: string | undefined) => {
  return formatearFechaUtil(fecha)
}

const calcularTotalConceptoGeneral = () => {
  if (!datosFormulario.value.concepto_general) return 0
  const precio = datosFormulario.value.concepto_general.precio_unitario || 0
  return precio * totalHermanos.value
}

const calcularTotalHermanoResumen = (hermano: any) => {
  if (!hermano) return 0
  
  const conceptos = obtenerConceptosHermano(hermano)
  if (!conceptos || !Array.isArray(conceptos)) return 0
  
  return conceptos.reduce((total: number, concepto: any) => {
    return total + (concepto.total || calcularTotalConcepto(concepto))
  }, 0)
}

const obtenerNombreHermano = (hermano: any) => {
  if (hermano.hermano) {
    return `${hermano.hermano.nombres || ''} ${hermano.hermano.apellidos || ''}`.trim()
  }
  return `${hermano.nombres || ''} ${hermano.apellidos || ''}`.trim() || 'Hermano sin nombre'
}

const obtenerDocumentoHermano = (hermano: any) => {
  if (hermano.hermano) {
    return hermano.hermano.numero_documento || 'Sin documento'
  }
  return hermano.numero_documento || 'Sin documento'
}

const obtenerConceptosHermano = (hermano: any) => {
  if (hermano.id === 'publico_general') {
    // Para público general, obtener del concepto general
    if (datosFormulario.value.hermanos_detalles && datosFormulario.value.hermanos_detalles.length > 0) {
      return hermano.conceptos
    }
  }
  if (hermano.conceptos && Array.isArray(hermano.conceptos)) {
    return hermano.conceptos
  }
  return []
}

const tieneConceptosHermano = (hermano: any) => {
  const conceptos = obtenerConceptosHermano(hermano)
  return conceptos && conceptos.length > 0
}

const obtenerNombreConcepto = (concepto: any) => {
  return concepto.concepto?.nombre || concepto.nombre || 'Concepto sin nombre'
}

// Función para preparar datos para la ticketera
const prepararDatosTicketera = () => {
  const d = datosFormulario.value
  
  // Preparar datos de hermanos para la ticketera
  const hermanosParaTicketera = datosFormulario.value.hermanos_detalles?.map((hermano: any) => {
    // Si es público general, preparar datos especiales
    if (hermano.id === 'publico_general') {
      return {
        id: 'publico_general',
        tipo: 'publico',
        numero_documento: d.receptor_numero_documento || '',
        nombres: d.receptor_nombre || 'Público General',
        apellidos: '',
        cuadrilla_nombre: 'PÚBLICO GENERAL',
        conceptos: d.concepto_general ? [{
          nombre: d.concepto_general.concepto?.nombre || 'Concepto general',
          cantidad: 1,
          precio_unitario: d.concepto_general.precio_unitario,
          total: d.concepto_general.precio_unitario,
          observacion: 'Concepto general para público'
        }] : []
      }
    }
    
    // Para hermanos regulares
    return {
      id: hermano.id,
      numero_documento: hermano.numero_documento || '',
      nombres: hermano.nombres || '',
      apellidos: hermano.apellidos || '',
      cuadrilla_nombre: hermano.cuadrilla_nombre || 'Sin cuadrilla',
      conceptos: (hermano.conceptos || []).map((concepto: any) => ({
        nombre: concepto.concepto?.nombre || 'Concepto',
        cantidad: concepto.cantidad || 1,
        precio_unitario: concepto.precio_unitario || 0,
        total: calcularTotalConcepto(concepto),
        observacion: concepto.observacion || ''
      }))
    }
  }) || []

  return {
    tipoDocumento: tipoDocumentoNombre.value || 'TICKET - Ticket',
    serie: d.serie,
    numero: d.numero,
    fecha: d.fecha_emision,
    empresa: 'HERMANDAD SEÑOR DE LOS MILAGROS',
    ruc: 'RUC: 20123456789',
    direccion: 'Cercado - Arequipa',
    telefono: 'Tel: (01) 427-6441',
    cliente: {
      nombre: receptorNombre.value,
      dni: receptorDocumento.value
    },
    hermanos: hermanosParaTicketera,
    subtotal: d.subtotal || 0,
    totalGeneral: d.total || 0,
    aplicaIGV: d.aplicaIGV,
    moneda: d.moneda,
    metodoPago: metodoPagoNombre.value || 'EFECTIVO'
  }
}

const procesarVenta = async () => {
  let ventaData: any = null
  
  try {
    // Preparar datos nuevamente
    prepararDatosPaso3()

    // Validación diferente para público general
    let tieneConceptosValidos = false
    
    if (tipoBusqueda.value === 'publico') {
      // Para público general, validar de manera diferente
      tieneConceptosValidos = datosFormulario.value.detalles_por_hermano !== null && 
                             datosFormulario.value.total > 0
    } else {
      // Para hermanos, validación normal
      tieneConceptosValidos = datosFormulario.value.detalles_por_hermano?.some((hermano: any) => 
        hermano.conceptos && 
        hermano.conceptos.length > 0 && 
        hermano.conceptos.some((concepto: any) => 
          concepto.concepto_id && 
          concepto.concepto_id.trim() !== '' && 
          concepto.precio_unitario > 0
        )
      ) || datosFormulario.value.concepto_general !== null
    }

    if (!tieneConceptosValidos) {
      throw new Error('Debe agregar al menos un concepto válido')
    }

    // PREPARAR DETALLES EN FORMATO QUE ESPERA EL BACKEND
    const detallesParaBackend: any[] = []
    
    if (tipoBusqueda.value === 'publico') {
      // Para público general
      datosFormulario.value.hermanos_detalles?.forEach((hermano: any) => {
        hermano.conceptos?.forEach((concepto: any) => {
          detallesParaBackend.push({
            concepto_id: concepto.concepto_id,
            concepto_nombre: concepto.concepto?.nombre,
            cantidad: concepto.cantidad || 1,
            precio_unitario: concepto.precio_unitario,
            total: (concepto.cantidad || 1) * concepto.precio_unitario,
            observacion: concepto.observacion || '',
            hermanos: [hermano.hermano_id]
          })
        })
      })
    } else {
      // Para hermanos (lógica existente)
      if (datosFormulario.value.concepto_general) {
        datosFormulario.value.hermanos_ids.forEach((hermanoId: string) => {
          detallesParaBackend.push({
            concepto_id: datosFormulario.value.concepto_general.concepto_id,
            concepto_nombre: datosFormulario.value.concepto_general.concepto?.nombre,
            cantidad: 1,
            precio_unitario: datosFormulario.value.concepto_general.precio_unitario,
            total: datosFormulario.value.concepto_general.precio_unitario,
            observacion: 'Concepto general aplicado',
            hermanos: [hermanoId]
          })
        })
      } else {
        datosFormulario.value.detalles_por_hermano?.forEach((hermano: any) => {
          hermano.conceptos?.forEach((concepto: any) => {
            detallesParaBackend.push({
              concepto_id: concepto.concepto_id,
              concepto_nombre: concepto.concepto?.nombre,
              cantidad: concepto.cantidad || 1,
              precio_unitario: concepto.precio_unitario,
              total: (concepto.cantidad || 1) * concepto.precio_unitario,
              observacion: concepto.observacion || '',
              hermanos: [hermano.hermano_id]
            })
          })
        })
      }
    }

    // Preparar datos para el backend
    ventaData = {
      // Información básica del documento
      tipo_documento_id: datosFormulario.value.tipo_documento_id,
      serie: datosFormulario.value.serie,
      numero: datosFormulario.value.numero,
      fecha_emision: datosFormulario.value.fecha_emision,
      
      // Información del receptor
      tipo_receptor: datosFormulario.value.tipo_receptor,
      receptor_nombre: datosFormulario.value.receptor_nombre,
      receptor_numero_documento: datosFormulario.value.receptor_numero_documento,
      receptor_tipo_documento: datosFormulario.value.receptor_tipo_documento,
      
      // Información de pago
      metodo_pago_id: datosFormulario.value.metodo_pago_id,
      tipo_pago: datosFormulario.value.tipo_pago,
      tipo_operacion: datosFormulario.value.tipo_operacion,
      moneda: datosFormulario.value.moneda,
      tipo_cambio_compra: datosFormulario.value.moneda !== 'PEN' ? datosFormulario.value.tipo_cambio_compra : null,
      tipo_cambio_venta: datosFormulario.value.moneda !== 'PEN' ? datosFormulario.value.tipo_cambio_venta : null,
      
      // Totales
      subtotal: datosFormulario.value.subtotal,
      total: datosFormulario.value.total,
      subtotal_soles: datosFormulario.value.subtotal_soles,
      total_soles: datosFormulario.value.total_soles,
      aplica_igv: datosFormulario.value.aplicaIGV,
      
      // Observaciones
      observaciones: datosFormulario.value.observaciones,
      
      // DETALLES
      detalles: detallesParaBackend,
      
      // IDs de hermanos (vacío para público general)
      hermanos_ids: tipoBusqueda.value === 'publico' ? [] : datosFormulario.value.hermanos_ids
    }

    const response: any = await $fetch('/api/ingresos', {
      method: 'POST',
      body: ventaData
    })

    if (response.success) {
      ingresoCreado.value = response.data
      hermanosActualizados.value = response.data.hermanos_actualizados || 0
      
      // Generar vista previa de la ticketera
      generarVistaPreviaTicketera()
      
      // Avanzar al paso de confirmación
      pasoActual.value = 4
    } else {
      throw new Error(response.message || 'Error al procesar la venta')
    }
  } catch (error: any) {
    console.error('Error al procesar venta:', error)
    alert(error.message || 'Error al procesar la venta. Por favor, intente nuevamente.')
  }
}

// Generar vista previa de la ticketera
const generarVistaPreviaTicketera = () => {
  try {
    const datosTicketera = prepararDatosTicketera()
    vistaPreviaTicketera.value = generarVistaPreviaHTML('ingreso', datosTicketera)
  } catch (error) {
    console.error('Error generando vista previa de ticketera:', error)
    vistaPreviaTicketera.value = '<div class="text-red-500 p-4">Error generando vista previa del comprobante</div>'
  }
}

// Imprimir en impresora térmica
const imprimirTicketeraTermica = async () => {
  try {
    imprimiendo.value = true
    
    // Preparar datos para la ticketera
    const datosTicketera = prepararDatosTicketera()
    
    // Generar texto para impresión térmica
    const textoTermica = generarTextoTermica('ingreso', datosTicketera)
    
    // Intentar imprimir usando Web Serial API
    if ('serial' in navigator) {
      try {
        // Solicitar permiso para acceder a puerto serial
        const port = await (navigator as any).serial.requestPort()
        
        // Abrir el puerto con la configuración adecuada para impresoras térmicas
        await port.open({ baudRate: 9600 })
        
        // Convertir el texto a Uint8Array
        const encoder = new TextEncoder()
        const data = encoder.encode(textoTermica)
        
        // Escribir en el puerto serial
        const writer = port.writable.getWriter()
        await writer.write(data)
        writer.release()
        
        // Cerrar el puerto
        await port.close()
        
        alert('Impresión enviada a la impresora térmica')
      } catch (serialError) {
        console.warn('Error usando Web Serial API:', serialError)
        
        // Fallback: Crear archivo .txt para impresión manual
        const blob = new Blob([textoTermica], { type: 'text/plain;charset=utf-8' })
        const url = URL.createObjectURL(blob)
        const link = document.createElement('a')
        link.href = url
        link.download = `ticketera-${datosFormulario.value.serie}-${datosFormulario.value.numero}.txt`
        document.body.appendChild(link)
        link.click()
        document.body.removeChild(link)
        URL.revokeObjectURL(url)
        
        alert('Se descargó el archivo para impresión térmica. Abra el archivo .txt y envíelo a la impresora.')
      }
    } else {
      // Fallback para navegadores sin Web Serial API
      const blob = new Blob([textoTermica], { type: 'text/plain;charset=utf-8' })
      const url = URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = `ticketera-${datosFormulario.value.serie}-${datosFormulario.value.numero}.txt`
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      URL.revokeObjectURL(url)
      
      alert('Se descargó el archivo para impresión térmica. Abra el archivo .txt y envíelo a la impresora.')
    }
  } catch (error) {
    console.error('Error al imprimir:', error)
    alert('Error al generar archivo de impresión térmica: ' + error)
  } finally {
    imprimiendo.value = false
  }
}

// Descargar PDF
const descargarPDF = async () => {
  try {
    const datosTicketera = prepararDatosTicketera()
    const nombre = `ingreso-${datosFormulario.value.serie}-${datosFormulario.value.numero}.pdf`
    await descargarPDFEngine('ingreso', datosTicketera, nombre)
  } catch (error) {
    console.error('Error descargando PDF:', error)
    alert('Error al descargar PDF: ' + error)
  }
}

// Métodos para el Paso 5
const verDocumento = () => {
  if (ingresoCreado.value) {
    navigateTo(`/ingresos/${ingresoCreado.value.id}`)
  } else {
    alert('No se ha generado el ingreso aún')
  }
}

const reiniciar = () => {
  pasoActual.value = 0
  ingresoCreado.value = null
  requiereAprobacion.value = false
  vistaPreviaTicketera.value = ''
  datosFormulario.value = {
    tipo_documento_id: '',
    serie: '',
    numero: '',
    tipo_receptor: 'hermano',
    receptor_id: null,
    receptor_tipo_documento: 'DNI',
    receptor_numero_documento: '',
    receptor_nombre: '',
    hermanos_ids: [],
    hermanos_detalles: [],
    requiere_aprobacion: false,
    justificacion_aprobacion: '',
    fecha_emision: new Date().toISOString().split('T')[0],
    metodo_pago_id: '',
    tipo_pago: 'CONTADO',
    tipo_operacion: 'CUOTA',
    moneda: 'PEN',
    tipo_cambio_compra: 0,
    tipo_cambio_venta: 0,
    observaciones: '',
    concepto_general: null,
    detalles_por_hermano: [],
    subtotal: 0,
    total: 0,
    subtotal_soles: 0,
    total_soles: 0,
    aplicaIGV: true
  }
  
  // Limpiar variables del Paso 1
  tipoBusqueda.value = 'hermano'
  busquedaHermano.value = ''
  hermanoSeleccionado.value = null
  resultadosBusqueda.value = []
  categoriaSeleccionada.value = ''
  cuadrillaSeleccionada.value = ''
  hermanosCuadrilla.value = []
  hermanosCategoria.value = []
  hermanosSeleccionadosIds.value = []
  busquedaEnCuadrilla.value = ''
  busquedaEnCategoria.value = ''
  justificacionAprobacion.value = ''
  
  // Limpiar variables del Paso 3
  conceptosTemporales.value = []
  mostrarModalGeneral.value = false
  mostrarModalIndividual.value = false
  conceptoGeneralSeleccionado.value = ''
  precioGeneral.value = 0
  hermanoEditando.value = null
}

const irAIngresos = () => {
  navigateTo('/ingresos')
}

// Método para manejar solicitudes de aprobación
const manejarSolicitudAprobacion = async (solicitud: any) => {
  try {
    await crearSolicitudAprobacion(solicitud)
    mostrarModalAprobacion.value = true
    
    // Redirigir a la página de solicitudes después de un tiempo
    setTimeout(() => {
      navigateTo('/ingresos/solicitudes')
    }, 3000)
  } catch (error) {
    console.error('Error al crear solicitud de aprobación:', error)
    alert('Error al enviar la solicitud de aprobación. Intente nuevamente.')
  }
}

// Watchers
watch(() => datosFormulario.value.moneda, (nuevaMoneda) => {
  if (nuevaMoneda === 'PEN') {
    datosFormulario.value.tipo_cambio_compra = 0
    datosFormulario.value.tipo_cambio_venta = 0
  }
})

// Lifecycle
onMounted(() => {
  cargarTiposDocumento()
  cargarCategoriasPrincipales()
  cargarCuadrillas()
  cargarMetodosPago()
  cargarConceptos()
})
</script>

<style scoped>
/* Estilos para la vista previa de la ticketera */
.ticketera-preview {
  font-family: 'Courier New', monospace;
  font-size: 11px;
  line-height: 1.2;
  background: white;
  padding: 15px;
  border: 1px solid #ccc;
  max-width: 300px;
  margin: 0 auto;
}

.ticketera-preview :deep(.ticketera-unificada) {
  font-family: 'Courier New', monospace !important;
}

.ticketera-preview :deep(.ticketera-empresa) {
  font-size: 14px !important;
  font-weight: bold !important;
}

.ticketera-preview :deep(.ticketera-titulo) {
  font-weight: bold !important;
  font-size: 12px !important;
}
</style>