<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-purple-100 to-indigo-50 p-6">
    <!-- Header -->
    <div class="max-w-7xl mx-auto mb-6">
      <div class="flex items-center justify-between flex-wrap gap-4">
        <div class="flex items-center space-x-4">
          <NuxtLink
            to="/ingresos"
            class="text-purple-600 hover:text-purple-800 transition-colors"
          >
            <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path>
            </svg>
          </NuxtLink>
          <div>
            <h1 class="text-2xl md:text-3xl font-bold text-gray-900">
              {{ ingreso?.tipo_documento || 'Ingreso' }}
              <span v-if="editando" class="text-lg text-purple-600 ml-2">(Editando)</span>
            </h1>
            <p class="text-sm md:text-base text-gray-600">
              {{ ingreso?.serie }}-{{ ingreso?.numero }} | {{ formatearFecha(ingreso?.fecha_emision) }}
            </p>
          </div>
        </div>
        
        <div class="flex space-x-2">
          <button
            v-if="!editando"
            @click="activarEdicion"
            class="inline-flex items-center gap-2 px-4 py-2 bg-green-600 hover:bg-green-700 text-white rounded-lg font-medium transition-colors shadow-sm text-sm"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
            </svg>
            Editar
          </button>
          
          <button
            v-if="editando"
            @click="guardarCambios"
            :disabled="guardando"
            class="inline-flex items-center gap-2 px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white rounded-lg font-medium transition-colors shadow-sm text-sm disabled:opacity-50"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
            </svg>
            {{ guardando ? 'Guardando...' : 'Guardar' }}
          </button>
          
          <button
            v-if="editando"
            @click="cancelarEdicion"
            class="inline-flex items-center gap-2 px-4 py-2 bg-gray-600 hover:bg-gray-700 text-white rounded-lg font-medium transition-colors shadow-sm text-sm"
          >
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
            Cancelar
          </button>

          <div class="relative" v-if="ingreso">
            <button
              @click="toggleMenuImpresion"
              class="inline-flex items-center gap-2 px-4 py-2 bg-purple-600 hover:bg-purple-700 text-white rounded-lg font-medium transition-colors shadow-sm text-sm"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 17h2a2 2 0 002-2v-4a2 2 0 00-2-2H5a2 2 0 00-2 2v4a2 2 0 002 2h2m2 4h6a2 2 0 002-2v-4a2 2 0 00-2-2H9a2 2 0 00-2 2v4a2 2 0 002 2zm8-12V5a2 2 0 00-2-2H9a2 2 0 00-2 2v4h10z" />
              </svg>
              Imprimir
            </button>
            
            <!-- Menú desplegable de impresión -->
            <div v-if="menuImpresionAbierto" class="absolute right-0 mt-2 w-48 bg-white rounded-lg shadow-lg z-10 border border-gray-200">
              <div class="py-1">
                <button
                  @click="imprimirPDF"
                  class="w-full text-left px-4 py-2 text-sm text-gray-700 hover:bg-gray-100 flex items-center gap-2"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                  </svg>
                  Descargar PDF
                </button>
                <button
                  @click="abrirPDF"
                  class="w-full text-left px-4 py-2 text-sm text-gray-700 hover:bg-gray-100 flex items-center gap-2"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                  </svg>
                  Ver PDF
                </button>
                <button
                  @click="imprimirTermica"
                  class="w-full text-left px-4 py-2 text-sm text-gray-700 hover:bg-gray-100 flex items-center gap-2"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z" />
                  </svg>
                  Impresión Térmica
                </button>
                <button
                  @click="descargarTextoTermica"
                  class="w-full text-left px-4 py-2 text-sm text-gray-700 hover:bg-gray-100 flex items-center gap-2"
                >
                  <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                  </svg>
                  Descargar TXT (Térmica)
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Loading state -->
    <div v-if="loading" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-12 w-12 border-4 border-purple-600 border-t-transparent"></div>
    </div>

    <!-- Error state -->
    <div v-else-if="error" class="max-w-7xl mx-auto">
      <div class="bg-red-50 border border-red-200 rounded-lg p-6">
        <div class="flex">
          <svg class="w-6 h-6 text-red-400" fill="currentColor" viewBox="0 0 20 20">
            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
          </svg>
          <div class="ml-3">
            <h3 class="text-sm font-medium text-red-800">Error al cargar el ingreso</h3>
            <p class="text-sm text-red-700 mt-1">{{ error }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Contenido principal -->
    <div v-else-if="ingreso" class="max-w-7xl mx-auto">
      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <!-- Columna izquierda: Información general -->
        <div class="lg:col-span-2 space-y-6">
          <!-- Información general -->
          <div class="bg-white rounded-xl shadow-sm p-6 border border-purple-100">
            <h2 class="text-xl font-bold text-gray-900 mb-4 flex items-center gap-2">
              <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
              </svg>
              Información General
            </h2>
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Tipo de Documento</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ ingreso.tipo_documento }}</p>
                <select v-else v-model="form.tipo_documento_id" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                  <option value="">Seleccionar tipo</option>
                  <option v-for="tipo in tiposDocumento" :key="tipo.id" :value="tipo.id">
                    {{ tipo.nombre }}
                  </option>
                </select>
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Serie</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ ingreso.serie }}</p>
                <input v-else v-model="form.serie" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Número</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ ingreso.numero }}</p>
                <input v-else v-model="form.numero" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Fecha de Emisión</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ formatearFecha(ingreso.fecha_emision) }}</p>
                <input v-else v-model="form.fecha_emision" type="date" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Método de Pago</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ ingreso.metodo_pago || 'N/A' }}</p>
                <select v-else v-model="form.metodo_pago_id" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                  <option value="">Seleccionar método</option>
                  <option v-for="metodo in metodosPago" :key="metodo.id" :value="metodo.id">
                    {{ metodo.nombre }}
                  </option>
                </select>
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Moneda</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">{{ ingreso.moneda }}</p>
                <select v-else v-model="form.moneda" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                  <option value="PEN">Soles (PEN)</option>
                  <option value="USD">Dólares (USD)</option>
                </select>
              </div>

              <div v-if="ingreso.moneda !== 'PEN' && ingreso.tipo_cambio">
                <label class="block text-sm font-medium text-gray-600 mb-1">Tipo de Cambio</label>
                <p v-if="!editando" class="text-base font-semibold text-gray-900">S/ {{ formatearNumero(ingreso.tipo_cambio) }}</p>
                <input v-else v-model.number="form.tipo_cambio" type="number" step="0.001" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Aplica IGV</label>
                <span v-if="!editando" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium" :class="ingreso.aplicaIGV ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'">
                  {{ ingreso.aplicaIGV ? 'Sí (18%)' : 'No' }}
                </span>
                <select v-else v-model="form.aplicaIGV" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                  <option :value="true">Sí (18%)</option>
                  <option :value="false">No</option>
                </select>
              </div>

              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Estado</label>
                <span v-if="!editando" class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium" :class="{
                  'bg-green-100 text-green-800': ingreso.estado === 1,
                  'bg-red-100 text-red-800': ingreso.estado === 0
                }">
                  {{ ingreso.estado === 1 ? 'Activo' : 'Anulado' }}
                </span>
                <select v-else v-model="form.estado" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500">
                  <option :value="1">Activo</option>
                  <option :value="0">Anulado</option>
                </select>
              </div>
            </div>

            <div class="mt-4 pt-4 border-t border-gray-200">
              <label class="block text-sm font-medium text-gray-600 mb-1">Observaciones</label>
              <p v-if="!editando" class="text-sm text-gray-700">{{ ingreso.observaciones || 'Sin observaciones' }}</p>
              <textarea v-else v-model="form.observaciones" rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-purple-500" placeholder="Ingrese observaciones..."></textarea>
            </div>
          </div>

          <!-- Información del receptor -->
          <div v-if="ingreso.receptor" class="bg-white rounded-xl shadow-sm p-6 border border-purple-100">
            <h2 class="text-xl font-bold text-gray-900 mb-4 flex items-center gap-2">
              <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
              </svg>
              Información del {{ ingreso.tipo_receptor === 'hermano' ? 'Hermano' : 'Receptor' }}
            </h2>
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div v-if="ingreso.receptor.codigo">
                <label class="block text-sm font-medium text-gray-600 mb-1">Código</label>
                <p class="text-base font-semibold text-gray-900">{{ ingreso.receptor.codigo }}</p>
              </div>
              
              <div>
                <label class="block text-sm font-medium text-gray-600 mb-1">Documento</label>
                <p class="text-base font-semibold text-gray-900">{{ ingreso.receptor.tipo_documento }} {{ ingreso.receptor.numero_documento }}</p>
              </div>
              
              <div class="sm:col-span-2">
                <label class="block text-sm font-medium text-gray-600 mb-1">Nombre Completo</label>
                <p class="text-base font-semibold text-gray-900">{{ ingreso.receptor.nombres }} {{ ingreso.receptor.apellidos }}</p>
              </div>

              <div v-if="ingreso.receptor.direccion" class="sm:col-span-2">
                <label class="block text-sm font-medium text-gray-600 mb-1">Dirección</label>
                <p class="text-sm text-gray-700">{{ ingreso.receptor.direccion }}</p>
              </div>
            </div>
          </div>

          <!-- Detalles / Conceptos -->
          <div class="bg-white rounded-xl shadow-sm p-6 border border-purple-100">
            <h2 class="text-xl font-bold text-gray-900 mb-4 flex items-center gap-2">
              <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01" />
              </svg>
              Detalle de Conceptos
            </h2>

            <div class="overflow-x-auto">
              <table class="min-w-full divide-y divide-gray-200">
                <thead class="bg-purple-50">
                  <tr>
                    <th class="px-3 py-3 text-left text-xs font-medium text-purple-800 uppercase">Concepto</th>
                    <th class="px-3 py-3 text-center text-xs font-medium text-purple-800 uppercase">Cant.</th>
                    <th class="px-3 py-3 text-right text-xs font-medium text-purple-800 uppercase">P. Unit.</th>
                    <th v-if="tieneMultiplesMonedas" class="px-3 py-3 text-right text-xs font-medium text-purple-800 uppercase">T. Cambio</th>
                    <th v-if="tieneMultiplesMonedas" class="px-3 py-3 text-right text-xs font-medium text-purple-800 uppercase">P. Soles</th>
                    <th class="px-3 py-3 text-right text-xs font-medium text-purple-800 uppercase">Desc.</th>
                    <th class="px-3 py-3 text-right text-xs font-medium text-purple-800 uppercase">Subtotal</th>
                    <th v-if="editando" class="px-3 py-3 text-center text-xs font-medium text-purple-800 uppercase">Acciones</th>
                  </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                  <tr v-for="(detalle, index) in ingreso.detalles" :key="index" class="hover:bg-purple-50/50 transition-colors">
                    <td class="px-3 py-3">
                      <div v-if="!editando" class="text-sm font-medium text-gray-900">{{ detalle.concepto_nombre }}</div>
                      <select v-else v-model="detalle.concepto_id" @change="actualizarNombreConcepto(detalle, $event)" class="w-full px-2 py-1 border border-gray-300 rounded text-sm">
                        <option value="">Seleccionar concepto</option>
                        <option v-for="concepto in conceptos" :key="concepto.id" :value="concepto.id">
                          {{ concepto.nombre }}
                        </option>
                      </select>
                      <div v-if="detalle.descripcion" class="text-xs text-gray-500 mt-1">{{ detalle.descripcion }}</div>
                    </td>
                    <td class="px-3 py-3 text-center text-sm text-gray-900">
                      <span v-if="!editando">{{ detalle.cantidad }}</span>
                      <input v-else v-model.number="detalle.cantidad" type="number" min="0" step="0.01" class="w-20 px-2 py-1 border border-gray-300 rounded text-center">
                    </td>
                    <td class="px-3 py-3 text-right text-sm text-gray-900">
                      {{ detalle.moneda }} 
                      <span v-if="!editando">{{ formatearNumero(detalle.precio_unitario) }}</span>
                      <input v-else v-model.number="detalle.precio_unitario" type="number" min="0" step="0.01" class="w-24 px-2 py-1 border border-gray-300 rounded text-right">
                    </td>
                    <td v-if="tieneMultiplesMonedas" class="px-3 py-3 text-right text-sm text-blue-600">
                      <span v-if="detalle.moneda !== 'PEN' && detalle.tipo_cambio">
                        S/ {{ formatearNumero(detalle.tipo_cambio) }}
                      </span>
                      <span v-else class="text-gray-400">  </span>
                    </td>
                    <td v-if="tieneMultiplesMonedas" class="px-3 py-3 text-right text-sm text-blue-600">
                      <span v-if="detalle.moneda !== 'PEN' && detalle.tipo_cambio">
                        S/ {{ formatearNumero(detalle.precio_unitario * detalle.tipo_cambio) }}
                      </span>
                      <span v-else class="text-gray-400">  </span>
                    </td>
                    <td class="px-3 py-3 text-right text-sm text-red-600">
                      <span v-if="!editando">
                        <span v-if="detalle.descuento > 0">- S/ {{ formatearNumero(detalle.descuento) }}</span>
                        <span v-else class="text-gray-400">-</span>
                      </span>
                      <input v-else v-model.number="detalle.descuento" type="number" min="0" step="0.01" class="w-24 px-2 py-1 border border-gray-300 rounded text-right">
                    </td>
                    <td class="px-3 py-3 text-right text-sm font-semibold text-gray-900">
                      S/ {{ formatearNumero(calcularSubtotalDetalle(detalle)) }}
                    </td>
                    <td v-if="editando" class="px-3 py-3 text-center">
                      <button @click="eliminarDetalle(index)" class="text-red-600 hover:text-red-800">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                        </svg>
                      </button>
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>

            <!-- Botón para agregar detalle en modo edición -->
            <div v-if="editando" class="mt-4">
              <button @click="agregarDetalle" class="inline-flex items-center gap-2 px-4 py-2 bg-green-600 hover:bg-green-700 text-white rounded-lg font-medium transition-colors text-sm">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
                </svg>
                Agregar Concepto
              </button>
            </div>

            <!-- Hermanos asociados -->
            <div v-if="ingreso.hermanos && ingreso.hermanos.length > 0" class="mt-6 pt-6 border-t border-gray-200">
              <h3 class="text-sm font-medium text-gray-900 mb-3">Hermanos Asociados</h3>
              <div class="flex flex-wrap gap-2">
                <span v-for="hermano in ingreso.hermanos" :key="hermano.id" class="inline-flex items-center px-3 py-1 rounded-full text-sm bg-purple-100 text-purple-800">
                  {{ hermano.codigo }} - {{ hermano.nombres }} {{ hermano.apellidos }}
                </span>
              </div>
            </div>
          </div>
        </div>

        <!-- Columna derecha: Ticketera y Totales -->
        <div class="space-y-6">
          <!-- Totales -->
          <div class="bg-gradient-to-br from-purple-600 to-indigo-600 rounded-xl shadow-lg p-6 text-white">
            <h2 class="text-lg font-bold mb-4">Resumen de Totales</h2>
            
            <div class="space-y-3">
              <div v-if="ingreso.aplicaIGV" class="flex justify-between text-sm">
                <span>Base Imponible:</span>
                <span class="font-semibold">S/ {{ formatearNumero(calcularBaseImponible()) }}</span>
              </div>
              
              <div v-if="ingreso.aplicaIGV" class="flex justify-between text-sm">
                <span>IGV (18%):</span>
                <span class="font-semibold">S/ {{ formatearNumero(calcularIGV()) }}</span>
              </div>

              <div v-if="!ingreso.aplicaIGV" class="flex justify-between text-sm">
                <span>Subtotal:</span>
                <span class="font-semibold">S/ {{ formatearNumero(ingreso.total_soles) }}</span>
              </div>
              
              <div class="pt-3 border-t border-white/30">
                <div class="flex justify-between items-center">
                  <span class="text-lg font-bold">TOTAL:</span>
                  <span class="text-2xl font-bold">S/ {{ formatearNumero(ingreso.total_soles) }}</span>
                </div>
              </div>

              <div v-if="!ingreso.aplicaIGV" class="text-center text-xs opacity-80 pt-2">
                (Operación sin IGV)
              </div>
            </div>
          </div>

          <!-- Vista previa de Ticketera (usando el componente original pero mejorado) -->
          <div class="bg-white rounded-xl shadow-sm p-6 border border-purple-100">
            <h2 class="text-lg font-bold text-gray-900 mb-4 text-center">Vista Previa del Ticket</h2>
