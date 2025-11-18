<template>
  <div class="min-h-screen bg-gray-50">
    <div class="bg-white shadow-sm border-b">
      <div class="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between py-6">
          <div class="flex items-center space-x-4">
            <NuxtLink to="/hermanos" class="inline-flex items-center text-sm font-medium text-gray-500 hover:text-gray-700">
              <svg class="mr-2 h-4 w-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7" /></svg>
              Volver a Hermanos
            </NuxtLink>
            <div>
              <h1 class="text-2xl font-bold text-gray-900">Editar Hermano</h1>
              <p class="text-sm text-gray-600 mt-1">Actualizar información del hermano en el sistema</p>
            </div>
          </div>
        </div>
      </div>
    </div>

    <div class="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <div class="bg-white shadow-lg rounded-lg p-6 space-y-8">
        <!-- Navegación de pasos - Clickeable para edición -->
        <div class="flex items-center space-x-2">
          <div v-for="(stepName, index) in steps" :key="index" class="flex-1">
            <button
              type="button"
              @click="currentStep = index + 1"
              :class="[
                'w-full text-center text-xs font-medium transition-colors duration-200 py-2 px-1 rounded cursor-pointer hover:bg-purple-50',
                currentStep === index + 1 ? 'text-purple-800 font-semibold bg-purple-100' : 'text-gray-600 hover:text-purple-600'
              ]"
            >
              <div class="font-bold">{{ index + 1 }}.</div>
              <div class="text-xs">{{ stepName }}</div>
            </button>
            <div 
              :class="[
                'h-1 mt-1 rounded-full transition-all duration-300',
                currentStep > index + 1 ? 'bg-purple-600' : currentStep === index + 1 ? 'bg-purple-400' : 'bg-gray-200'
              ]"
              :style="{ width: currentStep === index + 1 ? '100%' : currentStep > index + 1 ? '100%' : '0%' }"
            ></div>
          </div>
        </div>

        <form @submit.prevent="submitForm" class="space-y-6">
          <div v-if="errors.general" class="bg-red-100 border-l-4 border-red-500 text-red-700 p-4" role="alert">
            <p class="font-bold">Error:</p>
            <p>{{ errors.general }}</p>
          </div>

          <div v-if="successMessage" class="bg-green-100 border-l-4 border-green-500 text-green-700 p-4" role="alert">
            <p class="font-bold">¡Éxito!</p>
            <p>{{ successMessage }}</p>
          </div>

          <h2 class="text-xl font-semibold text-gray-900 border-b pb-2">
            Paso {{ currentStep }}: {{ steps[currentStep - 1] }}
          </h2>

          <div v-show="currentStep === 1" class="grid grid-cols-1 md:grid-cols-2 gap-6">
            
            <div class="md:col-span-2 space-y-4 p-4 border rounded-md bg-purple-50">
              <label class="block text-sm font-medium text-gray-700">
                Código de Hermano (Auto-generado)
              </label>
              <div class="flex items-center space-x-2">
                <div class="flex-1">
                  <div class="flex items-center space-x-2">
                    <select v-model="formData.codigo_prefijo" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm">
                      <option v-for="p in prefijos" :key="p.id" :value="p.valor">{{ p.valor }}</option>
                    </select>
                    <button type="button" class="ml-2 text-sm text-purple-600 hover:underline" @click="showNewPrefijo = !showNewPrefijo">{{ showNewPrefijo ? 'Cancelar' : 'Agregar' }}</button>
                  </div>

                  <div v-if="showNewPrefijo" class="mt-2 flex space-x-2">
                    <input type="text" v-model="newPrefijoValue" placeholder="Nuevo prefijo" class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm sm:text-sm" />
                    <button type="button" class="px-3 py-2 bg-purple-600 text-white rounded-md" :disabled="creatingPrefijo" @click="createCorrelativo('prefijo')">{{ creatingPrefijo ? 'Creando...' : 'Crear' }}</button>
                  </div>
                </div>
                <span class="text-2xl font-bold text-gray-500">-</span>
                <div class="flex-none">
                  <input type="text" :value="formData.dni.length === 8 ? formData.dni : 'XXXXXXXX'" disabled class="mt-1 block w-28 text-center px-3 py-2 border border-gray-300 rounded-md shadow-sm bg-gray-100 sm:text-sm"/>
                </div>
                <span class="text-2xl font-bold text-gray-500">-</span>
                <div class="flex-1">
                  <div class="flex items-center space-x-2">
                    <select v-model="formData.codigo_sufijo" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm">
                      <option v-for="s in sufijos" :key="s.id" :value="s.valor">{{ s.valor }}</option>
                    </select>
                    <button type="button" class="ml-2 text-sm text-purple-600 hover:underline" @click="showNewSufijo = !showNewSufijo">{{ showNewSufijo ? 'Cancelar' : 'Agregar' }}</button>
                  </div>

                  <div v-if="showNewSufijo" class="mt-2 flex space-x-2">
                    <input type="text" v-model="newSufijoValue" placeholder="Nuevo sufijo" class="block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm sm:text-sm" />
                    <button type="button" class="px-3 py-2 bg-purple-600 text-white rounded-md" :disabled="creatingSufijo" @click="createCorrelativo('sufijo')">{{ creatingSufijo ? 'Creando...' : 'Crear' }}</button>
                  </div>
                </div>
              </div>
              <p class="text-sm font-semibold text-purple-700 mt-1">
                Código Final: <span class="font-bold">{{ codigoHermano }}</span>
              </p>
            </div>

            <div>
              <label for="dni" class="block text-sm font-medium text-gray-700">DNI/Número de documento *</label>
              <input 
                type="text" 
                id="dni" 
                v-model="formData.dni" 
                maxlength="8" 
                class="mt-1 block w-full px-3 py-2 border rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
                :class="{ 'border-red-500': !dniStatus.isValid, 'border-green-500': dniStatus.isValid && formData.dni.length === 8 }"
              />
              <p :class="['mt-2 text-sm', !dniStatus.isValid ? 'text-red-600' : dniStatus.message ? 'text-green-600' : 'text-gray-500']">
                {{ dniStatus.message || (formData.dni.length !== 8 && 'Debe contener 8 dígitos.') }}
              </p>
            </div>

            <div>
              <label for="email" class="block text-sm font-medium text-gray-700">Email</label>
              <input 
                type="email" 
                id="email" 
                v-model="formData.email" 
                class="mt-1 block w-full px-3 py-2 border rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
                :class="{ 'border-red-500': !emailStatus.isValid, 'border-green-500': emailStatus.isValid && formData.email.length > 0 && /\S+@\S+\.\S+/.test(formData.email) }"
              />
              <p :class="['mt-2 text-sm', !emailStatus.isValid ? 'text-red-600' : emailStatus.message ? 'text-green-600' : 'text-gray-500']">
                {{ emailStatus.message }}
              </p>
            </div>
            <div>
              <label for="apellidos" class="block text-sm font-medium text-gray-700">Apellidos</label>
              <input type="text" id="apellidos" v-model="formData.apellidos" 
              class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm uppercase-input" 
                @input="formData.apellidos = $event.target.value.toUpperCase()"
              :class="{ 'border-red-500': errors.apellidos }" />
              <p v-if="errors.apellidos" class="mt-2 text-sm text-red-600">{{ errors.apellidos }}</p>
            </div>
            <div>
              <label for="nombres" class="block text-sm font-medium text-gray-700">Nombres</label>
              <input 
                type="text" 
                id="nombres" 
                v-model="formData.nombres"
                @input="formData.nombres = $event.target.value.toUpperCase()"
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm uppercase-input" 
                :class="{ 'border-red-500': errors.nombres }" 
              />
              <p v-if="errors.nombres" class="mt-2 text-sm text-red-600">{{ errors.nombres }}</p>
            </div>
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">Foto de Perfil</label>
              
              <PhotoCropper v-model="fotoPerfil" />
              <p class="mt-2 text-sm text-gray-500">Opcional. Se recomienda foto tipo carné.</p>
            </div>

            <div class="md:col-span-2 space-y-4">
    
              <p v-if="errors.categoria_base" class="mt-2 text-sm text-red-600">{{ errors.categoria_base }}</p>

             

              <!-- Bloque de prueba rápida: 5 selects para verificar consultas a la BD -->
              <div class="mt-6 p-4 border rounded-md bg-purple-50">
                <div class="flex items-center justify-between mb-3">
                  <h4 class="text-md font-semibold">Elegir Categoría del hermano</h4>
                </div>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
            
                  <div class="grid grid-cols-3 gap-3 items-center">
                    <label class="col-span-1 text-sm font-medium text-gray-700">Categorías Principales</label>
                    <div class="col-span-2">
                      <select v-model="testSelected.categoria_principal" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm">
                        <option value="">- seleccionar -</option>
                        <option v-if="isLoadingCategoriasPrincipales" disabled>Cargando categorías...</option>
                        <option v-else v-for="c in categoriasPrincipales" :key="c.id" :value="c.id">{{ c.nombre }}</option>
                      </select>
                    </div>
                  </div>

                  <!-- Estado al lado de Categoría Base -->
                  <div class="grid grid-cols-3 gap-3 items-center">
                    <label class="col-span-1 text-sm font-medium text-gray-700">Estado</label>
                    <div class="col-span-2">
                      <select v-model="testSelected.estado" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm">
                        <option value="">- seleccionar -</option>
                        <option v-for="s in estados" :key="s.id" :value="s.id">{{ s.codigo }}</option>
                      </select>
                    </div>
                  </div>

                  <div v-if="testShowCuadrillas" class="grid grid-cols-3 gap-3 items-start">
                    <label class="col-span-1 text-sm font-medium text-gray-700">Cuadrillas</label>
                    <div class="col-span-2">
                      <select v-model="testSelected.cuadrilla" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm">
                        <option value="">- seleccionar -</option>
                        <option v-if="isLoadingCuadrillas" disabled>Cargando cuadrillas...</option>
                        <option v-else v-for="n in cuadrillas" :key="n" :value="n">Cuadrilla {{ n }}</option>
                      </select>
                      <div v-if="testSelected.cuadrilla" class="mt-2">
                        <label class="block text-sm font-medium text-gray-700">Rol en la Cuadrilla</label>
                        <select v-model="testSelected.rol" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm">
                          <option value="">- seleccionar rol -</option>
                          <option v-for="r in testRoles" :key="r" :value="r">{{ r.replace('_',' ') }}</option>
                        </select>
                      </div>
                    </div>
                  </div>

                  <div v-if="testShowTipos" class="grid grid-cols-3 gap-3 items-center">
                    <label class="col-span-1 text-sm font-medium text-gray-700">Tipos de Instrumento</label>
                    <div class="col-span-2">
                      <select v-model="testSelected.tipo_instrumento" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm">
                        <option value="">- seleccionar -</option>
                        <option v-if="isLoadingTiposInstrumentoTest" disabled>Cargando tipos...</option>
                        <option v-else v-for="t in tiposInstrumentoTest" :key="t" :value="t">{{ t }}</option>
                      </select>
                    </div>
                  </div>

                  <div v-if="testShowInstrumentos">
                    <label class="block text-sm font-medium text-gray-700">Instrumentos</label>
                    <div v-if="testShowInstrumentos" class="flex items-start space-x-2">
                      <select v-model="testSelected.instrumento" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm">
                        <option value="">- seleccionar -</option>
                        <option v-if="isLoadingInstrumentosTest" disabled> Cargando instrumentos... </option>
                        <option v-else v-for="inst in instrumentosTest" :key="inst.id" :value="inst.id">{{ inst.nombre }} ({{ inst.tipo_instrumento }})</option>
                      </select>
                      <button type="button" class="mt-1 px-3 py-2 bg-blue-600 text-white rounded-md shadow" @click="openAddInstrumentModal">Agregar</button>
                    </div>
                  </div>
                  <!-- Botón para agregar la categoría principal seleccionada a la caja de arriba (solo si es Hermano Activo) -->
                  <div class="md:col-span-2 mt-3">
                    <button v-if="esHermanoActivo" type="button" class="px-3 py-2 bg-green-600 text-white rounded-md" :disabled="!testSelected.categoria_principal" @click="addSelectedCategory">Agregar categoría</button>
                    <p v-else class="text-sm text-gray-500 mt-2">La adición de categorías solo está disponible cuando la Categoría Base es Principal es Banda o Cargadores.</p>
                  </div>
                </div>
                <!-- Tooltip/nota contextual debajo del último select de la sección -->
                <p class="mt-2 text-xs text-gray-500" :title="categoriaTooltip">{{ categoriaTooltip }}</p>
                <!-- Modal/inline: Crear nuevo instrumento -->
                <div v-if="showAddInstrumentModal" class="mt-4 p-4 border rounded-md bg-white shadow">
                  <h5 class="text-sm font-semibold mb-2">Crear nuevo instrumento</h5>
                  <div class="grid grid-cols-1 gap-2">
                    <div>
                      <label class="block text-xs font-medium text-gray-700">Tipo de instrumento</label>
                      <input type="text" v-model="newInstrumentTipo" placeholder="Ej: Metales" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md sm:text-sm" />
                    </div>
                    <div>
                      <label class="block text-xs font-medium text-gray-700">Nombre</label>
                      <input type="text" v-model="newInstrumentName" placeholder="Nombre del instrumento" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md sm:text-sm" />
                    </div>
                    
                    <div>
                      <label class="block text-xs font-medium text-gray-700">Descripción (opcional)</label>
                      <input type="text" v-model="newInstrumentDescr" placeholder="Breve descripción" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md sm:text-sm" />
                    </div>
                    <div class="flex space-x-2 pt-2">
                      <button type="button" class="px-3 py-2 bg-blue-600 text-white rounded-md" :disabled="creatingInstrument || !newInstrumentName || !newInstrumentTipo" @click="createInstrumentForTipo">{{ creatingInstrument ? 'Creando...' : 'Crear' }}</button>
                      <button type="button" class="px-3 py-2 bg-gray-200 text-gray-700 rounded-md" @click="showAddInstrumentModal = false">Cancelar</button>
                    </div>
                    <p v-if="newInstrumentError" class="mt-2 text-sm text-red-600">{{ newInstrumentError }}</p>
                  </div>
                </div>
              </div>
              <p v-if="formData.categoria_base === 'aspirante'" class="mt-2 text-sm text-gray-500 italic">
                La categoría **Aspirante** no permite categorías adicionales.
              </p>
            </div>
          </div>

          <div v-show="currentStep === 2" class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label for="fecha_nacimiento" class="block text-sm font-medium text-gray-700">Fecha de nacimiento</label>
              <input type="date" id="fecha_nacimiento" v-model="formData.fecha_nacimiento" :max="new Date().toISOString().split('T')[0]" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.fecha_nacimiento }" />
              <p v-if="errors.fecha_nacimiento" class="mt-2 text-sm text-red-600">{{ errors.fecha_nacimiento }}</p>
            </div>
            <div>
              <label for="lugar_nacimiento" class="block text-sm font-medium text-gray-700">Lugar de nacimiento</label>
              <input type="text" id="lugar_nacimiento" v-model="formData.lugar_nacimiento" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.lugar_nacimiento }" />
              <p v-if="errors.lugar_nacimiento" class="mt-2 text-sm text-red-600">{{ errors.lugar_nacimiento }}</p>
            </div>
            <div>
              <label for="estado_civil" class="block text-sm font-medium text-gray-700">Estado civil</label>
              <select id="estado_civil" v-model="formData.estado_civil" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.estado_civil }">
                <option value="">Seleccionar...</option>
                <option value="Soltero">Soltero</option>
                <option value="Matrimonio Religioso">Matrimonio Religioso</option>
                <option value="Matrimonio Civil">Matrimonio Civil</option>
                <option value="Conviviente">Conviviente</option>
              </select>
              <p v-if="errors.estado_civil" class="mt-2 text-sm text-red-600">{{ errors.estado_civil }}</p>
            </div>
            <div>
              <label for="numero_hijos" class="block text-sm font-medium text-gray-700">Número de hijos</label>
              <input type="number" id="numero_hijos" v-model.number="formData.numero_hijos" min="0" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" />
            </div>
            <div class="md:col-span-2">
              <label for="direccion" class="block text-sm font-medium text-gray-700">Dirección completa</label>
              <textarea id="direccion" v-model="formData.direccion" rows="2" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.direccion }"></textarea>
              <p v-if="errors.direccion" class="mt-2 text-sm text-red-600">{{ errors.direccion }}</p>
            </div>
            <div>
              <label for="departamento" class="block text-sm font-medium text-gray-700">Departamento</label>
              <select id="departamento" v-model="formData.departamento" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.departamento }">
                <option value="">Seleccionar departamento</option>
                <option v-for="dep in departamentos" :key="dep" :value="dep">{{ dep }}</option>
              </select>
              <p v-if="errors.departamento" class="mt-2 text-sm text-red-600">{{ errors.departamento }}</p>
            </div>
            <div>
              <label for="provincia" class="block text-sm font-medium text-gray-700">Provincia</label>
              <select id="provincia" v-model="formData.provincia" :disabled="!formData.departamento" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.provincia }">
                <option value="">Seleccionar provincia</option>
                <option v-for="prov in provinciasFiltradas" :key="prov" :value="prov">{{ prov }}</option>
              </select>
              <p v-if="errors.provincia" class="mt-2 text-sm text-red-600">{{ errors.provincia }}</p>
            </div>
            <div>
              <label for="distrito" class="block text-sm font-medium text-gray-700">Distrito</label>
              <input 
                type="text" 
                id="distrito" 
                v-model="formData.distrito" 
                @input="formData.distrito = $event.target.value.toUpperCase()"
                class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm uppercase-input" 
                :class="{ 'border-red-500': errors.distrito }"
              />
              <p v-if="errors.distrito" class="mt-2 text-sm text-red-600">{{ errors.distrito }}</p>
            </div>
           

            <div>
  <label for="telefono_fijo" class="block text-sm font-medium text-gray-700">Teléfono fijo</label>
  <input 
    type="tel" 
    id="telefono_fijo" 
    :value="formData.telefono_fijo"
    @input="formData.telefono_fijo = $event.target.value.replace(/\D/g, '').replace(/(\d{2})(\d{0,2})(\d{0,2})/, (_, g1, g2, g3) => g2 ? `${g1} ${g2}${g3 ? ` ${g3}` : ''}` : g1)"
    placeholder="xx xx xx"
    maxlength="8"
    class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
  />
