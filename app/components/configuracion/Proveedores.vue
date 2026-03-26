<template>
  <div class="p-6">
    <div class="flex justify-between items-center mb-6">
      <h2 class="text-lg font-semibold text-gray-900">Gestión de Proveedores</h2>
      <!--
      <button
        @click="limpiarFormulario"
        class="px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2"
      >
        Nuevo Proveedor
      </button>
      -->
    </div>

    <!-- Formulario de gestión de proveedores -->
    <div class="bg-gray-50 rounded-lg p-6 mb-6">
      <h3 class="text-md font-medium text-gray-900 mb-4">
        {{ editandoProveedor ? 'Editar Proveedor' : 'Nuevo Proveedor' }}
      </h3>
      
      <form @submit.prevent="guardarProveedor" class="space-y-4">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <!-- Tipo de Documento -->
          <div>
            <label for="tipo-documento" class="block text-sm font-medium text-gray-700 mb-1">
              Tipo de Documento *
            </label>
            <select
              id="tipo-documento"
              v-model="formularioProveedor.tipo_documento"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              @change="validarDocumento"
            >
              <option value="">Seleccionar tipo</option>
              <option value="DNI">DNI</option>
              <option value="RUC">RUC</option>
              <option value="CARNET_EXT">Carnet Extranjería</option>
            </select>
          </div>
          
          <!-- Número de Documento -->
          <div>
            <label for="numero-documento" class="block text-sm font-medium text-gray-700 mb-1">
              Número de Documento *
            </label>
            <input
              id="numero-documento"
              v-model="formularioProveedor.numero_documento"
              type="text"
              required
              :maxlength="formularioProveedor.tipo_documento === 'DNI' ? 8 : 11"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              :placeholder="formularioProveedor.tipo_documento === 'DNI' ? '8 dígitos' : '11 dígitos'"
              @input="validarDocumento"
            >
            <p v-if="errorDocumento" class="mt-1 text-sm text-red-600">{{ errorDocumento }}</p>
          </div>
          
          <!-- Razón Social -->
          <div class="md:col-span-2">
            <label for="razon-social" class="block text-sm font-medium text-gray-700 mb-1">
              Razón Social *
            </label>
            <input
              id="razon-social"
              v-model="formularioProveedor.razon_social"
              type="text"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="Nombre o razón social del proveedor"
            >
          </div>
          
          <!-- Nombre Comercial -->
          <div class="md:col-span-2">
            <label for="nombre-comercial" class="block text-sm font-medium text-gray-700 mb-1">
              Nombre Comercial
            </label>
            <input
              id="nombre-comercial"
              v-model="formularioProveedor.nombre_comercial"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="Nombre comercial (opcional)"
            >
          </div>
          
          <!-- Dirección -->
          <div class="md:col-span-2">
            <label for="direccion" class="block text-sm font-medium text-gray-700 mb-1">
              Dirección
            </label>
            <input
              id="direccion"
              v-model="formularioProveedor.direccion"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="Dirección completa"
            >
          </div>
          
          <!-- Teléfono -->
          <div>
            <label for="telefono" class="block text-sm font-medium text-gray-700 mb-1">
              Teléfono
            </label>
            <input
              id="telefono"
              v-model="formularioProveedor.telefono"
              type="tel"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="Teléfono de contacto"
            >
          </div>
          
          <!-- Correo -->
          <div>
            <label for="correo" class="block text-sm font-medium text-gray-700 mb-1">
              Correo Electrónico
            </label>
            <input
              id="correo"
              v-model="formularioProveedor.correo"
              type="email"
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
              placeholder="correo@ejemplo.com"
            >
          </div>
        </div>
        
        <div class="flex gap-3 pt-4">
          <button
            type="submit"
            :disabled="loadingProveedores || errorDocumento"
            class="px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2 disabled:opacity-50"
          >
            {{ loadingProveedores ? 'Guardando...' : (editandoProveedor ? 'Actualizar' : 'Crear') }}
          </button>
          
          <button
            v-if="editandoProveedor"
            type="button"
            @click="cancelarEdicion"
            class="px-4 py-2 bg-gray-300 text-gray-700 rounded-md hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2"
          >
            Cancelar
          </button>
        </div>
      </form>
    </div>

    <!-- Filtros para proveedores -->
    <div class="bg-gray-50 rounded-lg border border-gray-200 p-6 mb-6">
      <h3 class="text-md font-medium text-gray-900 mb-4">Filtros</h3>
      
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
        <div>
          <label for="filtro-razon-social" class="block text-sm font-medium text-gray-700 mb-1">
            Razón Social
          </label>
          <input
            id="filtro-razon-social"
            v-model="filtros.razon_social"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            placeholder="Buscar por razón social"
          >
        </div>
        
        <div>
          <label for="filtro-tipo-documento" class="block text-sm font-medium text-gray-700 mb-1">
            Tipo Documento
          </label>
          <select
            id="filtro-tipo-documento"
            v-model="filtros.tipo_documento"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
          >
            <option value="">Todos los tipos</option>
            <option value="DNI">DNI</option>
            <option value="RUC">RUC</option>
            <option value="CARNET_EXT">Carnet Extranjería</option>
          </select>
        </div>
        
        <div>
          <label for="filtro-numero-documento" class="block text-sm font-medium text-gray-700 mb-1">
            Número Documento
          </label>
          <input
            id="filtro-numero-documento"
            v-model="filtros.numero_documento"
            type="text"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-blue-500"
            placeholder="Buscar por documento"
          >
        </div>
        
        <div class="flex items-end">
          <button
            @click="aplicarFiltros"
            class="w-full px-4 py-2 bg-purple-600 text-white rounded-md hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2"
          >
            Filtrar
          </button>
        </div>
      </div>
    </div>

    <!-- Lista de proveedores -->
    <div class="rounded-lg">
      <div v-if="loadingProveedores" class="text-center py-8">
        <div class="inline-block animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
        <p class="mt-2 text-gray-600">Cargando proveedores...</p>
      </div>
      
      <div v-else-if="errorProveedores" class="text-center py-8">
        <p class="text-red-600">{{ errorProveedores }}</p>
      </div>
      
      <div v-else-if="!hayProveedores" class="text-center py-8">
        <p class="text-gray-600">No hay proveedores registrados</p>
      </div>
      
      <div v-else>
        <div class="overflow-x-auto">
          <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
              <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Tipo Documento
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Número
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Razón Social
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Nombre Comercial
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Contacto
                </th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  Acciones
                </th>
              </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
              <tr v-for="proveedor in proveedores" :key="proveedor.id" class="hover:bg-gray-50">
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ formatearTipoDocumento(proveedor.tipo_documento) }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">
                  {{ proveedor.numero_documento }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ proveedor.razon_social }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  {{ proveedor.nombre_comercial || '-' }}
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                  <div v-if="proveedor.telefono || proveedor.correo">
                    <div v-if="proveedor.telefono" class="text-sm">{{ proveedor.telefono }}</div>
                    <div v-if="proveedor.correo" class="text-sm text-gray-500">{{ proveedor.correo }}</div>
                  </div>
                  <div v-else>-</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium space-x-2">
                  <button
                    @click="editarProveedor(proveedor)"
                    class="text-blue-600 hover:text-blue-900"
                  >
                    Editar
                  </button>
                  <button
                    @click="confirmarEliminarProveedor(proveedor)"
                    class="text-red-600 hover:text-red-900"
                  >
                    Eliminar
                  </button>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
        
        <!-- Paginación para proveedores -->
        <div v-if="totalPaginas > 1" class="flex items-center justify-between mt-6">
          <div class="text-sm text-gray-700">
            Mostrando {{ proveedores.length }} de {{ total }} proveedores
            (Página {{ paginacion.page }} de {{ totalPaginas }})
          </div>
          <div class="flex gap-2">
            <button
              @click="paginaAnterior"
              :disabled="paginacion.page <= 1"
              class="px-3 py-2 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Anterior
            </button>
            <button
              @click="paginaSiguiente"
              :disabled="paginacion.page >= totalPaginas"
              class="px-3 py-2 text-sm bg-white border border-gray-300 rounded-md hover:bg-gray-50 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              Siguiente
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal de confirmación para eliminar proveedor -->
    <div v-if="mostrarModalEliminar" class="fixed inset-0 bg-gray-600 bg-opacity-50 overflow-y-auto h-full w-full z-50">
      <div class="relative top-20 mx-auto p-5 border w-96 shadow-lg rounded-md bg-white">
        <div class="mt-3 text-center">
          <h3 class="text-lg font-medium text-gray-900">Confirmar eliminación</h3>
          <div class="mt-2 px-7 py-3">
            <p class="text-sm text-gray-500">
              ¿Estás seguro de que deseas eliminar al proveedor 
              "{{ proveedorAEliminar?.razon_social }}"?
              Esta acción no se puede deshacer.
            </p>
          </div>
          <div class="flex gap-3 justify-center mt-4">
            <button
              @click="eliminarProveedor"
              :disabled="loadingProveedores"
              class="px-4 py-2 bg-red-600 text-white rounded-md hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-red-500 focus:ring-offset-2 disabled:opacity-50"
            >
              {{ loadingProveedores ? 'Eliminando...' : 'Eliminar' }}
            </button>
            <button
              @click="cerrarModalEliminar"
              class="px-4 py-2 bg-gray-300 text-gray-700 rounded-md hover:bg-gray-400 focus:outline-none focus:ring-2 focus:ring-gray-500 focus:ring-offset-2"
            >
              Cancelar
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script lang="ts" setup>
import { ref, reactive, computed, onMounted } from 'vue'

