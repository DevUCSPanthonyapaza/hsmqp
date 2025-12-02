<!-- pages/ticketera/pruebas.vue -->
<template>
  <div class="min-h-screen bg-gray-50 p-4 md:p-6">
    <div class="max-w-6xl mx-auto">
      <!-- Header -->
      <div class="mb-8">
        <h1 class="text-2xl font-bold text-gray-900">Pruebas de Ticketera Unificada</h1>
        <p class="text-gray-600">Genera, visualiza y descarga ticketeras para ingresos y egresos</p>
      </div>

      <!-- Selector de tipo -->
      <div class="mb-6">
        <div class="flex space-x-4">
          <button
            @click="cambiarTipo('ingreso')"
            :class="tipoTicketera === 'ingreso' 
              ? 'bg-purple-600 text-white' 
              : 'bg-white text-gray-700 border'"
            class="px-4 py-2 rounded-lg transition-colors"
          >
            Ingresos
          </button>
          <button
            @click="cambiarTipo('egreso')"
            :class="tipoTicketera === 'egreso' 
              ? 'bg-purple-600 text-white' 
              : 'bg-white text-gray-700 border'"
            class="px-4 py-2 rounded-lg transition-colors"
          >
            Egresos
          </button>
        </div>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <!-- Panel de configuración -->
        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">
            Datos de {{ tipoTicketera === 'ingreso' ? 'Ingreso' : 'Egreso' }}
          </h2>

          <div class="space-y-4">
            <!-- Formulario dinámico -->
            <div class="grid grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Tipo Documento
                </label>
                <input
                  v-model="datos.tipoDocumento"
                  type="text"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                  :placeholder="tipoTicketera === 'ingreso' ? 'TICKET - Ticket' : 'factura'"
                />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Serie
                </label>
                <input
                  v-model="datos.serie"
                  type="text"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                  :placeholder="tipoTicketera === 'ingreso' ? '001' : 'F001'"
                />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Número
                </label>
                <input
                  v-model="datos.numero"
                  type="text"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                  :placeholder="tipoTicketera === 'ingreso' ? '0000015' : '000013'"
                />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">
                  Fecha
                </label>
                <input
                  v-model="datos.fecha"
                  type="date"
                  class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                />
              </div>
            </div>

            <!-- Configuración específica por tipo -->
            <div v-if="tipoTicketera === 'ingreso'">
              <!-- Encabezado de empresa -->
              <h3 class="font-medium text-gray-900 mb-3">Datos de Empresa</h3>
              <div class="grid grid-cols-2 gap-4 mb-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Empresa
                  </label>
                  <input
                    v-model="datos.empresa"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    placeholder="HERMANDAD SEÑOR DE LOS MILAGROS"
                  />
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    RUC
                  </label>
                  <input
                    v-model="datos.ruc"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    placeholder="RUC: 20123456789"
                  />
                </div>
                <div class="col-span-2">
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Dirección
                  </label>
                  <input
                    v-model="datos.direccion"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    placeholder="Cercado - Arequipa"
                  />
                </div>
                <div class="col-span-2">
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Teléfono
                  </label>
                  <input
                    v-model="datos.telefono"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    placeholder="Tel: (01) 427-6441"
                  />
                </div>
              </div>

              <!-- Datos del Cliente -->
              <h3 class="font-medium text-gray-900 mb-3">Datos del Cliente</h3>
              <div class="grid grid-cols-2 gap-4 mb-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Nombre
                  </label>
                  <input
                    v-model="datos.cliente.nombre"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    placeholder="Nombre del cliente"
                  />
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    DNI
                  </label>
                  <input
                    v-model="datos.cliente.dni"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    placeholder="12345678"
                  />
                </div>
              </div>

              <!-- Hermanos -->
              <h3 class="font-medium text-gray-900 mb-3">Hermanos</h3>
              <div class="space-y-3 mb-4">
                <div v-for="(hermano, index) in datos.hermanos" :key="index" class="p-3 bg-gray-50 rounded-lg">
                  <div class="flex justify-between items-center mb-3">
                    <h4 class="font-medium text-gray-900">Hermano {{ index + 1 }}</h4>
                    <button
                      @click="eliminarHermano(index)"
                      class="text-red-600 text-xs hover:text-red-800"
                    >
                      Eliminar
                    </button>
                  </div>
                  
                  <div class="grid grid-cols-2 gap-3 mb-3">
                    <div>
                      <label class="block text-xs text-gray-600 mb-1">Nombres</label>
                      <input
                        v-model="hermano.nombres"
                        type="text"
                        class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                        placeholder="Nombres"
                      />
                    </div>
                    <div>
                      <label class="block text-xs text-gray-600 mb-1">Apellidos</label>
                      <input
                        v-model="hermano.apellidos"
                        type="text"
                        class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                        placeholder="Apellidos"
                      />
                    </div>
                    <div>
                      <label class="block text-xs text-gray-600 mb-1">DNI</label>
                      <input
                        v-model="hermano.numero_documento"
                        type="text"
                        class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                        placeholder="12345678"
                      />
                    </div>
                    <div>
                      <label class="block text-xs text-gray-600 mb-1">Cuadrilla</label>
                      <input
                        v-model="hermano.cuadrilla_nombre"
                        type="text"
                        class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                        placeholder="CUADRILLA 1"
                      />
                    </div>
                  </div>

                  <!-- Conceptos del hermano -->
                  <h5 class="text-xs font-medium text-gray-700 mb-2">Conceptos</h5>
                  <div class="space-y-2">
                    <div v-for="(concepto, conceptoIndex) in hermano.conceptos" :key="conceptoIndex" 
                         class="pl-3 border-l-2 border-gray-300">
                      <div class="grid grid-cols-3 gap-2 mb-2">
                        <div>
                          <label class="block text-xs text-gray-600 mb-1">Nombre</label>
                          <input
                            v-model="concepto.nombre"
                            type="text"
                            class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                            placeholder="Concepto"
                          />
                        </div>
                        <div>
                          <label class="block text-xs text-gray-600 mb-1">Cantidad</label>
                          <input
                            v-model.number="concepto.cantidad"
                            type="number"
                            min="1"
                            class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                          />
                        </div>
                        <div>
                          <label class="block text-xs text-gray-600 mb-1">Precio Unit.</label>
                          <input
                            v-model.number="concepto.precio_unitario"
                            type="number"
                            step="0.01"
                            class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                          />
                        </div>
                      </div>
                      <div class="flex justify-between items-center">
                        <div>
                          <label class="block text-xs text-gray-600 mb-1">Observación (opcional)</label>
                          <input
                            v-model="concepto.observacion"
                            type="text"
                            class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                            placeholder="Observación"
                          />
                        </div>
                        <button
                          @click="eliminarConcepto(index, conceptoIndex)"
                          class="ml-2 text-red-500 text-xs hover:text-red-700"
                        >
                          ×
                        </button>
                      </div>
                    </div>
                    <button
                      @click="agregarConcepto(index)"
                      class="px-2 py-1 bg-blue-100 text-blue-600 rounded text-xs hover:bg-blue-200"
                    >
                      + Agregar Concepto
                    </button>
                  </div>
                </div>
                <button
                  @click="agregarHermano"
                  class="w-full px-3 py-2 bg-green-600 text-white rounded text-sm hover:bg-green-700"
                >
                  + Agregar Hermano
                </button>
              </div>
            </div>

            <div v-else>
              <!-- Datos de Empresa para Egreso -->
              <h3 class="font-medium text-gray-900 mb-3">Datos de Empresa</h3>
              <div class="grid grid-cols-2 gap-4 mb-4">
                <div class="col-span-2">
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Empresa
                  </label>
                  <input
                    v-model="datos.empresa"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    placeholder="HERMANDAD DEL SEÑOR DE LOS MILAGROS"
                    readonly
                  />
                </div>
              </div>

              <!-- Datos del Proveedor -->
              <h3 class="font-medium text-gray-900 mb-3">Datos del Proveedor</h3>
              <div class="grid grid-cols-2 gap-4 mb-4">
                <div class="col-span-2">
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Razón Social
                  </label>
                  <input
                    v-model="datos.proveedorNombre"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    placeholder="Arturo Ticona"
                  />
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    RUC/DNI
                  </label>
                  <input
                    v-model="datos.proveedorDocumento"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    placeholder="10481890867"
                  />
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Tipo Gasto
                  </label>
                  <input
                    v-model="datos.tipoGasto"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    placeholder="Corriente"
                  />
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Categoría
                  </label>
                  <input
                    v-model="datos.categoria"
                    type="text"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    placeholder="Servicios Básicos"
                  />
                </div>
              </div>

              <!-- Detalles del Egreso -->
              <h3 class="font-medium text-gray-900 mb-3">Detalles del Egreso</h3>
              <div class="space-y-3">
                <div v-for="(detalle, index) in datos.detalles" :key="index" class="p-3 bg-gray-50 rounded-lg">
                  <div class="flex justify-between items-center mb-3">
                    <h4 class="font-medium text-gray-900">Detalle {{ index + 1 }}</h4>
                    <button
                      @click="eliminarDetalle(index)"
                      class="text-red-600 text-xs hover:text-red-800"
                    >
                      Eliminar
                    </button>
                  </div>
                  
                  <div class="grid grid-cols-3 gap-3">
                    <div class="col-span-2">
                      <label class="block text-xs text-gray-600 mb-1">Concepto</label>
                      <input
                        v-model="detalle.concepto"
                        type="text"
                        class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                        placeholder="Concepto"
                      />
                    </div>
                    <div>
                      <label class="block text-xs text-gray-600 mb-1">Cantidad</label>
                      <input
                        v-model.number="detalle.cantidad"
                        type="number"
                        min="1"
                        class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                      />
                    </div>
                    <div>
                      <label class="block text-xs text-gray-600 mb-1">Precio</label>
                      <input
                        v-model.number="detalle.precio"
                        type="number"
                        step="0.01"
                        class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                      />
                    </div>
                    <div>
                      <label class="block text-xs text-gray-600 mb-1">Total</label>
                      <input
                        v-model.number="detalle.total"
                        type="number"
                        step="0.01"
                        class="w-full px-2 py-1 border border-gray-300 rounded text-sm"
                        :readonly="true"
                      />
                    </div>
                  </div>
                </div>
                <button
                  @click="agregarDetalle"
                  class="w-full px-3 py-2 bg-green-600 text-white rounded text-sm hover:bg-green-700"
                >
                  + Agregar Detalle
                </button>
              </div>

              <!-- Información Adicional -->
              <div class="mt-4">
                <h3 class="font-medium text-gray-900 mb-3">Información Adicional</h3>
                <div class="space-y-3">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Descripción
                    </label>
                    <textarea
                      v-model="datos.descripcion"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                      rows="2"
                      placeholder="Descripción del gasto"
                    ></textarea>
                  </div>
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">
                      Orden de Compra
                    </label>
                    <input
                      v-model="datos.ordenCompra"
                      type="text"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                      placeholder="OC-2025-001"
                    />
                  </div>
                </div>
              </div>
            </div>

            <!-- Configuración general -->
            <div class="pt-4 border-t border-gray-200">
              <h3 class="font-medium text-gray-900 mb-3">Configuración General</h3>
              <div class="grid grid-cols-2 gap-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Método de Pago
                  </label>
                  <select
                    v-model="datos.metodoPago"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                  >
                    <option value="EFECTIVO">Efectivo</option>
                    <option value="TRANSFERENCIA">Transferencia</option>
                    <option value="TARJETA">Tarjeta</option>
                    <option value="DEPOSITO">Depósito</option>
                  </select>
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Moneda
                  </label>
                  <select
                    v-model="datos.moneda"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                  >
                    <option value="PEN">Soles (PEN)</option>
                    <option value="USD">Dólares (USD)</option>
                    <option value="EUR">Euros (EUR)</option>
                  </select>
                </div>
              </div>
              <div class="mt-4 flex items-center">
                <input
                  v-model="datos.aplicaIGV"
                  type="checkbox"
                  class="rounded border-gray-300 text-purple-600"
                  id="aplicaIGV"
                />
                <label for="aplicaIGV" class="ml-2 text-sm text-gray-700">Aplica IGV</label>
              </div>
            </div>

            <!-- Totales -->
            <div class="pt-4 border-t border-gray-200">
              <h3 class="font-medium text-gray-900 mb-3">Totales</h3>
              <div class="grid grid-cols-2 gap-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Subtotal
                  </label>
                  <input
                    v-model.number="datos.subtotal"
                    type="number"
                    step="0.01"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    @input="calcularTotales"
                  />
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Total {{ tipoTicketera === 'ingreso' ? 'General' : '' }}
                  </label>
                  <input
                    v-model.number="datos.total"
                    type="number"
                    step="0.01"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                    @input="calcularDesdeTotal"
                  />
                </div>
              </div>
              <div v-if="datos.aplicaIGV" class="mt-2 text-sm text-gray-600">
                <div>Base Imponible: {{ baseImponible }}</div>
                <div>IGV (18%): {{ igv }}</div>
              </div>
            </div>

            <!-- Configuración de impresión -->
            <div class="pt-4 border-t border-gray-200">
              <h3 class="font-medium text-gray-900 mb-3">Configuración de Ticketera</h3>
              <div class="grid grid-cols-2 gap-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Ancho (mm)
                  </label>
                  <select
                    v-model="configuracion.ancho"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                  >
                    <option value="58">58mm</option>
                    <option value="80">80mm</option>
                    <option value="110">110mm</option>
                  </select>
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-2">
                    Tamaño Fuente
                  </label>
                  <select
                    v-model="configuracion.tamanioFuente"
                    class="w-full px-3 py-2 border border-gray-300 rounded-lg"
                  >
                    <option value="7">Pequeño (7pt)</option>
                    <option value="8">Normal (8pt)</option>
                    <option value="9">Grande (9pt)</option>
                  </select>
                </div>
              </div>
              <div class="mt-4 space-y-2">
                <div class="flex items-center">
                  <input
                    v-model="configuracion.incluirQR"
                    type="checkbox"
                    class="rounded border-gray-300 text-purple-600"
                    id="incluirQR"
                  />
                  <label for="incluirQR" class="ml-2 text-sm text-gray-700">Incluir código QR</label>
                </div>
                <div class="flex items-center">
                  <input
                    v-model="configuracion.incluirLogo"
                    type="checkbox"
                    class="rounded border-gray-300 text-purple-600"
                    id="incluirLogo"
                  />
                  <label for="incluirLogo" class="ml-2 text-sm text-gray-700">Incluir logo (si disponible)</label>
                </div>
              </div>
            </div>

            <!-- Botones de acción -->
            <div class="pt-4 border-t border-gray-200">
              <div class="flex flex-wrap gap-3">
                <button
                  @click="generarVistaPrevia"
                  class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700"
                >
                  Vista Previa
                </button>
                <button
                  @click="descargarPDF"
                  class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700"
                >
                  Descargar PDF
                </button>
                <button
                  @click="abrirPDF"
                  class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700"
                >
                  Abrir PDF
                </button>
                <button
                  @click="descargarTextoTermica"
                  class="px-4 py-2 bg-yellow-600 text-white rounded-lg hover:bg-yellow-700"
                >
                  Descargar Térmica (.txt)
                </button>
                <button
                  @click="probarTodosFormatos"
                  class="px-4 py-2 bg-indigo-600 text-white rounded-lg hover:bg-indigo-700"
                >
                  Probar los 3 Formatos
                </button>
                <button
                  @click="cargarDatosPrueba"
                  class="px-4 py-2 bg-gray-600 text-white rounded-lg hover:bg-gray-700"
                >
                  Cargar Datos de Prueba
                </button>
                <button
                  @click="reiniciarDatos"
                  class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700"
                >
                  Reiniciar
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- Panel de vista previa -->
        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
          <h2 class="text-lg font-semibold text-gray-900 mb-4">Vista Previa Unificada</h2>
          
          <div class="mb-4 flex items-center justify-between">
            <div class="text-sm text-gray-600">
              {{ tipoTicketera === 'ingreso' ? 'Ingreso' : 'Egreso' }} • {{ datos.serie }}-{{ datos.numero }}
            </div>
            <div class="text-sm text-gray-600">
              Ancho: {{ configuracion.ancho }}mm • Fuente: {{ configuracion.tamanioFuente }}pt
            </div>
          </div>

          <!-- Vista previa HTML -->
          <div 
            v-if="vistaPreviaHTML" 
            class="bg-gray-100 p-4 rounded-lg mb-4 overflow-auto max-h-[500px]"
          >
            <div v-html="vistaPreviaHTML"></div>
          </div>

          <div v-else class="bg-gray-100 p-8 rounded-lg mb-4 text-center">
            <p class="text-gray-500">Genera una vista previa para ver el comprobante</p>
            <button
              @click="generarVistaPrevia"
              class="mt-2 px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700"
            >
              Generar Vista Previa
            </button>
          </div>

          <!-- Texto plano para debug -->
          <div class="mt-4">
            <details class="text-sm">
              <summary class="cursor-pointer text-gray-700 font-medium mb-2">
                Ver texto plano (para debug)
              </summary>
              <pre class="bg-gray-900 text-gray-100 p-3 rounded text-xs overflow-auto max-h-64">{{ textoPlano }}</pre>
            </details>
          </div>

          <!-- Información del archivo -->
          <div v-if="ultimoArchivo" class="mt-4 p-3 bg-blue-50 border border-blue-200 rounded-lg">
            <p class="text-sm text-blue-800">
              Último archivo generado: <strong>{{ ultimoArchivo }}</strong>
            </p>
            <p class="text-xs text-blue-600 mt-1">
              {{ new Date().toLocaleTimeString('es-PE') }}
            </p>
          </div>

          <!-- Plantillas disponibles -->
          <div class="mt-6 pt-4 border-t border-gray-200">
            <h3 class="font-medium text-gray-900 mb-2">Plantillas Disponibles</h3>
            <div class="grid grid-cols-2 gap-2">
              <button
                @click="cargarPlantilla('simple')"
                class="px-3 py-2 text-sm border border-gray-300 rounded hover:bg-gray-50"
              >
                Plantilla Simple
              </button>
              <button
                @click="cargarPlantilla('completa')"
                class="px-3 py-2 text-sm border border-gray-300 rounded hover:bg-gray-50"
              >
                Plantilla Completa
              </button>
              <button
                @click="cargarPlantilla('hermanos')"
                class="px-3 py-2 text-sm border border-gray-300 rounded hover:bg-gray-50"
                v-if="tipoTicketera === 'ingreso'"
              >
                Con Hermanos
              </button>
              <button
                @click="cargarPlantilla('proveedor')"
                class="px-3 py-2 text-sm border border-gray-300 rounded hover:bg-gray-50"
                v-if="tipoTicketera === 'egreso'"
              >
                Con Proveedor
              </button>
              <button
                @click="cargarPlantilla('real')"
                class="px-3 py-2 text-sm border border-gray-300 rounded hover:bg-gray-50"
              >
                Datos Reales (Capturas)
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted, watch } from 'vue'
import { useTicketeraEngine } from '~/composables/useTicketeraEngine'

