<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <div class="bg-white shadow-sm border-b">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between py-6">
          <div class="flex items-center space-x-4">
            <NuxtLink to="/hermanos" class="inline-flex items-center text-sm font-medium text-gray-500 hover:text-gray-700">
              <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" />
              </svg>
              Volver a Hermanos
            </NuxtLink>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">Editar Hermano</h1>
              <p class="text-sm text-gray-600 mt-1">Actualizar información del hermano en el sistema</p>
            </div>
          </div>
          <div class="flex items-center space-x-4">
            <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-purple-100 text-purple-800">
              Código: {{ hermanoData.codigo || 'Cargando...' }}
            </span>
          </div>
        </div>
      </div>
    </div>

    <!-- Contenido principal -->
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <!-- Alertas -->
      <div v-if="errors.general" class="mb-6 bg-red-100 border-l-4 border-red-500 text-red-700 p-4 rounded-md" role="alert">
        <p class="font-bold">Error:</p>
        <p>{{ errors.general }}</p>
      </div>

      <div v-if="successMessage" class="mb-6 bg-green-100 border-l-4 border-green-500 text-green-700 p-4 rounded-md" role="alert">
        <p class="font-bold">¡Éxito!</p>
        <p>{{ successMessage }}</p>
      </div>

      <!-- Loading State -->
      <div v-if="loading" class="flex justify-center items-center py-12">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600"></div>
      </div>

      <!-- Formulario de edición -->
      <form v-else @submit.prevent="submitForm" class="space-y-8">
        <!-- Sección 1: Datos Básicos -->
        <div class="bg-white shadow-lg rounded-lg p-6">
          <div class="flex items-center space-x-3 mb-6">
            <div class="w-2 h-8 bg-purple-600 rounded-full"></div>
            <h2 class="text-xl font-semibold text-gray-900">Datos Básicos</h2>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Código (solo lectura) -->
            <div class="md:col-span-2 space-y-4 p-4 border rounded-md bg-purple-50">
              <label class="block text-sm font-medium text-gray-700">
                Código de Hermano
              </label>
              <div class="flex items-center space-x-2">
                <div class="flex-1">
                  <input 
                    type="text" 
                    v-model="hermanoData.codigo_prefijo" 
                    class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm bg-gray-100"
                    readonly
                  />
                </div>
                <span class="text-2xl font-bold text-gray-500">-</span>
                <div class="flex-none">
                  <input 
                    type="text" 
                    v-model="hermanoData.dni" 
                    class="mt-1 block w-28 text-center px-3 py-2 border border-gray-300 rounded-md shadow-sm bg-gray-100 sm:text-sm"
                    readonly
                  />
                </div>
                <span class="text-2xl font-bold text-gray-500">-</span>
                <div class="flex-1">
                  <input 
                    type="text" 
                    v-model="hermanoData.codigo_sufijo" 
                    class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm bg-gray-100"
                    readonly
                  />
                </div>
              </div>
              <p class="text-sm font-semibold text-purple-700 mt-1">
                Código Final: <span class="font-bold">{{ hermanoData.codigo || `${hermanoData.codigo_prefijo}-${hermanoData.dni}-${hermanoData.codigo_sufijo}` }}</span>
              </p>
            </div>

            <!-- DNI -->
            <div>
              <label for="dni" class="block text-sm font-medium text-gray-700">DNI/Número de documento *</label>
              <input 
                type="text" 
                id="dni" 
                v-model="hermanoData.dni" 
                maxlength="8" 
                class="mt-1 block w-full px-3 py-2 border rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
                :class="{ 'border-red-500': !dniStatus.isValid, 'border-green-500': dniStatus.isValid && hermanoData.dni.length === 8 }"
                @blur="validateDNI"
              />
              <p :class="['mt-2 text-sm', !dniStatus.isValid ? 'text-red-600' : dniStatus.message ? 'text-green-600' : 'text-gray-500']">
                {{ dniStatus.message || (hermanoData.dni.length !== 8 && 'Debe contener 8 dígitos.') }}
              </p>
            </div>

            <!-- Email -->
            <div>
              <label for="email" class="block text-sm font-medium text-gray-700">Email</label>
              <input 
                type="email" 
                id="email" 
                v-model="hermanoData.email" 
                class="mt-1 block w-full px-3 py-2 border rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
                :class="{ 'border-red-500': !emailStatus.isValid, 'border-green-500': emailStatus.isValid && hermanoData.email.length > 0 && /\S+@\S+\.\S+/.test(hermanoData.email) }"
              />
              <p :class="['mt-2 text-sm', !emailStatus.isValid ? 'text-red-600' : emailStatus.message ? 'text-green-600' : 'text-gray-500']">
                {{ emailStatus.message }}
              </p>
            </div>

            <!-- Apellidos -->
            <div>
              <label for="apellidos" class="block text-sm font-medium text-gray-700">Apellidos *</label>
              <input 
                type="text" 
                id="apellidos" 
                v-model="hermanoData.apellidos" 
                @input="hermanoData.apellidos = $event.target.value.toUpperCase()"
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm uppercase-input" 
                :class="{ 'border-red-500': errors.apellidos }" 
              />
              <p v-if="errors.apellidos" class="mt-2 text-sm text-red-600">{{ errors.apellidos }}</p>
            </div>

            <!-- Nombres -->
            <div>
              <label for="nombres" class="block text-sm font-medium text-gray-700">Nombres *</label>
              <input 
                type="text" 
                id="nombres" 
                v-model="hermanoData.nombres"
                @input="hermanoData.nombres = $event.target.value.toUpperCase()"
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm uppercase-input" 
                :class="{ 'border-red-500': errors.nombres }" 
              />
              <p v-if="errors.nombres" class="mt-2 text-sm text-red-600">{{ errors.nombres }}</p>
            </div>

            <!-- Foto de Perfil Mejorada -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-3">Foto de Perfil</label>
              <div class="flex items-start space-x-6">
                <!-- Foto actual -->
                <div class="flex flex-col items-center">
                  <div class="w-32 h-32 border-2 border-gray-300 rounded-lg overflow-hidden bg-gray-100 flex items-center justify-center">
                    <img 
                      v-if="hermanoData.foto_url" 
                      :src="hermanoData.foto_url" 
                      alt="Foto actual" 
                      class="w-full h-full object-cover"
                    />
                    <div v-else class="text-gray-400 text-center p-4">
                      <svg class="w-12 h-12 mx-auto" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                      </svg>
                      <span class="text-xs mt-1 block">Sin foto</span>
                    </div>
                  </div>
                  <span class="text-xs text-gray-500 mt-2">Foto actual</span>
                </div>

                <!-- Controles de foto -->
                <div class="flex-1">
                  <div v-if="!showPhotoCropper" class="space-y-3">
                    <button 
                      type="button"
                      @click="showPhotoCropper = true"
                      class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500"
                    >
                      <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 9a2 2 0 012-2h.93a2 2 0 001.664-.89l.812-1.22A2 2 0 0110.07 4h3.86a2 2 0 011.664.89l.812 1.22A2 2 0 0018.07 7H19a2 2 0 012 2v9a2 2 0 01-2 2H5a2 2 0 01-2-2V9z" />
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 13a3 3 0 11-6 0 3 3 0 016 0z" />
                      </svg>
                      {{ hermanoData.foto_url ? 'Actualizar Foto' : 'Agregar Foto' }}
                    </button>
                    <p class="text-sm text-gray-500">Se recomienda foto tipo carné. Formatos: JPG, PNG (máx. 5MB)</p>
                  </div>
                  
                  <!-- PhotoCropper cuando está activo -->
                  <div v-if="showPhotoCropper" class="border rounded-lg p-4 bg-gray-50">
                    <PhotoCropper 
                      v-model="fotoPerfil" 
                      :initial-image="hermanoData.foto_url"
                      @update:modelValue="handlePhotoUpdate"
                    />
                    <div class="flex space-x-3 mt-3">
                      <button 
                        type="button"
                        @click="confirmPhoto"
                        class="inline-flex items-center px-3 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-green-600 hover:bg-green-700"
                      >
                        Confirmar
                      </button>
                      <button 
                        type="button"
                        @click="cancelPhoto"
                        class="inline-flex items-center px-3 py-2 border border-gray-300 text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50"
                      >
                        Cancelar
                      </button>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Categoría Principal -->
            <div>
              <label for="categoria_principal" class="block text-sm font-medium text-gray-700">Categoría Principal *</label>
              <select 
                id="categoria_principal" 
                v-model="hermanoData.categoria_principal" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
                :class="{ 'border-red-500': errors.categoria_principal }"
              >
                <option value="">Seleccionar categoría</option>
                <option v-for="categoria in categoriasPrincipal" :key="categoria.id" :value="categoria.id">
                  {{ categoria.nombre }}
                </option>
              </select>
              <p v-if="errors.categoria_principal" class="mt-2 text-sm text-red-600">{{ errors.categoria_principal }}</p>
            </div>

            <!-- Estado -->
            <div>
              <label for="estado" class="block text-sm font-medium text-gray-700">Estado *</label>
              <select 
                id="estado" 
                v-model="hermanoData.estado" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
                :class="{ 'border-red-500': errors.estado }"
              >
                <option value="">Seleccionar estado</option>
                <option v-for="estado in estados" :key="estado.id" :value="estado.id">
                  {{ estado.nombre }}
                </option>
              </select>
              <p v-if="errors.estado" class="mt-2 text-sm text-red-600">{{ errors.estado }}</p>
            </div>

            <!-- Categoría Cuadrilla -->
            <div>
              <label for="categoria_cuadrilla" class="block text-sm font-medium text-gray-700">Categoría Cuadrilla *</label>
              <select 
                id="categoria_cuadrilla" 
                v-model="hermanoData.categoria_cuadrilla" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
                :class="{ 'border-red-500': errors.categoria_cuadrilla }"
              >
                <option value="">Seleccionar categoría</option>
                <option v-for="categoria in categoriasCuadrilla" :key="categoria.id" :value="categoria.id">
                  {{ categoria.nombre }}
                </option>
              </select>
              <p v-if="errors.categoria_cuadrilla" class="mt-2 text-sm text-red-600">{{ errors.categoria_cuadrilla }}</p>
            </div>
          </div>
        </div>

        <!-- Sección 2: Información Personal -->
        <div class="bg-white shadow-lg rounded-lg p-6">
          <div class="flex items-center space-x-3 mb-6">
            <div class="w-2 h-8 bg-purple-600 rounded-full"></div>
            <h2 class="text-xl font-semibold text-gray-900">Información Personal</h2>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Fecha de nacimiento -->
            <div>
              <label for="fecha_nacimiento" class="block text-sm font-medium text-gray-700">Fecha de nacimiento</label>
              <input 
                type="date" 
                id="fecha_nacimiento" 
                v-model="hermanoData.fecha_nacimiento" 
                :max="new Date().toISOString().split('T')[0]" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Lugar de nacimiento -->
            <div>
              <label for="lugar_nacimiento" class="block text-sm font-medium text-gray-700">Lugar de nacimiento</label>
              <input 
                type="text" 
                id="lugar_nacimiento" 
                v-model="hermanoData.lugar_nacimiento" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Estado civil -->
            <div>
              <label for="estado_civil" class="block text-sm font-medium text-gray-700">Estado civil</label>
              <select 
                id="estado_civil" 
                v-model="hermanoData.estado_civil" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              >
                <option value="">Seleccionar...</option>
                <option value="Soltero">Soltero</option>
                <option value="Matrimonio Religioso">Matrimonio Religioso</option>
                <option value="Matrimonio Civil">Matrimonio Civil</option>
                <option value="Conviviente">Conviviente</option>
              </select>
            </div>

            <!-- Número de hijos -->
            <div>
              <label for="numero_hijos" class="block text-sm font-medium text-gray-700">Número de hijos</label>
              <input 
                type="number" 
                id="numero_hijos" 
                v-model.number="hermanoData.numero_hijos" 
                min="0" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Dirección -->
            <div class="md:col-span-2">
              <label for="direccion" class="block text-sm font-medium text-gray-700">Dirección completa</label>
              <textarea 
                id="direccion" 
                v-model="hermanoData.direccion" 
                rows="2" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              ></textarea>
            </div>

            <!-- Departamento -->
            <div>
              <label for="departamento" class="block text-sm font-medium text-gray-700">Departamento</label>
              <select 
                id="departamento" 
                v-model="hermanoData.departamento" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              >
                <option value="">Seleccionar departamento</option>
                <option v-for="dep in departamentos" :key="dep" :value="dep">{{ dep }}</option>
              </select>
            </div>

            <!-- Provincia -->
            <div>
              <label for="provincia" class="block text-sm font-medium text-gray-700">Provincia</label>
              <select 
                id="provincia" 
                v-model="hermanoData.provincia" 
                :disabled="!hermanoData.departamento" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              >
                <option value="">Seleccionar provincia</option>
                <option v-for="prov in provinciasFiltradas" :key="prov" :value="prov">{{ prov }}</option>
              </select>
            </div>

            <!-- Distrito -->
            <div>
              <label for="distrito" class="block text-sm font-medium text-gray-700">Distrito</label>
              <input 
                type="text" 
                id="distrito" 
                v-model="hermanoData.distrito" 
                @input="hermanoData.distrito = $event.target.value.toUpperCase()"
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm uppercase-input" 
              />
            </div>

            <!-- Teléfono fijo -->
            <div>
              <label for="telefono_fijo" class="block text-sm font-medium text-gray-700">Teléfono fijo</label>
              <input 
                type="tel" 
                id="telefono_fijo" 
                :value="hermanoData.telefono_fijo"
                @input="hermanoData.telefono_fijo = $event.target.value.replace(/\D/g, '').replace(/(\d{2})(\d{0,2})(\d{0,2})/, (_, g1, g2, g3) => g2 ? `${g1} ${g2}${g3 ? ` ${g3}` : ''}` : g1)"
                placeholder="xx xx xx"
                maxlength="8"
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Teléfono móvil -->
            <div>
              <label for="telefono_movil" class="block text-sm font-medium text-gray-700">Teléfono móvil</label>
              <input 
                type="tel" 
                id="telefono_movil" 
                :value="hermanoData.telefono_movil"
                @input="hermanoData.telefono_movil = $event.target.value.replace(/\D/g, '').replace(/(\d{3})(\d{0,3})(\d{0,3})/, (_, g1, g2, g3) => g2 ? `${g1} ${g2}${g3 ? ` ${g3}` : ''}` : g1)"
                placeholder="xxx xxx xxx"
                maxlength="11"
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Profesión -->
            <div>
              <label for="profesion" class="block text-sm font-medium text-gray-700">Profesión</label>
              <select 
                id="profesion" 
                v-model="hermanoData.profesion" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
              >
                <option value="">Seleccionar profesión</option>
                <option v-for="prof in profesiones" :key="prof" :value="prof">{{ prof }}</option>
              </select>
            </div>

            <!-- Ocupación -->
            <div>
              <label for="ocupacion" class="block text-sm font-medium text-gray-700">Ocupación</label>
              <input 
                type="text" 
                id="ocupacion" 
                v-model="hermanoData.ocupacion" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>
          </div>
        </div>

        <!-- Sección 3: Información Religiosa -->
        <div class="bg-white shadow-lg rounded-lg p-6">
          <div class="flex items-center space-x-3 mb-6">
            <div class="w-2 h-8 bg-purple-600 rounded-full"></div>
            <h2 class="text-xl font-semibold text-gray-900">Información Religiosa</h2>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Participa en parroquia -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">¿Participa en alguna parroquia?</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.participa_parroquia" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.participa_parroquia" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>

            <!-- Nombre de parroquia (condicional) -->
            <div v-if="hermanoData.participa_parroquia === 'si'">
              <label for="nombre_parroquia" class="block text-sm font-medium text-gray-700">Nombre de parroquia</label>
              <input 
                type="text" 
                id="nombre_parroquia" 
                v-model="hermanoData.nombre_parroquia" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Miembro de comunidad -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">¿Miembro de comunidad católica?</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.miembro_comunidad" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.miembro_comunidad" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>

            <!-- Nombre de comunidad (condicional) -->
            <div v-if="hermanoData.miembro_comunidad === 'si'">
              <label for="nombre_comunidad" class="block text-sm font-medium text-gray-700">Nombre de comunidad</label>
              <input 
                type="text" 
                id="nombre_comunidad" 
                v-model="hermanoData.nombre_comunidad" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Pertenece a otra hermandad -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">¿Pertenece a otra hermandad?</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.pertenece_otra_hermandad" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.pertenece_otra_hermandad" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>

            <!-- Nombre y rol en otra hermandad (condicional) -->
            <div v-if="hermanoData.pertenece_otra_hermandad === 'si'">
              <label for="nombre_rol_otra_hermandad" class="block text-sm font-medium text-gray-700">Nombre y rol en otra hermandad</label>
              <input 
                type="text" 
                id="nombre_rol_otra_hermandad" 
                v-model="hermanoData.nombre_rol_otra_hermandad" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Número de resolución (condicional) -->
            <div v-if="hermanoData.pertenece_otra_hermandad === 'si'">
              <label for="numero_resolucion" class="block text-sm font-medium text-gray-700">Nº de Resolución</label>
              <input 
                type="text" 
                id="numero_resolucion" 
                v-model="hermanoData.numero_resolucion" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Familiar en institución -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">¿Algún familiar pertenece a la institución?</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.familiar_en_institucion" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.familiar_en_institucion" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>

            <!-- Nombre del familiar (condicional) -->
            <div v-if="hermanoData.familiar_en_institucion === 'si'">
              <label for="familiar_nombre_p" class="block text-sm font-medium text-gray-700">Especifique Nombre</label>
              <input 
                type="text" 
                id="familiar_nombre_p" 
                v-model="hermanoData.familiar_nombre_p" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Parentesco del familiar (condicional) -->
            <div v-if="hermanoData.familiar_en_institucion === 'si'">
              <label for="familiar_n_parentesco" class="block text-sm font-medium text-gray-700">Especifique Parentesco</label>
              <input 
                type="text" 
                id="familiar_n_parentesco" 
                v-model="hermanoData.familiar_n_parentesco" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Sacramentos recibidos - MEJORADO -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-4">Sacramentos recibidos</label>
              <div class="space-y-3">
                <!-- Bautizo -->
                <div class="flex items-center justify-between p-3 border rounded-lg bg-gray-50">
                  <div class="flex items-center space-x-3">
                    <label class="inline-flex items-center">
                      <input type="checkbox" value="bautizo" v-model="hermanoData.sacramentos_recibidos" class="form-checkbox h-5 w-5 text-purple-600 rounded" />
                      <span class="ml-2 text-gray-700 font-medium">Bautizo</span>
                    </label>
                  </div>
                  <div class="flex items-center space-x-2">
                    <span v-if="!hasDocument('bautizo')" class="text-xs text-gray-500 bg-yellow-100 px-2 py-1 rounded">
                      No hay archivo subido
                    </span>
                    <a 
                      v-else
                      :href="getDocumentUrl('bautizo')" 
                      target="_blank"
                      class="text-blue-600 hover:text-blue-800 text-sm font-medium"
                      @click.prevent="viewDocument('bautizo')"
                    >
                      Ver documento
                    </a>
                    <button 
                      type="button"
                      @click="toggleDocumentUpload('bautizo')"
                      class="inline-flex items-center px-3 py-1 border border-transparent text-xs font-medium rounded text-white bg-purple-600 hover:bg-purple-700"
                    >
                      {{ showDocumentUpload.bautizo ? 'Cancelar' : hasDocument('bautizo') ? 'Actualizar' : 'Subir' }}
                    </button>
                  </div>
                </div>

                <!-- Uploader para Bautizo -->
                <div v-if="showDocumentUpload.bautizo" class="ml-8 p-3 border border-purple-200 rounded-lg bg-purple-50">
                  <DocumentUploader
                    v-model="documentos"
                    tipo="bautizo"
                    label="Certificado de Bautizo"
                    :maxSize="10485760"
                    :existing-file="getExistingDocument('bautizo')"
                    @file-removed="removeDocument('bautizo')"
                  />
                </div>

                <!-- Primera Comunión -->
                <div class="flex items-center justify-between p-3 border rounded-lg bg-gray-50">
                  <div class="flex items-center space-x-3">
                    <label class="inline-flex items-center">
                      <input type="checkbox" value="primera_comunion" v-model="hermanoData.sacramentos_recibidos" class="form-checkbox h-5 w-5 text-purple-600 rounded" />
                      <span class="ml-2 text-gray-700 font-medium">Primera Comunión</span>
                    </label>
                  </div>
                  <div class="flex items-center space-x-2">
                    <span v-if="!hasDocument('primera_comunion')" class="text-xs text-gray-500 bg-yellow-100 px-2 py-1 rounded">
                      No hay archivo subido
                    </span>
                    <a 
                      v-else
                      :href="getDocumentUrl('primera_comunion')" 
                      target="_blank"
                      class="text-blue-600 hover:text-blue-800 text-sm font-medium"
                      @click.prevent="viewDocument('primera_comunion')"
                    >
                      Ver documento
                    </a>
                    <button 
                      type="button"
                      @click="toggleDocumentUpload('primera_comunion')"
                      class="inline-flex items-center px-3 py-1 border border-transparent text-xs font-medium rounded text-white bg-purple-600 hover:bg-purple-700"
                    >
                      {{ showDocumentUpload.primera_comunion ? 'Cancelar' : hasDocument('primera_comunion') ? 'Actualizar' : 'Subir' }}
                    </button>
                  </div>
                </div>

                <!-- Uploader para Primera Comunión -->
                <div v-if="showDocumentUpload.primera_comunion" class="ml-8 p-3 border border-purple-200 rounded-lg bg-purple-50">
                  <DocumentUploader
                    v-model="documentos"
                    tipo="primera_comunion"
                    label="Certificado de Comunión"
                    :maxSize="10485760"
                    :existing-file="getExistingDocument('primera_comunion')"
                    @file-removed="removeDocument('primera_comunion')"
                  />
                </div>

                <!-- Confirmación -->
                <div class="flex items-center justify-between p-3 border rounded-lg bg-gray-50">
                  <div class="flex items-center space-x-3">
                    <label class="inline-flex items-center">
                      <input type="checkbox" value="confirmacion" v-model="hermanoData.sacramentos_recibidos" class="form-checkbox h-5 w-5 text-purple-600 rounded" />
                      <span class="ml-2 text-gray-700 font-medium">Confirmación</span>
                    </label>
                  </div>
                  <div class="flex items-center space-x-2">
                    <span v-if="!hasDocument('confirmacion')" class="text-xs text-gray-500 bg-yellow-100 px-2 py-1 rounded">
                      No hay archivo subido
                    </span>
                    <a 
                      v-else
                      :href="getDocumentUrl('confirmacion')" 
                      target="_blank"
                      class="text-blue-600 hover:text-blue-800 text-sm font-medium"
                      @click.prevent="viewDocument('confirmacion')"
                    >
                      Ver documento
                    </a>
                    <button 
                      type="button"
                      @click="toggleDocumentUpload('confirmacion')"
                      class="inline-flex items-center px-3 py-1 border border-transparent text-xs font-medium rounded text-white bg-purple-600 hover:bg-purple-700"
                    >
                      {{ showDocumentUpload.confirmacion ? 'Cancelar' : hasDocument('confirmacion') ? 'Actualizar' : 'Subir' }}
                    </button>
                  </div>
                </div>

                <!-- Uploader para Confirmación -->
                <div v-if="showDocumentUpload.confirmacion" class="ml-8 p-3 border border-purple-200 rounded-lg bg-purple-50">
                  <DocumentUploader
                    v-model="documentos"
                    tipo="confirmacion"
                    label="Certificado de Confirmación"
                    :maxSize="10485760"
                    :existing-file="getExistingDocument('confirmacion')"
                    @file-removed="removeDocument('confirmacion')"
                  />
                </div>

                <!-- Matrimonio -->
                <div v-if="['Matrimonio Religioso', 'Matrimonio Civil'].includes(hermanoData.estado_civil)" 
                     class="flex items-center justify-between p-3 border rounded-lg bg-gray-50">
                  <div class="flex items-center space-x-3">
                    <label class="inline-flex items-center">
                      <input type="checkbox" value="matrimonio" v-model="hermanoData.sacramentos_recibidos" class="form-checkbox h-5 w-5 text-purple-600 rounded" disabled />
                      <span class="ml-2 text-gray-700 font-medium">Matrimonio (Basado en Estado Civil)</span>
                    </label>
                  </div>
                  <div class="flex items-center space-x-2">
                    <span v-if="!hasDocument('matrimonio_civil')" class="text-xs text-gray-500 bg-yellow-100 px-2 py-1 rounded">
                      No hay archivo subido
                    </span>
                    <a 
                      v-else
                      :href="getDocumentUrl('matrimonio_civil')" 
                      target="_blank"
                      class="text-blue-600 hover:text-blue-800 text-sm font-medium"
                      @click.prevent="viewDocument('matrimonio_civil')"
                    >
                      Ver documento
                    </a>
                    <button 
                      type="button"
                      @click="toggleDocumentUpload('matrimonio_civil')"
                      class="inline-flex items-center px-3 py-1 border border-transparent text-xs font-medium rounded text-white bg-purple-600 hover:bg-purple-700"
                    >
                      {{ showDocumentUpload.matrimonio_civil ? 'Cancelar' : hasDocument('matrimonio_civil') ? 'Actualizar' : 'Subir' }}
                    </button>
                  </div>
                </div>

                <!-- Uploader para Matrimonio -->
                <div v-if="showDocumentUpload.matrimonio_civil" class="ml-8 p-3 border border-purple-200 rounded-lg bg-purple-50">
                  <DocumentUploader
                    v-model="documentos"
                    tipo="matrimonio_civil"
                    label="Partida de Matrimonio"
                    :maxSize="10485760"
                    :existing-file="getExistingDocument('matrimonio_civil')"
                    @file-removed="removeDocument('matrimonio_civil')"
                  />
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Sección 4: Disponibilidad y Participación -->
        <div class="bg-white shadow-lg rounded-lg p-6">
          <div class="flex items-center space-x-3 mb-6">
            <div class="w-2 h-8 bg-purple-600 rounded-full"></div>
            <h2 class="text-xl font-semibold text-gray-900">Disponibilidad y Participación</h2>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Regularidad de participación -->
            <div class="md:col-span-2">
              <label for="regularidad_participacion" class="block text-sm font-medium text-gray-700">Regularidad de participación</label>
              <select 
                id="regularidad_participacion" 
                v-model="hermanoData.regularidad_participacion" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              >
                <option value="">Seleccionar...</option>
                <option value="siempre">Siempre (Procesiones y Actividades)</option>
                <option value="ocasional">Ocasionalmente</option>
                <option value="reservado">Solo para actos internos</option>
              </select>
            </div>

            <!-- Actividades de interés -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">Actividades de interés (Selección Múltiple)</label>
              <div class="mt-2 space-y-2">
                <label class="inline-flex items-center mr-4">
                  <input type="checkbox" value="formacion" v-model="hermanoData.actividades_interes" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Formación Pastoral</span>
                </label>
                <label class="inline-flex items-center mr-4">
                  <input type="checkbox" value="social" v-model="hermanoData.actividades_interes" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Obra Social/Caridad</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="checkbox" value="liturgia" v-model="hermanoData.actividades_interes" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Liturgia</span>
                </label>
              </div>
            </div>

            <!-- Restricciones de participación -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">Restricciones de participación</label>
              <div class="mt-2 space-y-2">
                <label class="inline-flex items-center mr-4">
                  <input type="checkbox" value="medicas" v-model="hermanoData.restricciones_participacion" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Médicas</span>
                </label>
                <label class="inline-flex items-center mr-4">
                  <input type="checkbox" value="laborales" v-model="hermanoData.restricciones_participacion" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Laborales</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="checkbox" value="otras" v-model="hermanoData.restricciones_participacion" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Otras (Especificar)</span>
                </label>
              </div>
            </div>

            <!-- Especificar otras restricciones (condicional) -->
            <div v-if="hermanoData.restricciones_participacion.includes('otras')" class="md:col-span-2">
              <label for="especificar_restricciones" class="block text-sm font-medium text-gray-700">Especificar otras restricciones</label>
              <textarea 
                id="especificar_restricciones" 
                v-model="hermanoData.especificar_restricciones" 
                rows="2" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
              ></textarea>
            </div>
          </div>
        </div>

        <!-- Sección 5: Información Médica y Legal -->
        <div class="bg-white shadow-lg rounded-lg p-6">
          <div class="flex items-center space-x-3 mb-6">
            <div class="w-2 h-8 bg-purple-600 rounded-full"></div>
            <h2 class="text-xl font-semibold text-gray-900">Información Médica y Legal</h2>
          </div>
          
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <!-- Información Médica -->
            <h3 class="md:col-span-2 font-semibold text-gray-800">Información Médica</h3>
            
            <!-- Tipo de sangre -->
            <div>
              <label for="tipo_sangre" class="block text-sm font-medium text-gray-700">Tipo de sangre</label>
              <select 
                id="tipo_sangre" 
                v-model="hermanoData.tipo_sangre" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              >
                <option value="">Seleccionar...</option>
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

            <!-- Donación de órganos -->
            <div>
              <label class="block text-sm font-medium text-gray-700">¿Donación de órganos?</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.donacion_organos" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.donacion_organos" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>

            <!-- Alergias a medicamentos -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">¿Alergias a medicamentos?</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.alergias_medicamentos" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.alergias_medicamentos" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>

            <!-- Especificar alergias (condicional) -->
            <div v-if="hermanoData.alergias_medicamentos === 'si'" class="md:col-span-2">
              <label for="especificar_alergias" class="block text-sm font-medium text-gray-700">Especificar alergias</label>
              <textarea 
                id="especificar_alergias" 
                v-model="hermanoData.especificar_alergias" 
                rows="2" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              ></textarea>
            </div>

            <!-- Enfermedades crónicas -->
            <div class="md:col-span-2">
              <label for="enfermedades_cronicas" class="block text-sm font-medium text-gray-700">Enfermedades crónicas</label>
              <textarea 
                id="enfermedades_cronicas" 
                v-model="hermanoData.enfermedades_cronicas" 
                rows="2" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm"
              ></textarea>
            </div>

            <!-- Contacto de Emergencia -->
            <h3 class="md:col-span-2 font-semibold text-gray-800 pt-4 border-t">Contacto de Emergencia</h3>
            
            <!-- Nombre de contacto de emergencia -->
            <div>
              <label for="contacto_emergencia_nombre" class="block text-sm font-medium text-gray-700">Contacto de emergencia (nombre)</label>
              <input 
                type="text" 
                id="contacto_emergencia_nombre" 
                v-model="hermanoData.contacto_emergencia_nombre" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Teléfono de emergencia -->
            <div>
              <label for="telefono_emergencia" class="block text-sm font-medium text-gray-700">Celular de Emergencia</label>
              <input 
                type="tel" 
                id="telefono_emergencia" 
                :value="hermanoData.telefono_emergencia"
                @input="hermanoData.telefono_emergencia = $event.target.value.replace(/\D/g, '').replace(/(\d{3})(\d{0,3})(\d{0,3})/, (_, g1, g2, g3) => g2 ? `${g1} ${g2}${g3 ? ` ${g3}` : ''}` : g1)"
                placeholder="xxx xxx xxx"
                maxlength="11"
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Parentesco de emergencia -->
            <div>
              <label for="parentesco_emergencia" class="block text-sm font-medium text-gray-700">Parentesco</label>
              <input 
                type="text" 
                id="parentesco_emergencia" 
                v-model="hermanoData.parentesco_emergencia" 
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
              />
            </div>

            <!-- Antecedentes Legales - MEJORADO -->
            <h3 class="md:col-span-2 font-semibold text-gray-800 pt-4 border-t">Antecedentes Legales</h3>

            <!-- Antecedentes Penales -->
            <div class="md:col-span-2 space-y-2 p-4 border rounded-lg bg-gray-50">
              <div class="flex items-center justify-between mb-3">
                <label class="block text-sm font-medium text-gray-700">Antecedentes Penales</label>
                <div class="flex items-center space-x-4">
                  <label class="inline-flex items-center">
                    <input type="radio" v-model="hermanoData.antecedentes_penales" value="si" class="form-radio h-4 w-4 text-purple-600" />
                    <span class="ml-2 text-gray-700">Sí</span>
                  </label>
                  <label class="inline-flex items-center">
                    <input type="radio" v-model="hermanoData.antecedentes_penales" value="no" class="form-radio h-4 w-4 text-purple-600" />
                    <span class="ml-2 text-gray-700">No</span>
                  </label>
                </div>
              </div>
              <div class="flex items-center justify-between">
                <span v-if="!hasDocument('antecedentes_penales')" class="text-sm text-gray-500 bg-yellow-100 px-3 py-1 rounded">
                  No hay archivo subido
                </span>
                <a 
                  v-else
                  :href="getDocumentUrl('antecedentes_penales')" 
                  target="_blank"
                  class="text-blue-600 hover:text-blue-800 text-sm font-medium"
                  @click.prevent="viewDocument('antecedentes_penales')"
                >
                  Ver documento
                </a>
                <button 
                  type="button"
                  @click="toggleDocumentUpload('antecedentes_penales')"
                  class="inline-flex items-center px-3 py-2 border border-transparent text-sm font-medium rounded text-white bg-purple-600 hover:bg-purple-700"
                >
                  {{ showDocumentUpload.antecedentes_penales ? 'Cancelar' : hasDocument('antecedentes_penales') ? 'Actualizar' : 'Subir' }}
                </button>
              </div>
              
              <!-- Uploader para Antecedentes Penales -->
              <div v-if="showDocumentUpload.antecedentes_penales" class="mt-3 p-3 border border-purple-200 rounded-lg bg-purple-50">
                <DocumentUploader
                  v-model="documentos"
                  tipo="antecedentes_penales"
                  label="Antecedente Penal"
                  :maxSize="10485760"
                  :existing-file="getExistingDocument('antecedentes_penales')"
                  @file-removed="removeDocument('antecedentes_penales')"
                />
              </div>
            </div>
            
            <!-- Antecedentes Judiciales -->
            <div class="md:col-span-2 space-y-2 p-4 border rounded-lg bg-gray-50">
              <div class="flex items-center justify-between mb-3">
                <label class="block text-sm font-medium text-gray-700">Antecedentes Judiciales</label>
                <div class="flex items-center space-x-4">
                  <label class="inline-flex items-center">
                    <input type="radio" v-model="hermanoData.antecedentes_judiciales" value="si" class="form-radio h-4 w-4 text-purple-600" />
                    <span class="ml-2 text-gray-700">Sí</span>
                  </label>
                  <label class="inline-flex items-center">
                    <input type="radio" v-model="hermanoData.antecedentes_judiciales" value="no" class="form-radio h-4 w-4 text-purple-600" />
                    <span class="ml-2 text-gray-700">No</span>
                  </label>
                </div>
              </div>
              <div class="flex items-center justify-between">
                <span v-if="!hasDocument('antecedentes_judiciales')" class="text-sm text-gray-500 bg-yellow-100 px-3 py-1 rounded">
                  No hay archivo subido
                </span>
                <a 
                  v-else
                  :href="getDocumentUrl('antecedentes_judiciales')" 
                  target="_blank"
                  class="text-blue-600 hover:text-blue-800 text-sm font-medium"
                  @click.prevent="viewDocument('antecedentes_judiciales')"
                >
                  Ver documento
                </a>
                <button 
                  type="button"
                  @click="toggleDocumentUpload('antecedentes_judiciales')"
                  class="inline-flex items-center px-3 py-2 border border-transparent text-sm font-medium rounded text-white bg-purple-600 hover:bg-purple-700"
                >
                  {{ showDocumentUpload.antecedentes_judiciales ? 'Cancelar' : hasDocument('antecedentes_judiciales') ? 'Actualizar' : 'Subir' }}
                </button>
              </div>
              
              <!-- Uploader para Antecedentes Judiciales -->
              <div v-if="showDocumentUpload.antecedentes_judiciales" class="mt-3 p-3 border border-purple-200 rounded-lg bg-purple-50">
                <DocumentUploader
                  v-model="documentos"
                  tipo="antecedentes_judiciales"
                  label="Antecedente Judicial"
                  :maxSize="10485760"
                  :existing-file="getExistingDocument('antecedentes_judiciales')"
                  @file-removed="removeDocument('antecedentes_judiciales')"
                />
              </div>
            </div>

            <!-- Antecedentes Policiales -->
            <div class="md:col-span-2 space-y-2 p-4 border rounded-lg bg-gray-50">
              <div class="flex items-center justify-between mb-3">
                <label class="block text-sm font-medium text-gray-700">Antecedentes Policiales</label>
                <div class="flex items-center space-x-4">
                  <label class="inline-flex items-center">
                    <input type="radio" v-model="hermanoData.antecedentes_policiales" value="si" class="form-radio h-4 w-4 text-purple-600" />
                    <span class="ml-2 text-gray-700">Sí</span>
                  </label>
                  <label class="inline-flex items-center">
                    <input type="radio" v-model="hermanoData.antecedentes_policiales" value="no" class="form-radio h-4 w-4 text-purple-600" />
                    <span class="ml-2 text-gray-700">No</span>
                  </label>
                </div>
              </div>
              <div class="flex items-center justify-between">
                <span v-if="!hasDocument('antecedentes_policiales')" class="text-sm text-gray-500 bg-yellow-100 px-3 py-1 rounded">
                  No hay archivo subido
                </span>
                <a 
                  v-else
                  :href="getDocumentUrl('antecedentes_policiales')" 
                  target="_blank"
                  class="text-blue-600 hover:text-blue-800 text-sm font-medium"
                  @click.prevent="viewDocument('antecedentes_policiales')"
                >
                  Ver documento
                </a>
                <button 
                  type="button"
                  @click="toggleDocumentUpload('antecedentes_policiales')"
                  class="inline-flex items-center px-3 py-2 border border-transparent text-sm font-medium rounded text-white bg-purple-600 hover:bg-purple-700"
                >
                  {{ showDocumentUpload.antecedentes_policiales ? 'Cancelar' : hasDocument('antecedentes_policiales') ? 'Actualizar' : 'Subir' }}
                </button>
              </div>
              
              <!-- Uploader para Antecedentes Policiales -->
              <div v-if="showDocumentUpload.antecedentes_policiales" class="mt-3 p-3 border border-purple-200 rounded-lg bg-purple-50">
                <DocumentUploader
                  v-model="documentos"
                  tipo="antecedentes_policiales"
                  label="Antecedente Policial"
                  :maxSize="10485760"
                  :existing-file="getExistingDocument('antecedentes_policiales')"
                  @file-removed="removeDocument('antecedentes_policiales')"
                />
              </div>
            </div>
            
            <!-- Ficha de Registro - MEJORADO -->
            <div class="md:col-span-2 p-4 border-2 border-purple-300 rounded-lg bg-purple-50">
              <div class="flex items-center space-x-3 mb-3">
                <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                </svg>
                <h4 class="text-lg font-semibold text-purple-800">Ficha de Registro del Hermano *</h4>
              </div>
              
              <div class="flex items-center justify-between mb-3">
                <div>
                  <p class="text-sm text-gray-700">
                    Actualice la ficha de registro oficial del hermano.
                    <br/>
                    <span class="text-purple-600 font-medium">Formatos aceptados: PDF, PNG, JPG (máximo 10MB)</span>
                  </p>
                </div>
                <div class="flex items-center space-x-2">
                  <span v-if="!hasDocument('ficha_registro')" class="text-sm text-red-500 bg-yellow-100 px-3 py-1 rounded">
                    No hay archivo subido
                  </span>
                  <a 
                    v-else
                    :href="getDocumentUrl('ficha_registro')" 
                    target="_blank"
                    class="text-blue-600 hover:text-blue-800 text-sm font-medium"
                    @click.prevent="viewDocument('ficha_registro')"
                  >
                    Ver documento
                  </a>
                </div>
              </div>

              <button 
                type="button"
                @click="toggleDocumentUpload('ficha_registro')"
                class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500"
              >
                <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
                </svg>
                {{ showDocumentUpload.ficha_registro ? 'Cancelar' : hasDocument('ficha_registro') ? 'Actualizar Ficha' : 'Subir Ficha' }}
              </button>

              <!-- Uploader para Ficha de Registro -->
              <div v-if="showDocumentUpload.ficha_registro" class="mt-3 p-3 border border-purple-200 rounded-lg bg-white">
                <DocumentUploader
                  v-model="documentos"
                  tipo="ficha_registro"
                  label="Subir Ficha de Registro"
                  :maxSize="10485760"
                  :required="true"
                  :existing-file="getExistingDocument('ficha_registro')"
                  @file-removed="removeDocument('ficha_registro')"
                />
              </div>
              <p v-if="errors.ficha_registro" class="mt-2 text-sm text-red-600">{{ errors.ficha_registro }}</p>
            </div>
            
            <!-- Obligaciones alimentarias -->
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">Obligaciones alimentarias</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.obligaciones_alimentarias" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="hermanoData.obligaciones_alimentarias" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>
          </div>
        </div>
      </form>
    </div>

    <!-- Botones flotantes -->
    <div v-if="!loading && hasChanges" class="fixed bottom-6 right-6 flex space-x-4 z-50">
      <button 
        type="button" 
        @click="cancelEdit" 
        class="inline-flex items-center px-6 py-3 border border-gray-300 shadow-lg text-base font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 transition-all duration-200"
      >
        <svg class="mr-2 h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
        </svg>
        Salir
      </button>

      <button 
        type="button" 
        @click="submitForm" 
        :disabled="isSubmitting"
        class="inline-flex items-center px-6 py-3 border border-transparent shadow-lg text-base font-medium rounded-md text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 disabled:opacity-50 transition-all duration-200"
      >
        <svg v-if="isSubmitting" class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" viewBox="0 0 24 24">
          <circle cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4" fill="none" stroke-linecap="round" stroke-dasharray="80" stroke-dashoffset="60" />
        </svg>
        <svg v-else class="mr-2 h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
        </svg>
        {{ isSubmitting ? 'Guardando...' : 'Guardar Cambios' }}
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted, watch } from 'vue'
import { useHermanosApi } from '~/composables/useHermanosApi';
import { useLocation } from '~/composables/useLocation';

