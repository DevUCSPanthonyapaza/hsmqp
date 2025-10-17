<template>
  <div class="space-y-6">
    <div>
      <h3 class="text-lg font-medium text-gray-900 mb-4">Información del Documento</h3>
      
      <!-- Tipo de documento -->
      <div class="grid grid-cols-1 md:grid-cols-3 gap-4 p-4 bg-gray-50 rounded-lg mb-6">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Tipo de Documento *
          </label>
          <select
            v-model="datosLocales.tipoDocumento"
            @change="onCambioTipoDocumento"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          >
            <option value="">Seleccionar...</option>
            <option value="RECIBO">Recibo</option>
            <option value="BOLETA">Boleta de Venta</option>
            <option value="FACTURA">Factura</option>
            <option value="NOTA_CREDITO">Nota de Crédito</option>
            <option value="NOTA_DEBITO">Nota de Débito</option>
          </select>
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Serie *
          </label>
          <input
            v-model="datosLocales.serie"
            @input="actualizarDatos"
            type="text"
            required
            maxlength="4"
            placeholder="B001, F001, etc."
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
        
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">
            Número *
          </label>
          <input
            v-model="datosLocales.numero"
            @input="actualizarDatos"
            type="text"
            required
            maxlength="8"
            placeholder="00000001"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
          />
        </div>
      </div>
    </div>

    <div>
      <h3 class="text-lg font-medium text-gray-900 mb-4">Información del Receptor</h3>
      
      <!-- Tipo de receptor -->
      <div class="mb-4">
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Tipo de Documento del Receptor *
        </label>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
          <label class="flex items-center p-3 border rounded-lg cursor-pointer hover:bg-gray-50"
                 :class="{ 'border-blue-500 bg-blue-50': datosLocales.tipoReceptor === '00' }">
            <input
              v-model="datosLocales.tipoReceptor"
              @change="cambiarTipoReceptor"
              type="radio"
              value="00"
              class="sr-only"
            />
            <div class="flex items-center">
              <div class="w-4 h-4 border-2 rounded-full mr-3"
                   :class="datosLocales.tipoReceptor === '00' ? 'border-blue-500 bg-blue-500' : 'border-gray-300'">
                <div v-if="datosLocales.tipoReceptor === '00'" class="w-2 h-2 bg-white rounded-full mx-auto mt-0.5"></div>
              </div>
              <div>
                <div class="font-medium text-gray-900">Código de Hermandad</div>
                <div class="text-sm text-gray-500">Buscar por código de hermano</div>
              </div>
            </div>
          </label>
          
          <label class="flex items-center p-3 border rounded-lg cursor-pointer hover:bg-gray-50"
                 :class="{ 'border-blue-500 bg-blue-50': datosLocales.tipoReceptor === '6' }">
            <input
              v-model="datosLocales.tipoReceptor"
              @change="cambiarTipoReceptor"
              type="radio"
              value="6"
              class="sr-only"
            />
            <div class="flex items-center">
              <div class="w-4 h-4 border-2 rounded-full mr-3"
                   :class="datosLocales.tipoReceptor === '6' ? 'border-blue-500 bg-blue-500' : 'border-gray-300'">
                <div v-if="datosLocales.tipoReceptor === '6'" class="w-2 h-2 bg-white rounded-full mx-auto mt-0.5"></div>
              </div>
              <div>
                <div class="font-medium text-gray-900">RUC</div>
                <div class="text-sm text-gray-500">Buscar empresa por RUC</div>
              </div>
            </div>
          </label>
          
          <label class="flex items-center p-3 border rounded-lg cursor-pointer hover:bg-gray-50"
                 :class="{ 'border-blue-500 bg-blue-50': datosLocales.tipoReceptor === '1' }">
            <input
              v-model="datosLocales.tipoReceptor"
              @change="cambiarTipoReceptor"
              type="radio"
              value="1"
              class="sr-only"
            />
            <div class="flex items-center">
              <div class="w-4 h-4 border-2 rounded-full mr-3"
                   :class="datosLocales.tipoReceptor === '1' ? 'border-blue-500 bg-blue-500' : 'border-gray-300'">
                <div v-if="datosLocales.tipoReceptor === '1'" class="w-2 h-2 bg-white rounded-full mx-auto mt-0.5"></div>
              </div>
              <div>
                <div class="font-medium text-gray-900">DNI</div>
                <div class="text-sm text-gray-500">Buscar cliente por DNI</div>
              </div>
            </div>
          </label>
        </div>
      </div>

      <!-- Búsqueda de receptor -->
      <div v-if="datosLocales.tipoReceptor" class="space-y-4">
        <div class="flex space-x-4">
          <div class="flex-1">
            <label class="block text-sm font-medium text-gray-700 mb-1">
              {{ etiquetaBusqueda }} *
            </label>
            <input
              v-model="datosLocales.documentoReceptor"
              @input="buscarReceptor"
              type="text"
              :placeholder="placeholderBusqueda"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
            />
          </div>
          <div class="flex items-end">
            <button
              @click="buscarReceptor"
              type="button"
              :disabled="!datosLocales.documentoReceptor || buscando"
              class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <span v-if="buscando" class="flex items-center">
                <div class="animate-spin rounded-full h-4 w-4 border-b-2 border-white mr-2"></div>
                Buscando...
              </span>
              <span v-else>Buscar</span>
            </button>
          </div>
        </div>

        <!-- Resultados de búsqueda -->
        <div v-if="resultadosBusqueda.length > 0" class="border rounded-lg">
          <div class="p-3 bg-gray-50 border-b">
            <h4 class="font-medium text-gray-900">Resultados de búsqueda</h4>
          </div>
          <div class="max-h-60 overflow-y-auto">
            <div
              v-for="resultado in resultadosBusqueda"
              :key="resultado.id"
              @click="seleccionarReceptor(resultado)"
              class="p-3 border-b last:border-b-0 cursor-pointer hover:bg-gray-50"
              :class="{ 'bg-blue-50 border-blue-200': datosLocales.receptor?.id === resultado.id }"
            >
              <div class="font-medium text-gray-900">
                <template v-if="datosLocales.tipoReceptor === '1'">
                  {{ resultado.nombre_razon_social || resultado.nombre }}
                </template>
                <template v-else>
                  {{ resultado.nombre || resultado.nombre_razon_social }}
                </template>
              </div>
              <div class="text-sm text-gray-500">
                {{ formatearDocumento(resultado) }}
              </div>
              <div v-if="resultado.direccion" class="text-sm text-gray-500">
                {{ resultado.direccion }}
              </div>
            </div>
          </div>
        </div>

        <!-- Receptor seleccionado -->
        <div v-if="datosLocales.receptor" class="p-4 bg-green-50 border border-green-200 rounded-lg">
          <div class="flex items-start">
            <svg class="w-5 h-5 text-green-500 mt-0.5 mr-3" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
            </svg>
            <div class="flex-1">
              <h4 class="font-medium text-green-900">Receptor seleccionado</h4>
              <div class="mt-1 text-sm text-green-700">
                <div><strong>Nombre:</strong> {{ datosLocales.receptor.nombre }}</div>
                <div><strong>Documento:</strong> {{ formatearDocumento(datosLocales.receptor) }}</div>
                <div v-if="datosLocales.receptor.direccion">
                  <strong>Dirección:</strong> {{ datosLocales.receptor.direccion }}
                </div>
              </div>
            </div>
            <button
              @click="limpiarReceptor"
              type="button"
              class="text-green-500 hover:text-green-700"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
              </svg>
            </button>
          </div>
        </div>

        <!-- Beneficiario (cuando empresa paga por hermano) -->
        <div v-if="datosLocales.tipoReceptor === '6' && datosLocales.receptor" class="mt-4">
          <div class="p-4 bg-blue-50 border border-blue-200 rounded-lg">
            <h4 class="font-medium text-blue-900 mb-3">¿Esta empresa paga por un hermano?</h4>
            <div class="flex items-center space-x-4 mb-3">
              <label class="flex items-center">
                <input
                  v-model="datosLocales.tieneBeneficiario"
                  @change="cambiarBeneficiario"
                  type="radio"
                  :value="true"
                  class="mr-2"
                />
                <span class="text-sm text-blue-700">Sí, paga por un hermano</span>
              </label>
              <label class="flex items-center">
                <input
                  v-model="datosLocales.tieneBeneficiario"
                  @change="cambiarBeneficiario"
                  type="radio"
                  :value="false"
                  class="mr-2"
                />
                <span class="text-sm text-blue-700">No, pago propio</span>
              </label>
            </div>

            <!-- Búsqueda de beneficiario -->
            <div v-if="datosLocales.tieneBeneficiario" class="space-y-3">
              <div>
                <label class="block text-sm font-medium text-blue-700 mb-1">
                  Código del Hermano Beneficiario *
                </label>
                <div class="flex space-x-2">
                  <input
                    v-model="datosLocales.codigoBeneficiario"
                    @input="buscarBeneficiario"
                    type="text"
                    placeholder="Ej: 12345"
                    class="flex-1 px-3 py-2 border border-blue-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                  />
                  <button
                    @click="buscarBeneficiario"
                    type="button"
                    :disabled="!datosLocales.codigoBeneficiario || buscandoBeneficiario"
                    class="px-4 py-2 text-sm font-medium text-white bg-blue-600 border border-transparent rounded-md hover:bg-blue-700 disabled:opacity-50"
                  >
                    <span v-if="buscandoBeneficiario">Buscando...</span>
                    <span v-else>Buscar</span>
                  </button>
                </div>
              </div>

              <!-- Resultados de búsqueda de beneficiario -->
              <div v-if="resultadosBeneficiario.length > 0" class="border border-blue-200 rounded-lg">
                <div class="p-2 bg-blue-100 border-b border-blue-200">
                  <h5 class="text-sm font-medium text-blue-900">Hermanos encontrados</h5>
                </div>
                <div class="max-h-40 overflow-y-auto">
                  <div
                    v-for="beneficiario in resultadosBeneficiario"
                    :key="beneficiario.id"
                    @click="seleccionarBeneficiario(beneficiario)"
                    class="p-2 border-b last:border-b-0 cursor-pointer hover:bg-blue-50 text-sm"
                    :class="{ 'bg-blue-100': datosLocales.beneficiario?.id === beneficiario.id }"
                  >
                    <div class="font-medium text-blue-900">{{ beneficiario.nombre }}</div>
                    <div class="text-blue-600">Código: {{ beneficiario.codigo }}</div>
                  </div>
                </div>
              </div>

              <!-- Beneficiario seleccionado -->
              <div v-if="datosLocales.beneficiario" class="p-3 bg-green-50 border border-green-200 rounded-lg">
                <div class="flex items-center justify-between">
                  <div>
                    <div class="text-sm font-medium text-green-900">Beneficiario: {{ datosLocales.beneficiario.nombre }}</div>
                    <div class="text-sm text-green-600">Código: {{ datosLocales.beneficiario.codigo }}</div>
                  </div>
                  <button
                    @click="limpiarBeneficiario"
                    type="button"
                    class="text-green-500 hover:text-green-700"
                  >
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
                    </svg>
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Mensaje de no encontrado -->
        <div v-if="busquedaRealizada && resultadosBusqueda.length === 0 && !buscando" class="p-4 bg-yellow-50 border border-yellow-200 rounded-lg">
          <div class="flex items-center">
            <svg class="w-5 h-5 text-yellow-500 mr-3" fill="currentColor" viewBox="0 0 20 20">
              <path fill-rule="evenodd" d="M8.257 3.099c.765-1.36 2.722-1.36 3.486 0l5.58 9.92c.75 1.334-.213 2.98-1.742 2.98H4.42c-1.53 0-2.493-1.646-1.743-2.98l5.58-9.92zM11 13a1 1 0 11-2 0 1 1 0 012 0zm-1-8a1 1 0 00-1 1v3a1 1 0 002 0V6a1 1 0 00-1-1z" clip-rule="evenodd" />
            </svg>
            <div>
              <h4 class="font-medium text-yellow-900">No se encontraron resultados</h4>
              <p class="text-sm text-yellow-700">No se encontró ningún registro con el documento ingresado.</p>
            </div>
          </div>
          <div v-if="datosLocales.tipoReceptor === '1'" class="mt-3">
            <button
              type="button"
              class="text-blue-700 hover:text-blue-900 underline"
              @click="mostrarFormularioNuevo = !mostrarFormularioNuevo"
            >
              {{ mostrarFormularioNuevo ? 'Ocultar formulario' : 'Crear nuevo cliente con DNI' }}
            </button>
          </div>
        </div>

        <!-- Formulario para crear cliente por DNI -->
        <div v-if="datosLocales.tipoReceptor === '1' && mostrarFormularioNuevo" class="mt-4 border border-gray-200 rounded-lg p-4 bg-gray-50">
          <h4 class="text-md font-medium text-gray-900 mb-3">Nuevo Cliente (DNI)</h4>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Número de Documento (DNI) *</label>
              <input
                v-model="nuevoCliente.numero_documento"
                type="text"
                placeholder="12345678"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Nombre y Apellidos *</label>
              <input
                v-model="nuevoCliente.nombre_razon_social"
                type="text"
                placeholder="Nombres y Apellidos"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Dirección</label>
              <input
                v-model="nuevoCliente.direccion"
                type="text"
                placeholder="Dirección"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Teléfono</label>
              <input
                v-model="nuevoCliente.telefono"
                type="tel"
                placeholder="987654321"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-1">Correo</label>
              <input
                v-model="nuevoCliente.correo"
                type="email"
                placeholder="correo@ejemplo.com"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
              />
            </div>
          </div>
          <div class="flex justify-end space-x-3 mt-4">
            <button
              type="button"
              class="px-4 py-2 border border-gray-300 text-gray-700 rounded-md hover:bg-gray-50"
              @click="cancelarNuevoCliente"
            >Cancelar</button>
            <button
              type="button"
              class="px-4 py-2 bg-green-600 text-white rounded-md hover:bg-green-700 disabled:opacity-50"
              :disabled="creandoCliente || !esFormularioValido"
              @click="crearClienteDni"
            >{{ creandoCliente ? 'Creando...' : 'Crear Cliente' }}</button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import type { CrearClienteRequest } from '~/shared/types/ingresos'