<<<<<<< Updated upstream
            <div ref="ticketeraContainer" class="flex justify-center">
              <IngresosTicketeraReciboDetallada
                v-if="ingreso"
                :codigo="ingreso.receptor?.codigo || ''"
                :dni="ingreso.receptor?.numero_documento || ''"
                :nombre="`${ingreso.receptor?.nombres || ''} ${ingreso.receptor?.apellidos || ''}`.trim() || 'N/A'"
                :direccion="ingreso.receptor?.direccion || ''"
                :tipo-documento="ingreso.tipo_documento"
                :serie="ingreso.serie"
                :numero="ingreso.numero"
                :total="ingreso.total_soles"
                :fecha="ingreso.fecha_emision"
                :detalles="formatearDetallesParaTicketera()"
                :aplica-i-g-v="ingreso.aplicaIGV"
              />
=======
            
            <!-- Contenedor de vista previa optimizado -->
            <div ref="ticketeraContainer" class="ticketera-preview-container">
              <div v-if="datosTicketera" class="ticketera-preview-content">
                <!-- Encabezado -->
                <div class="ticketera-header text-center mb-4">
                  <h3 class="text-lg font-bold uppercase text-gray-900">{{ datosTicketera.empresa }}</h3>
                  <p class="text-sm text-gray-600">{{ datosTicketera.ruc }}</p>
                  <p class="text-sm text-gray-600">{{ datosTicketera.direccion }}</p>
                  <p class="text-sm text-gray-600">{{ datosTicketera.telefono }}</p>
                </div>
                
                <div class="border-t border-dashed border-gray-300 my-3"></div>
                
                <!-- Información del documento -->
                <div class="mb-4">
                  <h4 class="text-center font-bold text-gray-900 uppercase mb-2">{{ datosTicketera.tipoDocumento }}</h4>
                  <div class="grid grid-cols-2 gap-2 text-sm">
                    <div>
                      <span class="font-semibold text-gray-700">SERIE:</span>
                      <span class="ml-2 text-gray-900">{{ datosTicketera.serie }}-{{ datosTicketera.numero }}</span>
                    </div>
                    <div class="text-right">
                      <span class="font-semibold text-gray-700">FECHA:</span>
                      <span class="ml-2 text-gray-900">{{ datosTicketera.fechaFormateada }}</span>
                    </div>
                  </div>
                </div>
                
                <!-- Información del cliente -->
                <div v-if="datosTicketera.cliente" class="mb-4 p-3 bg-gray-50 rounded-lg">
                  <h5 class="font-bold text-gray-900 mb-2 text-center">INFORMACIÓN DEL CLIENTE</h5>
                  <div class="space-y-1">
                    <div>
                      <span class="font-semibold text-gray-700">NOMBRE:</span>
                      <span class="ml-2 text-gray-900">{{ datosTicketera.cliente.nombre }}</span>
                    </div>
                    <div v-if="datosTicketera.cliente.dni">
                      <span class="font-semibold text-gray-700">DOCUMENTO:</span>
                      <span class="ml-2 text-gray-900">{{ datosTicketera.cliente.dni }}</span>
                    </div>
                  </div>
                </div>
                
                <!-- Detalles -->
                <div v-if="datosTicketera.detalles && datosTicketera.detalles.length > 0" class="mb-4">
                  <h5 class="font-bold text-gray-900 mb-2 text-center">DETALLES</h5>
                  <div class="space-y-2">
                    <div v-for="(detalle, index) in datosTicketera.detalles" :key="index" class="border-b border-dashed border-gray-200 pb-2">
                      <div class="flex justify-between items-start">
                        <div class="flex-1">
                          <p class="font-semibold text-gray-900">{{ detalle.concepto }}</p>
                          <p class="text-xs text-gray-600">
                            Cantidad: {{ detalle.cantidad }} x 
                            {{ datosTicketera.moneda === 'PEN' ? 'S/' : '$' }}{{ formatearNumero(detalle.precio) }}
                          </p>
                        </div>
                        <div class="text-right">
                          <p class="font-bold text-gray-900">
                            {{ datosTicketera.moneda === 'PEN' ? 'S/' : '$' }}{{ formatearNumero(detalle.total) }}
                          </p>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
                
                <!-- Hermanos (si existen) -->
                <div v-if="datosTicketera.hermanos && datosTicketera.hermanos.length > 0" class="mb-4">
                  <h5 class="font-bold text-gray-900 mb-2 text-center">DETALLE POR HERMANO</h5>
                  <div class="space-y-3">
                    <div v-for="(hermano, index) in datosTicketera.hermanos" :key="index" class="p-3 border border-gray-200 rounded-lg">
                      <div class="mb-2">
                        <p class="font-bold text-gray-900">HERMANO {{ index + 1 }}: {{ hermano.numero_documento }}</p>
                        <p class="text-sm text-gray-700">{{ hermano.nombres }} {{ hermano.apellidos || '' }}</p>
                      </div>
                      
                      <div v-if="hermano.conceptos && hermano.conceptos.length > 0" class="mt-2">
                        <div v-for="(concepto, cIndex) in hermano.conceptos" :key="cIndex" class="text-sm">
                          <div class="flex justify-between">
                            <span class="text-gray-700">{{ concepto.nombre }}</span>
                            <span class="font-semibold text-gray-900">
                              {{ datosTicketera.moneda === 'PEN' ? 'S/' : '$' }}{{ formatearNumero(concepto.total) }}
                            </span>
                          </div>
                          <div class="text-xs text-gray-600 ml-2">
                            {{ concepto.cantidad }} x {{ datosTicketera.moneda === 'PEN' ? 'S/' : '$' }}{{ formatearNumero(concepto.precio_unitario) }}
                          </div>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
                
                <div class="border-t border-dashed border-gray-300 my-3"></div>
                
                <!-- Totales -->
                <div class="mb-4">
                  <h5 class="font-bold text-gray-900 mb-2 text-center">RESUMEN DE TOTALES</h5>
                  
                  <!-- Totales por hermano -->
                  <div v-if="datosTicketera.hermanos && datosTicketera.hermanos.length > 0" class="mb-3">
                    <div v-for="(hermano, index) in datosTicketera.hermanos" :key="index" class="flex justify-between text-sm mb-1">
                      <span class="text-gray-700">
                        Hno. {{ index + 1 }}: {{ hermano.numero_documento }}
                      </span>
                      <span class="font-semibold text-gray-900">
                        {{ datosTicketera.moneda === 'PEN' ? 'S/' : '$' }}
                        {{ formatearNumero(hermano.conceptos?.reduce((sum: number, c: any) => sum + (c.total || 0), 0) || 0) }}
                      </span>
                    </div>
                  </div>
                  
                  <!-- Totales generales -->
                  <div class="space-y-2">
                    <div class="flex justify-between">
                      <span class="font-semibold text-gray-700">SUBTOTAL (S/):</span>
                      <span class="font-semibold text-gray-900">S/ {{ formatearNumero(datosTicketera.subtotal) }}</span>
                    </div>
                    
                    <div v-if="datosTicketera.aplicaIGV">
                      <div class="flex justify-between text-sm">
                        <span class="text-gray-700">Base Imponible (S/):</span>
                        <span class="text-gray-900">S/ {{ formatearNumero(datosTicketera.baseImponible) }}</span>
                      </div>
                      <div class="flex justify-between text-sm">
                        <span class="text-gray-700">IGV 18% (S/):</span>
                        <span class="text-gray-900">S/ {{ formatearNumero(datosTicketera.igv) }}</span>
                      </div>
                    </div>
                    
                    <div class="flex justify-between border-t border-gray-300 pt-2 mt-2">
                      <span class="font-bold text-lg text-gray-900">TOTAL (S/):</span>
                      <span class="font-bold text-lg text-purple-600">S/ {{ formatearNumero(datosTicketera.totalGeneral) }}</span>
                    </div>
                    
                    <div v-if="!datosTicketera.aplicaIGV" class="text-center text-xs text-gray-500 mt-2">
                      (Operación sin IGV - Ley 31556)
                    </div>
                  </div>
                </div>
                
                <!-- Información de pago -->
                <div class="mb-4 p-3 bg-gray-50 rounded-lg">
                  <h5 class="font-bold text-gray-900 mb-2 text-center">INFORMACIÓN DE PAGO</h5>
                  <div class="grid grid-cols-2 gap-2">
                    <div>
                      <span class="font-semibold text-gray-700">FORMA DE PAGO:</span>
                      <span class="ml-2 text-gray-900">{{ datosTicketera.metodoPago }}</span>
                    </div>
                    <div class="text-right">
                      <span class="font-semibold text-gray-700">MONEDA:</span>
                      <span class="ml-2 text-gray-900">{{ datosTicketera.moneda === 'PEN' ? 'SOLES' : datosTicketera.moneda }}</span>
                    </div>
                  </div>
                </div>
                
                <!-- Pie de página -->
                <div class="text-center mt-4 pt-4 border-t border-dashed border-gray-300">
                  <p class="font-semibold text-gray-900 mb-1">¡Gracias por su compra!</p>
                  <p class="text-xs text-gray-600">Representación impresa del comprobante</p>
                  <p class="text-xs text-gray-600">Conserve este documento</p>
                  <p class="text-xs text-gray-500 mt-2">Comprobante generado electrónicamente</p>
                </div>
              </div>
              
              <!-- Estado de carga -->
              <div v-else class="text-center py-8">
                <div class="animate-spin rounded-full h-8 w-8 border-2 border-purple-600 border-t-transparent mx-auto mb-2"></div>
                <p class="text-sm text-gray-500">Generando vista previa...</p>
              </div>
            </div>
            
            <div class="mt-4 text-center text-sm text-gray-500">
              Vista previa optimizada para impresión