const { 
  generarTexto, 
  generarVistaPreviaHTML, 
  descargarPDF: descargarPDFEngine,
  abrirPDF: abrirPDFEngine,
  descargarTextoTermica: descargarTextoTermicaEngine,
  crearTicketera,
  formatearNumero
} = useTicketeraEngine()

const tipoTicketera = ref<'ingreso' | 'egreso'>('ingreso')
const vistaPreviaHTML = ref<string>('')
const textoPlano = ref<string>('')
const ultimoArchivo = ref<string>('')

// Configuración por defecto
const configuracion = reactive({
  ancho: 80,
  fuente: 'courier',
  tamanioFuente: 8,
  incluirQR: true,
  incluirLogo: false,
  textoPie: 'Comprobante generado electrónicamente',
  margenSuperior: 5,
  margenInferior: 5,
  margenIzquierdo: 5,
  margenDerecho: 5
})

// Datos por defecto para ingreso
const datosIngreso = reactive({
  tipoDocumento: 'TICKET - Ticket',
  serie: '001',
  numero: '0000015',
  fecha: new Date().toISOString().split('T')[0],
  empresa: 'HERMANDAD SEÑOR DE LOS MILAGROS',
  ruc: 'RUC: 20123456789',
  direccion: 'Cercado - Arequipa',
  telefono: 'Tel: (01) 427-6441',
  cliente: {
    nombre: '',
    dni: ''
  },
  hermanos: [] as any[],
  subtotal: 0,
  totalGeneral: 0,
  aplicaIGV: true,
  moneda: 'PEN',
  metodoPago: 'EFECTIVO'
})