// Tipos de datos
interface Proveedor {
  id: string
  tipo_documento: string
  numero_documento: string
  razon_social: string
  nombre_comercial?: string
  direccion?: string
  telefono?: string
  correo?: string
  created_at: string
  updated_at: string
}

interface ProveedorForm {
  tipo_documento: string
  numero_documento: string
  razon_social: string
  nombre_comercial?: string
  direccion?: string
  telefono?: string
  correo?: string
}

interface FiltrosProveedor {
  tipo_documento: string
  numero_documento: string
  razon_social: string
}

// Estado reactivo
const proveedores = ref<Proveedor[]>([])
const loadingProveedores = ref(false)
const errorProveedores = ref<string | null>(null)
const errorDocumento = ref<string | null>(null)

// Formulario
const formularioProveedor = reactive<ProveedorForm>({
  tipo_documento: '',
  numero_documento: '',
  razon_social: '',
  nombre_comercial: '',
  direccion: '',
  telefono: '',
  correo: ''
})

// Estado de edición
const editandoProveedor = ref(false)
const proveedorEditando = ref<Proveedor | null>(null)

// Filtros
const filtros = reactive<FiltrosProveedor>({
  tipo_documento: '',
  numero_documento: '',
  razon_social: ''
})

// Paginación
const paginacion = reactive({
  page: 1,
  limit: 10
})
const total = ref(0)
const totalPaginas = computed(() => Math.ceil(total.value / paginacion.limit))