>>>>>>> Stashed changes
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, onUnmounted } from 'vue'
import { useTicketeraEngine } from '@/composables/useTicketeraEngine'

// Middleware
definePageMeta({
  middleware: ['auth']
})

const route = useRoute()
const ticketeraEngine = useTicketeraEngine()

// Estado
const loading = ref(true)
const error = ref('')
const ingreso = ref<any>(null)
const ticketeraContainer = ref<HTMLElement>()
const editando = ref(false)
const guardando = ref(false)
const menuImpresionAbierto = ref(false)
const datosTicketera = ref<any>(null)

// Datos para selects
const tiposDocumento = ref<any[]>([])
const metodosPago = ref<any[]>([])
const conceptos = ref<any[]>([])

// Formulario de edición
const form = ref({
  tipo_documento_id: '',
  serie: '',
  numero: '',
  fecha_emision: '',
  metodo_pago_id: '',
  moneda: 'PEN',
  tipo_cambio: 1,
  aplicaIGV: true,
  estado: 'ACTIVO',
  observaciones: ''
})

// Función helper para conversión segura
const toNumber = (val: any): number => {
  if (val === undefined || val === null) return 0
  const num = typeof val === 'string' ? parseFloat(val) : val
  return isNaN(num) ? 0 : num
}

// Cargar datos auxiliares
const cargarDatosAuxiliares = async () => {
  try {
    // Cargar tipos de documento
    const tiposDocResponse: any = await $fetch('/api/tipos-documento-ingreso')
    if (tiposDocResponse.success) {
      tiposDocumento.value = tiposDocResponse.data
    }

    // Cargar métodos de pago
    const metodosPagoResponse: any = await $fetch('/api/metodos-pago')
    if (metodosPagoResponse.success) {
      metodosPago.value = metodosPagoResponse.data
    }

    // Cargar conceptos
    const conceptosResponse: any = await $fetch('/api/conceptos')
    if (conceptosResponse.success) {
      conceptos.value = conceptosResponse.data
    }
  } catch (err) {
    console.error('Error al cargar datos auxiliares:', err)
  }
}