// Datos por defecto para egreso
const datosEgreso = reactive({
  tipoDocumento: 'factura',
  serie: 'F001',
  numero: '000013',
  fechaEmision: new Date().toISOString().split('T')[0],
  empresa: 'HERMANDAD DEL SEÑOR DE LOS MILAGROS',
  proveedorNombre: '',
  proveedorDocumento: '',
  tipoGasto: '',
  categoria: '',
  metodoPago: 'TRANSFERENCIA',
  moneda: 'PEN',
  detalles: [] as any[],
  total: 0,
  aplicaIGV: true,
  descripcion: '',
  ordenCompra: ''
})

// Datos reactivos actuales
const datos = computed(() => tipoTicketera.value === 'ingreso' ? datosIngreso : datosEgreso)

// Computed para cálculos
const baseImponible = computed(() => {
  if (!datos.value.aplicaIGV) return datos.value.subtotal || 0
  const total = tipoTicketera.value === 'ingreso' ? datos.value.totalGeneral : datos.value.total
  return total / 1.18
})

const igv = computed(() => {
  if (!datos.value.aplicaIGV) return 0
  const total = tipoTicketera.value === 'ingreso' ? datos.value.totalGeneral : datos.value.total
  return total - baseImponible.value
})

// Métodos
const cambiarTipo = (tipo: 'ingreso' | 'egreso') => {
  tipoTicketera.value = tipo
  generarVistaPrevia()
}

