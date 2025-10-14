<template>
  <div class="min-h-screen bg-gray-50">
<!-- Header que se adapta al scroll -->
<div class="sticky top-0 bg-white z-50 border-b border-gray-200 transition-all duration-200"
     :class="{'py-2 shadow-sm': isScrolled, 'py-4': !isScrolled}">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    <div class="flex items-center justify-between">
      
      <button 
        @click="goBack"
        class="inline-flex items-center px-3 py-1.5 border border-gray-300 text-sm rounded-lg text-gray-600 hover:bg-gray-50 transition-colors flex-shrink-0"
      >
        <svg class="mr-1 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
        </svg>
        Volver
      </button>

      <div class="text-center flex-1 mx-4 min-w-0">
        <h1 class="font-semibold text-gray-900 transition-all duration-200"
            :class="{'text-base': isScrolled, 'text-lg': !isScrolled}">
          Editar Hermano
        </h1>
        <p v-if="currentColegiado && !isScrolled" 
           class="text-xs text-gray-500 truncate max-w-xs mx-auto mt-0.5">
          {{ formatFullName(currentColegiado) }}
        </p>
      </div>

      <div class="flex-shrink-0 transition-all duration-200"
           :class="{'h-8 w-8': isScrolled, 'h-10 w-10': !isScrolled}">
        <img 
          v-if="fotoUrl" 
          :src="fotoUrl" 
          alt="Foto" 
          class="rounded-full object-cover border w-full h-full" 
        />
        <div v-else class="rounded-full bg-gray-200 flex items-center justify-center text-gray-500 border w-full h-full text-xs">
          ?
        </div>
      </div>

      <!-- QR del colegiado (generado por DNI) -->
      <div class="ml-4 flex items-center">
        <div v-if="qrDataUrl">
          <img :src="qrDataUrl" alt="QR" class="h-10 w-10 object-cover border rounded" />
        </div>
        <button v-else @click="generateQR" class="ml-2 px-2 py-1 bg-gray-100 text-sm rounded border">Generar QR</button>
        <button v-if="qrDataUrl" @click="downloadQR" class="ml-2 px-2 py-1 bg-blue-600 text-white text-sm rounded">Descargar QR</button>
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
        <div class="md:col-span-2 space-y-4 p-4 border rounded-md bg-purple-50">
              <label class="block text-sm font-medium text-gray-700">
                Código de Hermano (Auto-generado)
              </label>
              <div class="flex items-center space-x-2">
                <div class="flex-1">
                  <div class="flex items-center space-x-2">
                    <select v-model="formData.codigo_prefijo" 
                      :disabled="!showNewPrefijo"
                      class="text-center mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
                      :class="{ 'bg-gray-100 cursor-not-allowed': !showNewPrefijo }">
                      <option v-for="p in prefijos" :key="p.id" :value="p.valor">{{ p.valor }}</option>
                    </select>
                    <button type="button" 
                    class="ml-2 text-sm text-purple-600 hover:underline" 
                    @click="toggleSelectPrefijo">
                    {{ showNewPrefijo ? 'Guardar' : 'Editar' }}
                  </button>
                  </div>

                </div>
                <span class="text-2xl font-bold text-gray-500">-</span>
                <div class="flex-none">
                  <input type="text" :value="formData.dni.length === 8 ? formData.dni : 'XXXXXXXX'" disabled class="mt-1 block w-28 text-center px-3 py-2 border border-gray-300 rounded-md shadow-sm bg-gray-100 sm:text-sm"/>
                </div>
                <span class="text-2xl font-bold text-gray-500">-</span>
                <div class="flex-1">
                  <div class="flex items-center space-x-2">
                    <select v-model="formData.codigo_sufijo" 
                      :disabled="!showNewPrefijo"
                      class="text-center mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
                      :class="{ 'bg-gray-100 cursor-not-allowed': !showNewPrefijo }">
                      <option v-for="s in sufijos" :key="s.id" :value="s.valor">{{ s.valor }}</option>
                    </select>
                    <button type="button" 
                    class="ml-2 text-sm text-purple-600 hover:underline" 
                    @click="toggleSelectSufijo">{{ showNewSufijo ? 'Guardar' : 'Editar' }}</button>
                  </div>

              
                </div>
              </div>
              <p class="text-sm font-semibold text-purple-700 mt-1">
                Código Final: <span class="font-bold">{{ codigoHermano }}</span>
              </p>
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
            <!-- Nuevo: Email -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Email</label>
              <input v-model="formData.email" type="email" class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500" />
            </div>
            <!-- Nuevo: Categoría y Cuadrilla -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Categoría</label>
              <select v-model="formData.categoria" class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500">
                <option value="">Seleccionar</option>
                <option value="Aspirante">Aspirante</option>
                <option value="Hermano Activo">Hermano Activo</option>
                <option value="Cuadrilla">Cuadrilla</option>
              </select>
            </div>
            <div v-if="formData.categoria === 'Cuadrilla'">
              <label class="block text-sm font-medium text-gray-700 mb-2">Cuadrilla específica</label>
              <select v-model="formData.cuadrilla_id" class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-blue-500 focus:border-blue-500">
                <option value="">Seleccionar</option>
                <!-- placeholder: opciones deben venir del backend (composable o API) -->
                <option v-for="c in cuadrillas" :key="c.id" :value="c.id">{{ c.nombre }}</option>
              </select>
            </div>
            <!-- Fecha de registro (solo mostrar) -->
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Fecha de registro</label>
              <input type="date" :value="formData.fecha_registro" disabled class="w-full px-3 py-2 border border-gray-300 rounded-md bg-gray-100" />
            </div>
          </div>
        </div>

        <!-- Información Religiosa -->
        <div class="bg-white shadow rounded-lg p-6">
          <h2 class="text-lg font-medium text-gray-900 mb-4">Información Religiosa</h2>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">¿Participa en alguna parroquia?</label>
              <div class="flex items-center space-x-4">
                <label class="inline-flex items-center"><input type="radio" v-model="formData.parroquia_participa" :value="true" /> <span class="ml-2">Sí</span></label>
                <label class="inline-flex items-center"><input type="radio" v-model="formData.parroquia_participa" :value="false" /> <span class="ml-2">No</span></label>
              </div>
            </div>
            <div v-if="formData.parroquia_participa">
              <label class="block text-sm font-medium text-gray-700 mb-2">Nombre de parroquia</label>
              <input v-model="formData.parroquia_nombre" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">¿Miembro de comunidad católica?</label>
              <div class="flex items-center space-x-4">
                <label class="inline-flex items-center"><input type="radio" v-model="formData.miembro_comunidad" :value="true" /> <span class="ml-2">Sí</span></label>
                <label class="inline-flex items-center"><input type="radio" v-model="formData.miembro_comunidad" :value="false" /> <span class="ml-2">No</span></label>
              </div>
            </div>
            <div v-if="formData.miembro_comunidad">
              <label class="block text-sm font-medium text-gray-700 mb-2">Nombre de comunidad</label>
              <input v-model="formData.comunidad_nombre" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">¿Pertenece a otra hermandad?</label>
              <div class="flex items-center space-x-4">
                <label class="inline-flex items-center"><input type="radio" v-model="formData.otra_hermandad" :value="true" /> <span class="ml-2">Sí</span></label>
                <label class="inline-flex items-center"><input type="radio" v-model="formData.otra_hermandad" :value="false" /> <span class="ml-2">No</span></label>
              </div>
            </div>
            <div v-if="formData.otra_hermandad">
              <label class="block text-sm font-medium text-gray-700 mb-2">Nombre y rol en otra hermandad</label>
              <input v-model="formData.otra_hermandad_detalle" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Sacramentos recibidos</label>
              <div class="space-y-2">
                <label class="inline-flex items-center"><input type="checkbox" v-model="formData.sacramentos" value="Bautismo" /> <span class="ml-2">Bautismo</span></label>
                <label class="inline-flex items-center"><input type="checkbox" v-model="formData.sacramentos" value="Confirmacion" /> <span class="ml-2">Confirmación</span></label>
                <label class="inline-flex items-center"><input type="checkbox" v-model="formData.sacramentos" value="Eucaristia" /> <span class="ml-2">Eucaristía</span></label>
              </div>
            </div>
            <div v-if="formData.sacramentos.includes('Confirmacion')">
              <label class="block text-sm font-medium text-gray-700 mb-2">Fecha de Confirmación</label>
              <input v-model="formData.confirmacion_fecha" type="date" class="w-full px-3 py-2 border border-gray-300 rounded-md" />
            </div>
          </div>
        </div>

          <!-- Sacramentos (documentos) -->
          <div class="bg-white shadow rounded-lg p-6">
            <h2 class="text-lg font-medium text-gray-900 mb-4">Sacramentos</h2>
            <p class="text-sm text-gray-600 mb-4">Sube los certificados sacramentales. Los que ya estén cargados aparecerán con un check.</p>

            <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
              <template v-for="tipo in sacramentosTipos" :key="tipo">
                <div class="flex items-center justify-between p-3 border rounded-md">
                  <div class="flex items-center space-x-3">
                    <div>
                      <h4 class="text-sm font-medium">{{ getSacramentoLabel(tipo) }}</h4>
                      <p class="text-xs text-gray-500">{{ documentosExistentes[tipo]?.nombre_archivo || 'No cargado' }}</p>
                    </div>
                  </div>
                  <div class="flex items-center space-x-3">
                    <svg v-if="documentosExistentes[tipo]" class="h-5 w-5 text-green-500" fill="currentColor" viewBox="0 0 20 20">
                      <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                    </svg>
                    <div v-else>
                      <DocumentUploader v-model="uploadFiles" :tipo="tipo" :label="getSacramentoLabel(tipo)" />
                    </div>
                    <div>
                      <button v-if="!documentosExistentes[tipo] && uploadFiles[tipo]" @click="uploadDocumento(tipo)" type="button" class="px-3 py-1 bg-blue-600 text-white rounded text-sm">Subir</button>
                      <a v-if="documentosExistentes[tipo]" :href="documentosExistentes[tipo].ruta_archivo" target="_blank" class="text-sm text-blue-600 hover:underline">Ver</a>
                    </div>
                  </div>
                </div>
              </template>
            </div>
          </div>

          <!-- Disponibilidad y Participación -->
        <div class="bg-white shadow rounded-lg p-6">
          <h2 class="text-lg font-medium text-gray-900 mb-4">Disponibilidad y Participación</h2>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Regularidad de participación</label>
              <select v-model="formData.regularidad_participacion" class="w-full px-3 py-2 border border-gray-300 rounded-md">
                <option value="">Seleccionar</option>
                <option value="Frecuente">Frecuente</option>
                <option value="Ocasional">Ocasional</option>
                <option value="Raro">Raro</option>
              </select>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Actividades de interés</label>
              <div class="space-y-2">
                <label class="inline-flex items-center"><input type="checkbox" v-model="formData.actividades_interes" value="Procesion" /> <span class="ml-2">Procesión</span></label>
                <label class="inline-flex items-center"><input type="checkbox" v-model="formData.actividades_interes" value="Misa" /> <span class="ml-2">Misa</span></label>
                <label class="inline-flex items-center"><input type="checkbox" v-model="formData.actividades_interes" value="Voluntariado" /> <span class="ml-2">Voluntariado</span></label>
              </div>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Restricciones de participación</label>
              <div class="space-y-2">
                <label class="inline-flex items-center"><input type="checkbox" v-model="formData.restricciones_participacion" value="Lesion" /> <span class="ml-2">Lesión</span></label>
                <label class="inline-flex items-center"><input type="checkbox" v-model="formData.restricciones_participacion" value="Enfermedad" /> <span class="ml-2">Enfermedad</span></label>
              </div>
            </div>
            <div v-if="formData.restricciones_participacion.length">
              <label class="block text-sm font-medium text-gray-700 mb-2">Especificar otras restricciones</label>
              <textarea v-model="formData.restricciones_detalle" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-md"></textarea>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Fecha de ingreso a cuadrilla</label>
              <input v-model="formData.fecha_ingreso_cuadrilla" type="date" class="w-full px-3 py-2 border border-gray-300 rounded-md" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Cargo actual</label>
              <input v-model="formData.cargo_actual" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md" />
            </div>
          </div>
        </div>

        <!-- Información Adicional y Médica -->
        <div class="bg-white shadow rounded-lg p-6">
          <h2 class="text-lg font-medium text-gray-900 mb-4">Información Adicional y Médica</h2>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Tipo de sangre</label>
              <select v-model="formData.grupo_sanguineo" class="w-full px-3 py-2 border border-gray-300 rounded-md">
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
              <label class="block text-sm font-medium text-gray-700 mb-2">¿Donación de órganos?</label>
              <div class="flex items-center space-x-4">
                <label class="inline-flex items-center"><input type="radio" v-model="formData.donante_organos" :value="true" /> <span class="ml-2">Sí</span></label>
                <label class="inline-flex items-center"><input type="radio" v-model="formData.donante_organos" :value="false" /> <span class="ml-2">No</span></label>
              </div>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Alergias a medicamentos</label>
              <div class="flex items-center space-x-4">
                <label class="inline-flex items-center"><input type="radio" v-model="formData.alergias" :value="true" /> <span class="ml-2">Sí</span></label>
                <label class="inline-flex items-center"><input type="radio" v-model="formData.alergias" :value="false" /> <span class="ml-2">No</span></label>
              </div>
            </div>
            <div v-if="formData.alergias">
              <label class="block text-sm font-medium text-gray-700 mb-2">Especificar alergias</label>
              <textarea v-model="formData.alergias_detalle" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-md"></textarea>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Enfermedades crónicas</label>
              <textarea v-model="formData.enfermedades_cronicas" rows="2" class="w-full px-3 py-2 border border-gray-300 rounded-md"></textarea>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Contacto de emergencia (nombre)</label>
              <input v-model="formData.emergencia_nombre" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Teléfono de emergencia</label>
              <input v-model="formData.emergencia_telefono" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Parentesco</label>
              <input v-model="formData.emergencia_parentesco" type="text" class="w-full px-3 py-2 border border-gray-300 rounded-md" />
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Antecedentes penales</label>
              <div class="flex items-center space-x-4">
                <label class="inline-flex items-center"><input type="radio" v-model="formData.antecedentes_penales" :value="true" /> <span class="ml-2">Sí</span></label>
                <label class="inline-flex items-center"><input type="radio" v-model="formData.antecedentes_penales" :value="false" /> <span class="ml-2">No</span></label>
              </div>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Obligaciones alimentarias</label>
              <div class="flex items-center space-x-4">
                <label class="inline-flex items-center"><input type="radio" v-model="formData.obligaciones_alimentarias" :value="true" /> <span class="ml-2">Sí</span></label>
                <label class="inline-flex items-center"><input type="radio" v-model="formData.obligaciones_alimentarias" :value="false" /> <span class="ml-2">No</span></label>
              </div>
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

        <!-- Antecedentes (documentos) -->
        <div class="bg-white shadow rounded-lg p-6">
          <h2 class="text-lg font-medium text-gray-900 mb-4">Antecedentes</h2>
          <p class="text-sm text-gray-600 mb-4">Sube los documentos de antecedentes. Los que ya estén cargados aparecerán con un check.</p>

          <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            <template v-for="tipo in antecedentesTipos" :key="tipo">
              <div class="flex items-center justify-between p-3 border rounded-md">
                <div class="flex items-center space-x-3">
                  <div>
                    <h4 class="text-sm font-medium">{{ getDocumentLabel(tipo) }}</h4>
                    <p class="text-xs text-gray-500">{{ documentosExistentes[tipo]?.nombre_archivo || 'No cargado' }}</p>
                  </div>
                </div>
                <div class="flex items-center space-x-3">
                  <svg v-if="documentosExistentes[tipo]" class="h-5 w-5 text-green-500" fill="currentColor" viewBox="0 0 20 20">
                    <path fill-rule="evenodd" d="M16.707 5.293a1 1 0 010 1.414l-8 8a1 1 0 01-1.414 0l-4-4a1 1 0 011.414-1.414L8 12.586l7.293-7.293a1 1 0 011.414 0z" clip-rule="evenodd" />
                  </svg>
                  <div v-else>
                    <DocumentUploader v-model="uploadFiles" :tipo="tipo" :label="getDocumentLabel(tipo)" />
                  </div>
                  <div>
                    <button v-if="!documentosExistentes[tipo] && uploadFiles[tipo]" @click="uploadDocumento(tipo)" type="button" class="px-3 py-1 bg-blue-600 text-white rounded text-sm">Subir</button>
                    <a v-if="documentosExistentes[tipo]" :href="documentosExistentes[tipo].ruta_archivo" target="_blank" class="text-sm text-blue-600 hover:underline">Ver</a>
                  </div>
                </div>
              </div>
            </template>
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
            :disabled="isSubmitting || codigoConflict"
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
const { currentColegiado, loading, error, getColegiado, updateColegiado, formatFullName, searchColegiados } = useColegiados()
import QRCode from 'qrcode'
import DocumentUploader from '../../components/DocumentUploader.vue'