// Preparar datos para la ticketera
const prepararDatosTicketera = (ingresoData: any): any => {
  if (!ingresoData) return null
  
  // Formatear fecha
  const formatearFechaTicketera = (fecha: string): string => {
    if (!fecha) return ''
    try {
      const [año, mes, dia] = fecha.split('-')
      return `${dia}/${mes}/${año}`
    } catch {
      return fecha
    }
  }

  // Preparar hermanos con conceptos
  const hermanosConConceptos = (ingresoData.hermanos || []).map((hermano: any) => ({
    ...hermano,
    conceptos: ingresoData.detalles?.filter((detalle: any) => 
      detalle.hermano_id === hermano.id
    ).map((detalle: any) => ({
      nombre: detalle.concepto_nombre,
      cantidad: toNumber(detalle.cantidad),
      precio_unitario: toNumber(detalle.precio_unitario),
      total: calcularSubtotalDetalle(detalle),
      observacion: detalle.descripcion
    })) || []
  }))

  // Calcular subtotal si no existe
  const subtotal = ingresoData.subtotal || 
    ingresoData.detalles?.reduce((sum: number, detalle: any) => 
      sum + calcularSubtotalDetalle(detalle), 0) || 0

  // Calcular base imponible e IGV
  const totalGeneral = toNumber(ingresoData.total_soles)
  const aplicaIGV = Boolean(ingresoData.aplicaIGV)
  const baseImponible = aplicaIGV ? totalGeneral / 1.18 : totalGeneral
  const igv = aplicaIGV ? totalGeneral - baseImponible : 0

  return {
    tipoDocumento: ingresoData.tipo_documento || 'TICKET',
    serie: ingresoData.serie,
    numero: ingresoData.numero,
    fecha: ingresoData.fecha_emision,
    fechaFormateada: formatearFechaTicketera(ingresoData.fecha_emision),
    empresa: 'HERMANDAD SEÑOR DE LOS MILAGROS',
    ruc: 'RUC: 20123456789',
    direccion: 'Cercado - Arequipa',
    telefono: 'Tel: (01) 427-6441',
    cliente: ingresoData.receptor ? {
      nombre: `${ingresoData.receptor.nombres} ${ingresoData.receptor.apellidos}`.trim(),
      dni: ingresoData.receptor.numero_documento
    } : undefined,
    hermanos: hermanosConConceptos,
    detalles: ingresoData.detalles?.map((detalle: any) => ({
      concepto: detalle.concepto_nombre,
      cantidad: toNumber(detalle.cantidad),
      precio: toNumber(detalle.precio_unitario),
      total: calcularSubtotalDetalle(detalle),
      descripcion: detalle.descripcion
    })) || [],
    subtotal: subtotal,
    totalGeneral: totalGeneral,
    aplicaIGV: aplicaIGV,
    baseImponible: baseImponible,
    igv: igv,
    moneda: ingresoData.moneda || 'PEN',
    metodoPago: ingresoData.metodo_pago || 'Efectivo'
  }
}