const generarVistaPrevia = () => {
  try {
    textoPlano.value = generarTexto(tipoTicketera.value, datos.value)
    vistaPreviaHTML.value = generarVistaPreviaHTML(tipoTicketera.value, datos.value)
    ultimoArchivo.value = `Vista previa generada - ${tipoTicketera.value}`
  } catch (error) {
    console.error('Error generando vista previa:', error)
    vistaPreviaHTML.value = `<div class="text-red-500 p-4">Error: ${error}</div>`
  }
}

const descargarPDF = async () => {
  try {
    const nombre = `${tipoTicketera.value}-${datos.value.serie}-${datos.value.numero}.pdf`
    await descargarPDFEngine(tipoTicketera.value, datos.value, nombre, configuracion)
    ultimoArchivo.value = nombre
  } catch (error) {
    console.error('Error descargando PDF:', error)
    alert('Error al descargar PDF: ' + error)
  }
}

const abrirPDF = async () => {
  try {
    await abrirPDFEngine(tipoTicketera.value, datos.value, configuracion)
    ultimoArchivo.value = `PDF abierto en nueva pestaña`
  } catch (error) {
    console.error('Error abriendo PDF:', error)
    alert('Error al abrir PDF: ' + error)
  }
}

const descargarTextoTermica = () => {
  try {
    const nombre = `${tipoTicketera.value}-${datos.value.serie}-${datos.value.numero}.txt`
    descargarTextoTermicaEngine(tipoTicketera.value, datos.value, nombre)
    ultimoArchivo.value = nombre
  } catch (error) {
    console.error('Error descargando texto térmica:', error)
    alert('Error al descargar texto térmica: ' + error)
  }
}