// Estado reactivo
const isSubmitting = ref(false)
const successMessage = ref<string | null>(null)
const localError = ref<string | null>(null)

// Correlativos (prefijos/sufijos) - similar to crear.vue
const correlativos = ref<Array<{ id: string; valor: string; tipo: string }>>([])
const showNewPrefijo = ref(false)
const showNewSufijo = ref(false)
const newPrefijoValue = ref('')
const newSufijoValue = ref('')
const creatingPrefijo = ref(false)
const creatingSufijo = ref(false)

const prefijos = computed(() => correlativos.value.filter(c => c.tipo === 'prefijo'))
const sufijos = computed(() => correlativos.value.filter(c => c.tipo === 'sufijo'))

// cuadrillas loaded from backend (numbers or objects depending on component usage)
const cuadrillas = ref<any[]>([])
const isLoadingCuadrillas = ref(false)

const loadCuadrillas = async (categoriaId?: string) => {
  isLoadingCuadrillas.value = true
  try {
    if (categoriaId) {
      const res = await $fetch(`/api/hermanos/categorias/cuadrillas?categoria_id=${encodeURIComponent(categoriaId)}`) as any
      if (res && res.success && Array.isArray(res.data)) {
        // map from DB rows to numbers if numero_cuadrilla present
        const nums = res.data.map((r: any) => Number(r.numero_cuadrilla)).filter((n: number) => !Number.isNaN(n))
        if (nums.length > 0) {
          cuadrillas.value = nums
          return
        }
        // otherwise keep full rows
        cuadrillas.value = res.data
        return
      }
    }
    // fallback 1..37
    cuadrillas.value = Array.from({ length: 37 }, (_, i) => i + 1)
  } catch (err) {
    console.error('Error cargando cuadrillas desde BD', err)
    cuadrillas.value = Array.from({ length: 37 }, (_, i) => i + 1)
  } finally {
    isLoadingCuadrillas.value = false
  }
}