// Cargar datos del ingreso
const cargarIngreso = async () => {
  try {
    loading.value = true
    error.value = ''
    
    const response: any = await $fetch(`/api/ingresos/${route.params.id}`)
    if (response.success) {
      ingreso.value = {
        ...response.data,
        total_soles: toNumber(response.data.total_soles),
        subtotal: toNumber(response.data.subtotal),
        igv: toNumber(response.data.igv),
        tipo_cambio: toNumber(response.data.tipo_cambio),
        aplicaIGV: Boolean(response.data.aplicaIGV),
        estado: response.data.estado,
        
        detalles: (response.data.detalles || []).map((detalle: any) => ({
          ...detalle,
          cantidad: toNumber(detalle.cantidad),
          precio_unitario: toNumber(detalle.precio_unitario),
          descuento: toNumber(detalle.descuento),
          total: toNumber(detalle.total),
          tipo_cambio: toNumber(detalle.tipo_cambio),
          concepto_id: detalle.concepto_id || null
        })),
        
        hermanos: response.data.hermanos || []
      }
      
      // Inicializar formulario
      Object.assign(form.value, {
        tipo_documento_id: response.data.tipo_documento_id,
        serie: response.data.serie,
        numero: response.data.numero,
        fecha_emision: formatearFechaParaInput(response.data.fecha_emision),
        metodo_pago_id: response.data.metodo_pago_id,
        moneda: response.data.moneda,
        tipo_cambio: toNumber(response.data.tipo_cambio) || 1,
        aplicaIGV: Boolean(response.data.aplicaIGV),
        estado: response.data.estado,
        observaciones: response.data.observaciones || ''
      })

      // Preparar datos para ticketera
      datosTicketera.value = prepararDatosTicketera(ingreso.value)
    } else {
      error.value = response.message || 'No se pudo cargar el ingreso'
    }
  } catch (err: any) {
    console.error('Error al cargar ingreso:', err)
    error.value = err.message || 'Error al cargar el ingreso'
  } finally {
    loading.value = false
  }
}