// Modal de eliminación
const mostrarModalEliminar = ref(false)
const proveedorAEliminar = ref<Proveedor | null>(null)

// Computed properties
const hayProveedores = computed(() => proveedores.value.length > 0)

// Métodos
const formatearTipoDocumento = (tipo: string) => {
  const tipos: { [key: string]: string } = {
    'DNI': 'DNI',
    'RUC': 'RUC',
    'CARNET_EXT': 'Carnet Extranjería'
  }
  return tipos[tipo] || tipo
}

const validarDocumento = () => {
  errorDocumento.value = null
  
  if (!formularioProveedor.tipo_documento || !formularioProveedor.numero_documento) {
    return
  }
  
  // Solo validar si ya se ha seleccionado tipo y se ha ingresado número
  if (formularioProveedor.tipo_documento === 'DNI' && formularioProveedor.numero_documento.length !== 8) {
    errorDocumento.value = 'El DNI debe tener exactamente 8 dígitos'
  } else if (formularioProveedor.tipo_documento === 'RUC' && formularioProveedor.numero_documento.length !== 11) {
    errorDocumento.value = 'El RUC debe tener exactamente 11 dígitos'
  } else if (formularioProveedor.tipo_documento === 'CARNET_EXT' && formularioProveedor.numero_documento.length !== 12) {
    errorDocumento.value = 'El Carnet de Extranjería debe tener exactamente 12 dígitos'
  }
}

const limpiarFormulario = () => {
  formularioProveedor.tipo_documento = ''
  formularioProveedor.numero_documento = ''
  formularioProveedor.razon_social = ''
  formularioProveedor.nombre_comercial = ''
  formularioProveedor.direccion = ''
  formularioProveedor.telefono = ''
  formularioProveedor.correo = ''
  errorDocumento.value = null
}