</div>

<div>
  <label for="telefono_movil" class="block text-sm font-medium text-gray-700">Teléfono móvil</label>
  <input 
    type="tel" 
    id="telefono_movil" 
    :value="formData.telefono_movil"
    @input="formData.telefono_movil = $event.target.value.replace(/\D/g, '').replace(/(\d{3})(\d{0,3})(\d{0,3})/, (_, g1, g2, g3) => g2 ? `${g1} ${g2}${g3 ? ` ${g3}` : ''}` : g1)"
    placeholder="xxx xxx xxx"
    maxlength="11"
    class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
    :class="{ 'border-red-500': errors.telefono_movil }" 
  />
  <p v-if="errors.telefono_movil" class="mt-2 text-sm text-red-600">{{ errors.telefono_movil }}</p>
</div>

            <div>
              <label for="profesion" class="block text-sm font-medium text-gray-700">Profesión</label>
              <select id="profesion" v-model="formData.profesion" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm">
                <option value="">Seleccionar profesión</option>
                <option v-for="prof in profesiones" :key="prof" :value="prof">{{ prof }}</option>
              </select>
            </div>
            <div>
              <label for="ocupacion" class="block text-sm font-medium text-gray-700">Ocupación</label>
              <input type="text" id="ocupacion" v-model="formData.ocupacion" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" />
            </div>
          </div>

          <div v-show="currentStep === 3" class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">¿Participa en alguna parroquia?</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.participa_parroquia" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.participa_parroquia" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>
            <div v-if="formData.participa_parroquia === 'si'">
              <label for="nombre_parroquia" class="block text-sm font-medium text-gray-700">Nombre de parroquia</label>
              <input type="text" id="nombre_parroquia" v-model="formData.nombre_parroquia" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.nombre_parroquia }" />
              <p v-if="errors.nombre_parroquia" class="mt-2 text-sm text-red-600">{{ errors.nombre_parroquia }}</p>
            </div>
            <div v-else></div>

            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">¿Miembro de comunidad católica?</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.miembro_comunidad" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.miembro_comunidad" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>
            <div v-if="formData.miembro_comunidad === 'si'">
              <label for="nombre_comunidad" class="block text-sm font-medium text-gray-700">Nombre de comunidad</label>
              <input type="text" id="nombre_comunidad" v-model="formData.nombre_comunidad" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.nombre_comunidad }" />
              <p v-if="errors.nombre_comunidad" class="mt-2 text-sm text-red-600">{{ errors.nombre_comunidad }}</p>
            </div>
            <div v-else></div>

            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">¿Pertenece a otra hermandad?</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.pertenece_otra_hermandad" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.pertenece_otra_hermandad" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>
            <div v-if="formData.pertenece_otra_hermandad === 'si'">
              <label for="nombre_rol_otra_hermandad" class="block text-sm font-medium text-gray-700">Nombre y rol en otra hermandad</label>
              <input type="text" id="nombre_rol_otra_hermandad" v-model="formData.nombre_rol_otra_hermandad" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.nombre_rol_otra_hermandad }" />
              <p v-if="errors.nombre_rol_otra_hermandad" class="mt-2 text-sm text-red-600">{{ errors.nombre_rol_otra_hermandad }}</p>
            </div>
            <div v-if="formData.pertenece_otra_hermandad === 'si'">
              <label for="numero_resolucion" class="block text-sm font-medium text-gray-700">Nº de Resolución</label>
              <input type="text" id="numero_resolucion" v-model="formData.numero_resolucion" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" />
            </div>
            <div v-else></div>

            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">¿Algún familiar pertenece a la institución?</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.familiar_en_institucion" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.familiar_en_institucion" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>

            <div v-if="formData.familiar_en_institucion === 'si'">
              <label for="familiar_nombre_p" class="block text-sm font-medium text-gray-700">Especifique Nombre</label>
              <input type="text" id="familiar_nombre_p" v-model="formData.familiar_nombre_p" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" />
            </div>
            <div v-if="formData.familiar_en_institucion === 'si'">
              <label for="familiar_n_parentesco" class="block text-sm font-medium text-gray-700">Especifique Parentesco</label>
              <input type="text" id="familiar_n_parentesco" v-model="formData.familiar_n_parentesco" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" />
            </div>
            <div v-else></div>


            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">Sacramentos recibidos</label>
              <div class="mt-2 space-y-3">
                
                <div class="flex items-center justify-between p-2 border rounded-md">
                  <label class="inline-flex items-center">
                    <input type="checkbox" value="bautizo" v-model="formData.sacramentos_recibidos" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                    <span class="ml-2 text-gray-700">Bautizo</span>
                  </label>
                  <div v-if="formData.sacramentos_recibidos.includes('bautizo')">
                      <DocumentUploader
                        v-model="documentos"
                        tipo="bautizo"
                        label="Certificado de Bautizo (Opcional)"
                        :maxSize="10485760"
                        :existingFile="documentosExistentes['bautizo']"
                      />
                  </div>
                </div>

                <div class="flex items-center justify-between p-2 border rounded-md">
                  <label class="inline-flex items-center">
                    <input type="checkbox" value="primera_comunion" v-model="formData.sacramentos_recibidos" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                    <span class="ml-2 text-gray-700">Primera Comunión</span>
                  </label>
                  <div v-if="formData.sacramentos_recibidos.includes('primera_comunion')">
                    <DocumentUploader
                      v-model="documentos"
                      tipo="primera_comunion"
                      label="Certificado de Comunión (Opcional)"
                      :maxSize="10485760"
                      :existingFile="documentosExistentes['primera_comunion']"
                    />
                  </div>
                </div>

                <div class="flex items-center justify-between p-2 border rounded-md">
                  <label class="inline-flex items-center">
                    <input type="checkbox" value="confirmacion" v-model="formData.sacramentos_recibidos" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                    <span class="ml-2 text-gray-700">Confirmación</span>
                  </label>
                  <div class="flex flex-col space-y-2" v-if="formData.sacramentos_recibidos.includes('confirmacion')">
                      <DocumentUploader
                        v-model="documentos"
                        tipo="confirmacion"
                        label="Certificado de Confirmación (Opcional)"
                        :maxSize="10485760"
                        :existingFile="documentosExistentes['confirmacion']"
                      />
                  </div>
                </div>

                <div v-if="['casado_religioso', 'matrimonio_civil'].includes(formData.estado_civil)" class="flex items-center justify-between p-2 border rounded-md">
                  <label class="inline-flex items-center">
                    <input type="checkbox" value="matrimonio" v-model="formData.sacramentos_recibidos" class="form-checkbox h-4 w-4 text-purple-600 rounded" disabled />
                    <span class="ml-2 text-gray-700 font-medium">Matrimonio (Basado en Estado Civil)</span>
                  </label>
                  <div>
                    <DocumentUploader
                      v-model="documentos"
                      tipo="matrimonio_civil"
                      label="Partida de Matrimonio (Opcional)"
                      :maxSize="10485760"
                      :existingFile="documentosExistentes['matrimonio_civil']"
                    />
                  </div>
                </div>

              </div>
              <p v-if="errors.sacramentos_recibidos" class="mt-2 text-sm text-red-600">{{ errors.sacramentos_recibidos }}</p>
            </div>
          </div>

          <div v-show="currentStep === 4" class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div class="md:col-span-2">
              <label for="regularidad_participacion" class="block text-sm font-medium text-gray-700">Regularidad de participación *</label>
              <select id="regularidad_participacion" v-model="formData.regularidad_participacion" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.regularidad_participacion }">
                <option value="">Seleccionar...</option>
                <option value="siempre">Siempre (Procesiones y Actividades)</option>
                <option value="ocasional">Ocasionalmente</option>
                <option value="reservado">Solo para actos internos</option>
              </select>
              <p v-if="errors.regularidad_participacion" class="mt-2 text-sm text-red-600">{{ errors.regularidad_participacion }}</p>
            </div>
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">Actividades de interés (Selección Múltiple)</label>
              <div class="mt-2 space-y-2">
                <label class="inline-flex items-center mr-4">
                  <input type="checkbox" value="formacion" v-model="formData.actividades_interes" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Formación Pastoral</span>
                </label>
                <label class="inline-flex items-center mr-4">
                  <input type="checkbox" value="social" v-model="formData.actividades_interes" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Obra Social/Caridad</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="checkbox" value="liturgia" v-model="formData.actividades_interes" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Liturgia</span>
                </label>
              </div>
            </div>
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">Restricciones de participación</label>
              <div class="mt-2 space-y-2">
                <label class="inline-flex items-center mr-4">
                  <input type="checkbox" value="medicas" v-model="formData.restricciones_participacion" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Médicas</span>
                </label>
                <label class="inline-flex items-center mr-4">
                  <input type="checkbox" value="laborales" v-model="formData.restricciones_participacion" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Laborales</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="checkbox" value="otras" v-model="formData.restricciones_participacion" class="form-checkbox h-4 w-4 text-purple-600 rounded" />
                  <span class="ml-2 text-gray-700">Otras (Especificar)</span>
                </label>
              </div>
            </div>
            <div v-if="formData.restricciones_participacion.includes('otras')" class="md:col-span-2">
              <label for="especificar_restricciones" class="block text-sm font-medium text-gray-700">Especificar otras restricciones</label>
              <textarea id="especificar_restricciones" v-model="formData.especificar_restricciones" rows="2" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm"></textarea>
            </div>
           
          </div>

          <div v-show="currentStep === 5" class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <h3 class="md:col-span-2 font-semibold text-gray-800">Información Médica</h3>
            
            <div>
              <label for="tipo_sangre" class="block text-sm font-medium text-gray-700">Tipo de sangre *</label>
              <select id="tipo_sangre" v-model="formData.tipo_sangre" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.tipo_sangre }">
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
              <p v-if="errors.tipo_sangre" class="mt-2 text-sm text-red-600">{{ errors.tipo_sangre }}</p>
            </div>
            <div>
              <label class="block text-sm font-medium text-gray-700">¿Donación de órganos? *</label>
              <div class="mt-1 space-x-4 flex" :class="{ 'border-red-500': errors.donacion_organos }">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.donacion_organos" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.donacion_organos" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">¿Alergias a medicamentos? *</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.alergias_medicamentos" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.alergias_medicamentos" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>
            <div v-if="formData.alergias_medicamentos === 'si'" class="md:col-span-2">
              <label for="especificar_alergias" class="block text-sm font-medium text-gray-700">Especificar alergias *</label>
              <textarea id="especificar_alergias" v-model="formData.especificar_alergias" rows="2" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.especificar_alergias }"></textarea>
              <p v-if="errors.especificar_alergias" class="mt-2 text-sm text-red-600">{{ errors.especificar_alergias }}</p>
            </div>
            <div class="md:col-span-2">
              <label for="enfermedades_cronicas" class="block text-sm font-medium text-gray-700">Enfermedades crónicas</label>
              <textarea id="enfermedades_cronicas" v-model="formData.enfermedades_cronicas" rows="2" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm"></textarea>
            </div>

            <h3 class="md:col-span-2 font-semibold text-gray-800 pt-4 border-t">Contacto de Emergencia</h3>
            
            <div>
              <label for="contacto_emergencia_nombre" class="block text-sm font-medium text-gray-700">Contacto de emergencia (nombre) *</label>
              <input type="text" id="contacto_emergencia_nombre" v-model="formData.contacto_emergencia_nombre" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.contacto_emergencia_nombre }" />
              <p v-if="errors.contacto_emergencia_nombre" class="mt-2 text-sm text-red-600">{{ errors.contacto_emergencia_nombre }}</p>
            </div>
         