import { TipoCliente } from '~/shared/types/ingresos'

// Tipos auxiliares para beneficiarios y estado local
interface BeneficiarioBusqueda {
  id: string | number
  nombre: string
  codigo: string
  direccion?: string
  telefono?: string
  correo?: string
}

interface DatosLocales {
  tipoDocumento: string
  serie: string
  numero: string
  tipoReceptor: string
  documentoReceptor: string
  receptor: any | null
  tieneBeneficiario: boolean
  codigoBeneficiario: string
  beneficiario: BeneficiarioBusqueda | null
}

// Props
interface Props {
  datosVenta: any
}

const props = defineProps<Props>()

// Emits
const emit = defineEmits<{
  'actualizar': [datos: any]
}>()

// Estado reactivo
const datosLocales = ref<DatosLocales>({
  tipoDocumento: props.datosVenta.tipoDocumento || '',
  serie: props.datosVenta.serie || '',
  numero: props.datosVenta.numero || '',
  tipoReceptor: props.datosVenta.tipoReceptor || '',
  documentoReceptor: props.datosVenta.documentoReceptor || '',
  receptor: props.datosVenta.receptor || null,
  tieneBeneficiario: false,
  codigoBeneficiario: '',
  beneficiario: null
})

const buscando = ref(false)
const busquedaRealizada = ref(false)
const resultadosBusqueda = ref<any[]>([])
const resultadosBeneficiario = ref<BeneficiarioBusqueda[]>([])
const buscandoBeneficiario = ref(false)