const probarTodosFormatos = async () => {
  try {
    const ticketera = crearTicketera(tipoTicketera.value, datos.value, configuracion)
    
    // 1. Generar HTML (vista previa)
    vistaPreviaHTML.value = ticketera.generarHTML()
    
    // 2. Generar y abrir PDF
    const pdf = await ticketera.generarPDF()
    const pdfBlob = pdf.output('blob')
    const pdfUrl = URL.createObjectURL(pdfBlob)
    window.open(pdfUrl, '_blank')
    
    // 3. Generar texto térmica (opcional - solo para debug)
    const textoTermica = ticketera.generarTextoTermica()
    console.log('Texto térmica generado (primeros 500 caracteres):', textoTermica.substring(0, 500) + '...')
    
    ultimoArchivo.value = `Todos los formatos generados - ${tipoTicketera.value}`
  } catch (error) {
    console.error('Error probando todos los formatos:', error)
    alert('Error: ' + error)
  }
}

// Métodos para manejar hermanos (ingreso)
const agregarHermano = () => {
  datosIngreso.hermanos.push({
    id: String(datosIngreso.hermanos.length + 1),
    numero_documento: '',
    nombres: '',
    apellidos: '',
    cuadrilla_nombre: '',
    conceptos: []
  })
  calcularTotalesIngreso()
}