// Componentes
import PhotoCropper from '~/components/PhotoCropper.vue';
import DocumentUploader from '~/components/DocumentUploader.vue';

// Interfaces
interface ValidationStatus {
  isValid: boolean
  message: string
}

interface HermanoData {
  // Datos Básicos
  id: string
  codigo: string
  codigo_prefijo: string
  codigo_sufijo: string
  nombres: string
  apellidos: string
  dni: string
  email: string
  categoria_base: string
  categoria_principal: string
  categoria_cuadrilla: string
  estado: string
  foto_url?: string

  // Información Personal
  fecha_nacimiento: string
  lugar_nacimiento: string
  estado_civil: string
  numero_hijos: number | null
  direccion: string
  distrito: string
  provincia: string
  departamento: string
  telefono_fijo: string
  telefono_movil: string
  profesion: string
  ocupacion: string

  // Información Religiosa
  participa_parroquia: 'si' | 'no'
  nombre_parroquia: string
  miembro_comunidad: 'si' | 'no'
  nombre_comunidad: string
  pertenece_otra_hermandad: 'si' | 'no'
  nombre_rol_otra_hermandad: string
  numero_resolucion: string
  sacramentos_recibidos: string[]
  fecha_confirmacion: string

  // Familiar en institución
  familiar_en_institucion: 'si' | 'no'
  familiar_nombre_p: string
  familiar_n_parentesco: string