<div>
  <label for="telefono_emergencia" class="block text-sm font-medium text-gray-700">Celular de Emergencia </label>
  <input 
    type="tel" 
    id="telefono_emergencia" 
    :value="formData.telefono_emergencia"
    @input="formData.telefono_emergencia = $event.target.value.replace(/\D/g, '').replace(/(\d{3})(\d{0,3})(\d{0,3})/, (_, g1, g2, g3) => g2 ? `${g1} ${g2}${g3 ? ` ${g3}` : ''}` : g1)"
    placeholder="xxx xxx xxx"
    maxlength="11"
    class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" 
    :class="{ 'border-red-500': errors.telefono_emergencia }" 
  />
  <p v-if="errors.telefono_movil" class="mt-2 text-sm text-red-600">{{ errors.telefono_movil }}</p>
</div>



            
            <div>
              <label for="parentesco_emergencia" class="block text-sm font-medium text-gray-700">Parentesco *</label>
              <input type="text" id="parentesco_emergencia" v-model="formData.parentesco_emergencia" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-purple-500 focus:border-purple-500 sm:text-sm" :class="{ 'border-red-500': errors.parentesco_emergencia }" />
              <p v-if="errors.parentesco_emergencia" class="mt-2 text-sm text-red-600">{{ errors.parentesco_emergencia }}</p>
            </div>

            <h3 class="md:col-span-2 font-semibold text-gray-800 pt-4 border-t">Antecedentes Legales</h3>

            <div class="md:col-span-2 space-y-2 p-2 border rounded-md">
              <label class="block text-sm font-medium text-gray-700">Antecedentes Penales *</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.antecedentes_penales" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.antecedentes_penales" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
                <div class="ml-auto">
                    <DocumentUploader
                      v-model="documentos"
                      tipo="antecedentes_penales"
                      label="Antecedente Penal (Opcional)"
                      :maxSize="10485760"
                      :existingFile="documentosExistentes['antecedentes_penales']"
                    />
                </div>
              </div>
            </div>
            
            <div class="md:col-span-2 space-y-2 p-2 border rounded-md">
              <label class="block text-sm font-medium text-gray-700">Antecedentes Judiciales *</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.antecedentes_judiciales" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.antecedentes_judiciales" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
                 <div class="ml-auto">
                    <DocumentUploader
                      v-model="documentos"
                      tipo="antecedentes_judiciales"
                      label="Antecedente Judicial (Opcional)"
                      :maxSize="10485760"
                      :existingFile="documentosExistentes['antecedentes_judiciales']"
                    />
                </div>
              </div>
            </div>

            <div class="md:col-span-2 space-y-2 p-2 border rounded-md">
              <label class="block text-sm font-medium text-gray-700">Antecedentes Policiales *</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.antecedentes_policiales" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.antecedentes_policiales" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
                <div class="ml-auto">
                    <DocumentUploader
                      v-model="documentos"
                      tipo="antecedentes_policiales"
                      label="Antecedente Policial (Opcional)"
                      :maxSize="10485760"
                      :existingFile="documentosExistentes['antecedentes_policiales']"
                    />
                </div>
              </div>
            </div>
            
            <!-- FICHA DE REGISTRO DEL HERMANO -->
            <div class="md:col-span-2 p-4 border-2 border-purple-300 rounded-lg bg-purple-50">
              <div class="flex items-center space-x-3 mb-3">
                <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                </svg>
                <h4 class="text-lg font-semibold text-purple-800">Ficha de Registro del Hermano *</h4>
              </div>
              <p class="text-sm text-gray-700 mb-3">
                Sube la ficha de registro oficial del hermano. Este documento es <strong>obligatorio</strong> para completar el registro.
                <br/>
                <span class="text-purple-600 font-medium">Formatos aceptados: PDF, PNG, JPG (máximo 10MB)</span>
              </p>
              <DocumentUploader
                v-model="documentos"
                tipo="ficha_registro"
                label="Subir Ficha de Registro"
                :maxSize="10485760"
                :required="true"
                :existingFile="documentosExistentes['ficha_registro']"
              />
            </div>
            
            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700">Obligaciones alimentarias *</label>
              <div class="mt-1 space-x-4 flex">
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.obligaciones_alimentarias" value="si" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">Sí</span>
                </label>
                <label class="inline-flex items-center">
                  <input type="radio" v-model="formData.obligaciones_alimentarias" value="no" class="form-radio h-4 w-4 text-purple-600" />
                  <span class="ml-2 text-gray-700">No</span>
                </label>
              </div>
            </div>
          </div>


          <div class="flex justify-between pt-6 border-t mt-6">
            <button 
              type="button" 
              @click="prevStep" 
              :disabled="currentStep === 1 || isSubmitting"
              class="inline-flex items-center px-4 py-2 border border-gray-300 shadow-sm text-sm font-medium rounded-md text-gray-700 bg-white hover:bg-gray-50 disabled:opacity-50"
            >
              <svg class="mr-2 h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18" /></svg>
              Anterior
            </button>

            <button 
              v-if="currentStep < steps.length"
              type="button" 
              @click="nextStep" 
              :disabled="isSubmitting"
              class="inline-flex items-center px-4 py-2 border border-transparent shadow-sm text-sm font-medium rounded-md text-white bg-purple-600 hover:bg-purple-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-purple-500 disabled:opacity-50"
            >
              Siguiente
              <svg class="ml-2 h-5 w-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M14 5l7 7m0 0l-7 7m7-7H3" /></svg>
            </button>

            <button 
              v-else
              type="submit" 
              :disabled="isSubmitting"
              class="inline-flex items-center px-4 py-2 border border-transparent shadow-sm text-sm font-medium rounded-md text-white bg-green-600 hover:bg-green-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-green-500 disabled:opacity-50"
            >
              <svg v-if="isSubmitting" class="animate-spin -ml-1 mr-3 h-5 w-5 text-white" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4" fill="none" stroke-linecap="round" stroke-dasharray="80" stroke-dashoffset="60" /></svg>
              {{ isSubmitting ? 'Actualizando...' : (hermanoId ? 'Actualizar Información' : 'Finalizar Registro') }}
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>
  <!-- Modal de Registro Exitoso -->