// Computed
const tieneMultiplesMonedas = computed(() => {
  if (!ingreso.value?.detalles) return false
  return ingreso.value.detalles.some((d: any) => d.moneda !== 'PEN')
})

// Métodos
const formatearFecha = (fecha: string) => {
  if (!fecha) return ''
  try {
    const date = new Date(fecha)
    if (isNaN(date.getTime())) {
      const [año, mes, dia] = fecha.split('-')
      return `${dia}/${mes}/${año}`
    }
    return date.toLocaleDateString('es-PE')
  } catch {
    return fecha
  }
}

const formatearFechaParaInput = (fecha: string) => {
  if (!fecha) return ''
  try {
    const date = new Date(fecha)
    if (isNaN(date.getTime())) {
      if (fecha.includes('-')) {
        return fecha
      }
      return ''
    }
    return date.toISOString().split('T')[0]
  } catch {
    return ''
  }
}

const formatearNumero = (numero: number | string | undefined): string => {
  const num = toNumber(numero)
  return num.toFixed(2)
}

const calcularSubtotalDetalle = (detalle: any): number => {
  const cantidad = toNumber(detalle.cantidad)
  const precioUnitario = toNumber(detalle.precio_unitario)
  const descuento = toNumber(detalle.descuento)
  
  const subtotal = (cantidad * precioUnitario) - descuento
  
  if (detalle.moneda !== 'PEN' && detalle.tipo_cambio) {
    const tipoCambio = toNumber(detalle.tipo_cambio)
    return subtotal * tipoCambio
  }
  return subtotal
}