  // Disponibilidad y Participación
  regularidad_participacion: string
  actividades_interes: string[]
  restricciones_participacion: string[]
  especificar_restricciones: string

  // Información Médica y Legal
  tipo_sangre: string
  donacion_organos: 'si' | 'no'
  alergias_medicamentos: 'si' | 'no'
  especificar_alergias: string
  enfermedades_cronicas: string
  contacto_emergencia_nombre: string
  telefono_emergencia: string
  parentesco_emergencia: string
  antecedentes_penales: 'si' | 'no'
  antecedentes_judiciales: 'si' | 'no'
  antecedentes_policiales: 'si' | 'no'
  obligaciones_alimentarias: 'si' | 'no'
}

interface Documento {
  id?: string
  tipo_documento: string
  nombre_archivo: string
  ruta_archivo: string
  tamano?: number
  estado?: string
  fecha_subida?: string
  descripcion?: string
  url?: string
}

// Props y route
const route = useRoute()
const router = useRouter()
const hermanoId = route.params.id as string

// Estado
const loading = ref(true)
const isSubmitting = ref(false)
const successMessage = ref<string | null>(null)
const errors = ref<Record<string, string>>({})
const fotoPerfil = ref<File | null>(null)
const documentos = ref<Record<string, File | null>>({})
const existingDocuments = ref<Record<string, Documento>>({})
const originalData = ref<any>(null)
const showPhotoCropper = ref(false)
const showDocumentUpload = ref<Record<string, boolean>>({
  bautizo: false,
  primera_comunion: false,
  confirmacion: false,
  matrimonio_civil: false,
  antecedentes_penales: false,
  antecedentes_judiciales: false,
  antecedentes_policiales: false,
  ficha_registro: false
})