// Computed
const etiquetaBusqueda = computed(() => {
  switch (datosLocales.value.tipoReceptor) {
    case '00': return 'Código de Colegiatura'
    case '6': return 'RUC'
    case '1': return 'DNI'
    default: return 'Documento'
  }
})

const placeholderBusqueda = computed(() => {
  switch (datosLocales.value.tipoReceptor) {
    case '00': return 'Ej: 12345'
    case '6': return 'Ej: 20123456789'
    case '1': return 'Ej: 12345678'
    default: return 'Ingrese el documento'
  }
})

// Métodos
const actualizarDatos = () => {
  emit('actualizar', {
    ...datosLocales.value
  })
}

// Correlativo sugerido al cambiar el tipo de documento
const onCambioTipoDocumento = async () => {
  // Limpiar serie y número si no hay tipo
  if (!datosLocales.value.tipoDocumento) {
    datosLocales.value.serie = ''
    datosLocales.value.numero = ''
    return actualizarDatos()
  }

  try {
    const response = await $fetch('/api/ventas/correlativo', {
      method: 'GET',
      query: { tipoDocumento: datosLocales.value.tipoDocumento }
    }) as { success: boolean; data?: any }

    if (response.success && response.data?.sugerido) {
      const { serie, numero } = response.data.sugerido
      datosLocales.value.serie = serie || ''
      datosLocales.value.numero = numero || ''
    }
  } catch (error) {
    console.error('Error al obtener correlativo sugerido:', error)
  } finally {
    actualizarDatos()
  }
}