<ModalRegistroHermano
  :show="showModalRegistro"
  :hermano-data="hermanoRegistrado"
  @close="showModalRegistro = false"
  @nuevo-registro="handleNuevoRegistro"
  @ver-fotocheck="showFotocheck = true"
/>
  <!-- Fotocheck modal (kept inside the single <template> via v-if on a div) -->
  <div v-if="showFotocheck" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
    <div class="bg-white rounded-lg shadow-lg p-6 w-96">
      <h3 class="text-lg font-semibold mb-2">Fotocheck generado</h3>
      <div class="text-sm text-gray-700 mb-3">Imprima o descargue este fotocheck</div>
      <div class="flex items-start gap-4">
        <div class="w-36 h-48 bg-gray-100 flex items-center justify-center">
          <img v-if="fotocheckImageURL" :src="fotocheckImageURL" class="object-cover w-full h-full" />
        </div>
        <div class="flex-1 text-sm text-gray-800">
          <div class="font-semibold text-lg">{{ fotocheckData.nombres }}</div>
          <div class="text-xs text-gray-600 mt-1">Código: <span class="font-mono">{{ fotocheckData.codigo }}</span></div>
          <div class="text-xs text-gray-600">DNI: {{ fotocheckData.dni }}</div>
          <div class="text-xs text-gray-600">Categoría: {{ fotocheckData.categoria_base }}</div>
          <div class="text-xs text-gray-600">Subcategorías: <span class="block mt-1">{{ formatSubcategorias(fotocheckData.subcategorias) }}</span></div>
          <div class="text-xs text-gray-600">Estado: {{ fotocheckData.estado || 'N/A' }}</div>
          <div class="text-xs text-gray-600">Dirección: {{ fotocheckData.direccion || 'N/A' }}</div>
          <div class="text-xs text-gray-600">Teléfono: {{ fotocheckData.telefono || 'N/A' }}</div>
          <div class="text-xs text-gray-600">Contacto de emergencia: {{ fotocheckData.contacto_emergencia || 'N/A' }}</div>
        </div>
        <div class="w-20 flex flex-col items-center">
          <img v-if="fotocheckQR" :src="fotocheckQR" class="w-20 h-20" />
        </div>
      </div>
      <div class="mt-4 flex justify-end space-x-2">
        <button @click="printFotocheck" class="px-3 py-1 bg-blue-600 text-white rounded">Imprimir</button>
        <button @click="showFotocheck = false" class="px-3 py-1 border rounded">Cerrar</button>
      </div>
    </div>
  </div>

  <!-- Botones Flotantes Centrados (solo en modo edición) -->
  <div v-if="hermanoId" class="fixed bottom-6 left-1/2 transform -translate-x-1/2 z-40 flex items-center gap-4">
    <button 
      @click="submitForm"
      :disabled="isSubmitting"
      class="flex items-center gap-2 px-8 py-4 bg-gradient-to-r from-purple-600 to-purple-700 text-white font-semibold rounded-full shadow-2xl hover:shadow-purple-500/50 hover:scale-105 transform transition-all duration-200 disabled:opacity-50 disabled:cursor-not-allowed"
    >
      <svg v-if="isSubmitting" class="animate-spin h-5 w-5" fill="none" viewBox="0 0 24 24">
        <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
        <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
      </svg>
      <svg v-else class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15" />
      </svg>
      <span>{{ isSubmitting ? 'Actualizando...' : 'Actualizar Datos' }}</span>
    </button>

    <button 
      @click="$router.push('/hermanos')"
      class="flex items-center gap-2 px-8 py-4 bg-gradient-to-r from-gray-600 to-gray-700 text-white font-semibold rounded-full shadow-2xl hover:shadow-gray-500/50 hover:scale-105 transform transition-all duration-200"
    >
      <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
      </svg>
      <span>Salir</span>
    </button>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, watch, onMounted } from 'vue'
import qrcode from 'qrcode'
import { useHermanosApi } from '~/composables/useHermanosApi';
import { useLocation } from '~/composables/useLocation';

// 1. Corrección de rutas relativas
import DocumentUploader from '~/components/DocumentUploader.vue';
import PhotoCropper from '~/components/PhotoCropper.vue';
import HermanoCategoriasMultiples from '~/components/HermanoCategoriasMultiples.vue';

// En la sección de imports, agregar:
import ModalRegistroHermano from '~/components/ModalRegistroHermano.vue';
// --- Interfaces de Tipos (Definición de la estructura de datos) ---

// Document uploads container
interface Documentos {
  bautizo?: File | null
  primera_comunion?: File | null
  confirmacion?: File | null
  matrimonio_civil?: File | null
  antecedentes_penales?: File | null
  antecedentes_judiciales?: File | null
  antecedentes_policiales?: File | null
  ficha_registro?: File | null
  [key: string]: File | null | undefined
}
// Helper to format subcategorias safely
const formatSubcategorias = (subs: any[] | undefined) => {
  if (!subs || !Array.isArray(subs) || subs.length === 0) return 'N/A'
  return subs.map((s: any) => s.nombre_completo || s.nombre || String(s)).join(', ')
}

// Use a generic record for v-model bindings in templates
const documentos = ref<Record<string, File | null>>({
  bautizo: null,
  primera_comunion: null,
  confirmacion: null,
  matrimonio_civil: null,
  antecedentes_penales: null,
  antecedentes_judiciales: null,
  antecedentes_policiales: null,
  ficha_registro: null
})

// Documentos existentes cargados de la base de datos
const documentosExistentes = ref<Record<string, any>>({})

// Después de las otras refs, agregar:
const showModalRegistro = ref(false)
const hermanoRegistrado = ref({
  id: '',
  codigo: '',
  nombres: '',
  apellidos: '',
  dni: ''
})

interface ValidationStatus {
  isValid: boolean
  message: string
}

interface Correlativo {
  id: string
  valor: string
  tipo: 'prefijo' | 'sufijo'
}

interface HermanoData {
  // Paso 1: Datos Básicos y Categorización
  codigo_prefijo: string
  codigo_sufijo: string
  nombres: string
  apellidos: string
  dni: string
  email: string
  categoria_base: string // ID de categoría principal
  categoria_principal_id?: string // ID de categoría seleccionada
  cuadrilla_id?: string // ID de cuadrilla
  rol_cuadrilla?: string // Rol en cuadrilla
  instrumentos?: any[] // Instrumentos seleccionados
  categorias_adicionales: any[] // Usado por HermanoCategoriasMultiples
  fecha_registro?: string // Auto-generada

  // Paso 2: Información Personal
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

  // Paso 3: Información Religiosa
  participa_parroquia: 'si' | 'no'
  nombre_parroquia: string
  miembro_comunidad: 'si' | 'no'
  nombre_comunidad: string
  pertenece_otra_hermandad: 'si' | 'no'
  nombre_rol_otra_hermandad: string
  sacramentos_recibidos: string[]
  fecha_confirmacion: string

  // Familiar en institución
  familiar_en_institucion: 'si' | 'no'
  familiar_nombre_p: string
  familiar_n_parentesco: string

  // Paso 4: Disponibilidad y Participación
  regularidad_participacion: string
  actividades_interes: string[]
  restricciones_participacion: string[]
  especificar_restricciones: string
  fecha_ingreso_cuadrilla?: string
  // cargo_actual removed per requirements

  // Paso 5: Información Adicional y Médica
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
  estado: string
}