// Validación DNI
const dniStatus = ref<ValidationStatus>({ isValid: true, message: '' })
const emailStatus = ref<ValidationStatus>({ isValid: true, message: '' })

// Datos del hermano
const hermanoData = ref<HermanoData>({
  id: hermanoId,
  codigo: '',
  codigo_prefijo: 'HSM',
  codigo_sufijo: 'A',
  nombres: '',
  apellidos: '',
  dni: '',
  email: '',
  categoria_base: '',
  categoria_principal: '',
  categoria_cuadrilla: '',
  estado: '',
  foto_url: '',

  fecha_nacimiento: '',
  lugar_nacimiento: '',
  estado_civil: '',
  numero_hijos: null,
  direccion: '',
  distrito: '',
  provincia: '',
  departamento: '',
  telefono_fijo: '',
  telefono_movil: '',
  profesion: '',
  ocupacion: '',

  participa_parroquia: 'no',
  nombre_parroquia: '',
  miembro_comunidad: 'no',
  nombre_comunidad: '',
  pertenece_otra_hermandad: 'no',
  nombre_rol_otra_hermandad: '',
  numero_resolucion: '',
  sacramentos_recibidos: [],
  fecha_confirmacion: '',

  familiar_en_institucion: 'no',
  familiar_nombre_p: '',
  familiar_n_parentesco: '',

  regularidad_participacion: '',
  actividades_interes: [],
  restricciones_participacion: [],
  especificar_restricciones: '',

  tipo_sangre: '',
  donacion_organos: 'no',
  alergias_medicamentos: 'no',
  especificar_alergias: '',
  enfermedades_cronicas: '',
  contacto_emergencia_nombre: '',
  telefono_emergencia: '',
  parentesco_emergencia: '',
  antecedentes_penales: 'no',
  antecedentes_judiciales: 'no',
  antecedentes_policiales: 'no',
  obligaciones_alimentarias: 'no'
})