const cambiarTipoReceptor = () => {
  // Limpiar datos cuando cambia el tipo
  datosLocales.value.documentoReceptor = ''
  datosLocales.value.receptor = null
  // Limpiar también datos de beneficiario
  datosLocales.value.tieneBeneficiario = false
  datosLocales.value.codigoBeneficiario = ''
  datosLocales.value.beneficiario = null
  resultadosBusqueda.value = []
  resultadosBeneficiario.value = []
  busquedaRealizada.value = false
  actualizarDatos()
}

const buscarReceptor = async () => {
  if (!datosLocales.value.documentoReceptor.trim()) return
  
  buscando.value = true
  busquedaRealizada.value = false
  
  try {
    let endpoint = ''
    let params = {}
    
    switch (datosLocales.value.tipoReceptor) {
      case '00': // Hermanos
        endpoint = '/api/colegiados/buscar'
        params = { codigo: datosLocales.value.documentoReceptor }
        break
      case '6': // Empresas
        endpoint = '/api/empresas/buscar'
        params = { ruc: datosLocales.value.documentoReceptor }
        break
      case '1': // Clientes
        endpoint = '/api/clientes/buscar'
        params = { dni: datosLocales.value.documentoReceptor }
        break
    }
    
    const response = await $fetch(endpoint, {
      method: 'GET',
      query: params
    }) as { success: boolean; data?: any[] }
    
    if (response.success) {
      resultadosBusqueda.value = response.data || []
    } else {
      resultadosBusqueda.value = []
    }
  } catch (error) {
    console.error('Error al buscar receptor:', error)
    resultadosBusqueda.value = []
  } finally {
    buscando.value = false
    busquedaRealizada.value = true
  }
}