const eliminarHermano = (index: number) => {
  datosIngreso.hermanos.splice(index, 1)
  calcularTotalesIngreso()
}

const agregarConcepto = (hermanoIndex: number) => {
  datosIngreso.hermanos[hermanoIndex].conceptos.push({
    nombre: '',
    cantidad: 1,
    precio_unitario: 0,
    total: 0,
    observacion: ''
  })
  calcularTotalesIngreso()
}

const eliminarConcepto = (hermanoIndex: number, conceptoIndex: number) => {
  datosIngreso.hermanos[hermanoIndex].conceptos.splice(conceptoIndex, 1)
  calcularTotalesIngreso()
}

// Métodos para manejar detalles (egreso)
const agregarDetalle = () => {
  if (tipoTicketera.value === 'ingreso') {
    // No se usa para ingreso
  } else {
    datosEgreso.detalles.push({
      concepto: '',
      cantidad: 1,
      precio: 0,
      total: 0
    })
    calcularTotalesEgreso()
  }
}

const eliminarDetalle = (index: number) => {
  if (tipoTicketera.value === 'ingreso') {
    // No se usa para ingreso
  } else {
    datosEgreso.detalles.splice(index, 1)
    calcularTotalesEgreso()
  }
}

// Cálculos de totales
const calcularTotalesIngreso = () => {
  let subtotal = 0
  let totalGeneral = 0
  
  datosIngreso.hermanos.forEach(hermano => {
    let totalHermano = 0
    if (hermano.conceptos) {
      hermano.conceptos.forEach(concepto => {
        concepto.total = concepto.cantidad * concepto.precio_unitario
        totalHermano += concepto.total
      })
    }
    hermano.total = totalHermano
    subtotal += totalHermano
  })
  
  datosIngreso.subtotal = subtotal
  datosIngreso.totalGeneral = datosIngreso.aplicaIGV ? subtotal * 1.18 : subtotal
}

const calcularTotalesEgreso = () => {
  let total = 0
  
  datosEgreso.detalles.forEach(detalle => {
    detalle.total = detalle.cantidad * detalle.precio
    total += detalle.total
  })
  
  datosEgreso.total = datosEgreso.aplicaIGV ? total * 1.18 : total
}

const calcularTotales = () => {
  if (tipoTicketera.value === 'ingreso') {
    calcularTotalesIngreso()
  } else {
    calcularTotalesEgreso()
  }
  generarVistaPrevia()
}

const calcularDesdeTotal = () => {
  if (datos.value.aplicaIGV) {
    const total = tipoTicketera.value === 'ingreso' ? datos.value.totalGeneral : datos.value.total
    datos.value.subtotal = total / 1.18
  } else {
    datos.value.subtotal = tipoTicketera.value === 'ingreso' ? datos.value.totalGeneral : datos.value.total
  }
  generarVistaPrevia()
}