// Datos de apoyo
const { profesiones, departamentos, provincias, distritos: allDistritos } = useLocation();
const estados = ref<{id: string, nombre: string, tipo: string}[]>([])
const categoriasBase = ref<{ id: string, nombre: string }[]>([])
const categoriasPrincipal = ref<{ id: string, nombre: string }[]>([])
const categoriasCuadrilla = ref<{ id: string, nombre: string }[]>([])
// Computed
const provinciasFiltradas = computed(() => {
  if (hermanoData.value.departamento) {
    return provincias.value[hermanoData.value.departamento] || []
  }
  return []
})

const hasChanges = computed(() => {
  if (!originalData.value) return false
  
  const currentData = JSON.stringify({
    ...hermanoData.value,
    fotoPerfil: fotoPerfil.value ? 'hasPhoto' : 'noPhoto',
    documentos: Object.keys(documentos.value).filter(key => documentos.value[key] !== null)
  })
  
  const originalDataStr = JSON.stringify({
    ...originalData.value,
    fotoPerfil: 'noPhoto',
    documentos: Object.keys(existingDocuments.value)
  })
  
  return currentData !== originalDataStr
})

// Métodos
const getExistingDocument = (tipo: string): Documento | null => {
  return existingDocuments.value[tipo] || null
}