const seleccionarReceptor = (receptor: any) => {
  // Normalizar datos del receptor para DNI
  let receptorNormalizado: any = receptor
  if (datosLocales.value.tipoReceptor === '1') {
    receptorNormalizado = {
      id: receptor.id,
      nombre: receptor.nombre_razon_social || receptor.nombre,
      numero_documento: receptor.numero_documento || receptor.dni,
      direccion: receptor.direccion || '',
      telefono: receptor.telefono || '',
      correo: receptor.correo || receptor.email || ''
    }
  }
  datosLocales.value.receptor = receptorNormalizado
  // Actualizar el documentoReceptor con el documento completo del receptor seleccionado
  switch (datosLocales.value.tipoReceptor) {
    case '00': // Hermanos
      datosLocales.value.documentoReceptor = receptor.codigo || receptor.id || ''
      break
    case '6': // Empresas
      datosLocales.value.documentoReceptor = receptor.ruc || ''
      break
    case '1': // Clientes
      datosLocales.value.documentoReceptor = receptor.numero_documento || receptor.dni || ''
      break
  }
  // Limpiar resultados de búsqueda al seleccionar
  resultadosBusqueda.value = []
  busquedaRealizada.value = false
  actualizarDatos()
}

const limpiarReceptor = () => {
  datosLocales.value.receptor = null
  datosLocales.value.documentoReceptor = ''
  // Limpiar también datos de beneficiario al limpiar receptor
  datosLocales.value.tieneBeneficiario = false
  datosLocales.value.codigoBeneficiario = ''
  datosLocales.value.beneficiario = null
  resultadosBusqueda.value = []
  resultadosBeneficiario.value = []
  busquedaRealizada.value = false
  actualizarDatos()
}

// Funciones para beneficiario
const cambiarBeneficiario = () => {
  if (!datosLocales.value.tieneBeneficiario) {
    limpiarBeneficiario()
  }
}

const buscarBeneficiario = async () => {
  if (!datosLocales.value.codigoBeneficiario?.trim()) return
  
  buscandoBeneficiario.value = true
  try {
    const response = await $fetch('/api/colegiados/buscar', {
      query: { codigo: datosLocales.value.codigoBeneficiario }
    })
    
    if (response.success && 'data' in response) {
      resultadosBeneficiario.value = (response.data || []) as BeneficiarioBusqueda[]
    } else {
      resultadosBeneficiario.value = []
    }
  } catch (error) {
    console.error('Error al buscar beneficiario:', error)
    resultadosBeneficiario.value = []
  } finally {
    buscandoBeneficiario.value = false
  }
}

const seleccionarBeneficiario = (beneficiario: BeneficiarioBusqueda) => {
  datosLocales.value.beneficiario = beneficiario
  resultadosBeneficiario.value = []
  actualizarDatos()
}