// --- Utilidades ---
import { onUnmounted } from 'vue'

// --- Limpieza de timeouts y abort controllers ---
const timeouts: ReturnType<typeof setTimeout>[] = []
const abortControllers: AbortController[] = []

const debounce = <T extends (...args: any[]) => any>(func: T, wait: number) => {
  let timeout: ReturnType<typeof setTimeout> | null = null;
  return function(this: ThisParameterType<T>, ...args: Parameters<T>) {
    const context = this;
    const later = function() {
      timeout = null;
      func.apply(context, args);
    };
    if (timeout) {
      clearTimeout(timeout);
    }
    timeout = setTimeout(later, wait);
    if (timeout) timeouts.push(timeout);
  };
};

onUnmounted(() => {
  // Limpiar todos los timeouts pendientes
  timeouts.forEach(t => clearTimeout(t));
  // Cancelar todas las peticiones fetch pendientes
  abortControllers.forEach(ctrl => ctrl.abort());
})

const { update } = useHermanosApi();
const { hermanos, loading, error, createHermano, checkDni, checkEmail, fetchCorrelativos, createCorrelativo: createCorrelativoApi } = useHermanos();
const { profesiones, departamentos, provincias, distritos: allDistritos } = useLocation();

const router = useRouter();
const route = useRoute();
const hermanoId = computed(() => route.params.id as string)

// Estados para cargar datos del hermano
const loadingHermano = ref(true)
const hermanoOriginal = ref<any>(null)

// Función para cargar los datos del hermano
const cargarDatosHermano = async () => {
  if (!hermanoId.value) {
    errors.value.general = 'ID de hermano no válido'
    loadingHermano.value = false
    return
  }
  
  loadingHermano.value = true
  try {
    const response = await $fetch(`/api/hermanos/${hermanoId.value}`)
    
    if (response.success && response.data) {
      hermanoOriginal.value = response.data
      const h = response.data
      
      // Llenar formData con los datos existentes
      formData.value.codigo_prefijo = h.codigo_prefijo || ''
      formData.value.codigo_sufijo = h.codigo_sufijo || ''
      formData.value.dni = h.dni || ''
      formData.value.email = h.email || ''
      formData.value.apellidos = h.apellidos || ''
      formData.value.nombres = h.nombres || ''
      formData.value.fecha_nacimiento = h.fecha_nacimiento ? h.fecha_nacimiento.split('T')[0] : ''
      formData.value.lugar_nacimiento = h.lugar_nacimiento || ''
      formData.value.estado_civil = h.estado_civil || ''
      formData.value.numero_hijos = h.numero_hijos || 0
      formData.value.direccion = h.direccion || ''
      formData.value.departamento = h.departamento || ''
      formData.value.provincia = h.provincia || ''
      formData.value.distrito = h.distrito || ''
      formData.value.telefono_fijo = h.telefono_fijo || ''
      formData.value.telefono_movil = h.telefono_movil || ''
      formData.value.profesion = h.profesion || ''
      formData.value.ocupacion = h.ocupacion || ''
      formData.value.participa_parroquia = h.participa_parroquia || 'no'
      formData.value.nombre_parroquia = h.nombre_parroquia || ''
      formData.value.miembro_comunidad = h.miembro_comunidad || 'no'
      formData.value.nombre_comunidad = h.nombre_comunidad || ''
      formData.value.pertenece_otra_hermandad = h.pertenece_otra_hermandad || 'no'
      formData.value.nombre_rol_otra_hermandad = h.nombre_rol_otra_hermandad || ''
      formData.value.numero_resolucion = h.numero_resolucion || ''
      formData.value.familiar_en_institucion = h.familiar_en_institucion || 'no'
      formData.value.familiar_nombre_p = h.familiar_nombre_p || ''
      formData.value.familiar_n_parentesco = h.familiar_n_parentesco || ''
      formData.value.sacramentos_recibidos = h.sacramentos_recibidos || []
      formData.value.fecha_bautizo = h.fecha_bautizo ? h.fecha_bautizo.split('T')[0] : ''
      formData.value.fecha_primera_comunion = h.fecha_primera_comunion ? h.fecha_primera_comunion.split('T')[0] : ''
      formData.value.fecha_confirmacion = h.fecha_confirmacion ? h.fecha_confirmacion.split('T')[0] : ''
      formData.value.fecha_matrimonio = h.fecha_matrimonio ? h.fecha_matrimonio.split('T')[0] : ''
      formData.value.regularidad_participacion = h.regularidad_participacion || ''
      formData.value.actividades_interes = h.actividades_interes || []
      formData.value.restricciones_participacion = h.restricciones_participacion || []
      formData.value.especificar_restricciones = h.especificar_restricciones || ''
      formData.value.fecha_ingreso_cuadrilla = h.fecha_ingreso_cuadrilla ? h.fecha_ingreso_cuadrilla.split('T')[0] : new Date().toISOString().split('T')[0]
      formData.value.tipo_sangre = h.tipo_sangre || ''
      formData.value.donacion_organos = h.donacion_organos || 'no'
      formData.value.alergias_medicamentos = h.alergias_medicamentos || 'no'
      formData.value.especificar_alergias = h.especificar_alergias || ''
      formData.value.enfermedades_cronicas = h.enfermedades_cronicas || ''
      formData.value.contacto_emergencia_nombre = h.contacto_emergencia_nombre || ''
      formData.value.telefono_emergencia = h.telefono_emergencia || ''
      formData.value.parentesco_emergencia = h.parentesco_emergencia || ''
      formData.value.antecedentes_penales = h.antecedentes_penales || 'no'
      formData.value.antecedentes_judiciales = h.antecedentes_judiciales || 'no'
      formData.value.antecedentes_policiales = h.antecedentes_policiales || 'no'
      formData.value.obligaciones_alimentarias = h.obligaciones_alimentarias || 'no'
      formData.value.estado = h.estado || 'HABILITADO'
      
      // Cargar categorías si existen
      if (h.categoria_principal_id) {
        testSelected.value.categoria_principal = h.categoria_principal_id
      }
      if (h.cuadrilla_id) {
        testSelected.value.cuadrilla = h.cuadrilla_id
      }
      if (h.rol_cuadrilla) {
        testSelected.value.rol = h.rol_cuadrilla
      }
      
      // Cargar documentos existentes
      try {
        const docsResponse = await $fetch(`/api/hermanos/${hermanoId.value}/documentos`) as any
        if (docsResponse.success && docsResponse.data) {
          documentosExistentes.value = docsResponse.data
        }
      } catch (err) {
        console.warn('No se pudieron cargar documentos existentes:', err)
      }
      
      loadingHermano.value = false
    } else {
      errors.value.general = response.message || 'No se pudo cargar el hermano'
      loadingHermano.value = false
    }
  } catch (err: any) {
    console.error('Error cargando hermano:', err)
    errors.value.general = err.message || 'Error al cargar los datos del hermano'
    loadingHermano.value = false
  }
}

const provinciasFiltradas = computed(() => {
  if (formData.value.departamento) {
    return provincias.value[formData.value.departamento] || [];
  }
  return [];
});

const distritosFiltrados = computed(() => {
  if (formData.value.provincia) {
    return allDistritos.value[formData.value.provincia] || [];
  }
  return [];
});
const isSubmitting = ref(false)
const successMessage = ref<string | null>(null)
const errors = ref<Record<string, string>>({})

const printFotocheck = () => {
  const w = window.open('', '_blank')
  if (!w) return
  const html = `<!doctype html><html><head><meta charset="utf-8"><title>Fotocheck</title><style>body{font-family:Arial,Helvetica,sans-serif;padding:20px} .card{width:350px;border:1px solid #ccc;padding:12px;border-radius:6px;display:flex;gap:12px} .photo{width:120px;height:160px;object-fit:cover;border:1px solid #999} .info{flex:1} .qr{width:80px;height:80px}</style></head><body><div class="card"><div><h3 style="margin:0">${fotocheckData.value.nombres || ''}</h3><div style="font-size:12px">Código: <strong>${fotocheckData.value.codigo || ''}</strong></div><div style="font-size:12px">DNI: ${fotocheckData.value.dni || ''}</div><div style="font-size:12px">Estado: ${fotocheckData.value.estado || ''}</div><div style="font-size:12px">Categoría: ${fotocheckData.value.categoria_base || ''}</div><div style="font-size:12px">Subcategorías: ${(fotocheckData.value.subcategorias && fotocheckData.value.subcategorias.length) ? fotocheckData.value.subcategorias.map((s:any)=>s.nombre_completo||s.nombre||s).join(', ') : 'N/A'}</div><div style="font-size:12px">Dirección: ${fotocheckData.value.direccion || ''}</div><div style="font-size:12px">Tel: ${fotocheckData.value.telefono || ''}</div><div style="font-size:12px">Contacto: ${fotocheckData.value.contacto_emergencia || ''}</div></div>${fotocheckImageURL.value?`<div><img src="${fotocheckImageURL.value}" class="photo"/></div>`:''}${fotocheckQR.value?`<div style="padding-left:8px"><img src="${fotocheckQR.value}" class="qr"/></div>`:''}</div></body></html>`
  w.document.write(html)
  w.document.close()
  w.focus()
  setTimeout(() => { w.print(); w.close() }, 500)
}

// --- Estado del Formulario ---
const currentStep = ref(1)
const steps = [
  'Datos Básicos y Categorización',
  'Información Personal Completa',
  'Información Religiosa',
  'Disponibilidad y Participación',
  'Información Médica y Legal'
];

const initialFormData: HermanoData = {
  codigo_prefijo: 'HSM',
  codigo_sufijo: 'A',
  nombres: '',
  apellidos: '',
  dni: '',
  email: '',
  categoria_base: '',
  categoria_principal_id: '',
  cuadrilla_id: '',
  rol_cuadrilla: '',
  instrumentos: [],
  categorias_adicionales: [],
  fecha_registro: new Date().toISOString().split('T')[0],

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
  sacramentos_recibidos: [],
  fecha_confirmacion: '',

  // Familiar en institución
  familiar_en_institucion: 'no',
  familiar_nombre_p: '',
  familiar_n_parentesco: '',

  regularidad_participacion: '',
  actividades_interes: [],
  restricciones_participacion: [],
  especificar_restricciones: '',
  // fecha de ingreso a cuadrilla (si aplica)
  fecha_ingreso_cuadrilla: new Date().toISOString().split('T')[0],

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
  obligaciones_alimentarias: 'no',
  estado: 'HABILITADO',
};

const formData = ref<HermanoData>({ ...initialFormData })
const fotoPerfil = ref<File | null>(null)

// Fotocheck helpers
const showFotocheck = ref(false)
const fotocheckData = ref<any>({})
const fotocheckImageURL = ref<string | null>(null)
const fotocheckQR = ref<string | null>(null)

// Estados (cargados desde public/estados.json)
const estados = ref<{id: string, nombre: string, tipo: string}[]>([])