const hasDocument = (tipo: string): boolean => {
  console.log('Verificando documento para tipo:', tipo, existingDocuments.value[tipo], documentos.value[tipo])
  return !!existingDocuments.value[tipo] || !!documentos.value[tipo]
}

const removeDocument = (tipo: string) => {
  documentos.value[tipo] = null
  delete existingDocuments.value[tipo]
  // Cerrar el uploader si está abierto
  showDocumentUpload.value[tipo] = false
}

const toggleDocumentUpload = (tipo: string) => {
  showDocumentUpload.value[tipo] = !showDocumentUpload.value[tipo]
}

const getDocumentUrl = (tipo: string): string => {
  const documento = existingDocuments.value[tipo]
  if (!documento) return '#'
  
  // Si ya tenemos una URL completa
  if (documento.url && documento.url.startsWith('http')) {
    return documento.url
  }
  
  // Si tenemos ruta_archivo, construir URL
  if (documento.ruta_archivo) {
    let ruta = documento.ruta_archivo
    
    // Normalizar la ruta (eliminar / inicial si existe)
    if (ruta.startsWith('/')) {
      ruta = ruta.substring(1)
    }
    
    // Si la ruta ya incluye 'uploads/', usar tal cual
    if (ruta.includes('uploads/')) {
      return `/${ruta}`
    }
    
    // Si no, asumir que está en la carpeta uploads/documentos
    return `/uploads/documentos/${ruta}`
  }
  
  return '#'
}