// Observar cambios en detalles para calcular automáticamente
watch(() => datosIngreso.hermanos, calcularTotalesIngreso, { deep: true })
watch(() => datosEgreso.detalles, calcularTotalesEgreso, { deep: true })
watch(() => datos.value.aplicaIGV, calcularTotales)

const cargarDatosPrueba = () => {
  if (tipoTicketera.value === 'ingreso') {
    // Datos de prueba basados en tu captura
    Object.assign(datosIngreso, {
      tipoDocumento: 'TICKET - Ticket',
      serie: '001',
      numero: '0000015',
      fecha: '2025-12-01',
      empresa: 'HERMANDAD SEÑOR DE LOS MILAGROS',
      ruc: 'RUC: 20123456789',
      direccion: 'Cercado - Arequipa',
      telefono: 'Tel: (01) 427-6441',
      cliente: {
        nombre: 'JUAN PÉREZ GARCÍA',
        dni: '12345678'
      },
      hermanos: [
        {
          id: '1',
          numero_documento: '12345678',
          nombres: 'JUAN',
          apellidos: 'PÉREZ GARCÍA',
          cuadrilla_nombre: 'CUADRILLA 1',
          conceptos: [
            {
              nombre: 'Cuota Mensual Enero',
              cantidad: 1,
              precio_unitario: 150.00,
              total: 150.00,
              observacion: 'Pago puntual'
            },
            {
              nombre: 'Donación Especial',
              cantidad: 1,
              precio_unitario: 50.00,
              total: 50.00
            }
          ]
        },
        {
          id: '2',
          numero_documento: '87654321',
          nombres: 'MARÍA',
          apellidos: 'LÓPEZ SÁNCHEZ',
          cuadrilla_nombre: 'CUADRILLA 2',
          conceptos: [
            {
              nombre: 'Cuota Mensual Enero',
              cantidad: 1,
              precio_unitario: 150.00,
              total: 150.00
            }
          ]
        }
      ]
    })
    calcularTotalesIngreso()
  } else {
    // Datos de prueba basados en tu captura de egreso
    Object.assign(datosEgreso, {
      tipoDocumento: 'factura',
      serie: 'F001',
      numero: '000013',
      fechaEmision: '2025-12-01',
      empresa: 'HERMANDAD DEL SEÑOR DE LOS MILAGROS',
      proveedorNombre: 'Arturo Ticona',
      proveedorDocumento: '10481890867',
      tipoGasto: 'Corriente',
      categoria: 'Servicios Básicos',
      metodoPago: 'transferencia',
      moneda: 'PEN',
      detalles: [
        {
          concepto: 'Servicio general',
          cantidad: 1,
          precio: 110.00,
          total: 110.00
        }
      ],
      aplicaIGV: true,
      descripcion: 'Pago por servicios varios',
      ordenCompra: 'OC-2025-001'
    })
    calcularTotalesEgreso()
  }
  
  generarVistaPrevia()
}

const reiniciarDatos = () => {
  if (tipoTicketera.value === 'ingreso') {
    Object.assign(datosIngreso, {
      tipoDocumento: 'TICKET - Ticket',
      serie: '001',
      numero: '0000015',
      fecha: new Date().toISOString().split('T')[0],
      empresa: 'HERMANDAD SEÑOR DE LOS MILAGROS',
      ruc: 'RUC: 20123456789',
      direccion: 'Cercado - Arequipa',
      telefono: 'Tel: (01) 427-6441',
      cliente: {
        nombre: '',
        dni: ''
      },
      hermanos: [],
      subtotal: 0,
      totalGeneral: 0,
      aplicaIGV: true,
      moneda: 'PEN',
      metodoPago: 'EFECTIVO'
    })
  } else {
    Object.assign(datosEgreso, {
      tipoDocumento: 'factura',
      serie: 'F001',
      numero: '000013',
      fechaEmision: new Date().toISOString().split('T')[0],
      empresa: 'HERMANDAD DEL SEÑOR DE LOS MILAGROS',
      proveedorNombre: '',
      proveedorDocumento: '',
      tipoGasto: '',
      categoria: '',
      metodoPago: 'TRANSFERENCIA',
      moneda: 'PEN',
      detalles: [],
      total: 0,
      aplicaIGV: true,
      descripcion: '',
      ordenCompra: ''
    })
  }
  
  vistaPreviaHTML.value = ''
  textoPlano.value = ''
  ultimoArchivo.value = ''
}