const loadEstados = async () => {
  try {
    const res = await $fetch('/api/estados/estados') as any
    if (res && res.success && Array.isArray(res.data)) {
      estados.value = res.data
    } else {
      estados.value = []
    }
  } catch (err: any) {
    console.error('Error cargando estados:', err)
    // Fallback a una lista local si la API falla
    estados.value = [
      { id: '1', nombre: 'HABILITADO', tipo: 'HABILITADO' },
      { id: '2', nombre: 'SUSPENDIDO', tipo: 'SUSPENDIDO' },
      { id: '3', nombre: 'FALLECIDO', tipo: 'FALLECIDO' }
    ]
  }
}

const handleNuevoRegistro = () => {
  // Resetear el formulario
  formData.value = { ...initialFormData }
  fotoPerfil.value = null
  documentos.value = {
    bautizo: null,
    primera_comunion: null,
    confirmacion: null,
    matrimonio_civil: null,
    antecedentes_penales: null,
    antecedentes_judiciales: null,
    antecedentes_policiales: null
  }
  
  // Resetear estados
  currentStep.value = 1
  errors.value = {}
  successMessage.value = null
  
  // Recargar datos iniciales si es necesario
  fetchInitialData()
}

// Add missing refs for estado creation UI
const newEstadoValue = ref('')
const showNewEstado = ref(false)
const creatingEstado = ref(false)

const createEstado = async () => {
  const v = newEstadoValue.value && newEstadoValue.value.trim()
  if (!v) return
  creatingEstado.value = true
  try {
    const res = await $fetch('/api/estados', { method: 'POST', body: { valor: v } }) as any
    if (res && res.success) {
      estados.value.push(res.data)
      formData.value.estado = res.data
      newEstadoValue.value = ''
      showNewEstado.value = false
    } else {
      console.error('No se pudo crear estado', res)
    }
  } catch (err: any) {
    console.error('Error creando estado:', err)
  } finally {
    creatingEstado.value = false
  }
}
/* Eliminado: declaración duplicada de documentos */

// --- Datos Dinámicos ---
const correlativos = ref<Correlativo[]>([])
// UI helpers for creating new prefijo/sufijo inline
const showNewPrefijo = ref(false)
const newPrefijoValue = ref('')
const creatingPrefijo = ref(false)
const showNewSufijo = ref(false)
const newSufijoValue = ref('')
const creatingSufijo = ref(false)

const createCorrelativo = async (tipo: 'prefijo' | 'sufijo') => {
  try {
    if (tipo === 'prefijo') {
      if (!newPrefijoValue.value || !newPrefijoValue.value.trim()) return
      creatingPrefijo.value = true
    } else {
      if (!newSufijoValue.value || !newSufijoValue.value.trim()) return
      creatingSufijo.value = true
    }

    const valor = (tipo === 'prefijo' ? newPrefijoValue.value : newSufijoValue.value).trim()

    const res = await $fetch('/api/config/correlativos', {
      method: 'POST',
      body: { valor, tipo }
    }) as any

    if (res && res.success) {
      // push new correlativo into local list so selects refresh immediately
      correlativos.value.push(res.data)
      if (tipo === 'prefijo') {
        formData.value.codigo_prefijo = valor
        showNewPrefijo.value = false
        newPrefijoValue.value = ''
      } else {
        formData.value.codigo_sufijo = valor
        showNewSufijo.value = false
        newSufijoValue.value = ''
      }
    } else {
      errors.value.general = res?.message || 'No se pudo crear el correlativo.'
    }
  } catch (err: any) {
    console.error('Error creando correlativo:', err)
    errors.value.general = err?.data?.message || err?.message || 'Error al crear correlativo.'
  } finally {
    creatingPrefijo.value = false
    creatingSufijo.value = false
  }
}
const categoriasBase = ref<{ id: string, nombre: string }[]>([])

// Helpers para detectar la categoría base seleccionada (soporte nombre desde BD o claves legacy)
const esHermanoActivo = computed(() => {
  const val = formData.value.categoria_base
  if (!val) return false
  // If val is an id from DB, lookup name
  const found = categoriasBase.value.find(c => c.id === val)
  if (found) return (found.nombre || '').toLowerCase().includes('hermano') && (found.nombre || '').toLowerCase().includes('activo')
  // Fallback: legacy key
  return String(val).toLowerCase().includes('hermano') && String(val).toLowerCase().includes('activo')
})

const esAspirante = computed(() => {
  const val = formData.value.categoria_base
  if (!val) return false
  const found = categoriasBase.value.find(c => c.id === val)
  if (found) return (found.nombre || '').toLowerCase().includes('aspirante')
  return String(val).toLowerCase().includes('aspirante')
})

const esNinosJovenes = computed(() => {
  const val = formData.value.categoria_base
  if (!val) return false
  const found = categoriasBase.value.find(c => c.id === val)
  if (found) return (found.nombre || '').toLowerCase().includes('niños') || (found.nombre || '').toLowerCase().includes('ninos') || (found.nombre || '').toLowerCase().includes('jóvenes') || (found.nombre || '').toLowerCase().includes('jovenes')
  return /ninos|niñ|joven/i.test(String(val))
})

// --- Bloque de prueba: 5 selects ---
const testSelected = ref({
  categoria_base: '',
  categoria_principal: '',
  cuadrilla: '',
  rol: '',
  tipo_instrumento: '',
  instrumento: '',
  estado: ''
})

const categoriasPrincipales = ref<{ id: string; nombre: string }[]>([])
const cuadrillas = ref<number[]>([])
const tiposInstrumentoTest = ref<string[]>([])
const instrumentosTest = ref<any[]>([])
// Roles list for the test flow (cuadrillas)
const testRoles = ref<string[]>(['Delegado','Sub_delegado','Capataz','Secretario','Cargador'])
// State for adding new instrument from UI
const showAddInstrumentModal = ref(false)
const newInstrumentTipo = ref('')
const newInstrumentName = ref('')
const newInstrumentDescr = ref('')
const newInstrumentCategoria = ref('')
const newInstrumentError = ref('')
const creatingInstrument = ref(false)

const openAddInstrumentModal = () => {
  // prefill tipo from selected tipo_instrumento if available
  newInstrumentTipo.value = testSelected.value.tipo_instrumento || ''
  // prefill categoria selection from the chosen categoria_principal if available
  newInstrumentCategoria.value = testSelected.value.categoria_principal || ''
  newInstrumentName.value = ''
  newInstrumentDescr.value = ''
  newInstrumentError.value = ''
  showAddInstrumentModal.value = true
}

const createInstrumentForTipo = async () => {
  if (!newInstrumentName.value || !newInstrumentTipo.value) return
  creatingInstrument.value = true
  try {
    const payload: any = {
      nombre: newInstrumentName.value.trim(),
      tipo_instrumento: newInstrumentTipo.value,
      descripcion: newInstrumentDescr.value || ''
    }
    // Prefer explicit categoria selected in modal, fallback to the testSelected.categoria_principal
    if (newInstrumentCategoria.value) payload.categoria_id = newInstrumentCategoria.value
    else if (testSelected.value.categoria_principal) payload.categoria_id = testSelected.value.categoria_principal
    const res = await $fetch('/api/hermanos/categorias/instrumentos', { method: 'POST', body: payload }) as any
    if (res && res.success) {
      newInstrumentError.value = ''
      // Refresh instrumentos list for the tipo and select the new one
      await loadInstrumentosTest(newInstrumentTipo.value)
      // select new instrument if present in instrumentosTest
      const found = instrumentosTest.value.find(i => String(i.id) === String(res.data.insertId || res.data.id || ''))
      if (found) testSelected.value.instrumento = String(found.id)
      else if (instrumentosTest.value.length > 0) testSelected.value.instrumento = String(instrumentosTest.value[0].id)
      showAddInstrumentModal.value = false
    } else {
      console.error('No se pudo crear instrumento:', res)
      newInstrumentError.value = res.message || 'Error al crear instrumento.'
    }
    } catch (err) {
    console.error('Error creando instrumento:', err)
    const e: any = err
    newInstrumentError.value = e?.message || String(e)
  } finally {
    creatingInstrument.value = false
  }
}
// Loading flags for the test selects
const isLoadingCategoriasPrincipales = ref(false)
const isLoadingCuadrillas = ref(false)
const isLoadingTiposInstrumentoTest = ref(false)
const isLoadingInstrumentosTest = ref(false)

const loadCategoriasPrincipales = async () => {
  isLoadingCategoriasPrincipales.value = true
  try {
    // Llamar al endpoint con el parámetro para obtener solo las categorías principales
    const res = await $fetch('/api/hermanos/categorias?tipo_clasificacion=PRINCIPAL') as any;
    if (res && res.success && Array.isArray(res.data)) {
      // El backend ya nos da los datos filtrados, solo necesitamos mapearlos.
      categoriasPrincipales.value = res.data.map((c: any) => ({ 
        id: String(c.id), 
        nombre: c.nombre 
      }));
    } else {
      categoriasPrincipales.value = [];
    }
  } catch (err) {
    console.error('Error cargando categorias principales', err);
    categoriasPrincipales.value = [];
  } finally {
    isLoadingCategoriasPrincipales.value = false
  }
}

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

const loadTiposInstrumentoTest = async () => {
  isLoadingTiposInstrumentoTest.value = true
  try {
    const res = await $fetch('/api/hermanos/categorias/tipos') as any
    if (res && res.success && Array.isArray(res.data)) tiposInstrumentoTest.value = res.data
  } catch (err) {
    console.error('Error cargando tipos de instrumento', err)
    tiposInstrumentoTest.value = ['Metales','Maderas','Percusión']
  } finally {
    isLoadingTiposInstrumentoTest.value = false
  }
}

const loadInstrumentosTest = async (tipo?: string) => {
  isLoadingInstrumentosTest.value = true
  try {
    const params = tipo ? `?tipo=${encodeURIComponent(tipo)}` : ''
    const res = await $fetch(`/api/hermanos/categorias/instrumentos${params}`) as any
    if (res && res.success && Array.isArray(res.data)) instrumentosTest.value = res.data
  } catch (err) {
    console.error('Error cargando instrumentos:', err)
    instrumentosTest.value = []
  } finally {
    isLoadingInstrumentosTest.value = false
  }
}

watch(() => testSelected.value.tipo_instrumento, (val) => {
  if (val) loadInstrumentosTest(val)
  else instrumentosTest.value = []
})

// Computed flags to control visibility of test selects

const testBaseName = computed(() => {
  const id = testSelected.value.categoria_base
  if (!id) return ''
  const found = categoriasBase.value.find(c => c.id === id)
  return (found?.nombre || '').toLowerCase()
})

const testShowCategoriaPrincipal = computed(() => {
  // Only show principales when the selected base is 'hermanos activos'
  const name = testBaseName.value
  return name.includes('herman') && name.includes('activo')
})