const getDocumentInfo = (tipo: string): { exists: boolean, url: string, name: string } => {
  const existingDoc = existingDocuments.value[tipo]
  const newDoc = documentos.value[tipo]
  
  if (newDoc) {
    return {
      exists: true,
      url: URL.createObjectURL(newDoc),
      name: newDoc.name
    }
  }
  
  if (existingDoc) {
    return {
      exists: true,
      url: getDocumentUrl(tipo),
      name: existingDoc.nombre_archivo || 'Documento'
    }
  }
  
  return {
    exists: false,
    url: '#',
    name: ''
  }
}

const viewDocument = (tipo: string) => {
  const url = getDocumentUrl(tipo)
  if (url && url !== '#') {
    console.log('📄 Abriendo documento:', url)
    window.open(url, '_blank')
  } else {
    console.error('❌ No se puede abrir el documento:', tipo)
    alert('No se puede abrir el documento en este momento.')
  }
}

const handlePhotoUpdate = (file: File | null) => {
  fotoPerfil.value = file
}

const confirmPhoto = () => {
  showPhotoCropper.value = false
  // Aquí podrías mostrar una preview de la nueva foto si lo deseas
}

const cancelPhoto = () => {
  showPhotoCropper.value = false
  fotoPerfil.value = null
}

const validateDNI = async () => {
  const dni = hermanoData.value.dni
  const originalDni = originalData.value?.dni

  // Si el DNI no ha cambiado, es válido
  if (dni === originalDni) {
    dniStatus.value = { isValid: true, message: 'DNI válido' }
    return
  }

  // Validar formato
  if (!dni || dni.length !== 8 || !/^\d+$/.test(dni)) {
    dniStatus.value = { isValid: false, message: 'DNI debe tener 8 dígitos' }
    return
  }

  // Validar unicidad en el servidor
  try {
    const response = await $fetch(`/api/hermanos/check-duplicity?field=dni&value=${dni}`) as any
    if (response.is_duplicate) {
      dniStatus.value = { isValid: false, message: 'DNI ya está registrado' }
    } else {
      dniStatus.value = { isValid: true, message: 'DNI disponible' }
    }
  } catch (error) {
    console.error('Error validando DNI:', error)
    dniStatus.value = { isValid: false, message: 'Error validando DNI' }
  }
}

const loadEstados = async () => {
  try {
    const res = await $fetch('/api/estados/estados') as any
    if (res && res.success && Array.isArray(res.data)) {
      estados.value = res.data
    } else {
      estados.value = []
    }
  } catch (err) {
    console.error('Error cargando estados:', err)
    estados.value = []
  }
}

const loadCategoriasBase = async () => {
  try {
    const res = await $fetch('/api/hermanos/categorias') as any
    if (res && res.success && Array.isArray(res.data)) {
      categoriasBase.value = res.data
        .filter((c: any) => c.es_categoria_base)
        .map((c: any) => ({ id: String(c.id), nombre: c.nombre }))
    } else {
      categoriasBase.value = []
    }
  } catch (err) {
    console.error('Error cargando categorías base:', err)
    categoriasBase.value = []
  }
}

const loadCategoriasPrincipal = async () => {
  try {
    const res = await $fetch('/api/hermanos/categorias') as any
    if (res && res.success && Array.isArray(res.data)) {
      categoriasPrincipal.value = res.data
        .filter((c: any) => c.tipo_clasificacion === 'PRINCIPAL')
        .map((c: any) => ({ id: String(c.id), nombre: c.nombre }))
    } else {
      categoriasPrincipal.value = []
    }
  } catch (err) {
    console.error('Error cargando categorías principal:', err)
    categoriasPrincipal.value = []
  }
}

const loadCategoriasCuadrilla = async () => {
  try {
    const res = await $fetch('/api/hermanos/categorias/cuadrillas') as any
    categoriasCuadrilla.value = res.data
  } catch (err) {
    console.error('Error cargando categorías cuadrilla:', err)
    categoriasCuadrilla.value = []
  }
}

const loadDocuments = async () => {
  try {
    const response = await $fetch(`/api/hermanos/${hermanoId}/documentos`) as any
    if (response.success) {
      existingDocuments.value = response.data
      
      // Debug: ver las rutas de cada documento
      Object.keys(response.data).forEach(tipo => {
        const doc = response.data[tipo]
        if (doc) {
          console.log(`📄 ${tipo}:`, {
            ruta_archivo: doc.ruta_archivo,
            nombre_archivo: doc.nombre_archivo,
            url: doc.url,
            constructed_url: getDocumentUrl(tipo)
          })
        }
      })
    }
  } catch (error) {
    console.error('Error cargando documentos:', error)
  }
}

const validateForm = (): boolean => {
  errors.value = {}
  let isValid = true

  // Validaciones básicas
  if (!hermanoData.value.nombres?.trim()) {
    errors.value.nombres = 'Los nombres son obligatorios'
    isValid = false
  }

  if (!hermanoData.value.apellidos?.trim()) {
    errors.value.apellidos = 'Los apellidos son obligatorios'
    isValid = false
  }

  if (!hermanoData.value.dni || hermanoData.value.dni.length !== 8) {
    errors.value.dni = 'DNI debe tener 8 dígitos'
    isValid = false
  }

  if (!dniStatus.value.isValid) {
    errors.value.dni = dniStatus.value.message
    isValid = false
  }

  if (!hermanoData.value.categoria_principal) {
    errors.value.categoria_principal = 'La categoría principal es obligatoria'
    isValid = false
  }

  if (!hermanoData.value.estado) {
    errors.value.estado = 'El estado es obligatorio'
    isValid = false
  }

  // Validar ficha de registro
  if (!documentos.value.ficha_registro && !existingDocuments.value.ficha_registro) {
    errors.value.ficha_registro = 'La ficha de registro es obligatoria'
    isValid = false
  }

  return isValid
}