const limpiarBeneficiario = () => {
  datosLocales.value.beneficiario = null
  datosLocales.value.codigoBeneficiario = ''
  resultadosBeneficiario.value = []
  actualizarDatos()
}

const formatearDocumento = (receptor: any) => {
  switch (datosLocales.value.tipoReceptor) {
    case '00': return `Código: ${receptor.codigo || receptor.id}`
    case '6': return `RUC: ${receptor.ruc}`
    case '1': return `DNI: ${receptor.numero_documento || receptor.dni}`
    default: return receptor.documento || ''
  }
}

// Watchers
watch(() => props.datosVenta, (nuevosDatos) => {
  const prevBeneficiario = datosLocales.value.beneficiario
  const prevCodigoBeneficiario = datosLocales.value.codigoBeneficiario
  
  datosLocales.value = {
    tipoDocumento: nuevosDatos.tipoDocumento || '',
    serie: nuevosDatos.serie || '',
    numero: nuevosDatos.numero || '',
    tipoReceptor: nuevosDatos.tipoReceptor || '',
    documentoReceptor: nuevosDatos.documentoReceptor || '',
    receptor: nuevosDatos.receptor || null,
    tieneBeneficiario: nuevosDatos.tieneBeneficiario || false,
    codigoBeneficiario: nuevosDatos.codigoBeneficiario || '',
    beneficiario: nuevosDatos.beneficiario || null
  }
  
  // Si hay un beneficiario seleccionado y código, mantener la información visible
  if (nuevosDatos.beneficiario && nuevosDatos.codigoBeneficiario) {
    // Asegurar que el beneficiario se mantenga visible al regresar al paso
    datosLocales.value.tieneBeneficiario = true
    datosLocales.value.codigoBeneficiario = nuevosDatos.codigoBeneficiario
    datosLocales.value.beneficiario = nuevosDatos.beneficiario
  }
}, { deep: true, immediate: true })

// --- Creación de cliente por DNI cuando no hay resultados ---
const mostrarFormularioNuevo = ref(false)
const creandoCliente = ref(false)
const nuevoCliente = ref<CrearClienteRequest>({
  tipo_cliente: TipoCliente.NATURAL,
  tipo_documento: 'DNI',
  numero_documento: '',
  nombre_razon_social: '',
  nombre_comercial: '',
  direccion: '',
  telefono: '',
  correo: ''
})

// Prefijar el DNI del input en el formulario
watch(() => datosLocales.value.documentoReceptor, (dni) => {
  if (datosLocales.value.tipoReceptor === '1' && !nuevoCliente.value.numero_documento) {
    nuevoCliente.value.numero_documento = dni || ''
  }
})

const esFormularioValido = computed(() => {
  return Boolean(nuevoCliente.value.numero_documento && nuevoCliente.value.nombre_razon_social)
})

const crearClienteDni = async () => {
  if (!esFormularioValido.value) return

  creandoCliente.value = true
  try {
    const response = await $fetch('/api/clientes', {
      method: 'POST',
      body: nuevoCliente.value
    })

    if (response.success && response.data) {
      const creado = response.data
      // Normalizar y asignar como receptor
      datosLocales.value.receptor = {
        id: creado.id,
        nombre: creado.nombre_razon_social,
        numero_documento: creado.numero_documento,
        direccion: creado.direccion,
        telefono: creado.telefono,
        correo: creado.correo
      }
      datosLocales.value.documentoReceptor = creado.numero_documento
      resultadosBusqueda.value = []
      busquedaRealizada.value = false
      mostrarFormularioNuevo.value = false
      actualizarDatos()
      console.log('Cliente creado exitosamente')
    } else {
      throw new Error(response.message || 'Error al crear cliente')
    }
  } catch (error) {
    console.error('Error al crear cliente por DNI:', error)
    alert('No se pudo crear el cliente. Verifique los datos e intente nuevamente.')
  } finally {
    creandoCliente.value = false
  }
}

const cancelarNuevoCliente = () => {
  mostrarFormularioNuevo.value = false
  creandoCliente.value = false
  nuevoCliente.value = {
    tipo_cliente: TipoCliente.NATURAL,
    tipo_documento: 'DNI',
    numero_documento: datosLocales.value.documentoReceptor || '',
    nombre_razon_social: '',
    nombre_comercial: '',
    direccion: '',
    telefono: '',
    correo: ''
  }
}
</script>