const testPrincipalName = computed(() => {
  const id = testSelected.value.categoria_principal
  if (!id) return ''
  const found = categoriasPrincipales.value.find(c => c.id === id)
  return (found?.nombre || '').toLowerCase()
})

const testShowCuadrillas = computed(() => {
  const name = testPrincipalName.value
  return name.includes('cargador') || name.includes('cargadores')
})

const testShowBanda = computed(() => {
  const name = testPrincipalName.value
  return name.includes('banda')
})

const testShowTipos = computed(() => testShowBanda.value)

// Only show instrumentos when a categoria_principal is selected and a tipo de instrumento is chosen
const testShowInstrumentos = computed(() => !!testSelected.value.categoria_principal && !!testSelected.value.tipo_instrumento)

// Tooltip / nota contextual para la sección de selección de categoría/instrumentos
const categoriaTooltip = computed(() => {
  if (!testSelected.value.categoria_principal) {
    return 'Si seleciona categoría cargadores, deberá elegir cuadrilla y roles.'
  }
  if (!testSelected.value.tipo_instrumento) {
    return 'Seleccione un tipo de instrumento para cargar los instrumentos disponibles.'
  }
  return 'Seleccione un instrumento o presione Agregar para crear uno nuevo asociado al tipo seleccionado.'
})

// Lista temporal de categorías agregadas en la UI (solo título de la categoría principal)
const addedCategories = ref<string[]>([])

const addSelectedCategory = () => {
  // Solo aplicar si es Hermano Activo y hay una categoria_principal seleccionada
  if (!esHermanoActivo.value) return
  const baseId = testSelected.value.categoria_base
  if (!baseId) return
  const foundBase = categoriasBase.value.find(c => c.id === baseId)
  const title = (foundBase?.nombre || `Categoria ${baseId}`)
  addedCategories.value.push(title)
  // Reiniciar selects para permitir nueva selección, pero mantener categoria_base
  testSelected.value.categoria_principal = ''
  testSelected.value.cuadrilla = ''
  testSelected.value.rol = ''
  testSelected.value.tipo_instrumento = ''
  testSelected.value.instrumento = ''
}

const removeAddedCategory = (index: number) => {
  addedCategories.value.splice(index, 1)
}

onMounted(async () => {
  // mantener las otras cargas previas
  await Promise.all([fetchInitialData(), loadEstados(), loadTiposInstrumentoTest()])
  // load base categories and set initial lists
  await loadCategoriasPrincipales()
  loadCuadrillas()
})

// Watchers para la lógica encadenada de selects de prueba
watch(() => testSelected.value.categoria_base, (val) => {
  // cuando el usuario selecciona categoria base, cargar categorias principales filtradas
  if (val) {
    // Only fetch principales if base is 'hermanos activos' (to avoid unnecessary queries)
    const found = categoriasBase.value.find(c => c.id === val)
    const name = (found?.nombre || '').toLowerCase()
    if (name.includes('herman') && name.includes('activo')) {
      loadCategoriasPrincipales(val)
    } else {
      categoriasPrincipales.value = []
    }
    // reset downstream selections
    testSelected.value.categoria_principal = ''
    testSelected.value.cuadrilla = ''
    testSelected.value.tipo_instrumento = ''
    testSelected.value.instrumento = ''
  } else {
    categoriasPrincipales.value = []
  }
})

watch(() => documentos.value.antecedentes_penales, (newFile) => {
  if (newFile) {
    formData.value.antecedentes_penales = 'si'
  }
})

watch(() => documentos.value.antecedentes_judiciales, (newFile) => {
  if (newFile) {
    formData.value.antecedentes_judiciales = 'si'
  }
})

watch(() => documentos.value.antecedentes_policiales, (newFile) => {
  if (newFile) {
    formData.value.antecedentes_policiales = 'si'
  }
})

watch(() => testSelected.value.categoria_principal, (val) => {
  // activar cuadrillas o tipos según la categoría principal seleccionada
  if (!val) {
    testSelected.value.cuadrilla = ''
    testSelected.value.tipo_instrumento = ''
    testSelected.value.rol = ''
    instrumentosTest.value = []
    return
  }
  const found = categoriasPrincipales.value.find(c => c.id === val)
  const nombre = (found?.nombre || '').toLowerCase()
  if (nombre.includes('cargador') || nombre.includes('cargadores')) {
    // cargar cuadrillas desde BD pasando categoria principal id
    loadCuadrillas(val)
  } else {
    // do not load cuadrillas when not relevant
    cuadrillas.value = []
    testSelected.value.rol = ''
  }
  if (nombre.includes('banda')) {
    // prepare tipos (already loaded) and clear instrumento
    testSelected.value.tipo_instrumento = ''
    testSelected.value.instrumento = ''
  } else {
    // clear tipos/instrumentos when not banda
    testSelected.value.tipo_instrumento = ''
    instrumentosTest.value = []
  }
})


// --- Lógica de Validación de Unicidad (DNI/Email) ---
// Estado inicial: DNI es obligatorio (vacío -> error), email no muestra "Disponible" cuando está vacío
const dniStatus = ref<ValidationStatus>({ isValid: false, message: 'DNI campo obligatorio' })
const emailStatus = ref<ValidationStatus>({ isValid: true, message: '' })

const checkUniqueness = async (field: 'dni' | 'email', value: string, minLength: number) => {
  const statusRef = field === 'dni' ? dniStatus : emailStatus
  // Se asume que el caller ya valida longitud/formato mínimo
  statusRef.value = { isValid: true, message: 'Validando...' }
  const controller = new AbortController()
  abortControllers.push(controller)
  try {
    const response = await fetch(`/api/hermanos/check-duplicity?field=${field}&value=${value}`, { signal: controller.signal })
    const data = await response.json()
    if (data.is_duplicate) {
      statusRef.value = { isValid: false, message: `${field.toUpperCase()} ya está registrado.` }
      errors.value[field] = statusRef.value.message
    } else {
      statusRef.value = { isValid: true, message: `${field.toUpperCase()} Disponible.` }
      delete errors.value[field]
    }
  } catch (err: any) {
    if (err?.name === 'AbortError') return // Ignorar si fue abortado
    console.error('Error al validar unicidad:', err)
    statusRef.value = { isValid: false, message: `Error al validar ${field}.` }
    errors.value[field] = statusRef.value.message
  }
}

// Debounce para evitar sobrecarga en la API
const debouncedCheckDNI = debounce((value: string) => {
  if (!value || value.trim() === '') {
    dniStatus.value = { isValid: false, message: 'DNI campo obligatorio' }
    errors.value.dni = dniStatus.value.message
    return
  }
  if (value.length === 8) {
    // Si estamos editando y el DNI no ha cambiado, no validar
    if (hermanoOriginal.value && hermanoOriginal.value.dni === value) {
      dniStatus.value = { isValid: true, message: 'DNI actual' }
      delete errors.value.dni
      return
    }
    // limpiar error previo y validar unicidad solo si cambió
    delete errors.value.dni
    checkUniqueness('dni', value, 8)
  } else {
    dniStatus.value = { isValid: false, message: 'DNI debe tener 8 dígitos.' }
    errors.value.dni = dniStatus.value.message
  }
}, 500)

// Opción 2: Directamente en el v-model
const textoMayusculas2 = ref('')

const debouncedCheckEmail = debounce((value: string) => {
  // Si está vacío, no marcar como disponible ni mostrar mensaje
  if (!value || value.trim() === '') {
    emailStatus.value = { isValid: true, message: '' }
    delete errors.value.email
    return
  }
  // Si estamos editando y el email no ha cambiado, no validar
  if (hermanoOriginal.value && hermanoOriginal.value.email === value) {
    emailStatus.value = { isValid: true, message: 'Email actual' }
    delete errors.value.email
    return
  }
  // Simple check de formato antes de llamar al API
  if (/\S+@\S+\.\S+/.test(value)) {
    delete errors.value.email
    checkUniqueness('email', value, 5)
  } else {
    emailStatus.value = { isValid: false, message: 'Email con formato inválido.' }
    errors.value.email = emailStatus.value.message
  }
}, 500)

// Watchers para la validación
watch(() => formData.value.dni, (newVal) => {
  // Dejar que el debounce maneje mensajes y validación
  debouncedCheckDNI(newVal)
})

watch(() => formData.value.email, (newVal) => {
  if (!newVal || newVal.trim() === '') {
    emailStatus.value = { isValid: true, message: '' }
    delete errors.value.email
    return
  }
  emailStatus.value = { isValid: true, message: 'Validando...' }
  debouncedCheckEmail(newVal)
})

// --- Lógica de Código de Hermano ---
const codigoHermano = computed(() => {
  const { codigo_prefijo, dni, codigo_sufijo } = formData.value
  if (codigo_prefijo && dni.length === 8 && codigo_sufijo) {
    return `${codigo_prefijo}-${dni}-${codigo_sufijo}`
  }
  return 'HSM-XXXXXXXX-A (Pendiente)'
})

const prefijos = computed(() => correlativos.value.filter(c => c.tipo === 'prefijo'))
const sufijos = computed(() => correlativos.value.filter(c => c.tipo === 'sufijo'))