const submitForm = async () => {
  if (!validateForm()) {
    errors.value.general = 'Por favor, complete todos los campos requeridos y corrija los errores'
    window.scrollTo({ top: 0, behavior: 'smooth' })
    return
  }

  if (!hasChanges.value) {
    successMessage.value = 'No hay cambios para guardar'
    return
  }

  isSubmitting.value = true
  errors.value = {}
  successMessage.value = null

  try {
    const formDataToSend = new FormData()
    // Preparar datos para enviar
    const dataToUpdate = {
      ...hermanoData.value,
      // Convertir campos booleanos a números para la BD
      participa_parroquia: hermanoData.value.participa_parroquia === 'si' ? 1 : 0,
      miembro_comunidad: hermanoData.value.miembro_comunidad === 'si' ? 1 : 0,
      pertenece_otra_hermandad: hermanoData.value.pertenece_otra_hermandad === 'si' ? 1 : 0,
      familiar_en_institucion: hermanoData.value.familiar_en_institucion === 'si' ? 1 : 0,
      donacion_organos: hermanoData.value.donacion_organos === 'si' ? 1 : 0,
      alergias_medicamentos: hermanoData.value.alergias_medicamentos === 'si' ? 1 : 0,
      antecedentes_penales: hermanoData.value.antecedentes_penales === 'si' ? 1 : 0,
      antecedentes_judiciales: hermanoData.value.antecedentes_judiciales === 'si' ? 1 : 0,
      antecedentes_policiales: hermanoData.value.antecedentes_policiales === 'si' ? 1 : 0,
      obligaciones_alimentarias: hermanoData.value.obligaciones_alimentarias === 'si' ? 1 : 0,
      
      // Campos de ubicación
      region_nacimiento: hermanoData.value.departamento,
      provincia_nacimiento: hermanoData.value.provincia,
      distrito_nacimiento: hermanoData.value.distrito,
      
      // Campos de contacto
      telefono: hermanoData.value.telefono_fijo,
      celular: hermanoData.value.telefono_movil,
      
      // Grupo sanguíneo
      grupo_sanguineo: hermanoData.value.tipo_sangre,

      // Sacramentos como JSON
      sacramentos_recibidos: JSON.stringify(hermanoData.value.sacramentos_recibidos),
      actividades_interes: JSON.stringify(hermanoData.value.actividades_interes),
      restricciones_participacion: JSON.stringify(hermanoData.value.restricciones_participacion)
    }
 
    formDataToSend.append('hermano_data', JSON.stringify(dataToUpdate))

    // Agregar foto de perfil si existe
    if (fotoPerfil.value) {
      formDataToSend.append('foto_perfil', fotoPerfil.value)
    }

    // Agregar documentos
    Object.keys(documentos.value).forEach(key => {
      if (documentos.value[key]) {
        formDataToSend.append(`documento_${key}`, documentos.value[key] as File)
      }
    })


    // Llamar al endpoint de actualización
    const response = await $fetch(`/api/hermanos/${hermanoId}`, {
      method: 'PUT',
      body: formDataToSend
    }) as any

    if (response.success) {
      successMessage.value = 'Hermano actualizado exitosamente'
      
      // Recargar datos para actualizar el estado
      await loadHermanoData()
      
      // Redirigir después de guardar (opcional)
      setTimeout(() => {
        router.push('/hermanos')
      }, 2000)
      
    } else {
      errors.value.general = response.message || 'Error al actualizar el hermano'
    }
    
  } catch (err: any) {
    console.error('Error al actualizar hermano:', err)
    errors.value.general = `Error: ${err.data?.message || err.message || 'Error desconocido'}`
    window.scrollTo({ top: 0, behavior: 'smooth' })
  } finally {
    isSubmitting.value = false
  }
}

const cancelEdit = async () => {
  if (hasChanges.value) {
    if (!confirm('¿Está seguro de que desea salir? Los cambios no guardados se perderán.')) {
      return
    }
  }
  router.push('/hermanos')
}

const loadHermanoData = async () => {
  try {
    const response = await $fetch(`/api/hermanos/${hermanoId}`) as any
    if (response.success) {
      const data = response.data
      console.log('Datos del hermano cargados:', data)
      // Guardar datos originales para comparar cambios
      originalData.value = { ...data }
      // Mapear datos del endpoint a nuestro formato
      hermanoData.value = {
        id: data.id,
        codigo: data.codigo,
        codigo_prefijo: data.codigo?.split('-')[0] || 'HSM',
        codigo_sufijo: data.codigo?.split('-')[2] || 'A',
        nombres: data.nombres || '',
        apellidos: data.apellidos || '',
        dni: data.dni || '',
        email: data.email || '',
        categoria_base: data.categoria_base || '',
        categoria_principal: data.categorias[0]?.id || '',
        categoria_cuadrilla: data.cuadrillas[0]?.id || '',
        estado: data.estado_id || '',
        foto_url: data.foto || data.pic_user || '',

        fecha_nacimiento: data.fecha_nacimiento || '',
        lugar_nacimiento: data.lugar_nacimiento || '',
        estado_civil: data.estado_civil || '',
        numero_hijos: data.numero_hijos || null,
        direccion: data.direccion || '',
        distrito: data.distrito || '',
        provincia: data.provincia || '',
        departamento: data.departamento || '',
        telefono_fijo: data.telefono || '',
        telefono_movil: data.celular || '',
        profesion: data.profesion || '',
        ocupacion: data.ocupacion || '',

        participa_parroquia: data.participa_parroquia ? 'si' : 'no',
        nombre_parroquia: data.nombre_parroquia || '',
        miembro_comunidad: data.miembro_comunidad ? 'si' : 'no',
        nombre_comunidad: data.nombre_comunidad || '',
        pertenece_otra_hermandad: data.pertenece_otra_hermandad ? 'si' : 'no',
        nombre_rol_otra_hermandad: data.nombre_rol_otra_hermandad || '',
        numero_resolucion: data.numero_resolucion || '',
        sacramentos_recibidos: Array.isArray(data.sacramentos_recibidos) ? data.sacramentos_recibidos : [],
        fecha_confirmacion: data.fecha_confirmacion || '',

        familiar_en_institucion: data.familiar_en_institucion ? 'si' : 'no',
        familiar_nombre_p: data.familiar_nombre_p || '',
        familiar_n_parentesco: data.familiar_n_parentesco || '',

        regularidad_participacion: data.regularidad_participacion || '',
        actividades_interes: Array.isArray(data.actividades_interes) ? data.actividades_interes : [],
        restricciones_participacion: Array.isArray(data.restricciones_participacion) ? data.restricciones_participacion : [],
        especificar_restricciones: data.especificar_restricciones || '',

        tipo_sangre: data.grupo_sanguineo || '',
        donacion_organos: data.donacion_organos ? 'si' : 'no',
        alergias_medicamentos: data.alergias_medicamentos ? 'si' : 'no',
        especificar_alergias: data.especificar_alergias || '',
        enfermedades_cronicas: data.enfermedades_cronicas || '',
        contacto_emergencia_nombre: data.contacto_emergencia_nombre || data.contactoEmergencia?.nombre || '',
        telefono_emergencia: data.telefono_emergencia || data.contactoEmergencia?.telefono || '',
        parentesco_emergencia: data.parentesco_emergencia || data.contactoEmergencia?.parentesco || '',
        antecedentes_penales: data.antecedentes_penales ? 'si' : 'no',
        antecedentes_judiciales: data.antecedentes_judiciales ? 'si' : 'no',
        antecedentes_policiales: data.antecedentes_policiales ? 'si' : 'no',
        obligaciones_alimentarias: data.obligaciones_alimentarias ? 'si' : 'no'
      }

      // Cargar documentos existentes
      await loadDocuments()

    } else {
      errors.value.general = response.message || 'Error al cargar los datos del hermano'
    }
  } catch (err) {
    console.error('Error cargando datos del hermano:', err)
    errors.value.general = 'Error al cargar los datos del hermano'
  } finally {
    loading.value = false
  }
}

// Inicialización
onMounted(async () => {
  await Promise.all([
    loadEstados(),
    loadCategoriasBase(),
    loadCategoriasPrincipal(),
    loadCategoriasCuadrilla(),
    loadHermanoData()
  ])
})

// Watcher para validar DNI cuando cambia
watch(() => hermanoData.value.dni, (newDni, oldDni) => {
  if (newDni !== oldDni && newDni.length === 8) {
    validateDNI()
  }
})
</script>

<style scoped>
.uppercase-input {
  text-transform: uppercase;
}

.form-section {
  background: #faf5ff;
  border-radius: 0.5rem;
  padding: 1.5rem;
  margin-bottom: 2rem;
}

.form-title {
  font-size: 1.25rem;
  font-weight: 600;
  color: #6d28d9;
  margin-bottom: 1rem;
}

input[disabled] {
  background: #f3f4f6;
  color: #9ca3af;
}

/* Estilos para los botones flotantes */
.fixed {
  position: fixed;
  z-index: 50;
}

.bottom-6 {
  bottom: 1.5rem;
}

.right-6 {
  right: 1.5rem;
}
</style>