const calcularBaseImponible = (): number => {
  if (!ingreso.value?.aplicaIGV) return toNumber(ingreso.value?.total_soles)
  return toNumber(ingreso.value.total_soles) / 1.18
}

const calcularIGV = (): number => {
  if (!ingreso.value?.aplicaIGV) return 0
  return toNumber(ingreso.value.total_soles) - calcularBaseImponible()
}

// Funciones de impresión
const toggleMenuImpresion = () => {
  menuImpresionAbierto.value = !menuImpresionAbierto.value
}

const imprimirPDF = async () => {
  try {
    if (!ingreso.value) return
    
    const datosTicketera = prepararDatosTicketera(ingreso.value)
    const nombreArchivo = `ingreso-${ingreso.value.serie}-${ingreso.value.numero}.pdf`
    
    await ticketeraEngine.descargarPDF('ingreso', datosTicketera, nombreArchivo)
    
    menuImpresionAbierto.value = false
  } catch (error) {
    console.error('Error al generar PDF:', error)
    alert('Error al generar el PDF. Por favor, intente nuevamente.')
  }
}

const abrirPDF = async () => {
  try {
    if (!ingreso.value) return
    
    const datosTicketera = prepararDatosTicketera(ingreso.value)
    
    await ticketeraEngine.abrirPDF('ingreso', datosTicketera)
    
    menuImpresionAbierto.value = false
  } catch (error) {
    console.error('Error al abrir PDF:', error)
    alert('Error al abrir el PDF. Por favor, intente nuevamente.')
  }
}

