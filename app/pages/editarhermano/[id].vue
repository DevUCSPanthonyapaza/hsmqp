<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-6">
          <div class="flex items-center">
            <button 
              @click="goBack"
              class="mr-4 inline-flex items-center px-3 py-2 border border-gray-300 shadow-sm text-sm leading-4 font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500"
            >
              <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
              </svg>
              Volver
            </button>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">Editar Hermano</h1>
              <p v-if="currentColegiado" class="text-sm text-gray-600">
                {{ formatFullName(currentColegiado) }}
              </p>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Loading State -->
    <div v-if="loading" class="flex justify-center items-center py-12">
      <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-blue-600"></div>
    </div>

    <!-- Error State -->
    <div v-else-if="error || localError" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <div class="bg-red-50 border border-red-200 rounded-md p-4">
        <div class="flex">
          <svg class="h-5 w-5 text-red-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
          </svg>
          <div class="ml-3">
            <h3 class="text-sm font-medium text-red-800">Error</h3>
            <p class="text-sm text-red-700 mt-1">{{ error || localError }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Success Message -->
    <div v-if="successMessage" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <div class="bg-green-50 border border-green-200 rounded-md p-4">
        <div class="flex">
          <svg class="h-5 w-5 text-green-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
          </svg>
          <div class="ml-3">
            <p class="text-sm text-green-700">{{ successMessage }}</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Form -->
    <div v-else-if="currentColegiado" class="max-w-4xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <form @submit.prevent="handleSubmit" class="space-y-8">
        <!-- Datos de Acceso -->
        <div class="bg-white shadow rounded-lg p-6">
          <h2 class="text-lg font-medium text-gray-900 mb-4">Datos de Acceso</h2>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Email</label>
              <input 
                v-model="formData.email"
                type="email"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Usuario</label>
              <input 
                v-model="formData.username"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
          </div>
        </div>

        <!-- Información Personal -->
        <div class="bg-white shadow rounded-lg p-6">
          <h2 class="text-lg font-medium text-gray-900 mb-4">Información Personal</h2>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Nombres</label>
              <input 
                v-model="formData.nombres"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Apellidos</label>
              <input 
                v-model="formData.apellidos"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">DNI</label>
              <input 
                v-model="formData.dni"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Código</label>
              <input 
                v-model="formData.codigo"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Sexo</label>
              <select 
                v-model="formData.sexo"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Seleccionar</option>
                <option value="M">Masculino</option>
                <option value="F">Femenino</option>
                <option value="Otro">Otro</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Fecha de Nacimiento</label>
              <input 
                v-model="formData.fecha_nacimiento"
                type="date"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Lugar de Nacimiento</label>
              <input 
                v-model="formData.lugar_nacimiento"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Región de Nacimiento</label>
              <input 
                v-model="formData.region_nacimiento"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Provincia de Nacimiento</label>
              <input 
                v-model="formData.provincia_nacimiento"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Distrito de Nacimiento</label>
              <input 
                v-model="formData.distrito_nacimiento"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Grupo Sanguíneo</label>
              <select 
                v-model="formData.grupo_sanguineo"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Seleccionar</option>
                <option value="A+">A+</option>
                <option value="A-">A-</option>
                <option value="B+">B+</option>
                <option value="B-">B-</option>
                <option value="AB+">AB+</option>
                <option value="AB-">AB-</option>
                <option value="O+">O+</option>
                <option value="O-">O-</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Estado Civil</label>
              <select 
                v-model="formData.estado_civil"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Seleccionar</option>
                <option value="Soltero">Soltero</option>
                <option value="Casado">Casado</option>
                <option value="Divorciado">Divorciado</option>
                <option value="Viudo">Viudo</option>
                <option value="Conviviente">Conviviente</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Licencia de Conducir</label>
              <input 
                v-model="formData.licencia_conducir"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Régimen de Pensión</label>
              <select 
                v-model="formData.regimen_pension"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
                <option value="">Seleccionar</option>
                <option value="ONP">ONP</option>
                <option value="AFP">AFP</option>
                <option value="Ninguno">Ninguno</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Teléfono</label>
              <input 
                v-model="formData.telefono"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Celular</label>
              <input 
                v-model="formData.celular"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
          </div>
        </div>

        <!-- Residencia -->
        <div class="bg-white shadow rounded-lg p-6">
          <h2 class="text-lg font-medium text-gray-900 mb-4">Información de Residencia</h2>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">Dirección</label>
              <input 
                v-model="formData.residencia.direccion"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">Referencia</label>
              <input 
                v-model="formData.residencia.referencia"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Región</label>
              <input 
                v-model="formData.residencia.region"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Provincia</label>
              <input 
                v-model="formData.residencia.provincia"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Distrito</label>
              <input 
                v-model="formData.residencia.distrito"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
          </div>
        </div>

        <!-- Información Laboral -->
        <div class="bg-white shadow rounded-lg p-6">
          <h2 class="text-lg font-medium text-gray-900 mb-4">Información Laboral</h2>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Centro de Trabajo</label>
              <input 
                v-model="formData.trabajo.centro_trabajo"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Sector</label>
              <input 
                v-model="formData.trabajo.sector"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Cargo</label>
              <input 
                v-model="formData.trabajo.cargo"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Dirección</label>
              <input 
                v-model="formData.trabajo.direccion"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Región</label>
              <input 
                v-model="formData.trabajo.region"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Provincia</label>
              <input 
                v-model="formData.trabajo.provincia"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Distrito</label>
              <input 
                v-model="formData.trabajo.distrito"
                type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
              >
            </div>
          </div>
        </div>

        <!-- Estados del Hermano -->
        <div class="bg-white shadow rounded-lg p-6">
          <h2 class="text-lg font-medium text-gray-900 mb-4">Estados del Hermano</h2>
          <div class="space-y-6">
            <div class="flex items-center">
              <input 
                v-model="formData.activo"
                type="checkbox"
                id="activo"
                class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
              >
              <label for="activo" class="ml-2 block text-sm text-gray-900">
                Hermano Activo
              </label>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Última Fecha de Pago</label>
                <input 
                  v-model="formData.estado.ultima_fecha_pago"
                  type="date"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Código</label>
                <input 
                  v-model="formData.estado.codigo"
                  type="text"
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
              </div>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div class="flex items-center">
                <input 
                  v-model="formData.estado.habilitado"
                  type="checkbox"
                  id="habilitado"
                  class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
                >
                <label for="habilitado" class="ml-2 block text-sm text-gray-900">
                  Habilitado para Ejercer
                </label>
              </div>
              <div class="flex items-center">
                <input 
                  v-model="formData.estado.compromiso"
                  type="checkbox"
                  id="compromiso"
                  class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
                >
                <label for="compromiso" class="ml-2 block text-sm text-gray-900">
                  En Compromiso
                </label>
              </div>
              <div class="flex items-center">
                <input 
                  v-model="formData.estado.vitalicio"
                  type="checkbox"
                  id="vitalicio"
                  class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
                >
                <label for="vitalicio" class="ml-2 block text-sm text-gray-900">
                  Hermano Vitalicio
                </label>
              </div>
              <div class="flex items-center">
                <input 
                  v-model="formData.estado.fallecido"
                  type="checkbox"
                  id="fallecido"
                  class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
                >
                <label for="fallecido" class="ml-2 block text-sm text-gray-900">
                  Fallecido
                </label>
              </div>
              <div class="flex items-center">
                <input 
                  v-model="formData.estado.incorrecto"
                  type="checkbox"
                  id="incorrecto"
                  class="h-4 w-4 text-blue-600 focus:ring-blue-500 border-gray-300 rounded"
                >
                <label for="incorrecto" class="ml-2 block text-sm text-gray-900">
                  Incorrecto
                </label>
              </div>
            </div>
          </div>
        </div>

        <!-- Categorías y Asignaciones de Hermano -->
        <div class="bg-white shadow rounded-lg p-6">
          <h2 class="text-lg font-medium text-gray-900 mb-4">Categorías y Funciones del Hermano</h2>
          <div v-if="formData.asignaciones && formData.asignaciones.length > 0" class="space-y-4">
            <div v-for="(asignacion, index) in formData.asignaciones" :key="asignacion.id" class="border border-gray-200 rounded p-4">
              <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-1">Categoría</label>
                  <div class="px-3 py-2 bg-gray-50 border border-gray-300 rounded-md text-sm">
                    {{ asignacion.categoria_nombre }}
                    <span v-if="asignacion.es_categoria_base" class="ml-2 inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-blue-100 text-blue-800">
                      Base
                    </span>
                    <span v-if="asignacion.es_especializacion" class="ml-2 inline-flex items-center px-2 py-0.5 rounded text-xs font-medium bg-green-100 text-green-800">
                      Especialización
                    </span>
                  </div>
                </div>
                <div v-if="asignacion.cuadrilla_nombre">
                  <label class="block text-sm font-medium text-gray-700 mb-1">Cuadrilla</label>
                  <div class="px-3 py-2 bg-gray-50 border border-gray-300 rounded-md text-sm">
                    {{ asignacion.cuadrilla_nombre }}
                    <span v-if="asignacion.numero_cuadrilla" class="ml-2 text-gray-500">
                      (#{{ asignacion.numero_cuadrilla }})
                    </span>
                  </div>
                </div>
                <div v-if="asignacion.instrumento_nombre">
                  <label class="block text-sm font-medium text-gray-700 mb-1">Instrumento</label>
                  <div class="px-3 py-2 bg-gray-50 border border-gray-300 rounded-md text-sm">
                    {{ asignacion.instrumento_nombre }}
                    <span v-if="asignacion.tipo_instrumento" class="ml-2 text-gray-500">
                      ({{ asignacion.tipo_instrumento }})
                    </span>
                  </div>
                </div>
                <div v-if="asignacion.rol_especifico">
                  <label class="block text-sm font-medium text-gray-700 mb-1">Rol Específico</label>
                  <div class="px-3 py-2 bg-gray-50 border border-gray-300 rounded-md text-sm">
                    {{ asignacion.rol_especifico }}
                  </div>
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-1">Fecha de Asignación</label>
                  <div class="px-3 py-2 bg-gray-50 border border-gray-300 rounded-md text-sm">
                    {{ new Date(asignacion.fecha_asignacion).toLocaleDateString() }}
                  </div>
                </div>
                <div>
                  <label class="block text-sm font-medium text-gray-700 mb-1">Estado</label>
                  <div class="px-3 py-2 bg-gray-50 border border-gray-300 rounded-md text-sm">
                    <span :class="asignacion.activa ? 'text-green-600' : 'text-red-600'">
                      {{ asignacion.activa ? 'Activa' : 'Inactiva' }}
                    </span>
                  </div>
                </div>
              </div>
              <div v-if="asignacion.observaciones" class="mt-3">
                <label class="block text-sm font-medium text-gray-700 mb-1">Observaciones</label>
                <div class="px-3 py-2 bg-gray-50 border border-gray-300 rounded-md text-sm">
                  {{ asignacion.observaciones }}
                </div>
              </div>
            </div>
          </div>
          <div v-else class="text-center py-8 text-gray-500">
            <p>No hay categorías o funciones asignadas a este hermano.</p>
          </div>
        </div>

        <!-- Familia -->
        <div class="bg-white shadow rounded-lg p-6">
          <div class="flex justify-between items-center mb-4">
            <h2 class="text-lg font-medium text-gray-900">Información Familiar</h2>
            <button 
              type="button" 
              @click="addFamiliar" 
              class="px-3 py-1 bg-blue-600 text-white text-sm rounded hover:bg-blue-700"
            >
              + Agregar Familiar
            </button>
          </div>
          <div v-for="(familiar, index) in formData.familia" :key="index" class="border border-gray-200 rounded p-4 mb-4">
            <div class="flex justify-between items-center mb-2">
              <h4 class="font-medium text-gray-700">Familiar {{ index + 1 }}</h4>
              <button 
                type="button" 
                @click="removeFamiliar(index)" 
                class="text-red-600 hover:text-red-800 text-sm"
              >
                Eliminar
              </button>
            </div>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Nombres</label>
                <input 
                  v-model="familiar.nombres" 
                  type="text" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Apellidos</label>
                <input 
                  v-model="familiar.apellidos" 
                  type="text" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Parentesco</label>
                <select 
                  v-model="familiar.parentesco" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="">Seleccionar</option>
                  <option value="Cónyuge">Cónyuge</option>
                  <option value="Hijo/a">Hijo/a</option>
                  <option value="Padre">Padre</option>
                  <option value="Madre">Madre</option>
                  <option value="Hermano/a">Hermano/a</option>
                  <option value="Otro">Otro</option>
                </select>
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">DNI</label>
                <input 
                  v-model="familiar.dni" 
                  type="text" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Fecha de Nacimiento</label>
                <input 
                  v-model="familiar.fecha_nacimiento" 
                  type="date" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Ocupación</label>
                <input 
                  v-model="familiar.ocupacion" 
                  type="text" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
              </div>
            </div>
          </div>
          <div v-if="formData.familia.length === 0" class="text-gray-500 text-center py-4">
            No hay familiares registrados
          </div>
        </div>

        <!-- Estudios -->
        <div class="bg-white shadow rounded-lg p-6">
          <div class="flex justify-between items-center mb-4">
            <h2 class="text-lg font-medium text-gray-900">Estudios</h2>
            <button 
              type="button" 
              @click="addEstudio" 
              class="px-3 py-1 bg-blue-600 text-white text-sm rounded hover:bg-blue-700"
            >
              + Agregar Estudio
            </button>
          </div>
          <div v-for="(estudio, index) in formData.estudios" :key="index" class="border border-gray-200 rounded p-4 mb-4">
            <div class="flex justify-between items-center mb-2">
              <h4 class="font-medium text-gray-700">Estudio {{ index + 1 }}</h4>
              <button 
                type="button" 
                @click="removeEstudio(index)" 
                class="text-red-600 hover:text-red-800 text-sm"
              >
                Eliminar
              </button>
            </div>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Institución</label>
                <input 
                  v-model="estudio.institucion" 
                  type="text" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Título/Grado</label>
                <input 
                  v-model="estudio.titulo" 
                  type="text" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Año de Inicio</label>
                <input 
                  v-model="estudio.anio_inicio" 
                  type="month" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Año de Fin</label>
                <input 
                  v-model="estudio.anio_fin" 
                  type="month" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
              </div>
              <div class="md:col-span-2">
                <label class="block text-sm font-medium text-gray-700 mb-1">Observaciones</label>
                <textarea 
                  v-model="estudio.observaciones" 
                  rows="2" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                ></textarea>
              </div>
            </div>
          </div>
          <div v-if="formData.estudios.length === 0" class="text-gray-500 text-center py-4">
            No hay estudios registrados
          </div>
        </div>

        <!-- Deportes -->
        <div class="bg-white shadow rounded-lg p-6">
          <div class="flex justify-between items-center mb-4">
            <h2 class="text-lg font-medium text-gray-900">Deportes y Actividades</h2>
            <button 
              type="button" 
              @click="addDeporte" 
              class="px-3 py-1 bg-blue-600 text-white text-sm rounded hover:bg-blue-700"
            >
              + Agregar Deporte
            </button>
          </div>
          <div v-for="(deporte, index) in formData.deportes" :key="index" class="border border-gray-200 rounded p-4 mb-4">
            <div class="flex justify-between items-center mb-2">
              <h4 class="font-medium text-gray-700">Deporte {{ index + 1 }}</h4>
              <button 
                type="button" 
                @click="removeDeporte(index)" 
                class="text-red-600 hover:text-red-800 text-sm"
              >
                Eliminar
              </button>
            </div>
            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Deporte/Actividad</label>
                <input 
                  v-model="deporte.nombre" 
                  type="text" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                />
              </div>
              <div>
                <label class="block text-sm font-medium text-gray-700 mb-1">Nivel</label>
                <select 
                  v-model="deporte.nivel" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                >
                  <option value="">Seleccionar</option>
                  <option value="Principiante">Principiante</option>
                  <option value="Intermedio">Intermedio</option>
                  <option value="Avanzado">Avanzado</option>
                  <option value="Profesional">Profesional</option>
                </select>
              </div>
              <div class="md:col-span-2">
                <label class="block text-sm font-medium text-gray-700 mb-1">Descripción</label>
                <textarea 
                  v-model="deporte.descripcion" 
                  rows="2" 
                  class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500"
                ></textarea>
              </div>
            </div>
          </div>
          <div v-if="formData.deportes.length === 0" class="text-gray-500 text-center py-4">
            No hay deportes registrados
          </div>
        </div>

        <!-- Botones de Acción -->
        <div class="flex justify-end space-x-3">
          <button 
            type="button"
            @click="goBack"
            class="px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500"
          >
            Cancelar
          </button>
          <button 
            type="submit"
            :disabled="isSubmitting"
            class="px-4 py-2 border border-transparent rounded-md shadow-sm text-sm font-medium text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            <svg v-if="isSubmitting" class="animate-spin -ml-1 mr-2 h-4 w-4 text-white" fill="none" viewBox="0 0 24 24">
              <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
              <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
            </svg>
            {{ isSubmitting ? 'Guardando...' : 'Guardar Cambios' }}
          </button>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup lang="ts">
// Middleware de autenticación
definePageMeta({
  middleware: 'auth'
})

// Composables
const route = useRoute()
const router = useRouter()
const { currentColegiado, loading, error, getColegiado, updateColegiado, formatFullName } = useColegiados()

// Estado reactivo
const isSubmitting = ref(false)
const successMessage = ref<string | null>(null)
const localError = ref<string | null>(null)

// Datos del formulario
const formData = ref({
  // Datos de acceso
  email: '',
  username: '',
  // Información personal
  nombres: '',
  apellidos: '',
  dni: '',
  codigo: '',
  sexo: '',
  fecha_nacimiento: '',
  lugar_nacimiento: '',
  region_nacimiento: '',
  provincia_nacimiento: '',
  distrito_nacimiento: '',
  grupo_sanguineo: '',
  estado_civil: '',
  licencia_conducir: '',
  regimen_pension: '',
  telefono: '',
  celular: '',
  // Residencia
  residencia: {
    direccion: '',
    referencia: '',
    region: '',
    provincia: '',
    distrito: ''
  },
  // Trabajo
  trabajo: {
    centro_trabajo: '',
    sector: '',
    cargo: '',
    direccion: '',
    region: '',
    provincia: '',
    distrito: ''
  },
  // Estados del colegiado
  estado: {
    fecha_documento: '',
    ultima_fecha_pago: '',
    codigo: '',
    concepto: '',
    habilitado: false,
    incorrecto: false,
    compromiso: false,
    vitalicio: false,
    fallecido: false
  },
  // Colegiación
  colegiacion: {
    fecha_colegiacion: '',
    codigo_colegiacion: '',
    fecha_colegiatura_regional: '',
    codigo_colegiatura_regional: ''
  },
  // Arrays dinámicos
  familia: [] as any[],
  estudios: [] as any[],
  deportes: [] as any[],
  // Estados simples para compatibilidad
  activo: false
})

// Cargar datos del colegiado
onMounted(async () => {
  const id = route.params.id
  if (id && typeof id === 'string') {
    await getColegiado(id)
    if (currentColegiado.value) {
      populateForm()
    }
  }
})

// Poblar formulario con datos existentes
const populateForm = () => {
  if (!currentColegiado.value) return
  
  const colegiado = currentColegiado.value
  
  // Datos de acceso
  formData.value.email = colegiado.auth.email
  formData.value.username = colegiado.auth.username
  
  // Información personal
  formData.value.nombres = colegiado.data.nombres ?? ''
  formData.value.apellidos = colegiado.data.apellidos ?? ''
  formData.value.dni = colegiado.data.dni ?? ''
  formData.value.codigo = colegiado.data.codigo ?? ''
  formData.value.sexo = colegiado.data.sexo ?? ''
  formData.value.fecha_nacimiento = colegiado.data.fecha_nacimiento ? 
    new Date(colegiado.data.fecha_nacimiento).toISOString().split('T')[0] : ''
  formData.value.lugar_nacimiento = colegiado.data.lugar_nacimiento ?? ''
  formData.value.region_nacimiento = colegiado.data.region_nacimiento ?? ''
  formData.value.provincia_nacimiento = colegiado.data.provincia_nacimiento ?? ''
  formData.value.distrito_nacimiento = colegiado.data.distrito_nacimiento ?? ''
  formData.value.grupo_sanguineo = colegiado.data.grupo_sanguineo ?? ''
  formData.value.estado_civil = colegiado.data.estado_civil ?? ''
  formData.value.licencia_conducir = colegiado.data.licencia_conducir ?? ''
  formData.value.regimen_pension = colegiado.data.regimen_pension ?? ''
  formData.value.telefono = colegiado.data.telefono ?? ''
  formData.value.celular = colegiado.data.celular ?? ''
  
  // Residencia
  if (colegiado.residencia) {
    formData.value.residencia.direccion = colegiado.residencia.direccion ?? ''
    formData.value.residencia.referencia = colegiado.residencia.referencia ?? ''
    formData.value.residencia.region = colegiado.residencia.region ?? ''
    formData.value.residencia.provincia = colegiado.residencia.provincia ?? ''
    formData.value.residencia.distrito = colegiado.residencia.distrito ?? ''
  }
  
  // Trabajo
  if (colegiado.trabajo) {
    formData.value.trabajo.centro_trabajo = colegiado.trabajo.centro_trabajo ?? ''
    formData.value.trabajo.sector = colegiado.trabajo.sector ?? ''
    formData.value.trabajo.cargo = colegiado.trabajo.cargo ?? ''
    formData.value.trabajo.direccion = colegiado.trabajo.direccion ?? ''
    formData.value.trabajo.region = colegiado.trabajo.region ?? ''
    formData.value.trabajo.provincia = colegiado.trabajo.provincia ?? ''
    formData.value.trabajo.distrito = colegiado.trabajo.distrito ?? ''
  }
  
  // Estados del colegiado
  formData.value.activo = colegiado.auth.active
  if (colegiado.estado) {
    formData.value.estado.fecha_documento = colegiado.estado.fecha_documento ? 
      new Date(colegiado.estado.fecha_documento).toISOString().split('T')[0] : ''
    formData.value.estado.ultima_fecha_pago = colegiado.estado.ultima_fecha_pago ? 
      new Date(colegiado.estado.ultima_fecha_pago).toISOString().split('T')[0] : ''
    formData.value.estado.codigo = colegiado.estado.codigo ?? ''
    formData.value.estado.concepto = colegiado.estado.concepto ?? ''
    formData.value.estado.habilitado = colegiado.estado.estado || false
    formData.value.estado.incorrecto = colegiado.estado.incorrecto || false
    formData.value.estado.compromiso = colegiado.estado.compromiso || false
    formData.value.estado.vitalicio = colegiado.estado.vitalicio || false
    formData.value.estado.fallecido = colegiado.estado.fallecido || false
  }
  
  // Colegiación
  if (colegiado.colegiacion) {
    formData.value.colegiacion.fecha_colegiacion = colegiado.colegiacion.fecha_colegiacion ? 
      new Date(colegiado.colegiacion.fecha_colegiacion).toISOString().split('T')[0] : ''
    formData.value.colegiacion.codigo_colegiacion = colegiado.colegiacion.codigo_colegiacion || ''
    formData.value.colegiacion.fecha_colegiatura_regional = colegiado.colegiacion.fecha_colegiatura_regional ? 
      new Date(colegiado.colegiacion.fecha_colegiatura_regional).toISOString().split('T')[0] : ''
    formData.value.colegiacion.codigo_colegiatura_regional = colegiado.colegiacion.codigo_colegiatura_regional || ''
  }
  
  // Arrays dinámicos
  formData.value.familia = colegiado.familia ? [...colegiado.familia] : []
  formData.value.estudios = colegiado.estudios ? [...colegiado.estudios] : []
  formData.value.deportes = colegiado.deportes ? [...colegiado.deportes] : []
}

// Manejar envío del formulario
const handleSubmit = async () => {
  if (isSubmitting.value) return
  
  const id = route.params.id
  if (!id || typeof id !== 'string') {
    localError.value = 'ID de colegiado inválido'
    return
  }
  
  isSubmitting.value = true
  successMessage.value = null
  
  try {
    await updateColegiado(id, formData.value)
    
    successMessage.value = 'Colegiado actualizado exitosamente'
    setTimeout(() => {
      router.push('/hermanos')
    }, 1500)
  } catch (err) {
    console.error('Error al actualizar colegiado:', err)
  } finally {
    isSubmitting.value = false
  }
}

// Funciones para manejar arrays dinámicos
const addFamiliar = () => {
  formData.value.familia.push({
    nombres: '',
    apellidos: '',
    parentesco: '',
    dni: '',
    fecha_nacimiento: '',
    ocupacion: ''
  })
}

const removeFamiliar = (index: number) => {
  formData.value.familia.splice(index, 1)
}

const addEstudio = () => {
  formData.value.estudios.push({
    institucion: '',
    titulo: '',
    anio_inicio: null,
    anio_fin: null,
    observaciones: ''
  })
}

const removeEstudio = (index: number) => {
  formData.value.estudios.splice(index, 1)
}

const addDeporte = () => {
  formData.value.deportes.push({
    nombre: '',
    nivel: '',
    descripcion: ''
  })
}

const removeDeporte = (index: number) => {
  formData.value.deportes.splice(index, 1)
}

// Función para volver
const goBack = () => {
  const searchParam = route.query.search as string
  if (searchParam) {
    router.push(`/hermanos?search=${encodeURIComponent(searchParam)}`)
  } else {
    router.push('/hermanos')
  }
}
</script>