// --- Fetch de Datos Iniciales ---
const fetchInitialData = async () => {
  try {
    // Intentar cargar correlativos primero (prefijos/sufijos)
    try {
      const resCorrelativos = await $fetch('/api/config/correlativos') as any
      if (resCorrelativos && resCorrelativos.success) {
        correlativos.value = resCorrelativos.data
      } else {
        // fallback local si API devolvió success: false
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

    // Asegurar valores por defecto si existen en la lista
    if (correlativos.value.find(c => c.valor === 'HSM' && c.tipo === 'prefijo')) {
      formData.value.codigo_prefijo = 'HSM'
    }
    if (correlativos.value.find(c => c.valor === 'A' && c.tipo === 'sufijo')) {
      formData.value.codigo_sufijo = 'A'
    }

    // Luego cargar categorías (si falla, dejar lista vacía para evitar romper la UI)
    try {
      const resCategorias = await $fetch('/api/hermanos/categorias') as any
      if (resCategorias && resCategorias.success) {
        categoriasBase.value = resCategorias.data.filter((c: any) => c.es_categoria_base).map((c: any) => ({ id: String(c.id), nombre: c.nombre }))
      } else {
        categoriasBase.value = []
      }
    } catch (err) {
      console.warn('No se pudo cargar /api/hermanos/categorias, se dejará la lista de categorías vacía:', err)
      categoriasBase.value = []
    }

  } catch (e) {
    console.error('Error inesperado al cargar datos iniciales:', e)
    errors.value.general = 'Error al cargar opciones de configuración. Revise la consola del servidor.'
  }
}

// --- Lógica de Navegación y Validación de Pasos ---
// Solo DNI será obligatorio según requerimiento del usuario
const requiredFields: Record<number, (keyof HermanoData)[]> = {
  1: ['dni'],
}

const validateStep = (step: number): boolean => {
  let stepIsValid = true
  const fields = requiredFields[step] || []
  errors.value = {}

  // 1. Validar campos requeridos
  for (const field of fields) {
    const value = formData.value[field]
    if (Array.isArray(value) && value.length === 0) {
      errors.value[field] = 'Este campo es requerido.'
      stepIsValid = false
    } else if (!value && typeof value !== 'number') {
      errors.value[field] = 'Este campo es requerido.'
      stepIsValid = false
    }
  }

  // 2. Validar campos condicionales del Paso 1
  if (step === 1) {
    // Validar solo DNI como obligatorio
    if (!dniStatus.value.isValid) {
      errors.value.dni = dniStatus.value.message
      stepIsValid = false
    }
    if (formData.value.dni.length !== 8) {
      errors.value.dni = 'DNI debe tener 8 dígitos.'
      stepIsValid = false
    }
  }

  // 3. Validar campos condicionales del Paso 3
  if (step === 3) {
    if (formData.value.participa_parroquia === 'si' && !formData.value.nombre_parroquia) {
      errors.value.nombre_parroquia = 'Debe especificar el nombre de la parroquia.'
      stepIsValid = false
    }
    if (formData.value.miembro_comunidad === 'si' && !formData.value.nombre_comunidad) {
      errors.value.nombre_comunidad = 'Debe especificar el nombre de la comunidad.'
      stepIsValid = false
    }
    if (formData.value.pertenece_otra_hermandad === 'si' && !formData.value.nombre_rol_otra_hermandad) {
      errors.value.nombre_rol_otra_hermandad = 'Debe especificar el nombre y rol en la otra hermandad.'
      stepIsValid = false
    }
    // Nota: ya no se requiere fecha de confirmación, solo el uploader si se selecciona
  }

  // 4. Validar campos condicionales del Paso 5
  if (step === 5) {
    if (formData.value.alergias_medicamentos === 'si' && !formData.value.especificar_alergias) {
      errors.value.especificar_alergias = 'Debe especificar sus alergias.'
      stepIsValid = false
    }
  }

  // Limpiar errores no relacionados con el paso actual
  Object.keys(errors.value).forEach(key => {
    if (!fields.includes(key as keyof HermanoData) && key !== 'dni' && key !== 'email') {
      delete errors.value[key]
    }
  })

  return stepIsValid
}

const nextStep = () => {
  // En modo edición, permitir navegación libre sin validación
  if (hermanoId.value) {
    if (currentStep.value < steps.length) {
      currentStep.value++
    }
    return
  }
  
  // En modo creación, validar antes de avanzar
  if (validateStep(currentStep.value)) {
    if (currentStep.value < steps.length) {
      currentStep.value++
    }
  } else {
    errors.value.general = 'Por favor, complete todos los campos requeridos y corrija los errores.'
  }
}

const prevStep = () => {
  if (currentStep.value > 1) {
    currentStep.value--
    // Limpiar error general al retroceder
    delete errors.value.general
  }
}

// --- Submit Final ---
const submitForm = async () => {
  const isEditing = !!hermanoId.value
  
  // En modo edición, NO validar todos los pasos (solo actualizar con lo que hay)
  if (isEditing) {
    // Validar solo campos críticos básicos
    if (!formData.value.dni || formData.value.dni.length !== 8) {
      errors.value.general = '❌ El DNI debe tener 8 dígitos.'
      window.scrollTo({ top: 0, behavior: 'smooth' })
      return
    }
    if (!formData.value.nombres || !formData.value.apellidos) {
      errors.value.general = '❌ Los nombres y apellidos son obligatorios.'
      window.scrollTo({ top: 0, behavior: 'smooth' })
      return
    }
  } else {
    // En modo creación, validar todos los pasos
    // 1. Validar el último paso
    if (!validateStep(steps.length)) {
      errors.value.general = '❌ Por favor, complete todos los campos requeridos del último paso.'
      window.scrollTo({ top: 0, behavior: 'smooth' })
      return
    }

    // 2. Validar todos los pasos
    for (let i = 1; i <= steps.length; i++) {
      if (!validateStep(i)) {
        currentStep.value = i // Navegar al primer paso con error
        errors.value.general = `❌ Error en el paso ${i}: "${steps[i - 1]}". Por favor, complete todos los campos requeridos y corrija los errores.`
        window.scrollTo({ top: 0, behavior: 'smooth' })
        return
      }
    }
  }
  
  // 3. Validar ficha de registro antes de enviar (solo para creación nueva)
  const fichaRegistro = documentos.value.ficha_registro
  if (!isEditing && !fichaRegistro) {
    errors.value.general = '❌ La ficha de registro es obligatoria. Por favor, suba el documento antes de continuar.'
    currentStep.value = 5 // Ir al paso donde está la ficha
    window.scrollTo({ top: 0, behavior: 'smooth' })
    return
  }

  isSubmitting.value = true
  errors.value = {}
  successMessage.value = null

  try {
    const formDataToSend = new FormData()

    // 3. Limpieza y preparación de datos JSON
    const cleanedData: Partial<HermanoData> = { ...formData.value }

    // ⭐ AGREGAR DATOS DE testSelected (categoría, cuadrilla, instrumentos)
    if (testSelected.value.categoria_principal) {
      cleanedData.categoria_principal_id = testSelected.value.categoria_principal
    }
    if (testSelected.value.cuadrilla) {
      cleanedData.cuadrilla_id = testSelected.value.cuadrilla
    }
    if (testSelected.value.rol) {
      cleanedData.rol_cuadrilla = testSelected.value.rol
    }
    // Recopilar instrumentos seleccionados
    const instrumentosSeleccionados: any[] = []
    if (testSelected.value.instrumento) {
      instrumentosSeleccionados.push({
        instrumento_id: testSelected.value.instrumento,
        tipo_instrumento: testSelected.value.tipo_instrumento
      })
    }
    if (instrumentosSeleccionados.length > 0) {
      cleanedData.instrumentos = instrumentosSeleccionados
    }

    // Eliminar campos condicionales que no aplican
    if (cleanedData.participa_parroquia === 'no') delete cleanedData.nombre_parroquia
    if (cleanedData.miembro_comunidad === 'no') delete cleanedData.nombre_comunidad
    if (cleanedData.pertenece_otra_hermandad === 'no') delete cleanedData.nombre_rol_otra_hermandad
  // Ya no eliminar fecha_confirmacion por defecto; se mantendrá si fue llenada
  if (cleanedData.alergias_medicamentos === 'no') delete cleanedData.especificar_alergias
  if (!cleanedData.restricciones_participacion || cleanedData.restricciones_participacion.length === 0) delete cleanedData.especificar_restricciones

    // 4. Agregar datos al FormData
    formDataToSend.append('hermano_data', JSON.stringify(cleanedData))
    
    // 5. Agregar archivos
    if (fotoPerfil.value) {
      formDataToSend.append('foto_perfil', fotoPerfil.value, 'perfil.jpg')
    }
    
    // Agregar documentos: solo adjuntar los documentos de sacramentos seleccionados
    const sacramentos = cleanedData.sacramentos_recibidos || []
      const sacramentoKeys: string[] = ['bautizo', 'primera_comunion', 'confirmacion', 'matrimonio_civil']
    sacramentoKeys.forEach((k: string) => {
      if (sacramentos.includes(k)) {
        const f = documentos.value[k]
        if (f) formDataToSend.append(`documento_${k}`, f as File, (f as File).name)
      }
    })

    // Adjuntar antecedentes si existen (opcionales) independientemente del radio
    const antecedentesKeys: string[] = ['antecedentes_penales', 'antecedentes_judiciales', 'antecedentes_policiales']
    antecedentesKeys.forEach((k: string) => {
      const f = documentos.value[k]
      if (f) formDataToSend.append(`documento_${k}`, f as File, (f as File).name)
    })
    
    // Adjuntar ficha de registro (solo para creación nueva, opcional en edición)
    if (fichaRegistro) {
      formDataToSend.append('documento_ficha_registro', fichaRegistro as File, (fichaRegistro as File).name)
    }

    // 6. Enviar a la API (PUT para edición, POST para creación)
    const isEditing = !!hermanoId.value
    const url = isEditing ? `/api/hermanos/${hermanoId.value}` : '/api/hermanos'
    const method = isEditing ? 'PUT' : 'POST'
    
    const response = await $fetch(url, {
      method,
      body: formDataToSend,
    }) as any

    if (response.success) {
      successMessage.value = isEditing 
        ? `Hermano actualizado exitosamente.` 
        : `Hermano ${response.hermano_id} creado exitosamente.`
      
      if (isEditing) {
        // Recargar datos del hermano
        await cargarDatosHermano()
        window.scrollTo({ top: 0, behavior: 'smooth' })
        setTimeout(() => {
          successMessage.value = null
        }, 5000)
        return
      }
      
      // Resto del código solo para creación...
      // Mostrar fotocheck modal con datos clave
      // Populate fotocheck with requested fields
      const codigo = codigoHermano.value
      fotocheckData.value = {
        codigo,
        id: response.hermano_id,
        dni: formData.value.dni,
        nombres: `${formData.value.nombres} ${formData.value.apellidos}`,
        categoria_base: formData.value.categoria_base,
        subcategorias: formData.value.categorias_adicionales || [],
        estado: formData.value.estado,
        direccion: formData.value.direccion,
        telefono: formData.value.telefono_movil || formData.value.telefono_fijo,
        contacto_emergencia: formData.value.contacto_emergencia_nombre || '',
      }

      // Image
      if (fotoPerfil.value) {
        fotocheckImageURL.value = URL.createObjectURL(fotoPerfil.value)
      } else {
        fotocheckImageURL.value = null
      }

      // QR: encode the codigo (will be used by asistencia module)
      try {
        fotocheckQR.value = await qrcode.toDataURL(codigo)
      } catch (err) {
        console.error('Error generando QR:', err)
        fotocheckQR.value = null
      }

      showModalRegistro.value = true;
      hermanoRegistrado.value = {
        id: response.data?.id || response.hermano_id,
        codigo: codigo,
        nombres: formData.value.nombres,
        apellidos: formData.value.apellidos,
        dni: formData.value.dni,
      };
    } else {
      errors.value.general = `❌ Error al guardar: ${response.message || 'Error desconocido'}`
      window.scrollTo({ top: 0, behavior: 'smooth' })
    }
  } catch (err: any) {
    console.error('Error al enviar formulario:', err)
    const errorMessage = err.data?.message || err.message || 'Error de conexión con el servidor.'
    errors.value.general = `❌ Error: ${errorMessage}`
    window.scrollTo({ top: 0, behavior: 'smooth' })
  } finally {
    isSubmitting.value = false
  }
}

onMounted(async () => {
  await fetchInitialData()
  await loadEstados()
  // Cargar datos del hermano si estamos editando
  if (hermanoId.value) {
    await cargarDatosHermano()
  }
})
</script>

<style scoped>
/* Estilos personalizados para crear.vue */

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
</style>