// Estado local para edición del código (prefijo/sufijo)
const isEditingCodigo = ref(false)
const originalCodigoPrefijo = ref('')
const originalCodigoSufijo = ref('')
const codigoConflict = ref(false)
const codigoConflictMessage = ref('')


const isScrolled = ref(false)

const handleScroll = () => {
  isScrolled.value = window.scrollY > 10
}

onMounted(() => {
  window.addEventListener('scroll', handleScroll)
})

onUnmounted(() => {
  window.removeEventListener('scroll', handleScroll)
})

// Flag para evitar mutaciones reactivas después del desmontaje
const isAlive = ref(true)
onUnmounted(() => {
  isAlive.value = false
})

const toggleSelectPrefijo = () => {
  showNewPrefijo.value = !showNewPrefijo.value
}

const toggleSelectSufijo = () => {
  showNewSufijo.value = !showNewSufijo.value
}

// Datos del formulario (declarados antes de funciones que los usan)
const formData = ref({
  // Código prefijo/sufijo (correlativos)
  codigo_prefijo: '',
  codigo_sufijo: '',
  // Asignaciones / categorías del hermano
  asignaciones: [] as any[],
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
  // Nuevos campos solicitados
  categoria: '',
  cuadrilla_id: '',
  fecha_registro: '',
  // Informacion religiosa
  parroquia_participa: false,
  parroquia_nombre: '',
  miembro_comunidad: false,
  comunidad_nombre: '',
  otra_hermandad: false,
  otra_hermandad_detalle: '',
  sacramentos: [] as string[],
  confirmacion_fecha: '',
  // Disponibilidad y participacion
  regularidad_participacion: '',
  actividades_interes: [] as string[],
  restricciones_participacion: [] as string[],
  restricciones_detalle: '',
  fecha_ingreso_cuadrilla: '',
  cargo_actual: '',
  // Medica
  alergias: false,
  alergias_detalle: '',
  enfermedades_cronicas: '',
  donante_organos: false,
  emergencia_nombre: '',
  emergencia_telefono: '',
  emergencia_parentesco: '',
  antecedentes_penales: false,
  obligaciones_alimentarias: false,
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

// --- Antecedentes (documentos) ---
const antecedentesTipos = ['antecedentes_penales', 'antecedentes_judiciales', 'antecedentes_policiales']
const documentosExistentes = ref<Record<string, any>>({})
const uploadFiles = ref<Record<string, File | null>>({})

// Sacramentos (reusar la misma estructura de documentos)
const sacramentosTipos = ['bautismo', 'confirmacion', 'eucaristia']

const getSacramentoLabel = (k: string) => {
  const labels: Record<string, string> = {
    bautismo: 'Certificado de Bautismo',
    confirmacion: 'Certificado de Confirmación',
    eucaristia: 'Certificado de Primera Comunión / Eucaristía'
  }
  return labels[k] || k
}

const getDocumentLabel = (k: string) => {
  const labels: Record<string, string> = {
    antecedentes_penales: 'Antecedente Penal',
    antecedentes_judiciales: 'Antecedente Judicial',
    antecedentes_policiales: 'Antecedente Policial'
  }
  return labels[k] || k
}

const loadDocumentosExistentes = async () => {
  try {
    const id = route.params.id as string
    if (!id) return
    const res = await $fetch(`/api/colegiados/${encodeURIComponent(id)}/documentos`) as any
    if (res && res.success) {
      documentosExistentes.value = res.data || {}
    }
  } catch (err) {
    console.warn('Error cargando documentos existentes', err)
  }
}

const uploadDocumento = async (tipo: string) => {
  try {
    const id = route.params.id as string
    if (!id) return
    const file = uploadFiles.value[tipo]
    if (!file) return

    const fd = new FormData()
    // Compatibilidad: enviar con clave documento_{tipo}
    fd.append(`documento_${tipo}`, file, file.name)

    const res = await $fetch(`/api/colegiados/${encodeURIComponent(id)}/documentos`, {
      method: 'POST',
      body: fd
    }) as any

    if (res && res.success) {
      // refrescar la lista desde el servidor
      await loadDocumentosExistentes()
      // limpiar el file en el uploader para que el UI actualice
      uploadFiles.value[tipo] = null
    } else {
      console.warn('Upload failed', res)
    }
  } catch (err) {
    console.error('Error subiendo documento', err)
  }
}

const createCorrelativo = async (tipo: 'prefijo' | 'sufijo') => {
  if (tipo === 'prefijo') {
    if (!newPrefijoValue.value || !newPrefijoValue.value.trim()) return
    creatingPrefijo.value = true
    try {
      const valor = newPrefijoValue.value.trim()
      const res = await $fetch('/api/config/correlativos', {
        method: 'POST',
        body: { valor, tipo }
      }) as any
      if (res && res.success) {
        correlativos.value.push(res.data)
        formData.value.codigo_prefijo = valor
        newPrefijoValue.value = ''
        showNewPrefijo.value = false
      } else {
        console.warn('No se pudo crear correlativo prefijo:', res)
      }
    } catch (err) {
      console.error('Error creando correlativo prefijo:', err)
    } finally {
      creatingPrefijo.value = false
    }
  } else {
    if (!newSufijoValue.value || !newSufijoValue.value.trim()) return
    creatingSufijo.value = true
    try {
      const valor = newSufijoValue.value.trim()
      const res = await $fetch('/api/config/correlativos', {
        method: 'POST',
        body: { valor, tipo }
      }) as any
      if (res && res.success) {
        correlativos.value.push(res.data)
        formData.value.codigo_sufijo = valor
        newSufijoValue.value = ''
        showNewSufijo.value = false
      } else {
        console.warn('No se pudo crear correlativo sufijo:', res)
      }
    } catch (err) {
      console.error('Error creando correlativo sufijo:', err)
    } finally {
      creatingSufijo.value = false
    }
  }
}

// Cargar correlativos desde backend al montar el componente
const loadCorrelativos = async () => {
  try {
    try {
      const resCorrelativos = await $fetch('/api/config/correlativos') as any
      if (resCorrelativos && resCorrelativos.success) {
        correlativos.value = resCorrelativos.data
      } else {
        correlativos.value = [
          { id: '1', valor: 'HSM', tipo: 'prefijo' },
          { id: '2', valor: 'A', tipo: 'sufijo' },
          { id: '3', valor: 'B', tipo: 'sufijo' }
        ]
      }
    } catch (err) {
      console.warn('No se pudo cargar /api/config/correlativos, usando fallback local:', err)
      correlativos.value = [
        { id: '1', valor: 'HSM', tipo: 'prefijo' },
        { id: '2', valor: 'A', tipo: 'sufijo' },
        { id: '3', valor: 'B', tipo: 'sufijo' }
      ]
    }

    // Seleccionar valores por defecto si existen
    if (correlativos.value.find(c => c.valor === 'HSM' && c.tipo === 'prefijo')) {
      formData.value.codigo_prefijo = 'HSM'
    }
    if (correlativos.value.find(c => c.valor === 'A' && c.tipo === 'sufijo')) {
      formData.value.codigo_sufijo = 'A'
    }
  } catch (e) {
    console.error('Error cargando correlativos:', e)
  }
}

// Construir código con prefijo - dni - sufijo
const buildCodigoFromFields = () => {
  const pref = (formData.value as any).codigo_prefijo || ''
  const dni = formData.value.dni || ''
  const suf = (formData.value as any).codigo_sufijo || ''
  if (pref && dni && dni.length === 8 && suf) return `${pref}-${dni}-${suf}`
  return ''
}

// Verificar conflicto de código (busca existencias que coincidan con el código generado)
const checkCodigoConflict = async () => {
  codigoConflict.value = false
  codigoConflictMessage.value = ''
  const code = buildCodigoFromFields()
  if (!code) return
  try {
    // searchColegiados may search by code; use it to detect collisions
    const results = await searchColegiados(code, 5)
    // Si el componente fue desmontado mientras esperábamos, evitar mutaciones
    if (!isAlive.value) return
    if (results && results.length > 0) {
      for (const r of results) {
        if (!isAlive.value) return
        // soportar varias formas: r.codigo o r.data?.codigo
        const existingCode = (r as any).codigo || (r as any).data?.codigo || ''
        const existingId = (r as any).id || (r as any).auth?.id || (r as any).data?.id || null
        if (existingCode === code) {
          // Si coincide y no es el mismo colegiado actual -> conflicto
          const currentId = (currentColegiado.value as any)?.auth?.id || (currentColegiado.value as any)?.data?.id || (currentColegiado.value as any)?.id || null
          if (existingId && currentId && String(existingId) !== String(currentId)) {
            codigoConflict.value = true
            codigoConflictMessage.value = `El código ${code} ya está en uso por otro colegiado (ID ${existingId}). Elija otro prefijo/sufijo.`
            return
          }
        }
      }
    }
  } catch (e) {
    // no bloquear por error en la comprobación, solo mostrar aviso
    console.warn('Error comprobando conflicto de código', e)
  }
}

// Vigilar cambios para comprobar conflictos cuando se esté editando
watch(() => [formData.value.codigo_prefijo, formData.value.codigo_sufijo, formData.value.dni], () => {
  if (isEditingCodigo.value) {
    checkCodigoConflict()
  }
})

// Iniciar edición del código (prefijo/sufijo)
const startEditCodigo = () => {
  isEditingCodigo.value = true
  originalCodigoPrefijo.value = formData.value.codigo_prefijo
  originalCodigoSufijo.value = formData.value.codigo_sufijo
  // ensure correlativos list contains current values
  if (formData.value.codigo_prefijo && !correlativos.value.find(c => c.valor === formData.value.codigo_prefijo)) {
    correlativos.value.push({ id: String(Date.now()), valor: formData.value.codigo_prefijo, tipo: 'prefijo' })
  }
  if (formData.value.codigo_sufijo && !correlativos.value.find(c => c.valor === formData.value.codigo_sufijo)) {
    correlativos.value.push({ id: String(Date.now()), valor: formData.value.codigo_sufijo, tipo: 'sufijo' })
  }
}

// Cancelar edición y restaurar valores previos
const cancelEditCodigo = () => {
  isEditingCodigo.value = false
  formData.value.codigo_prefijo = originalCodigoPrefijo.value
  formData.value.codigo_sufijo = originalCodigoSufijo.value
  codigoConflict.value = false
  codigoConflictMessage.value = ''
}

// Computed codigo display (same behavior as crear.vue)
const codigoHermano = computed(() => {
  const codigo_prefijo = (formData.value as any).codigo_prefijo
  const dni = formData.value.dni || ''
  const codigo_sufijo = (formData.value as any).codigo_sufijo
  if (codigo_prefijo && dni.length === 8 && codigo_sufijo) {
    return `${codigo_prefijo}-${dni}-${codigo_sufijo}`
  }
  return 'HSM-XXXXXXXX-A (Pendiente)'
})

// Foto URL computed (defensivo)
const fotoUrl = computed(() => {
  if (!currentColegiado.value) return ''
  const data: any = currentColegiado.value.data || {}
  // Prefer pic_user (DB column). Normalize to a leading slash when needed so
  // paths like 'uploads/...' still resolve in the browser as '/uploads/...'.
  let url = data.pic_user || data.foto_url || data.foto || data.fotoPerfil?.url || ''
  if (url && !url.startsWith('http') && !url.startsWith('/')) {
    url = '/' + url
  }
  return url
})

// QR generation (based on DNI)
const qrDataUrl = ref<string | null>(null)
const generateQR = async () => {
  try {
    // use the colegiado dni when available, fallback to codigo
    const dni = (currentColegiado.value?.data?.dni) || formData.value.dni || ''
    if (!dni) {
      localError.value = 'DNI no disponible para generar QR'
      return
    }
    // generar data URL del QR
    qrDataUrl.value = await QRCode.toDataURL(String(dni), { margin: 1, width: 200 })
  } catch (err) {
    console.error('Error generando QR:', err)
    localError.value = 'Error generando QR'
  }
}

const downloadQR = () => {
  if (!qrDataUrl.value) return
  const a = document.createElement('a')
  a.href = qrDataUrl.value
  const id = (currentColegiado.value?.data?.dni) || formData.value.dni || 'colegiado'
  a.download = `qr_${id}.png`
  document.body.appendChild(a)
  a.click()
  a.remove()
}


// Cargar datos del colegiado
onMounted(async () => {
  const id = route.params.id
  if (id && typeof id === 'string') {
    await getColegiado(id)
    if (currentColegiado.value) {
      populateForm()
    }
  }
  // cargar correlativos al montar
  await loadCorrelativos()
  // cargar cuadrillas por defecto (intentar con la categoria ya existente)
  try {
    const cat = formData.value.categoria
    await loadCuadrillas(cat || undefined)
  } catch (err) {
    console.warn('Error inicial cargando cuadrillas', err)
  }
  // load existing documentos for antecedentes
  await loadDocumentosExistentes()
})

// when the category changes, reload cuadrillas (if applicable)
watch(() => formData.value.categoria, (val) => {
  if (val) {
    loadCuadrillas(val).catch(err => console.error('loadCuadrillas error', err))
  } else {
    cuadrillas.value = []
  }
})

// Helper seguro para convertir valores de fecha (posiblemente undefined) a YYYY-MM-DD
const safeDateToISO = (v: unknown) => {
  if (!v) return ''
  try {
    return new Date(String(v)).toISOString().split('T')[0]
  } catch (e) {
    return ''
  }
}

// Poblar formulario con datos existentes
const populateForm = () => {
  if (!currentColegiado.value) return
  
  const colegiado = currentColegiado.value
  
  // Usar una variable `data` tipada como any para lecturas de campos nuevos
  const data: any = colegiado.data || {}

  // Datos de acceso
  formData.value.email = colegiado.auth.email
  formData.value.username = colegiado.auth.username
  
  // Información personal
  formData.value.nombres = data.nombres ?? ''
  formData.value.apellidos = data.apellidos ?? ''
  formData.value.dni = data.dni ?? ''
  formData.value.codigo = data.codigo ?? ''
  formData.value.email = colegiado.auth.email ?? formData.value.email
  formData.value.categoria = data.categoria ?? formData.value.categoria
  formData.value.cuadrilla_id = data.cuadrilla_id ?? formData.value.cuadrilla_id
  formData.value.fecha_registro = safeDateToISO(data.fecha_registro) || formData.value.fecha_registro
  formData.value.sexo = data.sexo ?? ''
  formData.value.fecha_nacimiento = safeDateToISO(data.fecha_nacimiento) as string
  formData.value.lugar_nacimiento = data.lugar_nacimiento ?? ''
  formData.value.region_nacimiento = data.region_nacimiento ?? ''
  formData.value.provincia_nacimiento = data.provincia_nacimiento ?? ''
  formData.value.distrito_nacimiento = data.distrito_nacimiento ?? ''
  formData.value.grupo_sanguineo = data.grupo_sanguineo ?? ''
  formData.value.estado_civil = data.estado_civil ?? ''
  formData.value.licencia_conducir = data.licencia_conducir ?? ''
  formData.value.regimen_pension = data.regimen_pension ?? ''
  formData.value.telefono = data.telefono ?? ''
  formData.value.celular = data.celular ?? ''
  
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
  formData.value.estado.fecha_documento = safeDateToISO(colegiado.estado.fecha_documento) as string
  formData.value.estado.ultima_fecha_pago = safeDateToISO(colegiado.estado.ultima_fecha_pago) as string
    formData.value.estado.codigo = colegiado.estado.codigo ?? ''
    formData.value.estado.concepto = colegiado.estado.concepto ?? ''
    formData.value.estado.habilitado = colegiado.estado.estado || false
    formData.value.estado.incorrecto = colegiado.estado.incorrecto || false
    formData.value.estado.compromiso = colegiado.estado.compromiso || false
    formData.value.estado.vitalicio = colegiado.estado.vitalicio || false
    formData.value.estado.fallecido = colegiado.estado.fallecido || false
  }

  // Información religiosa
  formData.value.parroquia_participa = data.parroquia_participa ?? formData.value.parroquia_participa
  formData.value.parroquia_nombre = data.parroquia_nombre ?? formData.value.parroquia_nombre
  formData.value.miembro_comunidad = data.miembro_comunidad ?? formData.value.miembro_comunidad
  formData.value.comunidad_nombre = data.comunidad_nombre ?? formData.value.comunidad_nombre
  formData.value.otra_hermandad = data.otra_hermandad ?? formData.value.otra_hermandad
  formData.value.otra_hermandad_detalle = data.otra_hermandad_detalle ?? formData.value.otra_hermandad_detalle
  formData.value.sacramentos = data.sacramentos ?? formData.value.sacramentos
  formData.value.confirmacion_fecha = safeDateToISO(data.confirmacion_fecha) as string || formData.value.confirmacion_fecha

  // Disponibilidad y participacion
  formData.value.regularidad_participacion = data.regularidad_participacion ?? formData.value.regularidad_participacion
  formData.value.actividades_interes = data.actividades_interes ?? formData.value.actividades_interes
  formData.value.restricciones_participacion = data.restricciones_participacion ?? formData.value.restricciones_participacion
  formData.value.restricciones_detalle = data.restricciones_detalle ?? formData.value.restricciones_detalle
  formData.value.fecha_ingreso_cuadrilla = safeDateToISO(data.fecha_ingreso_cuadrilla) as string || formData.value.fecha_ingreso_cuadrilla
  formData.value.cargo_actual = data.cargo_actual ?? formData.value.cargo_actual

  // Información medica y adicional
  formData.value.grupo_sanguineo = data.grupo_sanguineo ?? formData.value.grupo_sanguineo
  formData.value.donante_organos = data.donante_organos ?? formData.value.donante_organos
  formData.value.alergias = data.alergias ?? formData.value.alergias
  formData.value.alergias_detalle = data.alergias_detalle ?? formData.value.alergias_detalle
  formData.value.enfermedades_cronicas = data.enfermedades_cronicas ?? formData.value.enfermedades_cronicas
  formData.value.emergencia_nombre = data.emergencia_nombre ?? formData.value.emergencia_nombre
  formData.value.emergencia_telefono = data.emergencia_telefono ?? formData.value.emergencia_telefono
  formData.value.emergencia_parentesco = data.emergencia_parentesco ?? formData.value.emergencia_parentesco
  formData.value.antecedentes_penales = data.antecedentes_penales ?? formData.value.antecedentes_penales
  formData.value.obligaciones_alimentarias = data.obligaciones_alimentarias ?? formData.value.obligaciones_alimentarias
  
  // Colegiación
  if (colegiado.colegiacion) {
  formData.value.colegiacion.fecha_colegiacion = safeDateToISO(colegiado.colegiacion.fecha_colegiacion) as string
    formData.value.colegiacion.codigo_colegiacion = colegiado.colegiacion.codigo_colegiacion || ''
  formData.value.colegiacion.fecha_colegiatura_regional = safeDateToISO(colegiado.colegiacion.fecha_colegiatura_regional) as string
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