const obtenerProveedores = async () => {
  try {
    loadingProveedores.value = true
    errorProveedores.value = null
    
    // Construir query params
    const queryParams = new URLSearchParams()
    
    // Agregar filtros si existen
    if (filtros.tipo_documento) queryParams.append('tipo_documento', filtros.tipo_documento)
    if (filtros.numero_documento) queryParams.append('numero_documento', filtros.numero_documento)
    if (filtros.razon_social) queryParams.append('razon_social', filtros.razon_social)
    
    // Agregar paginación
    queryParams.append('page', paginacion.page.toString())
    queryParams.append('limit', paginacion.limit.toString())
    
    const queryString = queryParams.toString()
    const url = `/api/proveedores${queryString ? `?${queryString}` : ''}`
    
    const response = await $fetch(url)
    
    if (response.success) {
      proveedores.value = response.data
      total.value = response.total
    } else {
      errorProveedores.value = response.message
    }
  } catch (err: any) {
    console.error('Error al obtener proveedores:', err)
    errorProveedores.value = 'Error al cargar los proveedores'
  } finally {
    loadingProveedores.value = false
  }
}

const guardarProveedor = async () => {
  try {
    // Validar documento antes de guardar
    validarDocumento()
    if (errorDocumento.value) {
      return
    }
    
    loadingProveedores.value = true
    
    if (editandoProveedor.value && proveedorEditando.value) {
      // Actualizar proveedor
      const response = await $fetch(`/api/proveedores/${proveedorEditando.value.id}`, {
        method: 'PUT',
        body: formularioProveedor
      })
      
      if (response.success) {
        console.log('Proveedor actualizado exitosamente')
      } else {
        throw new Error(response.message)
      }
    } else {
      // Crear nuevo proveedor
      const response = await $fetch('/api/proveedores', {
        method: 'POST',
        body: formularioProveedor
      })
      
      if (response.success) {
        console.log('Proveedor creado exitosamente')
      } else {
        throw new Error(response.message)
      }
    }
    
    // Actualizar lista y limpiar formulario
    await obtenerProveedores()
    limpiarFormulario()
    cancelarEdicion()
    
  } catch (err: any) {
    console.error('Error al guardar proveedor:', err)
    alert(err.message || 'Error al guardar el proveedor')
  } finally {
    loadingProveedores.value = false
  }
}

const editarProveedor = (proveedor: Proveedor) => {
  editandoProveedor.value = true
  proveedorEditando.value = proveedor
  
  // Llenar formulario con datos del proveedor
  formularioProveedor.tipo_documento = proveedor.tipo_documento
  formularioProveedor.numero_documento = proveedor.numero_documento
  formularioProveedor.razon_social = proveedor.razon_social
  formularioProveedor.nombre_comercial = proveedor.nombre_comercial || ''
  formularioProveedor.direccion = proveedor.direccion || ''
  formularioProveedor.telefono = proveedor.telefono || ''
  formularioProveedor.correo = proveedor.correo || ''
  
  // Validar documento al editar
  validarDocumento()
}

const cancelarEdicion = () => {
  editandoProveedor.value = false
  proveedorEditando.value = null
  limpiarFormulario()
}

const confirmarEliminarProveedor = (proveedor: Proveedor) => {
  proveedorAEliminar.value = proveedor
  mostrarModalEliminar.value = true
}

const eliminarProveedor = async () => {
  if (!proveedorAEliminar.value) return
  
  try {
    loadingProveedores.value = true
    
    const response = await $fetch(`/api/proveedores/${proveedorAEliminar.value.id}`, {
      method: 'DELETE'
    })
    
    if (response.success) {
      console.log('Proveedor eliminado exitosamente')
      cerrarModalEliminar()
      await obtenerProveedores()
    } else {
      throw new Error(response.message)
    }
  } catch (err: any) {
    console.error('Error al eliminar proveedor:', err)
    alert(err.message || 'Error al eliminar el proveedor')
  } finally {
    loadingProveedores.value = false
  }
}

const cerrarModalEliminar = () => {
  mostrarModalEliminar.value = false
  proveedorAEliminar.value = null
}

const aplicarFiltros = () => {
  // Resetear a página 1 cuando se aplican filtros
  paginacion.page = 1
  obtenerProveedores()
}

const paginaAnterior = () => {
  if (paginacion.page > 1) {
    paginacion.page--
    obtenerProveedores()
  }
}

const paginaSiguiente = () => {
  if (paginacion.page < totalPaginas.value) {
    paginacion.page++
    obtenerProveedores()
  }
}

// Cargar datos al montar el componente
onMounted(() => {
  obtenerProveedores()
})
</script>

<style scoped>
/* Estilos adicionales si los necesitas */
</style>