const cargarPlantilla = (tipo: string) => {
  if (tipoTicketera.value === 'ingreso') {
    switch (tipo) {
      case 'simple':
        Object.assign(datosIngreso, {
          tipoDocumento: 'TICKET SIMPLE',
          cliente: {
            nombre: 'CLIENTE GENERAL',
            dni: '00000000'
          },
          hermanos: [
            {
              id: '1',
              numero_documento: '00000000',
              nombres: 'CLIENTE',
              apellidos: 'GENERAL',
              cuadrilla_nombre: 'SIN CUADRILLA',
              conceptos: [
                {
                  nombre: 'PAGO GENERAL',
                  cantidad: 1,
                  precio_unitario: 100.00,
                  total: 100.00
                }
              ]
            }
          ]
        })
        break
        
      case 'completa':
        Object.assign(datosIngreso, {
          tipoDocumento: 'TICKET COMPLETO',
          cliente: {
            nombre: 'JUAN CARLOS MARTÍNEZ RODRÍGUEZ',
            dni: '40123456'
          },
          hermanos: [
            {
              id: '1',
              numero_documento: '40123456',
              nombres: 'JUAN CARLOS',
              apellidos: 'MARTÍNEZ RODRÍGUEZ',
              cuadrilla_nombre: 'CUADRILLA PRINCIPAL',
              conceptos: [
                {
                  nombre: 'CUOTA ORDINARIA ENERO',
                  cantidad: 1,
                  precio_unitario: 150.00,
                  total: 150.00
                },
                {
                  nombre: 'APORTE VOLUNTARIO',
                  cantidad: 1,
                  precio_unitario: 50.00,
                  total: 50.00
                },
                {
                  nombre: 'DONACIÓN ESPECIAL',
                  cantidad: 1,
                  precio_unitario: 100.00,
                  total: 100.00
                }
              ]
            }
          ]
        })
        break
        
      case 'hermanos':
        cargarDatosPrueba()
        return
        
      case 'real':
        cargarDatosPrueba()
        return
    }
    calcularTotalesIngreso()
  } else {
    switch (tipo) {
      case 'simple':
        Object.assign(datosEgreso, {
          tipoDocumento: 'COMPROBANTE SIMPLE',
          proveedorNombre: 'PROVEEDOR BÁSICO',
          proveedorDocumento: '10000000001',
          tipoGasto: 'GASTO GENERAL',
          categoria: 'VARIOS',
          detalles: [
            {
              concepto: 'GASTO GENERAL',
              cantidad: 1,
              precio: 200.00,
              total: 200.00
            }
          ]
        })
        break
        
      case 'completa':
        Object.assign(datosEgreso, {
          tipoDocumento: 'COMPROBANTE DETALLADO',
          proveedorNombre: 'CONSTRUCTORA ANDINA S.A.C.',
          proveedorDocumento: '20456789012',
          tipoGasto: 'CONSTRUCCIÓN',
          categoria: 'MATERIALES',
          detalles: [
            {
              concepto: 'MATERIALES DE CONSTRUCCIÓN',
              cantidad: 5,
              precio: 150.00,
              total: 750.00
            },
            {
              concepto: 'MANO DE OBRA',
              cantidad: 20,
              precio: 50.00,
              total: 1000.00
            },
            {
              concepto: 'TRANSPORTE',
              cantidad: 2,
              precio: 80.00,
              total: 160.00
            }
          ]
        })
        break
        
      case 'proveedor':
        Object.assign(datosEgreso, {
          tipoDocumento: 'FACTURA PROVEEDOR',
          proveedorNombre: 'DISTRIBUIDORA ELECTRÓNICA S.R.L.',
          proveedorDocumento: '20678901234',
          tipoGasto: 'EQUIPOS',
          categoria: 'TECNOLOGÍA',
          descripcion: 'EQUIPOS ELECTRÓNICOS PARA SISTEMA DE SONIDO',
          ordenCompra: 'OC-2024-015',
          detalles: [
            {
              concepto: 'EQUIPOS DE SONIDO',
              cantidad: 1,
              precio: 5000.00,
              total: 5000.00
            }
          ]
        })
        break
        
      case 'real':
        cargarDatosPrueba()
        return
    }
    calcularTotalesEgreso()
  }
  
  generarVistaPrevia()
}

// Generar vista previa inicial
onMounted(() => {
  cargarDatosPrueba()
  generarVistaPrevia()
})
</script>

<style scoped>
/* Estilos específicos para la vista previa */
.bg-gray-100 {
  background-color: #f9fafb;
}

.max-h-\[500px\] {
  max-height: 500px;
}

/* Mejoras para la vista previa */
pre {
  font-family: 'Courier New', monospace;
  white-space: pre-wrap;
  word-break: break-all;
}

/* Estilos para los botones de plantillas */
button[class*="border-gray-300"]:hover {
  background-color: #f9fafb;
  border-color: #d1d5db;
}

/* Estilos responsivos */
@media (max-width: 768px) {
  .grid-cols-2 {
    grid-template-columns: 1fr;
  }
  
  .flex-wrap {
    flex-direction: column;
    gap: 0.5rem;
  }
  
  .flex-wrap > button {
    width: 100%;
  }
}
</style>