const imprimirTermica = () => {
  try {
    if (!ingreso.value) return
    
    const datosTicketera = prepararDatosTicketera(ingreso.value)
    const textoTermica = ticketeraEngine.generarTextoTermica('ingreso', datosTicketera)
    
    // Crear ventana para impresión
    const ventanaImpresion = window.open('', '_blank')
    if (ventanaImpresion) {
      ventanaImpresion.document.write(`
        <!DOCTYPE html>
        <html>
        <head>
          <title>Impresión Térmica - ${ingreso.value.serie}-${ingreso.value.numero}</title>
          <style>
            body {
              font-family: 'Courier New', monospace;
              font-size: 11px;
              line-height: 1.2;
              white-space: pre;
              margin: 0;
              padding: 10px;
            }
            @media print {
              body {
                font-size: 9px;
              }
            }
          </style>
        </head>
        <body>
          <pre>${textoTermica}</pre>
          <script>
            window.onload = function() {
              window.print();
              setTimeout(() => {
                window.close();
              }, 1000);
            }
          <\/script>
        </body>
        </html>
      `)
      ventanaImpresion.document.close()
    }
    
    menuImpresionAbierto.value = false
  } catch (error) {
    console.error('Error al imprimir térmica:', error)
    alert('Error al generar la impresión térmica. Por favor, intente nuevamente.')
  }
}

const descargarTextoTermica = () => {
  try {
    if (!ingreso.value) return
    
    const datosTicketera = prepararDatosTicketera(ingreso.value)
    const nombreArchivo = `ingreso-${ingreso.value.serie}-${ingreso.value.numero}-termica.txt`
    
    ticketeraEngine.descargarTextoTermica('ingreso', datosTicketera, nombreArchivo)
    
    menuImpresionAbierto.value = false
  } catch (error) {
    console.error('Error al descargar texto térmica:', error)
    alert('Error al descargar el archivo de texto. Por favor, intente nuevamente.')
  }
}

// Funciones de edición
const actualizarNombreConcepto = (detalle: any, event: Event) => {
  const select = event.target as HTMLSelectElement
  const conceptoId = select.value
  const conceptoSeleccionado = conceptos.value.find(c => c.id == conceptoId)
  
  if (conceptoSeleccionado) {
    detalle.concepto_nombre = conceptoSeleccionado.nombre
    detalle.concepto_id = conceptoId
  }
}

const activarEdicion = () => {
  editando.value = true
}

const cancelarEdicion = () => {
  editando.value = false
  cargarIngreso()
}

const guardarCambios = async () => {
  try {
    guardando.value = true
    
    // Validar tipo de documento
    if (form.value.tipo_documento_id && !tiposDocumento.value.find(t => t.id == form.value.tipo_documento_id)) {
      error.value = 'El tipo de documento seleccionado no es válido'
      alert('Error: El tipo de documento seleccionado no es válido')
      guardando.value = false
      return
    }

    // Preparar datos
    const datosActualizados = {
      ...form.value,
      tipo_documento_id: form.value.tipo_documento_id,
      metodo_pago_id: form.value.metodo_pago_id,
      detalles: ingreso.value.detalles.map((detalle: any) => ({
        ...detalle,
        cantidad: toNumber(detalle.cantidad),
        precio_unitario: toNumber(detalle.precio_unitario),
        descuento: toNumber(detalle.descuento),
        concepto_id: detalle.concepto_id
      }))
    }

    const response: any = await $fetch(`/api/ingresos/${route.params.id}`, {
      method: 'PUT',
      body: datosActualizados
    })

    if (response.success) {
      editando.value = false
      await cargarIngreso()
      alert('Cambios guardados correctamente')
    } else {
      error.value = response.message || 'Error al guardar los cambios'
      alert('Error: ' + response.message)
    }
  } catch (err: any) {
    console.error('Error al guardar cambios:', err)
    error.value = err.message || 'Error al guardar los cambios'
    alert('Error: ' + err.message)
  } finally {
    guardando.value = false
  }
}

const agregarDetalle = () => {
  if (!ingreso.value.detalles) {
    ingreso.value.detalles = []
  }
  
  ingreso.value.detalles.push({
    concepto_id: '',
    concepto_nombre: 'Nuevo concepto',
    cantidad: 1,
    precio_unitario: 0,
    moneda: 'PEN',
    descuento: 0,
    descripcion: ''
  })
}

const eliminarDetalle = (index: number) => {
  if (ingreso.value.detalles && ingreso.value.detalles.length > 1) {
    ingreso.value.detalles.splice(index, 1)
  } else {
    alert('Debe haber al menos un detalle')
  }
}

// Lifecycle
onMounted(async () => {
  await cargarDatosAuxiliares()
  await cargarIngreso()
})

// Watch para cerrar menú de impresión al hacer clic fuera
onMounted(() => {
  const handleClickOutside = (event: MouseEvent) => {
    if (menuImpresionAbierto.value && !(event.target as HTMLElement).closest('.relative')) {
      menuImpresionAbierto.value = false
    }
  }
  
  document.addEventListener('click', handleClickOutside)
  
  onUnmounted(() => {
    document.removeEventListener('click', handleClickOutside)
  })
})
</script>

<style scoped>
.ticketera-preview-container {
  max-width: 100%;
  overflow: hidden;
  background: white;
  border-radius: 0.5rem;
  padding: 1rem;
  font-family: 'Courier New', monospace;
}

.ticketera-preview-content {
  font-size: 0.75rem;
  line-height: 1.2;
  color: #000000;
}

@media print {
  .ticketera-preview-container {
    border: none;
    padding: 0;
    max-width: 100%;
  }
  
  .ticketera-preview-content {
    font-size: 9px;
  }
  
  button, .no-print {
    display: none !important;
  }
}

/* Estilos específicos para la vista previa */
.ticketera-header h3 {
  font-size: 0.875rem;
}

.ticketera-preview-container :deep(.ticketera-unificada) {
  display: none; /* Ocultamos la ticketera generada automáticamente */
}
</style>