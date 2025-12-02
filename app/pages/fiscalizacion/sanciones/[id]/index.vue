<!-- pages/fiscalizacion/sanciones/[id].vue -->
<template>
  <div class="min-h-screen bg-gradient-to-br from-red-50 via-white to-red-100 py-8">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      
      <!-- Header -->
      <div class="mb-8">
        <div class="flex items-center gap-2 text-sm text-gray-600 mb-4">
          <button @click="navigateTo('/fiscalizacion/sanciones')" class="hover:text-red-600 transition-colors flex items-center gap-1">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
            </svg>
            Volver a Sanciones
          </button>
        </div>
        
        <div class="flex justify-between items-start">
          <div>
            <h1 class="text-3xl font-bold text-gray-900 mb-2">Gestión de Sanción</h1>
            <div class="flex items-center gap-4 text-sm text-gray-600">
              <span class="flex items-center gap-1">
                <UserIcon class="w-4 h-4" />
                {{ sancion.hermano_nombre }}
              </span>
              <span class="flex items-center gap-1">
                <CalendarIcon class="w-4 h-4" />
                {{ formatFecha(sancion.fecha_inicio) }} - {{ formatFecha(sancion.fecha_fin) }}
              </span>
              <span :class="['px-3 py-1 rounded-full text-sm font-medium', getEstadoSancionBadgeClass(sancion.estado)]">
                {{ getEstadoSancionLabel(sancion.estado) }}
              </span>
            </div>
          </div>
          
          <div class="flex gap-3">
            <button 
              v-if="sancion.estado === 'vigente' && puedeGestionar"
              @click="mostrarModalRevocacion = true"
              class="px-4 py-2 bg-green-600 hover:bg-green-700 text-white rounded-lg transition-colors font-medium flex items-center gap-2"
            >
              <ArrowPathIcon class="w-4 h-4" />
              Gestionar Revocación
            </button>
           <!--  <button 
              @click="generarReporteSancion"
              class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors font-medium flex items-center gap-2"
            >
              <DocumentChartBarIcon class="w-4 h-4" />
              Generar Reporte
            </button>-->
          </div>
        </div>
      </div>

      <!-- Loading State -->
      <div v-if="loading" class="text-center py-12">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-red-600 mx-auto"></div>
        <p class="mt-4 text-gray-600">Cargando información de la sanción...</p>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <div class="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4">
          <ExclamationTriangleIcon class="w-8 h-8 text-red-600" />
        </div>
        <h3 class="text-lg font-semibold text-red-800 mb-2">Error al cargar la sanción</h3>
        <p class="text-red-600 mb-4">{{ error }}</p>
        <button @click="cargarSancion" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors">
          Reintentar
        </button>
      </div>

      <!-- Contenido Principal -->
      <div v-else>
        <!-- Pestañas Principales -->
        <div class="mb-6">
          <div class="border-b border-gray-200">
            <nav class="-mb-px flex space-x-8">
              <button
                v-for="tab in tabs"
                :key="tab.id"
                @click="tabActual = tab.id"
                :class="[
                  'py-2 px-1 border-b-2 font-medium text-sm transition-colors',
                  tabActual === tab.id
                    ? 'border-red-500 text-red-600'
                    : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
                ]"
              >
                {{ tab.nombre }}
                <span v-if="tab.contador" class="ml-2 bg-gray-100 text-gray-900 py-0.5 px-2 rounded-full text-xs">
                  {{ tab.contador }}
                </span>
              </button>
            </nav>
          </div>
        </div>

        <div class="grid grid-cols-1 xl:grid-cols-4 gap-6">
          
          <!-- Contenido Principal -->
          <div class="xl:col-span-3 space-y-6">
            
            <!-- Información de la Sanción -->
            <div v-if="tabActual === 'informacion'" class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <h3 class="text-xl font-bold text-gray-900 mb-4">📋 Información de la Sanción</h3>
              
              <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div class="space-y-4">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Tipo de Sanción</label>
                    <p class="text-lg font-semibold text-gray-900">{{ sancion.tipo_sancion }}</p>
                  </div>
                  
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Descripción</label>
                    <p class="text-gray-700">{{ sancion.descripcion }}</p>
                  </div>
                  
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Caso Relacionado</label>
                    <div class="flex items-center gap-2">
                      <ScaleIcon class="w-4 h-4 text-red-600" />
                      <span class="text-gray-900 font-medium">{{ sancion.caso_titulo }}</span>
                      <button 
                        v-if="sancion.caso_id"
                        @click="verCasoRelacionado"
                        class="text-red-600 hover:text-red-700 text-sm font-medium"
                      >
                        Ver Caso
                      </button>
                    </div>
                  </div>
                </div>
                
                <div class="space-y-4">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Período de Sanción</label>
                    <div class="grid grid-cols-2 gap-4">
                      <div>
                        <p class="text-sm text-gray-600">Fecha Inicio</p>
                        <p class="font-medium">{{ formatFecha(sancion.fecha_inicio) }}</p>
                      </div>
                      <div>
                        <p class="text-sm text-gray-600">Fecha Fin</p>
                        <p class="font-medium">{{ formatFecha(sancion.fecha_fin) }}</p>
                      </div>
                    </div>
                    <div class="mt-2">
                      <p class="text-sm text-gray-600">Duración Total</p>
                      <p class="font-medium">{{ sancion.duracion_dias }} días</p>
                    </div>
                  </div>
                  
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Progreso</label>
                    <div class="flex items-center gap-3">
                      <div class="flex-1 bg-gray-200 rounded-full h-2">
                        <div 
                          class="bg-yellow-600 h-2 rounded-full transition-all duration-500" 
                          :style="{ width: `${calcularProgresoSancion()}%` }"
                        ></div>
                      </div>
                      <span class="text-sm font-medium text-gray-700">{{ calcularProgresoSancion() }}%</span>
                    </div>
                    <p class="text-xs text-gray-500 mt-1">
                      {{ sancion.dias_transcurridos || 0 }} días transcurridos de {{ sancion.duracion_dias }} días
                    </p>
                  </div>
                </div>
              </div>

              <!-- Observaciones y Condiciones -->
              <div class="mt-6 pt-6 border-t border-gray-200">
                <h4 class="text-lg font-semibold text-gray-900 mb-4">📝 Observaciones y Condiciones</h4>
                
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Observaciones de la Sanción</label>
                    <div class="bg-gray-50 rounded-lg p-4">
                      <p class="text-gray-700">{{ sancion.observaciones || 'No hay observaciones registradas' }}</p>
                    </div>
                  </div>
                  
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-2">Condiciones para Levantamiento</label>
                    <div class="bg-yellow-50 border border-yellow-200 rounded-lg p-4">
                      <p class="text-yellow-800">{{ sancion.condiciones_levantamiento || 'No se especificaron condiciones especiales' }}</p>
                    </div>
                  </div>
                </div>
              </div>
            </div>

            <!-- Gestión de Revocaciones -->
            <div v-if="tabActual === 'revocaciones'" class="space-y-6">
              
              <!-- Solicitud de Revocación Actual -->
              <div v-if="revocacionPendiente" class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
                <h3 class="text-xl font-bold text-gray-900 mb-4">🔄 Solicitud de Revocación Pendiente</h3>
                
                <div class="border-l-4 border-yellow-500 bg-yellow-50 p-6 rounded-r-lg">
                  <div class="flex justify-between items-start mb-4">
                    <div>
                      <h4 class="font-semibold text-gray-900 text-lg">Solicitud #{{ revocacionPendiente.id }}</h4>
                      <p class="text-sm text-gray-600">Solicitado: {{ formatFecha(revocacionPendiente.fecha_solicitud) }}</p>
                    </div>
                    <span :class="['px-3 py-1 rounded-full text-sm font-medium', getEstadoRevocacionBadgeClass(revocacionPendiente.estado)]">
                      {{ getEstadoRevocacionLabel(revocacionPendiente.estado) }}
                    </span>
                  </div>
                  
                  <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-4">
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">Motivo de la Solicitud</label>
                      <div class="bg-white rounded-lg p-3 border">
                        <p class="text-gray-700">{{ revocacionPendiente.motivo }}</p>
                      </div>
                    </div>
                    
                    <div>
                      <label class="block text-sm font-medium text-gray-700 mb-2">Argumentos Presentados</label>
                      <div class="bg-blue-50 border border-blue-200 rounded-lg p-3">
                        <p class="text-blue-800">{{ revocacionPendiente.argumentos }}</p>
                      </div>
                    </div>
                  </div>

                  <div v-if="revocacionPendiente.evidencia_adjunta" class="mb-4">
                    <label class="block text-sm font-medium text-gray-700 mb-2">Evidencia Adjunta</label>
                    <div class="flex items-center gap-2">
                      <DocumentIcon class="w-5 h-5 text-gray-400" />
                      <span class="text-gray-700">{{ revocacionPendiente.evidencia_nombre }}</span>
                      <button 
                        @click="descargarEvidenciaRevocacion(revocacionPendiente)"
                        class="text-red-600 hover:text-red-700 text-sm font-medium"
                      >
                        Descargar
                      </button>
                    </div>
                  </div>

                  <!-- Evaluación (solo para fiscalizador) -->
                  <div v-if="puedeGestionar && revocacionPendiente.estado === 'pendiente'" class="mt-6 p-4 bg-white rounded-lg border">
                    <h5 class="font-semibold text-gray-900 mb-3">Evaluar Solicitud</h5>
                    <div class="space-y-3">
                      <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">Decisión</label>
                        <select v-model="decisionRevocacion" class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500">
                          <option value="">Seleccionar decisión...</option>
                          <option value="aprobada">Aprobar Revocación</option>
                          <option value="rechazada">Rechazar Solicitud</option>
                        </select>
                      </div>
                      
                      <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">Justificación</label>
                        <textarea 
                          v-model="justificacionDecision"
                          rows="3"
                          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 resize-none"
                          placeholder="Explica los motivos de tu decisión..."
                        ></textarea>
                      </div>

                      <div v-if="decisionRevocacion === 'aprobada'">
                        <label class="block text-sm font-medium text-gray-700 mb-2">Condiciones de Aprobación</label>
                        <textarea 
                          v-model="condicionesAprobacion"
                          rows="2"
                          class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 resize-none"
                          placeholder="Especifica condiciones si las hay..."
                        ></textarea>
                      </div>

                      <div class="flex gap-3">
                        <button 
                          @click="evaluarRevocacion"
                          :disabled="!decisionRevocacion || !justificacionDecision || evaluandoRevocacion"
                          :class="[
                            'px-4 py-2 rounded-lg font-medium transition-colors flex items-center gap-2',
                            decisionRevocacion && justificacionDecision && !evaluandoRevocacion
                              ? 'bg-green-600 hover:bg-green-700 text-white'
                              : 'bg-gray-300 text-gray-500 cursor-not-allowed'
                          ]"
                        >
                          <ArrowPathIcon v-if="evaluandoRevocacion" class="w-4 h-4 animate-spin" />
                          {{ evaluandoRevocacion ? 'Evaluando...' : decisionRevocacion === 'aprobada' ? 'Aprobar Revocación' : 'Rechazar Solicitud' }}
                        </button>
                        <button 
                          @click="cancelarEvaluacion"
                          class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors"
                        >
                          Cancelar
                        </button>
                      </div>
                    </div>
                  </div>

                  <!-- Información de Evaluación (si ya fue evaluada) -->
                  <div v-if="revocacionPendiente.estado !== 'pendiente'" class="mt-4 p-4 bg-white rounded-lg border">
                    <h5 class="font-semibold text-gray-900 mb-2">Decisión de la Solicitud</h5>
                    <div :class="['rounded-lg p-3', revocacionPendiente.estado === 'aprobada' ? 'bg-green-50 border border-green-200' : 'bg-red-50 border border-red-200']">
                      <div class="flex items-center gap-2 mb-2">
                        <CheckIcon v-if="revocacionPendiente.estado === 'aprobada'" class="w-5 h-5 text-green-600" />
                        <XMarkIcon v-else class="w-5 h-5 text-red-600" />
                        <span :class="['font-semibold', revocacionPendiente.estado === 'aprobada' ? 'text-green-800' : 'text-red-800']">
                          {{ revocacionPendiente.estado === 'aprobada' ? 'APROBADA' : 'RECHAZADA' }}
                        </span>
                      </div>
                      <p class="text-sm" :class="revocacionPendiente.estado === 'aprobada' ? 'text-green-700' : 'text-red-700'">
                        {{ revocacionPendiente.decision_justificacion || 'Sin justificación' }}
                      </p>
                      <div class="flex items-center gap-4 mt-2 text-xs text-gray-500">
                        <span>Evaluado por: {{ revocacionPendiente.evaluador_nombre || 'Sistema' }}</span>
                        <span>Fecha: {{ formatFecha(revocacionPendiente.fecha_evaluacion) }}</span>
                      </div>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Historial de Revocaciones -->
              <div v-if="sancion.revocaciones && sancion.revocaciones.length > 0" class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
                <h3 class="text-xl font-bold text-gray-900 mb-4">📜 Historial de Revocaciones</h3>
                
                <div class="space-y-4">
                  <div 
                    v-for="revocacion in sancion.revocaciones.filter(r => r.id !== revocacionPendiente?.id)" 
                    :key="revocacion.id"
                    class="border-l-4 border-gray-300 bg-gray-50 p-4 rounded-r-lg"
                  >
                    <div class="flex justify-between items-start mb-2">
                      <div>
                        <h4 class="font-semibold text-gray-900">Solicitud #{{ revocacion.id }}</h4>
                        <p class="text-sm text-gray-600">Solicitado: {{ formatFecha(revocacion.fecha_solicitud) }}</p>
                      </div>
                      <span :class="['px-2 py-1 rounded text-xs font-medium', getEstadoRevocacionBadgeClass(revocacion.estado)]">
                        {{ getEstadoRevocacionLabel(revocacion.estado) }}
                      </span>
                    </div>
                    
                    <div class="grid grid-cols-2 gap-4 text-sm mt-3">
                      <div>
                        <span class="text-gray-500">Motivo:</span>
                        <p class="font-medium">{{ revocacion.motivo }}</p>
                      </div>
                      <div>
                        <span class="text-gray-500">Estado:</span>
                        <p class="font-medium">{{ getEstadoRevocacionLabel(revocacion.estado) }}</p>
                      </div>
                    </div>
                    
                    <div v-if="revocacion.decision_justificacion" class="mt-3 p-3 bg-white rounded border">
                      <p class="text-sm text-gray-700">{{ revocacion.decision_justificacion }}</p>
                    </div>
                  </div>
                </div>
              </div>

              <!-- Sin revocaciones -->
              <div v-if="!sancion.revocaciones || sancion.revocaciones.length === 0" class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6 text-center">
                <ArrowPathIcon class="w-12 h-12 text-gray-400 mx-auto mb-3" />
                <h3 class="text-lg font-semibold text-gray-900 mb-2">No hay solicitudes de revocación</h3>
                <p class="text-gray-600 mb-4">Aún no se han presentado solicitudes de revocación para esta sanción.</p>
              </div>
            </div>

            <!-- Historial y Seguimiento -->
            <div v-if="tabActual === 'historial'" class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <h3 class="text-xl font-bold text-gray-900 mb-4">📊 Historial y Seguimiento</h3>
              
              <div v-if="loadingHistorial" class="text-center py-8">
                <div class="animate-spin rounded-full h-8 w-8 border-b-2 border-red-600 mx-auto"></div>
                <p class="mt-2 text-gray-600">Cargando historial...</p>
              </div>
              
              <div v-else-if="sancion.historial_sanciones && sancion.historial_sanciones.length > 0" class="space-y-6">
                <div 
                  v-for="evento in sancion.historial_sanciones" 
                  :key="evento.id"
                  class="flex gap-4"
                >
                  <div class="flex flex-col items-center">
                    <div class="w-10 h-10 bg-red-500 rounded-full flex items-center justify-center">
                      <ScaleIcon class="w-5 h-5 text-white" />
                    </div>
                    <div class="w-0.5 h-full bg-gray-200 mt-2"></div>
                  </div>
                  
                  <div class="flex-1 pb-6">
                    <div class="flex justify-between items-start mb-2">
                      <h4 class="font-semibold text-gray-900">Sanción Aplicada</h4>
                      <span class="text-sm text-gray-500">{{ formatFecha(evento.fecha) }}</span>
                    </div>
                    <p class="text-gray-700 mb-2">Tipo: {{ evento.tipo_sancion }}</p>
                    <p class="text-gray-700 mb-2">Estado: {{ getEstadoSancionLabel(evento.estado) }}</p>
                    <div class="flex items-center gap-2 text-sm text-gray-500">
                      <UserCircleIcon class="w-4 h-4" />
                      <span>Sistema</span>
                    </div>
                  </div>
                </div>
              </div>
              
              <div v-else class="text-center py-8 text-gray-500">
                <InformationCircleIcon class="w-12 h-12 text-gray-400 mx-auto mb-3" />
                <p>No hay historial registrado para esta sanción</p>
              </div>
            </div>
          </div>

          <!-- Sidebar de Información -->
          <div class="space-y-6">
            
            <!-- Información del Hermano -->
            <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <h3 class="text-lg font-bold text-gray-900 mb-4">👤 Hermano Sancionado</h3>
              
              <div class="flex items-center gap-3 mb-4">
                <div class="w-12 h-12 bg-red-100 rounded-full flex items-center justify-center">
                  <UserIcon class="w-6 h-6 text-red-600" />
                </div>
                <div>
                  <p class="font-semibold text-gray-900">{{ sancion.hermano_nombre }}</p>
                  <p class="text-sm text-gray-600">{{ sancion.hermano_cuadrilla || 'Sin cuadrilla asignada' }}</p>
                </div>
              </div>
              
              <div class="space-y-3 text-sm">
                <div class="flex justify-between">
                  <span class="text-gray-600">Estado actual:</span>
                  <span class="font-medium" :class="getEstadoHermanoColor(sancion.hermano_estado)">
                    {{ sancion.hermano_estado || 'No especificado' }}
                  </span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Categoría:</span>
                  <span class="font-medium">{{ sancion.hermano_categoria || 'No especificada' }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Teléfono:</span>
                  <span class="font-medium">{{ sancion.hermano_telefono || 'No registrado' }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Email:</span>
                  <span class="font-medium">{{ sancion.hermano_email || 'No registrado' }}</span>
                </div>
              </div>
            </div>

            <!-- Información de Aplicación -->
            <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <h3 class="text-lg font-bold text-gray-900 mb-4">⚖️ Información de Aplicación</h3>
              
              <div class="space-y-3 text-sm">
                <div class="flex justify-between">
                  <span class="text-gray-600">Aplicada por:</span>
                  <span class="font-medium">{{ sancion.aplicada_por_nombre || 'Sistema' }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Fecha aplicación:</span>
                  <span class="font-medium">{{ formatFecha(sancion.fecha_aplicacion) }}</span>
                </div>
                <div class="flex justify-between">
                  <span class="text-gray-600">Notificado:</span>
                  <span class="font-medium" :class="sancion.notificado ? 'text-green-600' : 'text-red-600'">
                    {{ sancion.notificado ? 'Sí' : 'No' }}
                  </span>
                </div>
              </div>
            </div>

            <!-- Estado Actual -->
            <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <h3 class="text-lg font-bold text-gray-900 mb-4">📊 Estado Actual</h3>
              
              <div class="space-y-3">
                <div class="flex justify-between items-center">
                  <span class="text-gray-600">Estado sanción:</span>
                  <span :class="['px-2 py-1 rounded text-sm font-medium', getEstadoSancionBadgeClass(sancion.estado)]">
                    {{ getEstadoSancionLabel(sancion.estado) }}
                  </span>
                </div>
                
                <div class="flex justify-between items-center">
                  <span class="text-gray-600">Días restantes:</span>
                  <span class="font-medium">{{ sancion.dias_restantes || 0 }} días</span>
                </div>
                
                <div class="flex justify-between items-center">
                  <span class="text-gray-600">Progreso:</span>
                  <span class="font-medium">{{ calcularProgresoSancion() }}%</span>
                </div>
                
                <div class="flex justify-between items-center">
                  <span class="text-gray-600">Revocaciones:</span>
                  <span class="font-medium">{{ sancion.revocaciones ? sancion.revocaciones.length : 0 }} solicitudes</span>
                </div>
              </div>
            </div>

            <!-- Acciones Rápidas -->
            <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <h3 class="text-lg font-bold text-gray-900 mb-4">🚀 Acciones Rápidas</h3>
              
              <div class="space-y-3">
                <button 
                  v-if="sancion.estado === 'vigente' && !revocacionPendiente"
                  @click="mostrarModalSolicitudRevocacion = true"
                  class="w-full px-4 py-3 bg-green-50 text-green-700 rounded-xl hover:bg-green-100 border border-green-200 text-left transition-all font-medium"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-green-600 rounded-lg flex items-center justify-center text-white">
                      <ArrowPathIcon class="w-4 h-4" />
                    </div>
                    <div>
                      <div class="font-semibold">Solicitar Revocación</div>
                      <div class="text-sm opacity-75">Pedir levantamiento anticipado</div>
                    </div>
                  </div>
                </button>
                
                <button 
                  v-if="sancion.estado === 'vigente' && puedeGestionar && revocacionesPendientes.length > 0"
                  @click="mostrarModalRevocacion = true"
                  class="w-full px-4 py-3 bg-blue-50 text-blue-700 rounded-xl hover:bg-blue-100 border border-blue-200 text-left transition-all font-medium"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-blue-600 rounded-lg flex items-center justify-center text-white">
                      <ScaleIcon class="w-4 h-4" />
                    </div>
                    <div>
                      <div class="font-semibold">Gestionar Revocación</div>
                      <div class="text-sm opacity-75">Evaluar solicitudes</div>
                    </div>
                  </div>
                </button>
                
                <button 
                  @click="notificarHermano"
                  :disabled="notificando"
                  class="w-full px-4 py-3 bg-yellow-50 text-yellow-700 rounded-xl hover:bg-yellow-100 border border-yellow-200 text-left transition-all font-medium"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-yellow-600 rounded-lg flex items-center justify-center text-white">
                      <BellIcon class="w-4 h-4" />
                    </div>
                    <div>
                      <div class="font-semibold">{{ notificando ? 'Notificando...' : 'Notificar al Mayordomo' }}</div>
                      <div class="text-sm opacity-75">Enviar recordatorio</div>
                    </div>
                  </div>
                </button>
                <!--
                <button 
                  @click="generarReporteSancion"
                  class="w-full px-4 py-3 bg-red-50 text-red-700 rounded-xl hover:bg-red-100 border border-red-200 text-left transition-all font-medium"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-red-600 rounded-lg flex items-center justify-center text-white">
                      <DocumentChartBarIcon class="w-4 h-4" />
                    </div>
                    <div>
                      <div class="font-semibold">Generar Reporte</div>
                      <div class="text-sm opacity-75">Crear informe de sanción</div>
                    </div>
                  </div>
                </button>
                -->
                <button 
                  v-if="sancion.estado === 'vigente' && puedeGestionar"
                  @click="levantarSancion"
                  :disabled="levantandoSancion"
                  class="w-full px-4 py-3 bg-purple-50 text-purple-700 rounded-xl hover:bg-purple-100 border border-purple-200 text-left transition-all font-medium"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-purple-600 rounded-lg flex items-center justify-center text-white">
                      <CheckIcon class="w-4 h-4" />
                    </div>
                    <div>
                      <div class="font-semibold">{{ levantandoSancion ? 'Levantando...' : 'Levantar Sanción' }}</div>
                      <div class="text-sm opacity-75">Finalizar anticipadamente</div>
                    </div>
                  </div>
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal para Solicitar Revocación -->
    <div v-if="mostrarModalSolicitudRevocacion" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl max-w-2xl w-full p-6 max-h-[90vh] overflow-y-auto">
        <h3 class="text-xl font-bold text-gray-900 mb-4">Solicitar Revocación de Sanción</h3>
        
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Motivo de la Solicitud *</label>
            <textarea 
              v-model="nuevaRevocacion.motivo"
              rows="3"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
              placeholder="Explica detalladamente por qué solicitas la revocación de esta sanción..."
              required
            ></textarea>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Argumentos y Justificación *</label>
            <textarea 
              v-model="nuevaRevocacion.argumentos"
              rows="4"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
              placeholder="Presenta los argumentos que respaldan tu solicitud, incluyendo cualquier evidencia o circunstancia relevante..."
              required
            ></textarea>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Evidencia (Opcional)</label>
            <div class="border-2 border-dashed border-gray-300 rounded-lg p-6 text-center">
              <DocumentIcon class="w-12 h-12 text-gray-400 mx-auto mb-3" />
              <p class="text-gray-600 mb-2">Arrastra tu archivo aquí o</p>
              <input 
                type="file" 
                @change="seleccionarArchivoRevocacion"
                class="hidden"
                ref="fileInputRevocacion"
              >
              <button 
                @click="$refs.fileInputRevocacion?.click()"
                class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm font-medium"
              >
                Seleccionar Archivo
              </button>
              <p class="text-xs text-gray-500 mt-2">PDF, JPG, PNG hasta 10MB</p>
              <p v-if="archivoRevocacion" class="text-sm text-green-600 mt-2">
                Archivo seleccionado: {{ archivoRevocacion.name }}
              </p>
            </div>
          </div>
        </div>

        <div class="flex gap-3 justify-end mt-6">
          <button 
            @click="mostrarModalSolicitudRevocacion = false"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
          >
            Cancelar
          </button>
          <button 
            @click="solicitarRevocacion"
            :disabled="!nuevaRevocacion.motivo || !nuevaRevocacion.argumentos || enviandoSolicitud"
            :class="[
              'px-4 py-2 text-white rounded-lg transition-all font-medium flex items-center gap-2',
              nuevaRevocacion.motivo && nuevaRevocacion.argumentos && !enviandoSolicitud
                ? 'bg-green-600 hover:bg-green-700'
                : 'bg-gray-300 cursor-not-allowed'
            ]"
          >
            <ArrowPathIcon v-if="enviandoSolicitud" class="w-4 h-4 animate-spin" />
            {{ enviandoSolicitud ? 'Enviando...' : 'Solicitar Revocación' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Modal para Gestionar Revocación -->
    <div v-if="mostrarModalRevocacion" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl max-w-4xl w-full p-6 max-h-[90vh] overflow-y-auto">
        <h3 class="text-xl font-bold text-gray-900 mb-4">Gestionar Revocaciones</h3>
        
        <div class="space-y-6">
          <!-- Resumen de Sanción -->
          <div class="bg-gray-50 rounded-lg p-4">
            <h4 class="font-semibold text-gray-900 mb-2">Resumen de Sanción</h4>
            <div class="grid grid-cols-2 md:grid-cols-4 gap-4 text-sm">
              <div>
                <span class="text-gray-600">Hermano:</span>
                <p class="font-medium">{{ sancion.hermano_nombre }}</p>
              </div>
              <div>
                <span class="text-gray-600">Tipo:</span>
                <p class="font-medium">{{ sancion.tipo_sancion }}</p>
              </div>
              <div>
                <span class="text-gray-600">Días restantes:</span>
                <p class="font-medium">{{ sancion.dias_restantes || 0 }}</p>
              </div>
              <div>
                <span class="text-gray-600">Estado:</span>
                <p class="font-medium">{{ sancion.hermano_estado || 'No especificado' }}</p>
              </div>
            </div>
          </div>

          <!-- Lista de Revocaciones Pendientes -->
          <div v-if="revocacionesPendientes.length > 0">
            <h4 class="font-semibold text-gray-900 mb-3">Solicitudes Pendientes</h4>
            <div class="space-y-3">
              <div 
                v-for="revocacion in revocacionesPendientes" 
                :key="revocacion.id"
                class="border border-yellow-300 bg-yellow-50 rounded-lg p-4"
              >
                <div class="flex justify-between items-start mb-2">
                  <div>
                    <h5 class="font-medium text-gray-900">Solicitud #{{ revocacion.id }}</h5>
                    <p class="text-sm text-gray-600">Solicitado: {{ formatFecha(revocacion.fecha_solicitud) }}</p>
                  </div>
                  <span class="px-2 py-1 bg-yellow-100 text-yellow-800 rounded text-xs font-medium">
                    Pendiente
                  </span>
                </div>
                <p class="text-sm text-gray-700 mb-2">{{ revocacion.motivo }}</p>
                <button 
                  @click="seleccionarRevocacion(revocacion)"
                  class="text-red-600 hover:text-red-700 text-sm font-medium"
                >
                  Evaluar esta solicitud
                </button>
              </div>
            </div>
          </div>

          <!-- Sin revocaciones pendientes -->
          <div v-else class="text-center py-8 text-gray-500">
            <CheckIcon class="w-12 h-12 text-green-400 mx-auto mb-3" />
            <p>No hay solicitudes de revocación pendientes</p>
          </div>
        </div>

        <div class="flex gap-3 justify-end mt-6">
          <button 
            @click="mostrarModalRevocacion = false"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
          >
            Cerrar
          </button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'

// Iconos
import {
  UserIcon,
  CalendarIcon,
  ArrowPathIcon,
  DocumentChartBarIcon,
  BellIcon,
  CheckIcon,
  ScaleIcon,
  DocumentIcon,
  UserCircleIcon,
  XMarkIcon,
  ExclamationTriangleIcon,
  InformationCircleIcon
} from '@heroicons/vue/24/outline'

// Router
const route = useRoute()
const router = useRouter()

// Estado
const loading = ref(true)
const loadingHistorial = ref(false)
const error = ref('')
const tabActual = ref('informacion')
const mostrarModalSolicitudRevocacion = ref(false)
const mostrarModalRevocacion = ref(false)
const decisionRevocacion = ref('')
const justificacionDecision = ref('')
const condicionesAprobacion = ref('')
const enviandoSolicitud = ref(false)
const evaluandoRevocacion = ref(false)
const notificando = ref(false)
const levantandoSancion = ref(false)
const archivoRevocacion = ref<File | null>(null)

const { user: usuario123 } = useAuth()

// Usuario actual (simulado - en producción esto vendría de auth store)
const usuarioActual = ref({
  id: '1',
  nombre: 'Carlos Rodríguez',
  rol: 'fiscalizador', // 'fiscalizador' o 'hermano'
  email: 'carlos.rodriguez@hermandad.com',
  colegiado_id: '1'
})

// Datos de la sanción
const sancion = ref<any>({
  id: '',
  tipo_sancion: '',
  descripcion: '',
  caso_titulo: '',
  hermano_nombre: '',
  hermano_cuadrilla: '',
  hermano_estado: '',
  hermano_categoria: '',
  hermano_telefono: '',
  hermano_email: '',
  fecha_inicio: '',
  fecha_fin: '',
  duracion_dias: 0,
  estado: '',
  observaciones: '',
  condiciones_levantamiento: '',
  aplicada_por_nombre: '',
  fecha_aplicacion: '',
  notificado: false,
  dias_restantes: 0,
  dias_transcurridos: 0,
  progreso: 0,
  revocaciones: [],
  historial_sanciones: []
})

const { user: usuario, hasRole } = useAuth()

// Computed
const puedeGestionar = computed(() => usuarioActual.value.rol === 'Fiscalizador')
const esHermano = computed(() => usuarioActual.value.rol === 'hermano')
const revocacionPendiente = computed(() => 
  sancion.value.revocaciones?.find((r: any) => r.estado === 'pendiente')
)
const revocacionesPendientes = computed(() => 
  sancion.value.revocaciones?.filter((r: any) => r.estado === 'pendiente') || []
)

// Tabs
const tabs = computed(() => [
  { id: 'informacion', nombre: 'Información', contador: null },
  { id: 'revocaciones', nombre: 'Revocaciones', contador: sancion.value.revocaciones?.length || 0 },
  { id: 'historial', nombre: 'Historial', contador: sancion.value.historial_sanciones?.length || 0 }
])

// Formulario de nueva revocación
const nuevaRevocacion = reactive({
  motivo: '',
  argumentos: ''
})

// =============================================
// FUNCIONES DE UTILIDAD (Reemplazan las del composable)
// =============================================

const formatFecha = (fecha: string) => {
  if (!fecha) return 'No especificada'
  try {
    return new Date(fecha).toLocaleDateString('es-ES', {
      year: 'numeric',
      month: 'long',
      day: 'numeric'
    })
  } catch (error) {
    return 'Fecha inválida'
  }
}

const getEstadoSancionBadgeClass = (estado: string) => {
  const classes = {
    'vigente': 'bg-yellow-100 text-yellow-800',
    'completada': 'bg-green-100 text-green-800',
    'revocada': 'bg-blue-100 text-blue-800',
    'levantada': 'bg-gray-100 text-gray-800'
  }
  return classes[estado as keyof typeof classes] || 'bg-gray-100 text-gray-800'
}

const getEstadoRevocacionBadgeClass = (estado: string) => {
  const classes = {
    'pendiente': 'bg-yellow-100 text-yellow-800',
    'aprobada': 'bg-green-100 text-green-800',
    'rechazada': 'bg-red-100 text-red-800'
  }
  return classes[estado as keyof typeof classes] || 'bg-gray-100 text-gray-800'
}

const getEstadoSancionLabel = (estado: string) => {
  const labels = {
    'vigente': 'Vigente',
    'completada': 'Completada',
    'revocada': 'Revocada',
    'levantada': 'Levantada'
  }
  return labels[estado as keyof typeof labels] || estado
}

const getEstadoRevocacionLabel = (estado: string) => {
  const labels = {
    'pendiente': 'Pendiente',
    'aprobada': 'Aprobada',
    'rechazada': 'Rechazada'
  }
  return labels[estado as keyof typeof labels] || estado
}

const getEstadoHermanoColor = (estado: string) => {
  const colors = {
    'Activo': 'text-green-600',
    'Suspendido': 'text-yellow-600',
    'Inhabilitado': 'text-red-600',
    'Retirado': 'text-gray-600'
  }
  return colors[estado as keyof typeof colors] || 'text-gray-600'
}

const calcularProgresoSancion = () => {
  return sancion.value.progreso || 0
}

// =============================================
// FUNCIONES DE API (Simuladas por ahora)
// =============================================

const obtenerSancionPorId = async (id: string) => {
  try {
    // Simular llamada a API
    const response = await $fetch(`/api/fiscalizacion/sanciones/${id}`, {
      method: 'GET'
    })
    return response
  } catch (error: any) {
    console.error('Error al obtener sanción:', error)
    throw error
  }
}

const crearRevocacion = async (datosRevocacion: any) => {
  try {
    // Simular llamada a API
    const response = await $fetch('/api/fiscalizacion/revocaciones', {
      method: 'POST',
      body: datosRevocacion
    })
    return response
  } catch (error: any) {
    console.error('Error al crear revocación:', error)
    throw error
  }
}

const evaluarRevocacionAPI = async (datosEvaluacion: any) => {
  try {
    // Simular llamada a API
   
    const response = await $fetch(`/api/fiscalizacion/revocaciones/${datosEvaluacion.revocacion_id}/evaluar`, {
      method: 'POST',
      body: datosEvaluacion
    })
    return response
  } catch (error: any) {
    console.error('Error al evaluar revocación:', error)
    throw error
  }
}

const levantarSancionAPI = async (datosLevantamiento: any) => {
  try {
    // Simular llamada a API
    console.log('Datos para levantar sanción API:', datosLevantamiento)
    const response = await $fetch(`/api/fiscalizacion/sanciones/${datosLevantamiento.sancion_id}/levantar`, {
      method: 'POST',
      body: datosLevantamiento
    })
    return response
  } catch (error: any) {
    console.error('Error al levantar sanción:', error)
    throw error
  }
}

const notificarHermanoAPI = async (datosNotificacion: any) => {
  try {
    // Simular llamada a API
    const response = await $fetch('/api/fiscalizacion/sanciones/notificar', {
      method: 'POST',
      body: datosNotificacion
    })
    return response
  } catch (error: any) {
    console.error('Error al notificar hermano:', error)
    throw error
  }
}

const generarReporteSancionAPI = async (sancionId: string) => {
  try {
    // Simular llamada a API
    const response = await $fetch(`/api/fiscalizacion/sanciones/${sancionId}/reporte`, {
      method: 'GET'
    })
    return response
  } catch (error: any) {
    console.error('Error al generar reporte:', error)
    throw error
  }
}

// =============================================
// MÉTODOS DEL COMPONENTE
// =============================================

const seleccionarArchivoRevocacion = (event: Event) => {
  const target = event.target as HTMLInputElement
  if (target.files && target.files[0]) {
    archivoRevocacion.value = target.files[0]
  }
}

const cargarSancion = async () => {
  try {
    loading.value = true
    error.value = ''
    const sancionId = route.params.id as string
    
    const response = await obtenerSancionPorId(sancionId)
    
    if (response.success) {
      sancion.value = response.data
      console.log('Sanción cargada:', sancion.value)
    } else {
      throw new Error(response.message || 'Error al cargar la sanción')
    }
  } catch (err: any) {
    console.error('Error al cargar sanción:', err)
    error.value = err.message || 'Error desconocido al cargar la sanción'
  } finally {
    loading.value = false
  }
}

const cargarHistorial = async () => {
  try {
    loadingHistorial.value = true
    // El historial ya viene incluido en la respuesta de obtenerSancionPorId
  } catch (err: any) {
    console.error('Error al cargar historial:', err)
  } finally {
    loadingHistorial.value = false
  }
}

const solicitarRevocacion = async () => {
  if (!nuevaRevocacion.motivo || !nuevaRevocacion.argumentos) return
  
  try {
    enviandoSolicitud.value = true
    
    const datosRevocacion = {
      sancion_id: sancion.value.id,
      hermano_id: sancion.value.hermano_id,
      motivo: nuevaRevocacion.motivo,
      argumentos: nuevaRevocacion.argumentos,
      solicitante_nombre: usuarioActual.value.nombre,
      solicitante_telefono: sancion.value.hermano_telefono,
      solicitante_email: sancion.value.hermano_email,
      evidencia_adjunta: !!archivoRevocacion.value,
      evidencia_nombre: archivoRevocacion.value?.name || ''
    }

    const response = await crearRevocacion(datosRevocacion)
    
    if (response.success) {
      // Recargar la sanción para obtener la nueva revocación
      await cargarSancion()
      
      // Limpiar formulario
      nuevaRevocacion.motivo = ''
      nuevaRevocacion.argumentos = ''
      archivoRevocacion.value = null
      mostrarModalSolicitudRevocacion.value = false
      
      // Cambiar a pestaña de revocaciones
      tabActual.value = 'revocaciones'
      
      alert('Solicitud de revocación enviada exitosamente')
    } else {
      throw new Error(response.message || 'Error al enviar la solicitud')
    }
    
  } catch (error: any) {
    console.error('Error al solicitar revocación:', error)
    alert('Error al enviar la solicitud: ' + error.message)
  } finally {
    enviandoSolicitud.value = false
  }
}

const seleccionarRevocacion = (revocacion: any) => {
  // Navegar a la página de evaluación de revocación
  router.push(`/fiscalizacion/sanciones/${sancion.value.id}/evaluar?revocacion=${revocacion.id}`)
  mostrarModalRevocacion.value = false
}

const evaluarRevocacion = async () => {
  if (!decisionRevocacion.value || !justificacionDecision.value) return
  
  try {
    evaluandoRevocacion.value = true
    
    const datosEvaluacion = {
      revocacion_id: revocacionPendiente.value.id,
      decision: decisionRevocacion.value,
      justificacion: justificacionDecision.value,
      condiciones_aprobacion: condicionesAprobacion.value,
      evaluador_id: usuario.value.id
    }

    const response = await evaluarRevocacionAPI(datosEvaluacion)
   
    if (response.success) {
      // Recargar la sanción para actualizar el estado
      await cargarSancion()
      
      // Limpiar formulario
      decisionRevocacion.value = ''
      justificacionDecision.value = ''
      condicionesAprobacion.value = ''
      
      alert(`Solicitud de revocación ${decisionRevocacion.value === 'aprobada' ? 'aprobada' : 'rechazada'} exitosamente`)
    } else {
      throw new Error(response.message || 'Error al evaluar la revocación')
    }
    
  } catch (error: any) {
    console.error('Error al evaluar revocación:', error)
    alert('Error al evaluar la revocación: ' + error.message)
  } finally {
    evaluandoRevocacion.value = false
  }
}

const cancelarEvaluacion = () => {
  decisionRevocacion.value = ''
  justificacionDecision.value = ''
  condicionesAprobacion.value = ''
}

const descargarEvidenciaRevocacion = async (revocacion: any) => {
  try {
    console.log('Descargando evidencia de revocación:', revocacion.evidencia_nombre)
    // Implementar descarga real cuando el endpoint esté disponible
    alert(`Descargando: ${revocacion.evidencia_nombre}`)
  } catch (error: any) {
    console.error('Error al descargar evidencia:', error)
    alert('Error al descargar la evidencia: ' + error.message)
  }
}

const verCasoRelacionado = () => {
  if (sancion.value.caso_id) {
    navigateTo(`/fiscalizacion/casos/${sancion.value.caso_id}`)
  }
}

const notificarHermano = async () => {
  try {
    notificando.value = true
    
    const datosNotificacion = {
      sancion_id: sancion.value.id,
      hermano_id: sancion.value.hermano_id,
      tipo: 'recordatorio_sancion',
      titulo: 'Recordatorio de Sanción Vigente',
      mensaje: `Estimado hermano ${sancion.value.hermano_nombre}, le recordamos que tiene una sanción vigente que finaliza el ${formatFecha(sancion.value.fecha_fin)}.`,
      prioridad: 'media'
    }

    const response = await notificarHermanoAPI(datosNotificacion)
    
    if (response.success) {
      alert('Notificación enviada exitosamente al hermano')
    } else {
      throw new Error(response.message || 'Error al enviar notificación')
    }
    
  } catch (error: any) {
    console.error('Error al notificar hermano:', error)
    alert('Error al enviar notificación: ' + error.message)
  } finally {
    notificando.value = false
  }
}

const generarReporteSancion = async () => {
  try {
    const response = await generarReporteSancionAPI(sancion.value.id)
    
    if (response.success) {
      alert('Reporte generado exitosamente')
      // En una implementación real, aquí se descargaría el archivo
    } else {
      throw new Error(response.message || 'Error al generar reporte')
    }
    
  } catch (error: any) {
    console.error('Error al generar reporte:', error)
    alert('Error al generar reporte: ' + error.message)
  }
}

const levantarSancion = async () => {
  if (!confirm('¿Estás seguro de que quieres levantar esta sanción anticipadamente?')) return
  
  try {
    levantandoSancion.value = true
    
    const datosLevantamiento = {
      sancion_id: sancion.value.id,
      motivo: 'Levantamiento anticipado por el fiscalizador',
      levantado_por: usuarioActual.value.id
    }
    console.log('Datos para levantar sanción:', usuarioActual.value, datosLevantamiento)
    const response = await levantarSancionAPI(datosLevantamiento)
    
    if (response.success) {
      // Recargar la sanción para actualizar el estado
      await cargarSancion()
      alert('Sanción levantada exitosamente')
    } else {
      throw new Error(response.message || 'Error al levantar sanción')
    }
    
  } catch (error: any) {
    console.error('Error al levantar sanción:', error)
    alert('Error al levantar sanción: ' + error.message)
  } finally {
    levantandoSancion.value = false
  }
}

const navigateTo = (path: string) => {
  router.push(path)
}

const cargarUsuarioActual = () => {
  // En producción, esto vendría de la store de autenticación
  usuarioActual.value = {
    id: usuario123.value.id,
    nombre: usuario123.value.name,
    rol: usuario123?.value?.role?.name,
    email: usuario123.value.email,
    colegiado_id: usuario123.value.id || ''
  }
  console.log('Usuario actual después de cargar:', usuarioActual.value)
}

// Lifecycle
onMounted(async () => {
  await cargarSancion()
  await cargarHistorial()
  cargarUsuarioActual()
})
</script>

<style scoped>
/* Estilos personalizados si son necesarios */
</style>