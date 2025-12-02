<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-white to-orange-50">
    <!-- Header Principal -->
<!-- En la sección del header (línea ~15) -->
<header class="bg-white shadow-sm border-b border-gray-200">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    <div class="flex justify-between items-center py-4">
      <div class="flex items-center gap-4">
        <button 
          @click="$router.push('/secretaria/activos')"
          class="p-2 hover:bg-gray-100 rounded-lg transition-colors"
        >
          <svg class="w-5 h-5 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
          </svg>
        </button>
        <div>
          <h1 class="text-2xl font-bold text-gray-900">Detalle del Proceso</h1>
          <p class="text-gray-600 text-sm">Seguimiento y gestión del trámite</p>
        </div>
      </div>
      
      <!-- BOTÓN EDITAR AÑADIDO AQUÍ -->
      <div class="flex items-center gap-3">
        <button
          v-if="puedeEditar"
          @click="editarDocumento"
          class="flex items-center gap-2 px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors"
        >
          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/>
          </svg>
          Editar Documento
        </button>
      </div>
    </div>
  </div>
</header>

    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-6">
      <!-- Loading State -->
      <div v-if="loading" class="text-center py-12">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-purple-600 mx-auto mb-4"></div>
        <p class="text-gray-600">Cargando documento...</p>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <div class="w-12 h-12 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4">
          <svg class="w-6 h-6 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
          </svg>
        </div>
        <h3 class="text-lg font-semibold text-red-800 mb-2">Error al cargar el documento</h3>
        <p class="text-red-600 mb-4">{{ error }}</p>
        <button 
          @click="cargarDocumento"
          class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors"
        >
          Reintentar
        </button>
      </div>

      <!-- Content -->
      <div v-else-if="documento" class="space-y-6">

        <!-- Avisos de Estado del Documento -->
        <div v-if="mostrarAvisoEstado" class="bg-white rounded-2xl shadow-lg border-2 p-6 transition-all duration-500"
            :class="getClaseAvisoEstado(documento.estado)">
          <div class="flex items-center gap-4">
            <div class="w-12 h-12 rounded-full flex items-center justify-center text-white text-lg font-bold"
                :class="getClaseIconoAvisoEstado(documento.estado)">
              {{ getIconoAvisoEstado(documento.estado) }}
            </div>
            <div class="flex-1">
              <h3 class="text-lg font-bold" :class="getClaseTextoAvisoEstado(documento.estado)">
                {{ getTituloAvisoEstado(documento.estado) }}
              </h3>
              <p class="text-sm opacity-90" :class="getClaseTextoAvisoEstado(documento.estado)">
                {{ getMensajeAvisoEstado(documento.estado) }}
              </p>
              <p v-if="documento.estado === 'rechazado' && documento.motivo_rechazo" 
                 class="text-sm mt-2 bg-white bg-opacity-50 p-2 rounded">
                <strong>Motivo:</strong> {{ documento.motivo_rechazo }}
              </p>
            </div>
            <button 
              @click="mostrarAvisoEstado = false"
              class="p-2 hover:bg-white hover:bg-opacity-20 rounded-full transition-colors"
            >
              <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
              </svg>
            </button>
          </div>
        </div>

        <div class="grid grid-cols-1 xl:grid-cols-3 gap-6">
          <!-- Columna Principal -->
          <div class="xl:col-span-2 space-y-6">
            <!-- Información General del Documento -->
            <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <div class="flex justify-between items-start mb-6">
                <div>
                  <h2 class="text-2xl font-bold text-gray-900 mb-2">
                    {{ documento.titulo || 'Sin título' }}
                  </h2>
                  <div class="flex items-center gap-4 text-sm text-gray-600">
                    <span class="flex items-center gap-1">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"/>
                      </svg>
                      {{ documento.solicitante?.nombre || 'No especificado' }}
                    </span>
                    <span class="flex items-center gap-1">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                      </svg>
                      {{ documento.folio || 'Sin folio' }}
                    </span>
                    <span class="px-2 py-1 rounded-full text-xs font-medium"
                          :class="getClaseEstadoDocumento(documento.estado)">
                      {{ getEstadoLabel(documento.estado) }}
                    </span>
                  </div>
                </div>
                
                <div class="text-right">
                  <div class="text-3xl font-bold text-purple-600">{{ documento.progreso_porcentaje || 0 }}%</div>
                  <div class="text-sm text-gray-600">Progreso</div>
                </div>
              </div>

              <!-- Barra de Progreso -->
              <div class="mb-6">
                <div class="flex justify-between text-sm text-gray-600 mb-2">
                  <span>Completado</span>
                  <span>{{ getDiasTranscurridos() }} días</span>
                </div>
                <div class="w-full bg-gray-200 rounded-full h-3">
                  <div 
                    class="h-3 rounded-full transition-all duration-500"
                    :class="getClaseBarraProgreso(documento.estado)"
                    :style="{ width: `${documento.progreso_porcentaje || 0}%` }"
                  ></div>
                </div>
              </div>

              <!-- Información Detallada -->
              <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div class="space-y-4">
                  <div>
                    <label class="text-sm font-medium text-gray-700">Tipo de Documento</label>
                    <p class="text-gray-900 font-medium">{{ documento.tipo_documento?.nombre || 'No especificado' }}</p>
                  </div>
                  <div>
                    <label class="text-sm font-medium text-gray-700">Solicitante</label>
                    <p class="text-gray-900">{{ documento.solicitante?.nombre || 'No especificado' }}</p>
                  </div>
                  <div>
                    <label class="text-sm font-medium text-gray-700">Prioridad</label>
                    <p class="text-gray-900 capitalize">{{ documento.prioridad || 'No especificada' }}</p>
                  </div>
                </div>
                
                <div class="space-y-4">
                  <div>
                    <label class="text-sm font-medium text-gray-700">Fecha de Creación</label>
                    <p class="text-gray-900">{{ formatearFecha(documento.created_at) }}</p>
                  </div>
                  <div>
                    <label class="text-sm font-medium text-gray-700">Última Actualización</label>
                    <p class="text-gray-900">{{ formatearFecha(documento.updated_at) }}</p>
                  </div>
                  <div>
                    <label class="text-sm font-medium text-gray-700">Responsable Actual</label>
                    <p class="text-gray-900">{{ documento.usuario_asignado?.nombre || 'No asignado' }}</p>
                  </div>
                </div>
              </div>

              <!-- Campos Personalizados -->
              <div v-if="documento.campos && Object.keys(documento.campos).length > 0" class="mt-6 pt-6 border-t border-gray-200">
                <h3 class="text-lg font-semibold text-gray-900 mb-4">Información Adicional</h3>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div v-for="(campo, clave) in documento.campos" :key="clave" class="space-y-1">
                    <label class="text-sm font-medium text-gray-700">{{ campo.label || clave }}</label>
                    <p class="text-gray-900">{{ campo.valor || 'No especificado' }}</p>
                  </div>
                </div>
              </div>
            </div>

            <!-- NUEVO DISEÑO: Gestión por Pasos con Pestañas -->
            <div class="bg-white rounded-2xl shadow-lg border border-gray-200 overflow-hidden">
              <div class="border-b border-gray-200">
                <div class="flex justify-between items-center px-6 py-4">
                  <h3 class="text-xl font-bold text-gray-900">📋 Gestión por Pasos</h3>
                  <div class="flex items-center gap-3">
                    <span class="text-sm text-gray-600">Rol: <strong>{{ rolUsuarioSeleccionado }}</strong></span>
                    <button 
                      @click="generarReporte"
                      class="text-sm text-purple-600 hover:text-purple-700 font-medium flex items-center gap-1"
                    >
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                      </svg>
                      Generar Reporte
                    </button>
                  </div>
                </div>

                <!-- Pestañas de Pasos -->
                <div class="flex overflow-x-auto px-6 scrollbar-hide">
                  <div 
                    v-for="(paso, index) in pasosConAnexos"
                    :key="paso.id"
                    @click="cambiarPestana(paso.id)"
                    class="flex items-center gap-2 px-4 py-3 border-b-2 transition-all duration-300 cursor-pointer whitespace-nowrap"
                    :class="[
                      pestanaActiva === paso.id 
                        ? getClasePestanaActiva(paso.estado)
                        : 'border-transparent text-gray-500 hover:text-gray-700 hover:border-gray-300'
                    ]"
                  >
                    <div class="w-6 h-6 rounded-full flex items-center justify-center text-white text-xs font-bold"
                         :class="getClaseNumeroPaso(paso.estado)">
                      {{ index + 1 }}
                    </div>
                    <span class="font-medium text-sm">{{ paso.nombre }}</span>
                    <span class="px-2 py-1 rounded-full text-xs font-medium"
                          :class="getClaseEstadoPasoLabel(paso.estado)">
                      {{ getEstadoPasoLabel(paso.estado) }}
                    </span>
                    
                    <!-- Indicadores de estado -->
                    <div v-if="tieneSolicitudPendiente(paso)" class="flex gap-1">
                      <span v-if="paso.solicitud_revision" class="w-2 h-2 bg-blue-500 rounded-full animate-pulse" title="Revisión solicitada"></span>
                      <span v-if="paso.solicitud_aprobacion" class="w-2 h-2 bg-green-500 rounded-full animate-pulse" title="Aprobación solicitada"></span>
                    </div>
                    
                    <div v-if="paso.comentarios && paso.comentarios.length > 0" 
                         class="w-2 h-2 bg-purple-500 rounded-full" title="Tiene comentarios"></div>
                    
                    <div v-if="paso.documentos && paso.documentos.length > 0" 
                         class="w-2 h-2 bg-orange-500 rounded-full" title="Tiene documentos"></div>
                  </div>
                </div>
              </div>

              <!-- Contenido de la Pestaña Activa -->
              <div v-if="pasoActivo" class="p-6">
                <!-- Header del Paso Activo -->
                <div class="flex items-start justify-between mb-6">
                  <div class="flex items-start gap-4">
                    <div class="w-12 h-12 rounded-full flex items-center justify-center text-white font-bold text-lg"
                         :class="getClaseNumeroPaso(pasoActivo.estado)">
                      {{ obtenerNumeroPaso(pasoActivo.id) }}
                    </div>
                    <div>
                      <h4 class="text-xl font-bold text-gray-900">{{ pasoActivo.nombre }}</h4>
                      <p class="text-gray-600 mt-1">{{ pasoActivo.descripcion }}</p>
                      <div class="flex items-center gap-4 mt-2 text-sm text-gray-500">
                        <span>Responsable: {{ pasoActivo.responsable }}</span>
                        <span v-if="pasoActivo.fechaInicio">• Iniciado: {{ formatearFecha(pasoActivo.fechaInicio) }}</span>
                        <span v-if="pasoActivo.fechaCompletado">• Completado: {{ formatearFecha(pasoActivo.fechaCompletado) }}</span>
                      </div>
                    </div>
                  </div>
                  
                  <!-- Indicadores de Estado -->
                  <div class="flex flex-col items-end gap-2">
                    <span class="px-3 py-1 rounded-full text-sm font-medium"
                          :class="getClaseEstadoPasoLabel(pasoActivo.estado)">
                      {{ getEstadoConSolicitud(pasoActivo) }}
                    </span>
                    
                    <!-- Información de Solicitud -->
                    <div v-if="tieneSolicitudPendiente(pasoActivo) && pasoActivo.estado === 'en_revision'" 
                         class="text-xs bg-blue-50 text-blue-700 px-2 py-1 rounded">
                      <span v-if="pasoActivo.solicitud_revision">
                        📋 Revisión solicitada por {{ pasoActivo.solicitud_revision.solicitado_por }}
                      </span>
                      <span v-else-if="pasoActivo.solicitud_aprobacion">
                        ✅ Aprobación solicitada por {{ pasoActivo.solicitud_aprobacion.solicitado_por }}
                      </span>
                    </div>
                  </div>
                </div>

                <!-- Guía para Mayordomo -->
                <div v-if="rolUsuarioSeleccionado === 'mayordomo' && tieneSolicitudPendiente(pasoActivo)" 
                     class="bg-blue-50 border border-blue-200 rounded-lg p-4 mb-6">
                  <h5 class="font-semibold text-blue-800 mb-2">Guía de Revisión</h5>
                  <ul class="text-sm text-blue-700 space-y-1 list-disc list-inside">
                    <li v-if="pasoActivo.solicitud_revision">Verificar que toda la documentación esté completa</li>
                    <li v-if="pasoActivo.solicitud_aprobacion">Validar que cumple con los requisitos establecidos</li>
                    <li>Revisar documentos adjuntos en este paso</li>
                    <li>Verificar comentarios anteriores</li>
                    <li>Confirmar que no hay observaciones pendientes</li>
                  </ul>
                </div>

                <!-- Contenido en Dos Columnas -->
                <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
                  <!-- Columna Izquierda: Comentarios -->
                  <div class="space-y-4">
                    <div class="flex justify-between items-center">
                      <h5 class="font-semibold text-gray-900 flex items-center gap-2">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z"/>
                        </svg>
                        Comentarios
                        <span v-if="pasoActivo.comentarios" class="text-sm text-gray-500">
                          ({{ pasoActivo.comentarios.length }})
                        </span>
                      </h5>
                    </div>

                    <!-- Historial de Comentarios -->
                    <div class="space-y-3 max-h-96 overflow-y-auto">
                      <div
                        v-for="comentario in pasoActivo.comentarios"
                        :key="comentario.id"
                        class="p-4 rounded-lg border transition-all duration-300"
                        :class="getClaseComentario(comentario.tipo)"
                      >
                        <div class="flex justify-between items-start mb-2">
                          <div class="flex items-center gap-2">
                            <div class="w-8 h-8 rounded-full flex items-center justify-center text-white text-sm font-bold"
                                 :class="getClaseAvatarComentario(comentario.tipo)">
                              {{ obtenerIniciales(comentario.usuario) }}
                            </div>
                            <span class="font-medium text-sm" :class="getClaseTextoComentario(comentario.tipo)">
                              {{ comentario.usuario }}
                              <span class="text-xs font-normal ml-1" :class="getClaseBadgeComentario(comentario.tipo)">
                                {{ getTipoComentarioLabel(comentario.tipo) }}
                              </span>
                            </span>
                          </div>
                          <span class="text-xs" :class="getClaseFechaComentario(comentario.tipo)">
                            {{ formatearFechaRelativa(comentario.fecha) }}
                          </span>
                        </div>
                        <p class="text-sm" :class="getClaseTextoComentario(comentario.tipo)">
                          {{ comentario.texto }}
                        </p>
                        
                        <!-- Botón para levantar observación -->
                        <div v-if="comentario.tipo === 'observacion' && rolUsuarioSeleccionado === 'secretaria' && pasoActivo.estado === 'observado'" 
                             class="mt-3 pt-2 border-t border-yellow-200">
                          <button
                            @click="levantarObservacionDesdeComentario(pasoActivo, comentario)"
                            class="px-3 py-1 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors text-xs font-medium flex items-center gap-1"
                          >
                            <svg class="w-3 h-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                            </svg>
                            Levantar Observación
                          </button>
                        </div>
                      </div>
                      
                      <!-- Estado vacío -->
                      <div v-if="!pasoActivo.comentarios || pasoActivo.comentarios.length === 0" 
                           class="text-center py-8 text-gray-500">
                        <svg class="w-12 h-12 mx-auto mb-3 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z"/>
                        </svg>
                        <p class="text-sm">No hay comentarios aún</p>
                      </div>
                    </div>

                    <!-- Formulario para Nuevo Comentario -->
                    <div class="bg-gray-50 p-4 rounded-lg border border-gray-200">
                      <textarea
                        v-model="nuevosComentarios[pasoActivo.id]"
                        placeholder="Escribe un comentario..."
                        rows="3"
                        class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors resize-none"
                      ></textarea>
                      <div class="flex justify-between items-center mt-3">
                        <span class="text-xs text-gray-500">
                          {{ nuevosComentarios[pasoActivo.id] ? nuevosComentarios[pasoActivo.id].length : 0 }}/500 caracteres
                        </span>
                        <button
                          @click="agregarComentario(pasoActivo.id)"
                          :disabled="!nuevosComentarios[pasoActivo.id] || nuevosComentarios[pasoActivo.id].trim().length === 0"
                          :class="[
                            'px-4 py-2 rounded-lg transition-colors text-sm font-medium',
                            nuevosComentarios[pasoActivo.id] && nuevosComentarios[pasoActivo.id].trim().length > 0
                              ? 'bg-purple-600 text-white hover:bg-purple-700'
                              : 'bg-gray-300 text-gray-500 cursor-not-allowed'
                          ]"
                        >
                          Agregar Comentario
                        </button>
                      </div>
                    </div>
                  </div>

                  <!-- Columna Derecha: Documentos Adjuntados -->
                  <div class="space-y-4">
                    <div class="flex justify-between items-center">
                      <h5 class="font-semibold text-gray-900 flex items-center gap-2">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                        </svg>
                        Documentos Adjuntados
                        <span v-if="pasoActivo.documentos" class="text-sm text-gray-500">
                          ({{ pasoActivo.documentos.length }})
                        </span>
                      </h5>
                      <button 
                        @click="abrirModalSubidaPaso(pasoActivo)"
                        class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors text-sm font-medium flex items-center gap-2"
                      >
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
                        </svg>
                        Adjuntar Archivo
                      </button>
                    </div>
                    
                    <div class="space-y-3 max-h-96 overflow-y-auto">
                      <div
                        v-for="doc in pasoActivo.documentos"
                        :key="doc.id"
                        class="flex items-center justify-between p-4 bg-white border rounded-lg hover:shadow-sm transition-shadow"
                      >
                        <div class="flex items-center gap-3 flex-1">
                          <div class="w-10 h-10 rounded-lg flex items-center justify-center"
                              :class="getClaseEstadoDocumento(doc.estado)">
                            <svg class="w-5 h-5 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                            </svg>
                          </div>
                          
                          <div class="flex-1 min-w-0">
                            <span class="font-medium text-gray-900 block truncate">{{ doc.nombre }}</span>
                            <span class="text-xs text-gray-500">{{ doc.usuario }} • {{ formatearFechaRelativa(doc.fecha) }}</span>
                            <p v-if="doc.comentario" class="text-xs text-gray-600 mt-1 truncate">{{ doc.comentario }}</p>
                            
                            <!-- Mostrar comentario de observación si existe -->
                            <div v-if="doc.observacion" class="mt-2 p-2 bg-yellow-50 border border-yellow-200 rounded">
                              <p class="text-xs text-yellow-800">
                                <strong>📝 Observación:</strong> {{ doc.observacion }}
                              </p>
                              <span class="text-xs text-yellow-600">
                                {{ formatearFechaRelativa(doc.fecha_observacion) }}
                              </span>
                            </div>
                            
                            <!-- Mostrar comentario de levantamiento de observación si existe -->
                            <div v-if="doc.levantamiento_observacion" class="mt-2 p-2 bg-purple-50 border border-purple-200 rounded">
                              <p class="text-xs text-purple-800">
                                <strong>🔄 Observación Levantada:</strong> {{ doc.levantamiento_observacion }}
                              </p>
                              <span class="text-xs text-purple-600">
                                {{ formatearFechaRelativa(doc.fecha_levantamiento) }}
                              </span>
                            </div>
                          </div>
                        </div>
                        
                        <div class="flex flex-col gap-2 items-end">
                          <!-- Estado del Documento -->
                          <span class="px-2 py-1 rounded text-xs font-medium w-fit"
                                :class="getClaseEstadoDocumentoLabel(doc.estado)">
                            {{ getEstadoDocumentoLabel(doc.estado) }}
                          </span>
                          
                          <!-- Contenedor de botones -->
                          <div class="flex gap-2">
                            <!-- Botón Descargar -->
                            <button
                              @click="descargarDocumentoPaso(doc)"
                              class="px-3 py-1 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors text-xs font-medium flex items-center gap-1"
                            >
                              <svg class="w-3 h-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16v1a3 3 0 003 3h10a3 3 0 003-3v-1m-4-4l-4 4m0 0l-4-4m4 4V4"/>
                              </svg>
                              Descargar
                            </button>

                            <!-- Botones para Mayordomo -->
                            <template v-if="rolUsuarioSeleccionado === 'mayordomo'">
                              <button
                                v-if="doc.estado === 'subido' || doc.estado === 'revisado'"
                                @click="aprobarDocumento(doc)"
                                class="px-3 py-1 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-xs font-medium flex items-center gap-1"
                              >
                                <svg class="w-3 h-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                                </svg>
                                Aprobar
                              </button>
                              
                              <button
                                v-if="doc.estado === 'subido' || doc.estado === 'revisado'"
                                @click="observarDocumento(doc)"
                                class="px-3 py-1 bg-yellow-600 text-white rounded-lg hover:bg-yellow-700 transition-colors text-xs font-medium flex items-center gap-1"
                              >
                                <svg class="w-3 h-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                                </svg>
                                Observar
                              </button>
                              
                              <button
                                v-if="doc.estado === 'subido' || doc.estado === 'revisado'"
                                @click="rechazarDocumento(doc)"
                                class="px-3 py-1 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-xs font-medium flex items-center gap-1"
                              >
                                <svg class="w-3 h-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                                </svg>
                                Rechazar
                              </button>
                            </template>
                          </div>
                        </div>
                      </div>
                      
                      <!-- Mensaje cuando no hay documentos -->
                      <div v-if="!pasoActivo.documentos || pasoActivo.documentos.length === 0" 
                           class="text-center py-8 text-gray-500">
                        <svg class="w-12 h-12 mx-auto mb-3 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                        </svg>
                        <p class="text-sm">No hay documentos adjuntados</p>
                      </div>
                    </div>
                  </div>
                </div>

                <!-- Acciones del Paso -->
                <div class="mt-6 pt-6 border-t border-gray-200">
                  <div class="flex justify-between items-center">
                    <div class="text-sm text-gray-600">
                      <span v-if="pasoActivo.fechaInicio">Iniciado: {{ formatearFecha(pasoActivo.fechaInicio) }}</span>
                      <span v-if="pasoActivo.fechaCompletado"> • Completado: {{ formatearFecha(pasoActivo.fechaCompletado) }}</span>
                    </div>
                    
                    <div class="flex gap-2">
                      <!-- Botones para Secretaria -->
                      <template v-if="rolUsuarioSeleccionado === 'secretaria'">
                        <button
                          v-if="pasoActivo.estado === 'pendiente' || pasoActivo.estado === 'en_revision' || pasoActivo.estado === 'corregido'"
                          @click="solicitarRevisionPaso(pasoActivo)"
                          class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors text-sm font-medium flex items-center gap-2"
                        >
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                          </svg>
                          Solicitar Revisión
                        </button>
                        
                        <button
                          v-if="pasoActivo.estado === 'pendiente' || pasoActivo.estado === 'en_revision' || pasoActivo.estado === 'corregido'"
                          @click="solicitarAprobacionPaso(pasoActivo)"
                          class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm font-medium flex items-center gap-2"
                        >
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                          </svg>
                          Solicitar Aprobación
                        </button>
                        
                        <!-- Botón Levantar Observación (solo cuando el paso está observado) -->
                        <button
                          v-if="pasoActivo.estado === 'observado'"
                          @click="levantarObservacionPaso(pasoActivo)"
                          class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors text-sm font-medium flex items-center gap-2"
                        >
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                          </svg>
                          Levantar Observación
                        </button>
                        
                        <button
                          @click="cancelarPaso(pasoActivo)"
                          class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm font-medium flex items-center gap-2"
                        >
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                          </svg>
                          Cancelar
                        </button>
                      </template>
                      
                      <!-- Botones para Mayordomo -->
                      <template v-if="rolUsuarioSeleccionado === 'mayordomo'">
                        <button
                          v-if="pasoActivo.estado === 'en_revision' || pasoActivo.estado === 'corregido'"
                          @click="aprobarPaso(pasoActivo)"
                          class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm font-medium flex items-center gap-2"
                        >
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                          </svg>
                          Aprobar
                        </button>
                        
                        <button
                          v-if="pasoActivo.estado === 'en_revision' || pasoActivo.estado === 'corregido'"
                          @click="observarPaso(pasoActivo)"
                          class="px-4 py-2 bg-yellow-600 text-white rounded-lg hover:bg-yellow-700 transition-colors text-sm font-medium flex items-center gap-2"
                        >
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                          </svg>
                          Observar
                        </button>
                        
                        <button
                          v-if="pasoActivo.estado === 'en_revision' || pasoActivo.estado === 'corregido'"
                          @click="rechazarPaso(pasoActivo)"
                          class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm font-medium flex items-center gap-2"
                        >
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                          </svg>
                          Rechazar
                        </button>
                      </template>
                      
                      <!-- Botones para Tesorero -->
                      <template v-if="rolUsuarioSeleccionado === 'tesorero'">
                        <button
                          v-if="pasoActivo.estado === 'en_revision'"
                          @click="aprobarPaso(pasoActivo)"
                          class="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm font-medium flex items-center gap-2"
                        >
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                          </svg>
                          Aprobar
                        </button>
                        
                        <button
                          v-if="pasoActivo.estado === 'en_revision'"
                          @click="observarPaso(pasoActivo)"
                          class="px-4 py-2 bg-yellow-600 text-white rounded-lg hover:bg-yellow-700 transition-colors text-sm font-medium flex items-center gap-2"
                        >
                          <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                          </svg>
                          Observar
                        </button>
                      </template>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Sidebar Derecho -->
          <div class="space-y-6">
            <!-- Seccion de notificaciones -->
            <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <div class="flex justify-between items-center mb-4">
                <h3 class="text-lg font-bold text-gray-900">🔔 Notificaciones</h3>
                <div class="flex items-center gap-2">
                  <span class="px-2 py-1 bg-purple-100 text-purple-800 rounded-full text-xs font-medium">
                    {{ notificacionesFiltradas.length }} pendientes
                  </span>
                  <!-- Indicador de rol actual -->
                  <span class="px-2 py-1 bg-blue-100 text-blue-800 rounded-full text-xs font-medium">
                    {{ rolUsuarioSeleccionado }}
                  </span>
                </div>
              </div>

                <!-- Loading state -->
                <div v-if="cargandoNotificaciones" class="text-center py-4">
                  <div class="animate-spin rounded-full h-6 w-6 border-b-2 border-purple-600 mx-auto mb-2"></div>
                  <p class="text-gray-500 text-sm">Cargando notificaciones...</p>
                </div>
              
              <div class="space-y-3 max-h-80 overflow-y-auto">
                <div 
                  v-for="notificacion in notificacionesFiltradas.slice(0, 5)" 
                  :key="notificacion.id"
                  class="p-3 border border-gray-200 rounded-lg hover:bg-gray-50 transition-colors cursor-pointer"
                  :class="{ 
                    'bg-blue-50 border-blue-200': !notificacion.leido,
                    'border-orange-200 bg-orange-50': notificacion.destinatario_rol === 'mayordomo',
                    'border-purple-200 bg-purple-50': notificacion.destinatario_rol === 'secretaria'
                  }"
                  @click="procesarNotificacion(notificacion)"
                >
                  <div class="flex items-start gap-3">
                    <div class="w-8 h-8 rounded-full flex items-center justify-center text-white flex-shrink-0"
                        :class="getClaseTipoNotificacion(notificacion.tipo)">
                      {{ getIconoTipoNotificacion(notificacion.tipo) }}
                    </div>
                    
                    <div class="flex-1 min-w-0">
                      <!-- Agregar badge del rol -->
                      <div class="flex items-center gap-2 mb-1">
                        <p class="font-medium text-gray-900 text-sm" 
                          :class="{ 'font-semibold': !notificacion.leido }">
                          {{ notificacion.titulo }}
                        </p>
                        <span class="px-1.5 py-0.5 bg-gray-100 text-gray-600 rounded text-xs font-medium">
                          {{ notificacion.destinatario_rol }}
                        </span>
                      </div>
                      
                      <p class="text-gray-600 text-xs mb-2 line-clamp-2">
                        {{ notificacion.mensaje }}
                      </p>
                      <div class="flex justify-between items-center">
                        <span class="text-xs text-gray-500">
                          {{ formatearFechaRelativa(notificacion.created_at) }}
                        </span>
                        <button 
                          v-if="!notificacion.leido"
                          @click.stop="marcarComoLeida(notificacion)"
                          class="text-xs text-purple-600 hover:text-purple-700 font-medium"
                        >
                          Marcar leída
                        </button>
                      </div>
                    </div>
                  </div>
                </div>
                
                <!-- Estado vacío -->
                <div v-if="notificacionesFiltradas.length === 0" class="text-center py-4 text-gray-500">
                  <svg class="w-8 h-8 mx-auto mb-2 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11a6.002 6.002 0 00-4-5.659V5a2 2 0 10-4 0v.341C7.67 6.165 6 8.388 6 11v3.159c0 .538-.214 1.055-.595 1.436L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9"/>
                  </svg>
                  <p class="text-sm">No hay notificaciones pendientes</p>
                </div>
              </div>

              <button 
                v-if="notificacionesFiltradas.length > 5"
                @click="verTodasLasNotificaciones"
                class="w-full mt-4 px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors text-sm font-medium"
              >
                Ver todas las notificaciones ({{ notificacionesFiltradas.length }})
              </button>
            </div>

            <!-- Acciones Rápidas -->
            <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <h3 class="text-lg font-bold text-gray-900 mb-4">🚀 Acciones Disponibles</h3>
              <div class="space-y-3">

                <button
                  v-if="documento.estado === 'borrador' && rolUsuarioSeleccionado === 'secretaria'"
                  @click="iniciarProceso"
                  class="w-full px-4 py-3 bg-green-50 text-green-700 rounded-xl hover:bg-green-100 border border-green-200 text-left transition-all font-medium"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-green-600 rounded-lg flex items-center justify-center text-white">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                      </svg>
                    </div>
                    <div>
                      <div class="font-semibold">Iniciar Proceso</div>
                      <div class="text-sm opacity-75">Cambiar de borrador a en proceso</div>
                    </div>
                  </div>
                </button>

                <button
                  @click="avanzarPaso"
                  :disabled="!puedeAvanzar"
                  :class="[
                    'w-full px-4 py-3 rounded-xl text-left transition-all font-medium',
                    puedeAvanzar
                      ? 'bg-blue-50 text-blue-700 hover:bg-blue-100 border border-blue-200'
                      : 'bg-gray-100 text-gray-400 cursor-not-allowed'
                  ]"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-blue-600 rounded-lg flex items-center justify-center text-white">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7l5 5m0 0l-5 5m5-5H6"/>
                      </svg>
                    </div>
                    <div>
                      <div class="font-semibold">Avanzar Paso</div>
                      <div class="text-sm opacity-75">Continuar al siguiente paso</div>
                    </div>
                  </div>
                </button>

                <!-- NUEVO: Botón Archivar (Reemplaza Solicitar Aprobación) -->
                <button
                  v-if="documento.estado === 'en_proceso' && rolUsuarioSeleccionado === 'secretaria'"
                  @click="archivarDocumento"
                  class="w-full px-4 py-3 bg-purple-50 text-purple-700 rounded-xl hover:bg-purple-100 border border-purple-200 text-left transition-all font-medium"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-purple-600 rounded-lg flex items-center justify-center text-white">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 8h14M5 8a2 2 0 110-4h14a2 2 0 110 4M5 8v10a2 2 0 002 2h10a2 2 0 002-2V8m-9 4h4"/>
                      </svg>
                    </div>
                    <div>
                      <div class="font-semibold">Archivar Documento</div>
                      <div class="text-sm opacity-75">Finalizar y archivar el proceso</div>
                    </div>
                  </div>
                </button>

                <!-- NUEVO: Botón Cancelar (Reemplaza Agregar Anexo) -->
                <button
                  v-if="documento.estado === 'en_proceso' && rolUsuarioSeleccionado === 'secretaria'"
                  @click="cancelarDocumento"
                  class="w-full px-4 py-3 bg-red-50 text-red-700 rounded-xl hover:bg-red-100 border border-red-200 text-left transition-all font-medium"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-red-600 rounded-lg flex items-center justify-center text-white">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                      </svg>
                    </div>
                    <div>
                      <div class="font-semibold">Cancelar Documento</div>
                      <div class="text-sm opacity-75">Cancelar todo el proceso</div>
                    </div>
                  </div>
                </button>

                <button
                  @click="generarReporte"
                  class="w-full px-4 py-3 bg-green-50 text-green-700 rounded-xl hover:bg-green-100 border border-green-200 text-left transition-all font-medium"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-green-600 rounded-lg flex items-center justify-center text-white">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                      </svg>
                    </div>
                    <div>
                      <div class="font-semibold">Generar Reporte</div>
                      <div class="text-sm opacity-75">Descargar informe PDF</div>
                    </div>
                  </div>
                </button>

                <!-- Botón para solicitar archivamiento (mantener el existente) -->
                <button
                  v-if="todosLosPasosCompletados && rolUsuarioSeleccionado === 'secretaria'"
                  @click="solicitarArchivamiento"
                  class="w-full px-4 py-3 bg-indigo-50 text-indigo-700 rounded-xl hover:bg-indigo-100 border border-indigo-200 text-left transition-all font-medium"
                >
                  <div class="flex items-center gap-3">
                    <div class="w-8 h-8 bg-indigo-600 rounded-lg flex items-center justify-center text-white">
                      <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 8h14M5 8a2 2 0 110-4h14a2 2 0 110 4M5 8v10a2 2 0 002 2h10a2 2 0 002-2V8m-9 4h4"/>
                      </svg>
                    </div>
                    <div>
                      <div class="font-semibold">Solicitar Archivamiento</div>
                      <div class="text-sm opacity-75">Todos los pasos completados</div>
                    </div>
                  </div>
                </button>
              </div>
            </div>

            <!-- Historial de Actividades -->
            <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <h3 class="text-lg font-bold text-gray-900 mb-4">📝 Historial de Actividades</h3>
              <div class="space-y-4">
                <div
                  v-for="actividad in (documento.historial || []).slice(0, 5)"
                  :key="actividad.id"
                  class="flex gap-3"
                >
                  <div class="flex flex-col items-center">
                    <div class="w-8 h-8 rounded-full flex items-center justify-center text-white text-sm bg-blue-500">
                      📝
                    </div>
                    <div class="w-0.5 h-full bg-gray-200 mt-2"></div>
                  </div>
                  
                  <div class="flex-1 pb-4">
                    <p class="text-gray-900 text-sm mb-1">{{ actividad.accion }} - {{ actividad.comentarios || 'Sin comentarios' }}</p>
                    <div class="flex items-center gap-2 text-xs text-gray-500">
                      <span>{{ actividad.usuario?.nombre || 'Usuario desconocido' }}</span>
                      <span>•</span>
                      <span>{{ formatearHora(actividad.fecha) }}</span>
                    </div>
                  </div>
                </div>
              </div>

              <button 
                @click="verHistorialCompleto"
                class="w-full mt-4 px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors text-sm font-medium"
              >
                Ver Historial Completo
              </button>
            </div>

            <!-- Información de Aprobadores -->
            <div v-if="documento.aprobaciones && documento.aprobaciones.length > 0" class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
              <h3 class="text-lg font-bold text-gray-900 mb-4">👥 Aprobaciones</h3>
              <div class="space-y-3">
                <div
                  v-for="aprobacion in documento.aprobaciones"
                  :key="aprobacion.id"
                  class="flex items-center gap-3 p-3 bg-gray-50 rounded-lg"
                >
                  <div class="w-10 h-10 bg-gradient-to-r from-purple-600 to-orange-500 rounded-full flex items-center justify-center text-white font-bold">
                    {{ obtenerIniciales(aprobacion.aprobador?.nombre || '??') }}
                  </div>
                  <div class="flex-1">
                    <p class="font-medium text-gray-900">{{ aprobacion.aprobador?.nombre || 'Aprobador desconocido' }}</p>
                    <p class="text-sm text-gray-600">{{ aprobacion.aprobador?.cargo || 'Sin cargo especificado' }}</p>
                  </div>
                  <span class="px-2 py-1 rounded-full text-xs font-medium bg-gray-100 text-gray-800">
                    {{ aprobacion.accion || 'Pendiente' }}
                  </span>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <!-- Estado vacío cuando no hay documento cargado -->
      <div v-else-if="!loading" class="text-center py-12">
        <div class="w-16 h-16 bg-gray-100 rounded-full flex items-center justify-center mx-auto mb-4">
          <svg class="w-8 h-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
          </svg>
        </div>
        <h3 class="text-lg font-semibold text-gray-900 mb-2">No se encontró el documento</h3>
        <p class="text-gray-600 mb-4">El documento que buscas no existe o no tienes permisos para verlo.</p>
        <button 
          @click="$router.push('/secretaria')"
          class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors"
        >
          Volver al Dashboard
        </button>
      </div>
    </div>

    <!-- Modal de Subida de Documentos para Paso Específico -->
    <div v-if="mostrarModalSubidaPaso" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl max-w-md w-full p-6 max-h-[90vh] overflow-y-auto">
        <h3 class="text-xl font-bold text-gray-900 mb-4">Adjuntar Archivo al Paso</h3>
        
        <div class="space-y-4">
          <!-- Select de Tipo de Documento -->
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Tipo de Documento <span class="text-red-500">*</span>
            </label>
            <div class="flex gap-2">
              <select 
                v-model="nuevoDocumentoPaso.tipo_anexo_id"
                class="flex-1 px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                required
              >
                <option value="">Selecciona un tipo...</option>
                <option value="__crear_nuevo__">➕ Crear nuevo tipo...</option>
                <option 
                  v-for="tipo in tiposAnexosFiltrados" 
                  :key="tipo.id" 
                  :value="tipo.id"
                >
                  {{ tipo.nombre }} {{ tipo.obligatorio ? '(Obligatorio)' : '' }}
                </option>
              </select>
              
              <!-- Botón para crear nuevo tipo (siempre visible) -->
              <button
                @click="abrirModalCrearTipo"
                class="px-4 py-3 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors flex items-center gap-2"
              >
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4"/>
                </svg>
                Nuevo
              </button>
            </div>
          </div>

          <!-- Campos adicionales -->
          <div v-if="nuevoDocumentoPaso.tipo_anexo_id && nuevoDocumentoPaso.tipo_anexo_id !== '__crear_nuevo__'">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Nombre personalizado (opcional)</label>
              <input 
                v-model="nuevoDocumentoPaso.nombre_personalizado"
                type="text" 
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors"
                placeholder="Ej: Mi DNI escaneado"
              >
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">Comentario (opcional)</label>
              <textarea 
                v-model="nuevoDocumentoPaso.comentario"
                rows="2"
                class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors resize-none"
                placeholder="Agrega un comentario sobre este documento..."
              ></textarea>
            </div>
          </div>

          <!-- Sección de archivo -->
          <div class="border-2 border-dashed border-gray-300 rounded-lg p-6 text-center">
            <svg class="w-12 h-12 text-gray-400 mx-auto mb-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12"/>
            </svg>
            <p class="text-gray-600 mb-2">Arrastra tu archivo aquí o</p>
            <input 
              type="file" 
              @change="seleccionarArchivoPaso"
              class="hidden"
              ref="fileInputPaso"
              accept=".pdf,.jpg,.jpeg,.png,.doc,.docx"
            >
            <button 
              @click="$refs.fileInputPaso?.click()"
              class="px-4 py-2 bg-purple-600 text-white rounded-lg hover:bg-purple-700 transition-colors text-sm font-medium"
            >
              Seleccionar Archivo
            </button>
            <p class="text-xs text-gray-500 mt-2">PDF, JPG, PNG, DOC hasta 10MB</p>
          </div>

          <div v-if="archivoSeleccionadoPaso" class="bg-gray-50 rounded-lg p-3">
            <div class="flex items-center justify-between">
              <span class="text-sm font-medium text-gray-700">{{ archivoSeleccionadoPaso.name }}</span>
              <button @click="archivoSeleccionadoPaso = null" class="text-red-600 hover:text-red-700">
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                </svg>
              </button>
            </div>
            <div class="mt-2 w-full bg-gray-200 rounded-full h-2">
              <div 
                class="bg-green-600 h-2 rounded-full transition-all duration-300"
                :style="{ width: `${uploadProgress}%` }"
              ></div>
            </div>
          </div>
        </div>

        <div class="flex gap-3 justify-end mt-6">
          <button 
            @click="cerrarModalSubidaPaso"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
          >
            Cancelar
          </button>
          <button 
            @click="subirDocumentoPaso"
            :disabled="!archivoSeleccionadoPaso || !nuevoDocumentoPaso.tipo_anexo_id || nuevoDocumentoPaso.tipo_anexo_id === '__crear_nuevo__' || adjuntosLoading"
            :class="[
              'px-4 py-2 text-white rounded-lg transition-all font-medium',
              archivoSeleccionadoPaso && nuevoDocumentoPaso.tipo_anexo_id && nuevoDocumentoPaso.tipo_anexo_id !== '__crear_nuevo__' && !adjuntosLoading
                ? 'bg-gradient-to-r from-purple-600 to-orange-500 hover:from-purple-700 hover:to-orange-600'
                : 'bg-gray-400 cursor-not-allowed'
            ]"
          >
            <span v-if="adjuntosLoading">Subiendo...</span>
            <span v-else>Subir Documento</span>
          </button>
        </div>
      </div>
    </div>

    <!-- Modal para Crear Nuevo Tipo de Anexo -->
    <div v-if="mostrarModalCrearTipo" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl max-w-md w-full p-6">
        <h3 class="text-xl font-bold text-gray-900 mb-4">Crear Nuevo Tipo de Documento</h3>
        
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Nombre del Tipo <span class="text-red-500">*</span>
            </label>
            <input 
              v-model="nuevoTipoAnexo.nombre"
              type="text" 
              class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500 transition-colors"
              placeholder="Ej: Certificado de Trabajo"
              @keyup.enter="crearNuevoTipoAnexo"
            >
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Descripción (opcional)</label>
            <textarea 
              v-model="nuevoTipoAnexo.descripcion"
              rows="3"
              class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500 transition-colors resize-none"
              placeholder="Describe para qué se usa este tipo de documento..."
            ></textarea>
          </div>
        </div>

        <div class="flex gap-3 justify-end mt-6">
          <button 
            @click="cerrarModalCrearTipo"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
          >
            Cancelar
          </button>
          <button 
            @click="crearNuevoTipoAnexo"
            :disabled="!nuevoTipoAnexo.nombre.trim() || creandoTipo"
            :class="[
              'px-4 py-2 text-white rounded-lg transition-all font-medium',
              nuevoTipoAnexo.nombre.trim() && !creandoTipo
                ? 'bg-green-600 hover:bg-green-700'
                : 'bg-gray-400 cursor-not-allowed'
            ]"
          >
            <span v-if="creandoTipo">Creando...</span>
            <span v-else>Crear Tipo</span>
          </button>
        </div>
      </div>
    </div>

    <!-- Modal para Observaciones -->
    <div v-if="mostrarModalObservacion" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl max-w-md w-full p-6">
        <h3 class="text-xl font-bold text-gray-900 mb-4">
          {{ tipoAccionObservacion === 'observar_paso' ? 'Agregar Observación al Paso' : 
              tipoAccionObservacion === 'rechazar_paso' ? 'Rechazar Paso' :
              tipoAccionObservacion === 'observar' || tipoAccionObservacion.includes('levantar_observacion') ? 'Agregar Observación al Documento' : 'Rechazar Documento' }}
        </h3>
        
        <div class="space-y-4">
          <div v-if="tipoAccionObservacion.includes('observar') || tipoAccionObservacion.includes('levantar_observacion')" class="bg-yellow-50 border border-yellow-200 rounded-lg p-4">
            <div class="flex items-center gap-3">
              <div class="w-8 h-8 bg-yellow-500 rounded-full flex items-center justify-center text-white">
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L4.35 16.5c-.77.833.192 2.5 1.732 2.5z"/>
                </svg>
              </div>
              <div>
                <p class="font-medium text-yellow-800">Observación</p>
                <p class="text-sm text-yellow-600">Este comentario se mostrará en amarillo para identificar la observación</p>
              </div>
            </div>
          </div>

          <div v-else class="bg-red-50 border border-red-200 rounded-lg p-4">
            <div class="flex items-center gap-3">
              <div class="w-8 h-8 bg-red-500 rounded-full flex items-center justify-center text-white">
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"/>
                </svg>
              </div>
              <div>
                <p class="font-medium text-red-800">Rechazo</p>
                <p class="text-sm text-red-600">Este comentario identificará el motivo del rechazo</p>
              </div>
            </div>
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              {{ tipoAccionObservacion.includes('observar') || tipoAccionObservacion.includes('levantar_observacion') ? 'Motivo de la observación' : 'Motivo del rechazo' }}
              <span class="text-red-500">*</span>
            </label>
            <textarea 
              v-model="observacionTexto"
              rows="4"
              class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-yellow-500 focus:border-yellow-500 transition-colors resize-none"
              :placeholder="tipoAccionObservacion.includes('observar') || tipoAccionObservacion.includes('levantar_observacion') ? 'Describe el motivo de la observación...' : 'Describe el motivo del rechazo...'"
            ></textarea>
          </div>
        </div>

        <div class="flex gap-3 justify-end mt-6">
          <button 
            @click="mostrarModalObservacion = false"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
          >
            Cancelar
          </button>
          <button 
            @click="confirmarObservacion"
            :disabled="!observacionTexto.trim()"
            :class="[
              'px-4 py-2 text-white rounded-lg transition-all font-medium',
              observacionTexto.trim()
                ? tipoAccionObservacion.includes('observar') || tipoAccionObservacion.includes('levantar_observacion')
                  ? 'bg-yellow-600 hover:bg-yellow-700' 
                  : 'bg-red-600 hover:bg-red-700'
                : 'bg-gray-400 cursor-not-allowed'
            ]"
          >
            {{ tipoAccionObservacion.includes('observar') || tipoAccionObservacion.includes('levantar_observacion') ? 'Confirmar Observación' : 'Confirmar Rechazo' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Modal para Levantar Observación (NUEVO) -->
    <div v-if="mostrarModalLevantarObservacion" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl max-w-md w-full p-6">
        <h3 class="text-xl font-bold text-gray-900 mb-4">Levantar Observación</h3>
        
        <div class="space-y-4">
          <div class="bg-purple-50 border border-purple-200 rounded-lg p-4">
            <div class="flex items-center gap-3">
              <div class="w-8 h-8 bg-purple-500 rounded-full flex items-center justify-center text-white">
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                </svg>
              </div>
              <div>
                <p class="font-medium text-purple-800">Levantamiento de Observación</p>
                <p class="text-sm text-purple-600">Describe las acciones tomadas para corregir la observación</p>
              </div>
            </div>
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">
              Acciones de Corrección <span class="text-red-500">*</span>
            </label>
            <textarea 
              v-model="levantamientoTexto"
              rows="4"
              class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors resize-none"
              placeholder="Describe las correcciones realizadas para levantar la observación..."
            ></textarea>
          </div>

          <!-- Mostrar la observación original -->
          <div v-if="observacionOriginal" class="bg-yellow-50 border border-yellow-200 rounded-lg p-3">
            <p class="text-sm font-medium text-yellow-800 mb-1">Observación Original:</p>
            <p class="text-sm text-yellow-700">{{ observacionOriginal }}</p>
          </div>
        </div>

        <div class="flex gap-3 justify-end mt-6">
          <button 
            @click="cerrarModalLevantarObservacion"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
          >
            Cancelar
          </button>
          <button 
            @click="confirmarLevantamientoObservacion"
            :disabled="!levantamientoTexto.trim()"
            :class="[
              'px-4 py-2 text-white rounded-lg transition-all font-medium',
              levantamientoTexto.trim()
                ? 'bg-purple-600 hover:bg-purple-700'
                : 'bg-gray-400 cursor-not-allowed'
            ]"
          >
            Confirmar Levantamiento
          </button>
        </div>
      </div>
    </div>

    <!-- Modal para Archivamiento -->
    <div v-if="mostrarModalArchivamiento" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl max-w-md w-full p-6">
        <h3 class="text-xl font-bold text-gray-900 mb-4">Solicitar Archivamiento</h3>
        
        <div class="space-y-4">
          <div class="bg-green-50 border border-green-200 rounded-lg p-4">
            <div class="flex items-center gap-3">
              <div class="w-8 h-8 bg-green-500 rounded-full flex items-center justify-center text-white">
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                </svg>
              </div>
              <div>
                <p class="font-medium text-green-800">¡Todos los pasos están completados!</p>
                <p class="text-sm text-green-600">Puedes solicitar el archivamiento del documento.</p>
              </div>
            </div>
          </div>

          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Comentario (opcional)</label>
            <textarea 
              v-model="comentarioArchivamiento"
              rows="3"
              class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-green-500 focus:border-green-500 transition-colors resize-none"
              placeholder="Agrega un comentario sobre el archivamiento..."
            ></textarea>
          </div>
        </div>

        <div class="flex gap-3 justify-end mt-6">
          <button 
            @click="mostrarModalArchivamiento = false"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
          >
            Cancelar
          </button>
          <button 
            @click="confirmarArchivamiento"
            :class="[
              'px-4 py-2 text-white rounded-lg transition-all font-medium bg-green-600 hover:bg-green-700'
            ]"
          >
            Solicitar Archivamiento
          </button>
        </div>
      </div>
    </div>
    <!-- Modal de Vista Previa del Reporte -->
    <ReportePreviewSecretaria
      :visible="mostrarVistaPrevia"
      :documento="documento"
      :usuario="usuarioActual"
      :generandoPDF="generandoReporte"
      @close="mostrarVistaPrevia = false"
      @download-pdf="descargarPDFDesdeVistaPrevia"
    />
  </div>
</template>

<script setup lang="ts">
// Importaciones
import type { Documento, ActualizarDocumentoRequest, AvanzarPasoRequest } from '~/composables/useSecretariaDocumentos'
import { useSecretariaNotificaciones } from '~/composables/useSecretariaNotificaciones'
import ReportePreviewSecretaria from '@/components/secretaria/ReportePreviewSecretaria.vue'
const { user: usuario123, hasRole } = useAuth()

// Variables reactivas
const mostrarVistaPrevia = ref(false)
const generandoReporte = ref(false)
// Estado para sistema de usuarios
const usuarioActual = ref<any>(null)
const usuariosDisponibles = ref<any[]>([])
const cargandoUsuarios = ref(false)

// Estado para pestañas
const pestanaActiva = ref<string>('')
const pasoActivo = ref<any>(null)

// En las computed properties (después de puedeAvanzar)
const puedeEditar = computed(() => {
  if (!documento.value || !usuarioActual.value) return false
  
  // Solo secretaría puede editar y solo en estados específicos
  const rol = usuarioActual.value.rol.nombre.toLowerCase()
  const estado = documento.value.estado
  console.log(`🔍 Verificando permisos de edición para rol: ${rol}, estado: ${estado}`)
  return rol === 'secretaria' || rol === 'superadministrador' && 
         (estado === 'borrador' || estado === 'en_proceso' || estado === 'observado')
})

// En los métodos, reemplaza el método editarDocumento existente:
const editarDocumento = async () => {
  if (!documento.value || !puedeEditar.value) {
    alert('No tienes permisos para editar este documento en su estado actual')
    return
  }
  
  try {
    // Navegar a la página de edición
    await router.push(`/secretaria/activos/${documento.value.id}/editar`)
  } catch (error: any) {
    console.error('❌ Error navegando a edición:', error)
    alert('❌ Error al intentar editar el documento: ' + error.message)
  }
}

// Computed para el rol basado en usuario real
const rolUsuarioSeleccionado = computed(() => {
  if (!usuarioActual.value) return 'secretaria' // Default para pruebas
  return usuarioActual.value.rol.nombre.toLowerCase()
})

// Método para cargar solicitudes desde la base de datos
const cargarSolicitudesPendientes = async (documentoId: string) => {
  try {
    const solicitudes = await obtenerSolicitudesDocumento(documentoId);
    
    console.log('📋 Solicitudes cargadas desde BD:', solicitudes);

    // Aplicar las solicitudes a los pasos correspondientes
    if (documento.value?.pasos_documento) {
      documento.value.pasos_documento.forEach(paso => {
        // Limpiar solicitudes anteriores
        paso.solicitud_revision = null;
        paso.solicitud_aprobacion = null;

        // Buscar solicitudes para este paso
        const solicitudPaso = solicitudes.find(s => s.paso_id === paso.id);
        
        if (solicitudPaso) {
          const solicitudData = {
            id: solicitudPaso.id,
            tipo: solicitudPaso.tipo,
            solicitado_por: solicitudPaso.solicitado_por,
            solicitado_por_id: solicitudPaso.solicitado_por_id,
            fecha_solicitud: solicitudPaso.fecha_solicitud,
            rol_solicitante: solicitudPaso.rol_solicitante,
            paso_id: solicitudPaso.paso_id,
            paso_nombre: solicitudPaso.paso_nombre,
            documento_id: solicitudPaso.documento_id,
            metadata: solicitudPaso.metadata
          };

          if (solicitudPaso.tipo === 'requiere_revision') {
            paso.solicitud_revision = solicitudData;
          } else if (solicitudPaso.tipo === 'requiere_aprobacion') {
            paso.solicitud_aprobacion = solicitudData;
          }
        }
      });
    }
    
  } catch (error) {
    console.error('❌ Error cargando solicitudes desde BD:', error);
  }
};

const cargarUsuariosDisponibles = async () => {
  try {
    cargandoUsuarios.value = true;
     usuariosDisponibles.value = await obtenerUsuariosActivos()
    // ✅ USAR SOLO EL USUARIO DEL COMPOSABLE, NO CARGAR LISTA
    if (usuario123.value) {
      usuarioActual.value = mapearUsuario(usuario123.value);
      console.log('✅ Usuario mapeado:', usuarioActual.value);
    } else {
      console.warn('⚠️ No hay usuario autenticado');
      // Opcional: redirigir al login
      // await router.push('/login');
    }
    
  } catch (error) {
    console.error('Error cargando usuario:', error);
    // Para desarrollo, crear usuario de ejemplo basado en auth
    if (usuario123.value) {
      usuarioActual.value = mapearUsuario(usuario123.value);
    }
  } finally {
    cargandoUsuarios.value = false;
  }
};

// En tu componente, agrega esta función
const mapearUsuario = (usuarioFromAuth) => {
  if (!usuarioFromAuth) return null;
  
  return {
    id: usuarioFromAuth.id,
    nombre: usuarioFromAuth.name || usuarioFromAuth.nombre || usuarioFromAuth.username,
    email: usuarioFromAuth.email,
    username: usuarioFromAuth.username,
    rol: {
      id: usuarioFromAuth.role?.id || usuarioFromAuth.role_id,
      nombre: usuarioFromAuth.role?.name || usuarioFromAuth.role_name
    },
    // Mantener datos originales por si acaso
    _original: usuarioFromAuth
  };
};

// Cuando cambia el usuario
const onUsuarioChange = () => {
  if (usuarioActual.value) {
    console.log(`🔄 Usuario cambiado a: ${usuarioActual.value.nombre} (${usuarioActual.value.rol.nombre})`)
    
    // Recargar notificaciones específicas del usuario/rol
    cargarNotificacionesPorUsuario()

    recargarDatosPorRol()
  }
}

// Método para recargar datos específicos por rol
const recargarDatosPorRol = () => {
  // Aquí puedes agregar lógica adicional que necesite recargarse al cambiar de rol
  console.log(`🔄 Recargando datos para rol: ${usuarioActual.value.rol.nombre}`)
  
  // Por ejemplo, podrías recargar documentos asignados, etc.
  if (documento.value) {
    // Recargar información específica del documento para este rol
    console.log('📄 Recargando vista de documento para el rol actual')
  }
}

// Método para archivar documento
const archivarDocumento = async () => {
  if (!documento.value) return;
  
  try {
    const confirmacion = confirm('¿Estás seguro de que quieres archivar este documento? Esta acción finalizará el proceso.');
    if (!confirmacion) return;

    // Actualizar estado del documento a archivado
    const resultado = await actualizarDocumento(documento.value.id, {
      estado: 'archivado',
      progreso_porcentaje: 100
    });

    // ✅ ACTUALIZACIÓN INMEDIATA DE LA UI
    documento.value.estado = 'archivado';
    documento.value.progreso_porcentaje = 100;

    // Crear notificación
    await crearNotificacion({
      destinatario_id: obtenerUsuarioPorRol('mayordomo')?.id,
      tipo: 'documento_archivado',
      titulo: 'Documento Archivado',
      mensaje: `El documento "${documento.value.titulo}" ha sido archivado por la secretaría`,
      documento_id: documento.value.id,
      metadata: {
        documento_id: documento.value.id,
        accion: 'ver_documento'
      }
    });

    alert('✅ Documento archivado exitosamente');
    
  } catch (error: any) {
    console.error('❌ Error archivando documento:', error);
    alert('❌ Error al archivar documento: ' + error.message);
  }
};

// Método para cancelar documento
const cancelarDocumento = async () => {
  if (!documento.value) return;
  
  try {
    const confirmacion = confirm('¿Estás seguro de que quieres cancelar este documento? Esta acción no se puede deshacer.');
    if (!confirmacion) return;

    // Actualizar estado del documento a cancelado
    const resultado = await actualizarDocumento(documento.value.id, {
      estado: 'cancelado',
      progreso_porcentaje: 0
    });

    // ✅ ACTUALIZACIÓN INMEDIATA DE LA UI
    documento.value.estado = 'cancelado';
    documento.value.progreso_porcentaje = 0;

    // Crear notificación
    await crearNotificacion({
      destinatario_id: obtenerUsuarioPorRol('mayordomo')?.id,
      tipo: 'documento_cancelado',
      titulo: 'Documento Cancelado',
      mensaje: `El documento "${documento.value.titulo}" ha sido cancelado por la secretaría`,
      documento_id: documento.value.id,
      metadata: {
        documento_id: documento.value.id,
        accion: 'ver_documento'
      }
    });

    alert('❌ Documento cancelado');
    
  } catch (error: any) {
    console.error('❌ Error cancelando documento:', error);
    alert('❌ Error al cancelar documento: ' + error.message);
  }
};

// Método para cargar notificaciones específicas del usuario/rol
const cargarNotificacionesPorUsuario = async () => {
  if (!usuarioActual.value || !documento.value) return
  
  try {
    cargandoNotificaciones.value = true
    
    // Obtener notificaciones filtradas por rol del usuario actual
    const response = await $fetch('/api/secretaria/notificaciones', {
      method: 'GET',
      params: {
        rol: usuarioActual.value.rol.nombre, // 'secretaria', 'mayordomo', etc.
        documento_id: documento.value.id,
        leido: false // Solo notificaciones no leídas
      }
    })
    
    notificaciones.value = response.data || []
    
    console.log(`📢 Notificaciones cargadas para ${usuarioActual.value.nombre}:`, notificaciones.value.length)
  } catch (error) {
    console.error('Error cargando notificaciones por usuario:', error)
    // En caso de error, mantener notificaciones vacías
    notificaciones.value = []
  } finally {
    cargandoNotificaciones.value = false
  }
}

// Estado para notificaciones
const notificaciones = ref<any[]>([])
const cargandoNotificaciones = ref(false)

const {
  obtenerNotificaciones,
  contarNotificacionesNoLeidas,
  marcarComoLeida: marcarNotificacionComoLeida,
  marcarTodasComoLeidas,
  crearNotificacion,
  crearNotificacionDual,
  crearNotificacionSecretaria,
  obtenerNotificacionesDocumento,
  marcarComoLeidaSecretaria,
} = useSecretariaNotificaciones()

// Computed para filtrar notificaciones por rol y documento
const notificacionesFiltradas = computed(() => {
  if (!usuarioActual.value) return []
  
  return notificaciones.value
    .filter(notif => {
      // Filtrar por documento actual y que no esté leída
      const esDelDocumento = !notif.documento_id || notif.documento_id === documento.value?.id
      const noLeida = !notif.leido
      
      return esDelDocumento && noLeida
    })
    .sort((a, b) => new Date(b.created_at).getTime() - new Date(a.created_at).getTime())
})

// Métodos para notificaciones
const getClaseTipoNotificacion = (tipo: string) => {
  const clases: Record<string, string> = {
    documento_creado: 'bg-blue-500',
    paso_completado: 'bg-green-500',
    requiere_aprobacion: 'bg-yellow-500',
    documento_rechazado: 'bg-red-500',
    comentario_agregado: 'bg-purple-500',
    archivo_subido: 'bg-indigo-500',
    recordatorio: 'bg-orange-500',
    requiere_revision: 'bg-blue-500',
    observacion_levantada: 'bg-purple-500',
    archivamiento_solicitado: 'bg-indigo-500'
  }
  return clases[tipo] || 'bg-gray-500'
}

const getIconoTipoNotificacion = (tipo: string) => {
  const iconos: Record<string, string> = {
    documento_creado: '📄',
    paso_completado: '✅',
    requiere_aprobacion: '👀',
    documento_rechazado: '❌',
    comentario_agregado: '💬',
    archivo_subido: '📎',
    recordatorio: '⏰',
    requiere_revision: '🔍',
    observacion_levantada: '🔄',
    archivamiento_solicitado: '📦'
  }
  return iconos[tipo] || '🔔'
}

const cargarNotificaciones = async () => {
  if (!documento.value?.id) return
  
  try {
    cargandoNotificaciones.value = true
    
    // ✅ Usar el endpoint específico para notificaciones del documento
    const response = await obtenerNotificacionesDocumento(documento.value.id)
    
    // ✅ Asignar directamente (los campos ya coinciden)
    notificaciones.value = response.data || []

    console.log('📢 Notificaciones cargadas:', notificaciones.value.length)
  } catch (error) {
    console.error('❌ Error cargando notificaciones:', error)
    // En caso de error, mantener notificaciones vacías
    notificaciones.value = []
  } finally {
    cargandoNotificaciones.value = false
  }
}

const verTodasLasNotificaciones = () => {
  // Navegar a la página de notificaciones o mostrar modal
  alert('Redirigiendo a todas las notificaciones...')
  // this.$router.push('/notificaciones')
}

const marcarComoLeida = async (notificacion: any) => {
  try {
    // Usar el endpoint de secretaría específico
    await marcarComoLeidaSecretaria(notificacion.id)
    
    // Actualizar UI localmente
    notificacion.leido = true
    
    // Recargar notificaciones para mantener consistencia
    await cargarNotificacionesPorUsuario()
    
  } catch (error) {
    console.error('Error marcando notificación como leída:', error)
    // En caso de error, al menos actualizar UI localmente
    notificacion.leido = true
  }
}

const procesarNotificacion = (notificacion: any) => {
  // Solo procesar si la notificación es para el usuario actual
  if (notificacion.destinatario_id !== usuarioActual.value?.id) {
    console.log('⚠️ Notificación no destinada al usuario actual')
    return
  }
  
  // Marcar como leída
  marcarComoLeida(notificacion)
  
  // Navegar a la acción correspondiente según el rol
  if (notificacion.metadata?.documento_id) {
    const accion = notificacion.metadata?.accion
    console.log(`🔗 Ejecutando acción: ${accion} para rol: ${usuarioActual.value.rol.nombre}`)
    
    // Aquí podrías agregar lógica específica por rol para diferentes acciones
    switch (accion) {
      case 'revisar_documento':
        // Expandir el paso correspondiente si es mayordomo
        if (usuarioActual.value.rol.nombre === 'mayordomo') {
          // Lógica para expandir paso de revisión
        }
        break
      case 'ver_documento':
        // Navegar al documento
        break
      default:
        console.log('Acción no reconocida:', accion)
    }
  }
}

// Composables
const { 
  obtenerDocumentoPorId, 
  actualizarDocumento, 
  avanzarPaso: avanzarPasoBackend,
  obtenerAnexosPorDocumento,
  subirAnexo,
  actualizarEstadoAnexo,
  obtenerHistorialAnexo,
  agregarComentarioPaso,
  obtenerComentariosPaso,
  subirAnexoDocumento,
  actualizarEstadoPaso,
  obtenerTiposAnexosPorDocumentoTipo,
  crearTipoAnexoRapido,
  obtenerUsuariosActivos,
  obtenerRoles,
  obtenerSolicitudesDocumento,
  completarSolicitud,
  generarReporteDocumento,
  loading,
  error 
} = useSecretariaDocumentos()

// Estado reactivo
const documento = ref<Documento | null>(null)
const anexosPorPaso = ref<Record<number, any[]>>({})
const historialAnexos = ref<Record<string, any[]>>({})
const mostrarModalSubida = ref(false)
const mostrarModalSubidaPaso = ref(false)
const archivoSeleccionado = ref<File | null>(null)
const archivoSeleccionadoPaso = ref<File | null>(null)
const anexoSeleccionado = ref<any>(null)
const pasoSeleccionado = ref<any>(null)

// Estados para observaciones y levantamientos
const mostrarModalObservacion = ref(false)
const mostrarModalLevantarObservacion = ref(false)
const observacionTexto = ref('')
const levantamientoTexto = ref('')
const observacionOriginal = ref('')
const documentoObservado = ref<any>(null)
const tipoAccionObservacion = ref('') // 'observar', 'rechazar', 'observar_paso', 'rechazar_paso'

const mostrarModalArchivamiento = ref(false)
const comentarioArchivamiento = ref('')

// Estado para controlar expansión
const nuevosComentarios = ref<Record<string, string>>({})

// Estado para nuevo documento
const nuevoDocumento = ref({
  nombre: ''
})

const nuevoDocumentoPaso = ref({
  tipo_anexo_id: '',
  nombre_personalizado: '',
  comentario: ''
})

const adjuntosLoading = ref(false)
const uploadProgress = ref(0)

// Estado para tipos de anexos
const tiposAnexos = ref<any[]>([])
const mostrarModalCrearTipo = ref(false)
const nuevoTipoAnexo = ref({
  nombre: '',
  descripcion: ''
})
const creandoTipo = ref(false)

// Estado para avisos de estado
const mostrarAvisoEstado = ref(true)

// Computed para pasos con anexos
const pasosDocumento = computed(() => {
  if (!documento.value) return []
  
  // Usar pasos reales del documento o datos de demostración
  return documento.value.pasos_documento || []
})

// Computed para verificar si todos los pasos están completados
const todosLosPasosCompletados = computed(() => {
  if (!documento.value?.pasos_documento) return false
  
  return documento.value.pasos_documento.every(paso => 
    paso.estado === 'completado' || paso.estado === 'aprobado'
  )
})

// Computed para filtrar tipos de anexos por el paso actual
const tiposAnexosFiltrados = computed(() => {
  if (!pasoSeleccionado.value) return tiposAnexos.value
  
  return tiposAnexos.value.filter(tipo => 
    tipo.paso_orden === pasoSeleccionado.value.orden
  )
})

// ========== NUEVOS MÉTODOS PARA PESTAÑAS ==========

// Método para cambiar de pestaña
const cambiarPestana = (pasoId: string) => {
  pestanaActiva.value = pasoId
  pasoActivo.value = pasosConAnexos.value.find(paso => paso.id === pasoId)
  console.log(`🔄 Cambiando a pestaña: ${pasoActivo.value?.nombre}`)
}

// Método para obtener el número del paso
const obtenerNumeroPaso = (pasoId: string) => {
  const index = pasosConAnexos.value.findIndex(paso => paso.id === pasoId)
  return index + 1
}

// Método para obtener clase CSS de pestaña activa
const getClasePestanaActiva = (estado: string) => {
  const clases: Record<string, string> = {
    completado: 'border-green-500 text-green-700 bg-green-50',
    en_progreso: 'border-blue-500 text-blue-700 bg-blue-50',
    pendiente: 'border-gray-500 text-gray-700 bg-gray-50',
    rechazado: 'border-red-500 text-red-700 bg-red-50',
    observado: 'border-yellow-500 text-yellow-700 bg-yellow-50',
    aprobado: 'border-green-500 text-green-700 bg-green-50',
    en_revision: 'border-blue-500 text-blue-700 bg-blue-50',
    corregido: 'border-purple-500 text-purple-700 bg-purple-50'
  }
  return clases[estado] || 'border-purple-500 text-purple-700 bg-purple-50'
}

// ========== MÉTODOS PARA OBSERVACIONES Y LEVANTAMIENTOS ==========

// Métodos para estilos de comentarios
const getClaseComentario = (tipo: string) => {
  const clases: Record<string, string> = {
    normal: 'bg-gray-50 border-gray-200',
    observacion: 'bg-yellow-50 border-yellow-300 border-2',
    levantamiento_observacion: 'bg-purple-50 border-purple-300 border-2',
    rechazo: 'bg-red-50 border-red-300 border-2'
  }
  return clases[tipo] || 'bg-gray-50 border-gray-200'
}

const getClaseAvatarComentario = (tipo: string) => {
  const clases: Record<string, string> = {
    normal: 'bg-blue-500',
    observacion: 'bg-yellow-600',
    levantamiento_observacion: 'bg-purple-600',
    rechazo: 'bg-red-600'
  }
  return clases[tipo] || 'bg-blue-500'
}

const getClaseTextoComentario = (tipo: string) => {
  const clases: Record<string, string> = {
    normal: 'text-gray-900',
    observacion: 'text-yellow-900',
    levantamiento_observacion: 'text-purple-900',
    rechazo: 'text-red-900'
  }
  return clases[tipo] || 'text-gray-900'
}

const getClaseBadgeComentario = (tipo: string) => {
  const clases: Record<string, string> = {
    normal: 'text-gray-600',
    observacion: 'text-yellow-700 bg-yellow-100 px-1 rounded',
    levantamiento_observacion: 'text-purple-700 bg-purple-100 px-1 rounded',
    rechazo: 'text-red-700 bg-red-100 px-1 rounded'
  }
  return clases[tipo] || 'text-gray-600'
}

const getClaseFechaComentario = (tipo: string) => {
  const clases: Record<string, string> = {
    normal: 'text-gray-500',
    observacion: 'text-yellow-600',
    levantamiento_observacion: 'text-purple-600',
    rechazo: 'text-red-600'
  }
  return clases[tipo] || 'text-gray-500'
}

const getTipoComentarioLabel = (tipo: string) => {
  const labels: Record<string, string> = {
    normal: '',
    observacion: '📝 Observación',
    levantamiento_observacion: '🔄 Observación Levantada',
    rechazo: '❌ Rechazo'
  }
  return labels[tipo] || ''
}

// Método para levantar observación desde un comentario específico
const levantarObservacionDesdeComentario = async (paso: any, comentario: any) => {
  if (!documento.value) return;
  
  try {
    // Mostrar modal de levantamiento con la observación original
    pasoSeleccionado.value = paso;
    observacionOriginal.value = comentario.texto;
    levantamientoTexto.value = '';
    mostrarModalLevantarObservacion.value = true;
    
  } catch (error: any) {
    console.error('❌ Error preparando levantamiento de observación:', error);
    alert('❌ Error al preparar levantamiento: ' + error.message);
  }
};

// Método para confirmar levantamiento de observación
const confirmarLevantamientoObservacion = async () => {
  if (!levantamientoTexto.value.trim() || !documento.value || !pasoSeleccionado.value) return;
  
  try {
    const paso = pasoSeleccionado.value;

    // 1. Actualizar estado del paso
    await actualizarEstadoPaso(
      documento.value.id,
      paso.id,
      'corregido',
      `Observación levantada: ${levantamientoTexto.value}`,
      usuarioActual.value.id,
      usuarioActual.value.nombre
    );

    // 2. Agregar comentario de levantamiento de observación
    const comentarioLevantamiento = {
      usuario_id: usuarioActual.value.id,
      usuario_nombre: usuarioActual.value.nombre,
      texto: `🔄 OBSERVACIÓN LEVANTADA: ${levantamientoTexto.value}`,
      tipo: 'levantamiento_observacion'
    };

    const resultadoComentario = await agregarComentarioPaso(
      documento.value.id, 
      paso.id, 
      comentarioLevantamiento
    );

    // 3. Actualizar UI con el comentario de levantamiento
    if (!paso.comentarios) {
      paso.comentarios = [];
    }
    
    paso.comentarios.unshift({
      id: resultadoComentario.id,
      usuario: usuarioActual.value.nombre,
      texto: resultadoComentario.texto,
      fecha: resultadoComentario.fecha,
      tipo: 'levantamiento_observacion'
    });

    // 4. Crear notificación para mayordomo
    await crearNotificacion({
      destinatario_id: obtenerUsuarioPorRol('mayordomo')?.id,
      tipo: 'observacion_levantada',
      titulo: 'Observación Levantada',
      mensaje: `La secretaría ha levantado la observación del paso: ${paso.nombre} en el documento "${documento.value.titulo}"`,
      documento_id: documento.value.id,
      metadata: {
        documento_id: documento.value.id,
        paso_id: paso.id,
        accion: 'revisar_correccion'
      }
    });

    // 5. Actualizar estado del paso en UI
    paso.estado = 'corregido';
    
    // 6. Cerrar modal y limpiar
    cerrarModalLevantarObservacion();
    
    alert(`✅ Observación levantada para: ${paso.nombre}`);
    
  } catch (error: any) {
    console.error('❌ Error levantando observación:', error);
    alert('❌ Error al levantar observación: ' + error.message);
  }
};

// Método para cerrar modal de levantamiento
const cerrarModalLevantarObservacion = () => {
  mostrarModalLevantarObservacion.value = false;
  levantamientoTexto.value = '';
  observacionOriginal.value = '';
  pasoSeleccionado.value = null;
};

// Métodos de utilidad
const getEstadoLabel = (estado: string) => {
  const estados: Record<string, string> = {
    borrador: 'Borrador',
    en_proceso: 'En Proceso',
    en_revision: 'En Revisión',
    aprobado: 'Aprobado',
    rechazado: 'Rechazado',
    completado: 'Completado',
    cancelado: 'Cancelado',
    archivado: 'Archivado'
  }
  return estados[estado] || estado
}

const getEstadoPasoLabel = (estado: string) => {
  const estados: Record<string, string> = {
    completado: 'Completado',
    en_progreso: 'En Progreso',
    pendiente: 'Pendiente',
    rechazado: 'Rechazado',
    observado: 'Observado',
    aprobado: 'Aprobado',
    en_revision: 'En Revisión',
    corregido: 'Corregido'
  }
  return estados[estado] || estado
}

const getEstadoDocumentoLabel = (estado: string) => {
  const estados: Record<string, string> = {
    pendiente: 'Pendiente',
    subido: 'Subido',
    revisado: 'Revisado',
    aprobado: 'Aprobado',
    rechazado: 'Rechazado'
  }
  return estados[estado] || estado
}

const getClaseEstadoPaso = (estado: string) => {
  const clases: Record<string, string> = {
    completado: 'border-green-200 bg-green-50',
    en_progreso: 'border-blue-200 bg-blue-50',
    pendiente: 'border-gray-200 bg-white',
    rechazado: 'border-red-200 bg-red-50',
    observado: 'border-yellow-200 bg-yellow-50',
    aprobado: 'border-green-200 bg-green-50',
    en_revision: 'border-blue-200 bg-blue-100',
    corregido: 'border-purple-200 bg-purple-50'
  }
  return clases[estado] || 'border-gray-200 bg-white'
}

const getClaseNumeroPaso = (estado: string) => {
  const clases: Record<string, string> = {
    completado: 'bg-green-500',
    en_progreso: 'bg-blue-500',
    pendiente: 'bg-gray-400',
    rechazado: 'bg-red-500',
    observado: 'bg-yellow-500',
    aprobado: 'bg-green-500',
    en_revision: 'bg-blue-500',
    corregido: 'bg-purple-500'
  }
  return clases[estado] || 'bg-gray-400'
}

const getClaseEstadoPasoLabel = (estado: string) => {
  const clases: Record<string, string> = {
    completado: 'bg-green-100 text-green-800',
    en_progreso: 'bg-blue-100 text-blue-800',
    pendiente: 'bg-gray-100 text-gray-800',
    rechazado: 'bg-red-100 text-red-800',
    observado: 'bg-yellow-100 text-yellow-800',
    aprobado: 'bg-green-100 text-green-800',
    en_revision: 'bg-blue-100 text-blue-800',
    corregido: 'bg-purple-100 text-purple-800'
  }
  return clases[estado] || 'bg-gray-100 text-gray-800'
}

const getClaseEstadoDocumento = (estado: string) => {
  const clases: Record<string, string> = {
    aprobado: 'bg-green-100 text-green-600',
    subido: 'bg-blue-100 text-blue-600',
    revisado: 'bg-yellow-100 text-yellow-600',
    pendiente: 'bg-gray-100 text-gray-400',
    rechazado: 'bg-red-100 text-red-600',
    archivado: 'bg-purple-100 text-purple-600', // ✅ NUEVO: Morado para archivado
    cancelado: 'bg-red-100 text-red-600' // ✅ NUEVO: Rojo para cancelado
  }
  return clases[estado] || 'bg-gray-100 text-gray-400'
}

const getClaseEstadoDocumentoLabel = (estado: string) => {
  const clases: Record<string, string> = {
    aprobado: 'bg-green-100 text-green-800',
    subido: 'bg-blue-100 text-blue-800',
    revisado: 'bg-yellow-100 text-yellow-800',
    pendiente: 'bg-gray-100 text-gray-600',
    rechazado: 'bg-red-100 text-red-800'
  }
  return clases[estado] || 'bg-gray-100 text-gray-600'
}

const getClaseBarraProgreso = (estado: string) => {
  const clases: Record<string, string> = {
    completado: 'bg-green-500',
    aprobado: 'bg-green-500',
    en_proceso: 'bg-blue-500',
    en_revision: 'bg-yellow-500',
    rechazado: 'bg-red-500',
    archivado: 'bg-purple-500', // ✅ NUEVO: Morado para archivado
    cancelado: 'bg-red-500' // ✅ NUEVO: Rojo para cancelado
  }
  return clases[estado] || 'bg-purple-600'
}

const getClaseAvisoEstado = (estado: string) => {
  const clases: Record<string, string> = {
    completado: 'border-green-400 bg-green-50',
    aprobado: 'border-green-400 bg-green-50',
    en_proceso: 'border-blue-400 bg-blue-50',
    en_revision: 'border-yellow-400 bg-yellow-50',
    rechazado: 'border-red-400 bg-red-50',
    archivado: 'border-purple-400 bg-purple-50', // ✅ NUEVO
    cancelado: 'border-red-400 bg-red-50' // ✅ NUEVO
  }
  return clases[estado] || 'border-gray-400 bg-gray-50'
}

const getClaseIconoAvisoEstado = (estado: string) => {
  const clases: Record<string, string> = {
    completado: 'bg-green-500',
    aprobado: 'bg-green-500',
    en_proceso: 'bg-blue-500',
    en_revision: 'bg-yellow-500',
    rechazado: 'bg-red-500',
    archivado: 'bg-purple-500', // ✅ NUEVO
    cancelado: 'bg-red-500' // ✅ NUEVO
  }
  return clases[estado] || 'bg-gray-500'
}

const getClaseTextoAvisoEstado = (estado: string) => {
  const clases: Record<string, string> = {
    completado: 'text-green-800',
    aprobado: 'text-green-800',
    en_proceso: 'text-blue-800',
    en_revision: 'text-yellow-800',
    rechazado: 'text-red-800',
    archivado: 'text-gray-800'
  }
  return clases[estado] || 'text-gray-800'
}

const getIconoAvisoEstado = (estado: string) => {
  const iconos: Record<string, string> = {
    completado: '✅',
    aprobado: '✅',
    en_proceso: '🔄',
    en_revision: '👀',
    rechazado: '❌',
    archivado: '📦', // ✅ NUEVO
    cancelado: '🚫' // ✅ NUEVO
  }
  return iconos[estado] || 'ℹ️'
}

const getTituloAvisoEstado = (estado: string) => {
  const titulos: Record<string, string> = {
    completado: 'Documento Completado',
    aprobado: 'Documento Aprobado',
    en_proceso: 'Documento en Proceso',
    en_revision: 'Documento en Revisión',
    rechazado: 'Documento Rechazado',
    archivado: 'Documento Archivado', // ✅ NUEVO
    cancelado: 'Documento Cancelado' // ✅ NUEVO
  }
  return titulos[estado] || 'Estado del Documento'
}

const getMensajeAvisoEstado = (estado: string) => {
  const mensajes: Record<string, string> = {
    completado: 'Todos los pasos han sido completados exitosamente.',
    aprobado: 'El documento ha sido aprobado y completado.',
    en_proceso: 'El documento se encuentra en proceso de revisión.',
    en_revision: 'El documento está siendo revisado por los aprobadores.',
    rechazado: 'El documento ha sido rechazado. Revisa los comentarios para más detalles.',
    archivado: 'El documento ha sido archivado exitosamente.', // ✅ NUEVO
    cancelado: 'El documento ha sido cancelado.' // ✅ NUEVO
  }
  return mensajes[estado] || 'Estado actual del documento.'
}

const formatearFecha = (fecha: string) => {
  if (!fecha) return 'No disponible'
  return new Date(fecha).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })
}

const formatearHora = (fecha: string) => {
  if (!fecha) return 'No disponible'
  return new Date(fecha).toLocaleTimeString('es-ES', {
    hour: '2-digit',
    minute: '2-digit'
  })
}

const formatearFechaRelativa = (fecha: string) => {
  if (!fecha) return 'No disponible'
  const ahora = new Date()
  const fechaObj = new Date(fecha)
  const diffMs = ahora.getTime() - fechaObj.getTime()
  const diffMinutos = Math.floor(diffMs / (1000 * 60))
  const diffHoras = Math.floor(diffMs / (1000 * 60 * 60))
  const diffDias = Math.floor(diffMs / (1000 * 60 * 60 * 24))

  if (diffMinutos < 1) return 'Ahora mismo'
  if (diffMinutos < 60) return `Hace ${diffMinutos} minuto${diffMinutos !== 1 ? 's' : ''}`
  if (diffHoras < 24) return `Hace ${diffHoras} hora${diffHoras !== 1 ? 's' : ''}`
  if (diffDias < 7) return `Hace ${diffDias} día${diffDias !== 1 ? 's' : ''}`
  
  return formatearFecha(fecha)
}

const getDiasTranscurridos = () => {
  if (!documento.value?.fecha_solicitud) return 0
  const fechaInicio = new Date(documento.value.fecha_solicitud)
  const hoy = new Date()
  const diffTime = Math.abs(hoy.getTime() - fechaInicio.getTime())
  return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
}

// Determinar si el paso tiene solicitud pendiente de revisión/aprobación
const tieneSolicitudPendiente = (paso: any) => {
  return paso.solicitud_revision || paso.solicitud_aprobacion;
}

// Obtener el texto del estado con información de la solicitud
const getEstadoConSolicitud = (paso: any) => {
  const estadoBase = getEstadoPasoLabel(paso.estado);
  
  if (paso.estado === 'en_revision' && tieneSolicitudPendiente(paso)) {
    const solicitud = paso.solicitud_revision || paso.solicitud_aprobacion;
    const tipo = paso.solicitud_revision ? 'revisión' : 'aprobación';
    return `${estadoBase} - Solicitud de ${tipo} por ${solicitud.solicitado_por}`;
  }
  
  return estadoBase;
}

// Obtener el icono indicador de solicitud
const getIconoSolicitud = (paso: any) => {
  if (paso.estado === 'en_revision' && tieneSolicitudPendiente(paso)) {
    if (paso.solicitud_revision) {
      return '👀'; // Icono de revisión
    } else if (paso.solicitud_aprobacion) {
      return '✅'; // Icono de aprobación
    }
  }
  return '';
}

const obtenerIniciales = (nombre: string) => {
  if (!nombre) return '??'
  return nombre
    .split(' ')
    .map(word => word.charAt(0).toUpperCase())
    .join('')
    .substring(0, 2)
}

// En la sección de métodos, agrega:
const iniciarProceso = async () => {
  if (!documento.value) return;
  
  try {
    const confirmacion = confirm('¿Estás seguro de que quieres iniciar el proceso? Una vez iniciado, el documento estará en flujo activo.');
    if (!confirmacion) return;

    // Actualizar estado del documento
    const resultado = await actualizarDocumento(documento.value.id, {
      estado: 'en_proceso',
      progreso_porcentaje: 10 // Iniciar con algún progreso
    });

    // Actualizar UI
    documento.value.estado = 'en_proceso';
    documento.value.progreso_porcentaje = 10;

// ✅ NOTIFICACIÓN DUAL - Va a ambas tablas
    await crearNotificacionDual({
      destinatario_id: obtenerUsuarioPorRol('mayordomo')?.id,
      tipo: 'documento_iniciado',
      titulo: 'Proceso Iniciado',
      mensaje: `El documento "${documento.value.titulo}" ha sido iniciado y está listo para revisión`,
      documento_id: documento.value.id, // ✅ Campo nuevo
      metadata: {
        documento_id: documento.value.id,
        accion: 'revisar_documento'
      }
    });

    alert('✅ Proceso iniciado exitosamente. El documento ahora está en flujo activo.');

  } catch (error: any) {
    console.error('❌ Error iniciando proceso:', error);
    alert('❌ Error al iniciar proceso: ' + error.message);
  }
};

// Métodos para documentos (Mayordomo)
const observarDocumento = (doc: any) => {
  documentoObservado.value = doc
  tipoAccionObservacion.value = 'observar'
  mostrarModalObservacion.value = true
}

const rechazarDocumento = (doc: any) => {
  documentoObservado.value = doc
  tipoAccionObservacion.value = 'rechazar'
  mostrarModalObservacion.value = true
}

// Métodos para estados de documentos (CONECTADOS A BD)
const aprobarDocumento = async (doc: any) => {
  if (!documento.value) return;
  
  try {
    const resultado = await actualizarEstadoAnexo(
      documento.value.id,
      doc.id,
      'aprobado',
      'Documento aprobado',
      usuarioActual.value.id,
      usuarioActual.value.nombre
    );

    doc.estado = 'aprobado';
    
    // Crear notificación para secretaria
    await crearNotificacion({
      destinatario_id: obtenerUsuarioPorRol('secretaria')?.id,
      tipo: 'documento_aprobado',
      titulo: 'Documento Aprobado',
      mensaje: `El documento "${doc.nombre}" ha sido aprobado por el mayordomo`,
      documento_id: documento.value.id,
      metadata: {
        documento_id: documento.value.id,
        anexo_id: doc.id,
        accion: 'ver_documento'
      }
    });
    
    alert(`✅ Documento "${doc.nombre}" aprobado exitosamente`);
  } catch (error: any) {
    console.error('❌ Error aprobando documento:', error);
    alert('❌ Error al aprobar documento: ' + error.message);
  }
};

// Método actualizado para confirmar observación/rechazo (CONECTADO A BD)
const confirmarObservacion = async () => {
  if (!observacionTexto.value.trim() || !documento.value) return;
  
  try {
    const accion = tipoAccionObservacion.value;
    
    if (accion === 'observar' || accion === 'rechazar') {
      // Es para un documento específico
      if (!documentoObservado.value) return;
      
      const doc = documentoObservado.value;
      const nuevoEstado = accion === 'observar' ? 'observado' : 'rechazado';

      const resultado = await actualizarEstadoAnexo(
        documento.value.id,
        doc.id,
        nuevoEstado,
        observacionTexto.value,
        usuarioActual.value.id,
        usuarioActual.value.nombre
      );

      doc.estado = nuevoEstado;
      doc.observacion = observacionTexto.value;
      doc.fecha_observacion = new Date().toISOString();
      
      // Crear notificación para secretaria
      await crearNotificacion({
        destinatario_id: obtenerUsuarioPorRol('secretaria')?.id,
        tipo: accion === 'observar' ? 'documento_observado' : 'documento_rechazado',
        titulo: `Documento ${accion === 'observar' ? 'Observado' : 'Rechazado'}`,
        mensaje: `El documento "${doc.nombre}" requiere correcciones: ${observacionTexto.value}`,
        documento_id: documento.value.id,
        metadata: {
          documento_id: documento.value.id,
          anexo_id: doc.id,
          accion: 'corregir_documento'
        }
      });

      const mensaje = accion === 'observar' 
        ? `📝 Documento "${doc.nombre}" observado`
        : `❌ Documento "${doc.nombre}" rechazado`;
      
      alert(mensaje);
      
    } else if (accion === 'observar_paso' || accion === 'rechazar_paso') {
      // Es para un paso completo
      if (!pasoSeleccionado.value) return;
      
      const paso = pasoSeleccionado.value;
      const nuevoEstado = accion === 'observar_paso' ? 'observado' : 'rechazado';

      // 1. Actualizar estado del paso
      await actualizarEstadoPaso(
        documento.value.id,
        paso.id,
        nuevoEstado,
        observacionTexto.value,
        usuarioActual.value.id,
        usuarioActual.value.nombre
      );

      // 2. Agregar comentario de observación/rechazo
      const comentarioData = {
        usuario_id: usuarioActual.value.id,
        usuario_nombre: usuarioActual.value.nombre,
        texto: observacionTexto.value,
        tipo: accion === 'observar_paso' ? 'observacion' : 'rechazo'
      };

      const resultadoComentario = await agregarComentarioPaso(
        documento.value.id, 
        paso.id, 
        comentarioData
      );

      // 3. Actualizar UI con el comentario
      if (!paso.comentarios) {
        paso.comentarios = [];
      }
      
      paso.comentarios.unshift({
        id: resultadoComentario.id,
        usuario: usuarioActual.value.nombre,
        texto: resultadoComentario.texto,
        fecha: resultadoComentario.fecha,
        tipo: accion === 'observar_paso' ? 'observacion' : 'rechazo'
      });

      // 4. Crear notificación
      await crearNotificacion({
        destinatario_id: obtenerUsuarioPorRol('secretaria')?.id,
        tipo: accion === 'observar_paso' ? 'paso_observado' : 'paso_rechazado',
        titulo: `Paso ${accion === 'observar_paso' ? 'Observado' : 'Rechazado'}`,
        mensaje: `El paso "${paso.nombre}" ha sido ${accion === 'observar_paso' ? 'observado' : 'rechazado'}: ${observacionTexto.value}`,
        documento_id: documento.value.id,
        metadata: {
          documento_id: documento.value.id,
          paso_id: paso.id,
          accion: 'corregir_paso'
        }
      });

      // 5. Actualizar estado del paso en UI
      paso.estado = nuevoEstado;

      const mensaje = accion === 'observar_paso' 
        ? `📝 Paso "${paso.nombre}" observado`
        : `❌ Paso "${paso.nombre}" rechazado`;
      
      alert(mensaje);
    }
    
    // Limpiar y cerrar modal
    mostrarModalObservacion.value = false;
    observacionTexto.value = '';
    documentoObservado.value = null;
    pasoSeleccionado.value = null;
    tipoAccionObservacion.value = '';
    
  } catch (error: any) {
    console.error(`❌ Error en ${tipoAccionObservacion.value}:`, error);
    alert(`❌ Error al procesar: ` + error.message);
  }
};

// Métodos de acciones
const avanzarPaso = () => {
  console.log('Avanzar paso')
}

const solicitarAprobacion = () => {
  console.log('Solicitar aprobación')
}

// Método para generar reporte
const generarReporte = async () => {
  try {
    generandoReporte.value = true
    
    // Mostrar vista previa primero
    mostrarVistaPrevia.value = true
    
  } catch (error: any) {
    alert(`Error al generar reporte: ${error.message}`)
  } finally {
    generandoReporte.value = false
  }
}

// Método para descargar PDF desde la vista previa
const descargarPDFDesdeVistaPrevia = async () => {
  try {
    generandoReporte.value = true
    console.log('🔄 Iniciando generación de reporte...')
    
    // Generar PDF directamente
    const resultado = await generarReporteDocumento(documento.value.id, 'pdf')
    
    if (resultado.success) {
      // Crear notificación de éxito
      await crearNotificacion({
        destinatario_id: obtenerUsuarioPorRol('mayordomo')?.id,
        tipo: 'reporte_generado',
        titulo: 'Reporte Generado',
        mensaje: `Se ha generado un reporte del documento "${documento.value.titulo}"`,
        documento_id: documento.value.id,
        metadata: {
          documento_id: documento.value.id,
          accion: 'ver_documento'
        }
      })
      
      console.log('✅ Reporte generado y notificación enviada')
    }
    
  } catch (error: any) {
    console.error('❌ Error al generar reporte:', error)
    alert(`Error al generar reporte: ${error.message}`)
  } finally {
    generandoReporte.value = false
    mostrarVistaPrevia.value = false
  }
}

const verHistorialCompleto = () => {
  console.log('Ver historial completo')
}

const puedeAvanzar = computed(() => {
  return documento.value?.estado === 'en_proceso'
})

// Método para descargar documento
const descargarDocumentoPaso = async (doc: any) => {
  try {
    console.log('📥 Descargando documento:', doc, "Archivo: ", doc.archivo, "URL: ", doc.archivo.ruta_archivo);
    
    if (!doc.archivo || !doc.archivo.ruta_archivo) {
      alert('❌ No hay archivo disponible para descargar');
      return;
    }

    // Crear un enlace temporal para la descarga
    const link = document.createElement('a');
    link.href = doc.archivo.ruta_archivo;
    link.download = doc.nombre || 'documento_descargado';
    link.target = '_blank';
    
    // Simular click para iniciar descarga
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    
    console.log('✅ Descarga iniciada:', doc.nombre);
    
  } catch (error: any) {
    console.error('❌ Error descargando documento:', error);
    alert('❌ Error al descargar el documento: ' + error.message);
  }
};

// ========== MÉTODOS IMPLEMENTADOS ==========

// Método auxiliar para obtener usuario por rol
const obtenerUsuarioPorRol = (rol: string) => {
  return usuariosDisponibles.value.find(user => user.rol.nombre.toLowerCase() === rol.toLowerCase())
}

// Métodos para botones de paso (SECRETARÍA)
const solicitarRevisionPaso = async (paso: any) => {
  if (!documento.value || (documento.value.estado !== 'en_proceso' && documento.value.estado !== 'borrador')) return;
  
  try {
    // 1. Actualizar estado del paso con metadata de solicitud
    await actualizarEstadoPaso(
      documento.value.id,
      paso.id,
      'en_revision',
      'Solicitada revisión por secretaría',
      usuarioActual.value.id,
      usuarioActual.value.nombre
    );

    // 2. Agregar metadata de solicitud al paso
    paso.solicitud_revision = {
      tipo: 'revision',
      solicitado_por: usuarioActual.value.nombre,
      solicitado_por_id: usuarioActual.value.id,
      fecha_solicitud: new Date().toISOString(),
      rol_solicitante: usuarioActual.value.rol.nombre
    };

    // 3. Crear notificación para mayordomo
    await crearNotificacion({
      destinatario_id: obtenerUsuarioPorRol('mayordomo')?.id,
      tipo: 'requiere_revision',
      titulo: 'Revisión Solicitada',
      mensaje: `La secretaría ha solicitado revisión del paso: ${paso.nombre} en el documento "${documento.value.titulo}"`,
      documento_id: documento.value.id,
      metadata: {
        documento_id: documento.value.id,
        paso_id: paso.id,
        accion: 'revisar_paso'
      }
    });

    // 4. Actualizar UI
    paso.estado = 'en_revision';
    
    alert(`✅ Revisión solicitada para: ${paso.nombre}`);
    
  } catch (error: any) {
    console.error('❌ Error solicitando revisión:', error);
    alert('❌ Error al solicitar revisión: ' + error.message);
  }
};

const solicitarAprobacionPaso = async (paso: any) => {
  if (!documento.value || (documento.value.estado !== 'en_proceso' && documento.value.estado !== 'borrador')) return;
  
  try {
    // 1. Actualizar estado del paso con metadata de solicitud
    await actualizarEstadoPaso(
      documento.value.id,
      paso.id,
      'en_revision',
      'Solicitada aprobación por secretaría',
      usuarioActual.value.id,
      usuarioActual.value.nombre
    );

    // 2. Agregar metadata de solicitud al paso
    paso.solicitud_aprobacion = {
      tipo: 'aprobacion',
      solicitado_por: usuarioActual.value.nombre,
      solicitado_por_id: usuarioActual.value.id,
      fecha_solicitud: new Date().toISOString(),
      rol_solicitante: usuarioActual.value.rol.nombre
    };

    // 3. NOTIFICACIÓN DUAL
    await crearNotificacionDual({
      destinatario_id: obtenerUsuarioPorRol('mayordomo')?.id,
      tipo: 'requiere_aprobacion',
      titulo: 'Aprobación Solicitada',
      mensaje: `La secretaría ha solicitado aprobación del paso: ${paso.nombre} en el documento "${documento.value.titulo}"`,
      documento_id: documento.value.id,
      metadata: {
        documento_id: documento.value.id,
        paso_id: paso.id,
        accion: 'aprobar_paso'
      }
    });

    // 4. Actualizar UI
    paso.estado = 'en_revision';
    
    alert(`✅ Aprobación solicitada para: ${paso.nombre}`);
    
  } catch (error: any) {
    console.error('❌ Error solicitando aprobación:', error);
    alert('❌ Error al solicitar aprobación: ' + error.message);
  }
};

const levantarObservacionPaso = async (paso: any) => {
  if (!documento.value) return;
  
  try {
    // Buscar la observación más reciente en los comentarios
    const observacionReciente = paso.comentarios?.find((c: any) => c.tipo === 'observacion');
    
    // Mostrar modal de levantamiento con la observación original si existe
    pasoSeleccionado.value = paso;
    observacionOriginal.value = observacionReciente?.texto || 'Observación no especificada';
    levantamientoTexto.value = '';
    mostrarModalLevantarObservacion.value = true;
    
  } catch (error: any) {
    console.error('❌ Error levantando observación:', error);
    alert('❌ Error al levantar observación: ' + error.message);
  }
};

// Método actualizado para limpiar solicitud
const limpiarSolicitudPaso = async (paso: any) => {
  if (!documento.value) return;
  
  try {
    const solicitud = paso.solicitud_revision || paso.solicitud_aprobacion;
    if (!solicitud || !solicitud.id) return;

    // Completar la solicitud en la base de datos
    await completarSolicitud(documento.value.id, solicitud.id);

    // Limpiar en la UI
    paso.solicitud_revision = null;
    paso.solicitud_aprobacion = null;
    
    console.log('🧹 Solicitud completada para paso:', paso.id);
  } catch (error) {
    console.error('❌ Error completando solicitud:', error);
  }
};

// Métodos para estados de pasos (MAYORDOMO)
const aprobarPaso = async (paso: any) => {
  if (!documento.value) return;
  
  try {
    const resultado = await actualizarEstadoPaso(
      documento.value.id,
      paso.id,
      'aprobado',
      'Paso aprobado por mayordomo',
      usuarioActual.value.id,
      usuarioActual.value.nombre
    );

    // Limpiar solicitud pendiente
    await limpiarSolicitudPaso(paso);

    // ✅ ACTUALIZACIÓN INMEDIATA DE LA UI
    paso.estado = 'aprobado';
    
    // ✅ ACTUALIZAR EL PROGRESO DEL DOCUMENTO SI TODOS LOS PASOS ESTÁN COMPLETADOS
    //await actualizarProgresoDocumento();

    // Crear notificación para secretaria
    await crearNotificacion({
      destinatario_id: obtenerUsuarioPorRol('secretaria')?.id,
      tipo: 'paso_completado',
      titulo: 'Paso Aprobado',
      mensaje: `El paso "${paso.nombre}" ha sido aprobado en el documento "${documento.value.titulo}"`,
      documento_id: documento.value.id,
      metadata: {
        documento_id: documento.value.id,
        paso_id: paso.id,
        accion: 'ver_paso'
      }
    });

    alert(`✅ Paso "${paso.nombre}" aprobado exitosamente`);
  } catch (error: any) {
    console.error('❌ Error aprobando paso:', error);
    alert('❌ Error al aprobar paso: ' + error.message);
  }
};

const observarPaso = async (paso: any) => {
  if (!documento.value) return;
  
  try {
    // Mostrar modal para observación
    pasoSeleccionado.value = paso;
    tipoAccionObservacion.value = 'observar_paso';
    observacionTexto.value = ''; // Limpiar texto anterior
    mostrarModalObservacion.value = true;
  } catch (error: any) {
    console.error('❌ Error observando paso:', error);
    alert('❌ Error al observar paso: ' + error.message);
  }
};

const rechazarPaso = async (paso: any) => {
  if (!documento.value) return;
  
  try {
    // Mostrar modal para rechazo
    pasoSeleccionado.value = paso;
    tipoAccionObservacion.value = 'rechazar_paso';
    mostrarModalObservacion.value = true;
  } catch (error: any) {
    console.error('❌ Error rechazando paso:', error);
    alert('❌ Error al rechazar paso: ' + error.message);
  }
};

// Método para cancelar paso
const cancelarPaso = async (paso: any) => {
  if (!documento.value) return;
  
  try {
    const confirmacion = confirm(`¿Estás seguro de que quieres cancelar el paso "${paso.nombre}"?`);
    if (!confirmacion) return;

    await actualizarEstadoPaso(
      documento.value.id,
      paso.id,
      'cancelado',
      'Paso cancelado',
      usuarioActual.value.id,
      usuarioActual.value.nombre
    );

    // Crear notificación
    await crearNotificacion({
      destinatario_id: obtenerUsuarioPorRol('secretaria')?.id,
      tipo: 'paso_cancelado',
      titulo: 'Paso Cancelado',
      mensaje: `El paso "${paso.nombre}" ha sido cancelado en el documento "${documento.value.titulo}"`,
      documento_id: documento.value.id,
      metadata: {
        documento_id: documento.value.id,
        paso_id: paso.id,
        accion: 'ver_paso'
      }
    });

    paso.estado = 'cancelado';
    alert(`❌ Paso "${paso.nombre}" cancelado`);
  } catch (error: any) {
    console.error('❌ Error cancelando paso:', error);
    alert('❌ Error al cancelar paso: ' + error.message);
  }
};

// Método para solicitar archivamiento
const solicitarArchivamiento = async () => {
  if (!documento.value || !todosLosPasosCompletados.value) return;
  
  mostrarModalArchivamiento.value = true;
};

const confirmarArchivamiento = async () => {
  if (!documento.value) return;
  
  try {
    // 1. Actualizar estado del documento
    await actualizarDocumento(documento.value.id, {
      estado: 'archivado',
      progreso_porcentaje: 100
    });

    // 2. ✅ NOTIFICACIÓN DUAL - Va a ambas tablas
    await crearNotificacionDual({
      destinatario_id: obtenerUsuarioPorRol('mayordomo')?.id,
      tipo: 'archivamiento_solicitado',
      titulo: 'Archivamiento Solicitado',
      mensaje: `La secretaría ha solicitado el archivamiento del documento "${documento.value.titulo}". ${comentarioArchivamiento.value ? `Comentario: ${comentarioArchivamiento.value}` : ''}`,
      documento_id: documento.value.id, // ✅ Campo nuevo
      metadata: {
        documento_id: documento.value.id,
        accion: 'ver_documento'
      }
    });

    // 3. Actualizar UI
    documento.value.estado = 'archivado';
    documento.value.progreso_porcentaje = 100;

    // 4. Cerrar modal y limpiar
    mostrarModalArchivamiento.value = false;
    comentarioArchivamiento.value = '';

    alert(`✅ Archivamiento solicitado para el documento`);
    
  } catch (error: any) {
    console.error('❌ Error solicitando archivamiento:', error);
    alert('❌ Error al solicitar archivamiento: ' + error.message);
  }
};

// Método actualizado para agregar comentario (CON COLORES)
const agregarComentario = async (pasoId: string) => {
  if (!nuevosComentarios.value[pasoId]?.trim() || !documento.value || !usuarioActual.value) {
    alert('Debes seleccionar un usuario primero')
    return
  }
  
  try {
    const comentarioData = {
      usuario_id: usuarioActual.value.id,
      usuario_nombre: usuarioActual.value.nombre,
      texto: nuevosComentarios.value[pasoId].trim(),
      tipo: 'normal' // Comentario normal
    };

    const resultado = await agregarComentarioPaso(
      documento.value.id, 
      pasoId, 
      comentarioData
    );

    console.log("Comentario agregado exitosamente", resultado, "id resultado: ", resultado.id);
    
    // Actualizar la UI con el comentario agregado
    const paso = pasosDocumento.value.find(p => p.id === pasoId);
    if (paso) {
      if (!paso.comentarios) {
        paso.comentarios = [];
      }
      
      paso.comentarios.unshift({
        id: resultado.id,
        usuario: usuarioActual.value.nombre,
        texto: resultado.texto,
        fecha: resultado.fecha,
        tipo: 'normal'
      });
    }

    nuevosComentarios.value[pasoId] = '';
    console.log('Listo para agregar notificaciones', obtenerUsuarioPorRol('mayordomo'))
    // ✅ NOTIFICACIÓN SOLO SECRETARÍA
    await crearNotificacionSecretaria({
      destinatario_id: obtenerUsuarioPorRol('mayordomo')?.id,
      tipo: 'comentario_agregado',
      titulo: 'Nuevo Comentario',
      mensaje: `${usuarioActual.value.nombre} ha agregado un comentario en el paso`,
      documento_id: documento.value.id,
      metadata: {
        documento_id: documento.value.id,
        paso_id: pasoId,
        comentario_id: resultado.id,
        accion: 'ver_comentarios'
      }
    });
    
    alert('✅ Comentario agregado exitosamente');
  } catch (error: any) {
    console.error('❌ Error al agregar comentario:', error);
    alert('❌ Error al agregar comentario: ' + error.message);
  }
};

// Métodos para subida de archivos
const abrirModalSubidaPaso = (paso: any) => {
  pasoSeleccionado.value = paso
  mostrarModalSubidaPaso.value = true
}

const cerrarModalSubidaPaso = () => {
  mostrarModalSubidaPaso.value = false
  pasoSeleccionado.value = null
  archivoSeleccionadoPaso.value = null
  nuevoDocumentoPaso.value = {
    tipo_anexo_id: '',
    nombre_personalizado: '',
    comentario: ''
  }
  // También cerrar modal de crear tipo si está abierto
  mostrarModalCrearTipo.value = false
}

const seleccionarArchivoPaso = (event: Event) => {
  const target = event.target as HTMLInputElement
  if (target.files && target.files[0]) {
    archivoSeleccionadoPaso.value = target.files[0]
  }
}

// Método para subir documento (CONECTADO A BD)
const subirDocumentoPaso = async () => {
  if (!archivoSeleccionadoPaso.value || !nuevoDocumentoPaso.value.tipo_anexo_id || !pasoSeleccionado.value || !documento.value) {
    alert('Por favor selecciona un tipo de documento y un archivo')
    return
  }
  
  try {
    adjuntosLoading.value = true;
    
    const formData = new FormData();
    formData.append('file', archivoSeleccionadoPaso.value);
    formData.append('anexo_tipo_id', nuevoDocumentoPaso.value.tipo_anexo_id);
    formData.append('paso_orden', pasoSeleccionado.value.orden.toString());
    formData.append('observaciones', nuevoDocumentoPaso.value.comentario || '');
    formData.append('usuario_id', usuarioActual.value.id);

    // Simular progreso
    for (let i = 0; i <= 100; i += 10) {
      uploadProgress.value = i;
      await new Promise(resolve => setTimeout(resolve, 100));
    }

    const resultado = await subirAnexoDocumento(documento.value.id, formData);
    console.log("Se subió exitosamente", resultado);
    // Actualizar la UI con el documento subido
    if (!pasoSeleccionado.value.documentos) {
      pasoSeleccionado.value.documentos = [];
    }
    
    // Encontrar el nombre del tipo de anexo
    const tipoAnexo = tiposAnexos.value.find(t => t.id === nuevoDocumentoPaso.value.tipo_anexo_id);
    const nombreDocumento = nuevoDocumentoPaso.value.nombre_personalizado || tipoAnexo?.nombre || 'Documento';
    
    pasoSeleccionado.value.documentos.push({
      id: resultado.id,
      nombre: nombreDocumento,
      usuario: usuarioActual.value.nombre,
      fecha: new Date().toISOString(),
      estado: resultado.estado_actual,
      comentario: nuevoDocumentoPaso.value.comentario || '',
      archivo: resultado.archivo_adjunto
    });

    // Crear notificación para mayordomo
    await crearNotificacion({
      destinatario_id: obtenerUsuarioPorRol('mayordomo')?.id,
      tipo: 'archivo_subido',
      titulo: 'Nuevo Documento Subido',
      mensaje: `Se ha subido un nuevo documento "${nombreDocumento}" al paso "${pasoSeleccionado.value.nombre}"`,
      metadata: {
        documento_id: documento.value.id,
        paso_id: pasoSeleccionado.value.id,
        anexo_id: resultado.id,
        accion: 'revisar_documento'
      }
    });
    

    // Limpiar formulario
    cerrarModalSubidaPaso();
    
    alert('✅ Documento subido exitosamente');
  } catch (error: any) {
    console.error('❌ Error subiendo documento:', error);
    alert('❌ Error al subir documento: ' + error.message);
  } finally {
    adjuntosLoading.value = false;
    uploadProgress.value = 0;
  }
};

const seleccionarArchivo = (event: Event) => {
  const target = event.target as HTMLInputElement
  if (target.files && target.files[0]) {
    archivoSeleccionado.value = target.files[0]
  }
}

const subirDocumento = async () => {
  if (!archivoSeleccionado.value || !nuevoDocumento.value.nombre) return
  
  try {
    // Aquí implementarías la subida del documento
    console.log('Subiendo documento:', nuevoDocumento.value.nombre, archivoSeleccionado.value)
    
    // Limpiar formulario
    mostrarModalSubida.value = false
    archivoSeleccionado.value = null
    nuevoDocumento.value.nombre = ''
    
    alert('✅ Documento subido exitosamente')
  } catch (err: any) {
    console.error('❌ Error subiendo documento:', err)
    alert('❌ Error al subir documento: ' + err.message)
  }
}

// Métodos para manejar tipos de anexos
const abrirModalCrearTipo = () => {
  mostrarModalCrearTipo.value = true
  // Si estaba seleccionada la opción "crear nuevo", limpiarla
  if (nuevoDocumentoPaso.value.tipo_anexo_id === '__crear_nuevo__') {
    nuevoDocumentoPaso.value.tipo_anexo_id = ''
  }
}

const cerrarModalCrearTipo = () => {
  mostrarModalCrearTipo.value = false
  nuevoTipoAnexo.value = {
    nombre: '',
    descripcion: ''
  }
  creandoTipo.value = false
}

const crearNuevoTipoAnexo = async () => {
  if (!nuevoTipoAnexo.value.nombre.trim() || !documento.value) return
  
  try {
    creandoTipo.value = true
    const resultado = await crearTipoAnexoRapido(
      documento.value.tipo_documento.id,
      {
        nombre: nuevoTipoAnexo.value.nombre.trim(),
        descripcion: nuevoTipoAnexo.value.descripcion.trim(),
        paso_orden: pasoSeleccionado.value?.orden || 1
      }
    )

    // Agregar el nuevo tipo a la lista
    tiposAnexos.value.push(resultado)
    
    // Seleccionar automáticamente el nuevo tipo
    nuevoDocumentoPaso.value.tipo_anexo_id = resultado.id
    
    // Cerrar modal y limpiar
    cerrarModalCrearTipo()
    
    alert('✅ Tipo de documento creado exitosamente')
    
  } catch (error: any) {
    console.error('❌ Error creando tipo de anexo:', error)
    alert('❌ Error al crear tipo de documento: ' + error.message)
  } finally {
    creandoTipo.value = false
  }
}

// Inicializar estados de expansión basado en datos reales
const inicializarEstadosExpansion = () => {
  if (!documento.value?.pasos_documento) return
  
  documento.value.pasos_documento.forEach(paso => {
    nuevosComentarios.value[paso.id] = ''
  })
}

// Computed para fusionar pasos con sus anexos
const pasosConAnexos = computed(() => {
  if (!documento.value?.pasos_documento) return []
  
  return documento.value.pasos_documento.map(paso => {
    // Buscar anexos para este paso específico usando paso.orden
    const anexosDelPaso = anexosPorPaso.value[paso.orden] || []
    
    console.log(`📝 Paso ${paso.orden} (${paso.nombre}): ${anexosDelPaso.length} anexos`);
    
    return {
      ...paso,
      documentos: anexosDelPaso.map(anexo => ({
        id: anexo.id,
        nombre: anexo.nombre || anexo.archivo_adjunto?.nombre_original || 'Documento sin nombre',
        usuario: obtenerNombreUsuario(anexo.uploaded_by), // Necesitas implementar esta función
        fecha: anexo.created_at,
        estado: anexo.estado_actual,
        comentario: anexo.observaciones,
        archivo: anexo.archivo_adjunto,
        tipo_anexo_id: anexo.anexo_tipo_id,
        // Datos para observaciones
        observacion: anexo.observacion,
        fecha_observacion: anexo.fecha_observacion,
        levantamiento_observacion: anexo.levantamiento_observacion,
        fecha_levantamiento: anexo.fecha_levantamiento,
        // Datos originales por si los necesitas
        anexoOriginal: anexo
      }))
    }
  })
})

// Función auxiliar para obtener nombre de usuario (puedes adaptarla)
const obtenerNombreUsuario = (usuarioId: string) => {
  // Aquí deberías tener un mapa de usuarios o hacer una búsqueda
  const usuario = usuariosDisponibles.value.find(u => u.id === usuarioId);
  return usuario ? usuario.nombre : 'Usuario desconocido';
}

// Métodos para cargar datos
const cargarDocumento = async () => {
  const documentoId = route.params.id as string;
  if (!documentoId) return;

  try {
    // Cargar documento real del backend
    documento.value = await obtenerDocumentoPorId(documentoId);
    console.log('Documento cargado:', documento.value);
    // Cargar tipos de anexos para este tipo de documento
    if (documento.value?.tipo_documento.id) {
      await cargarTiposAnexos(documento.value.tipo_documento.id)
    }

    // Cargar notificaciones relacionadas
    await cargarNotificaciones();

    // Cargar anexos del documento
    if (documento.value) {
      const anexos = await obtenerAnexosPorDocumento(documentoId);
      
      // Organizar anexos por paso
      anexosPorPaso.value = {};
      anexos.forEach((anexo: any) => {
        if (!anexosPorPaso.value[anexo.paso_orden]) {
          anexosPorPaso.value[anexo.paso_orden] = [];
        }
        anexosPorPaso.value[anexo.paso_orden].push(anexo);
      });

      // Cargar comentarios para cada paso
      if (documento.value.pasos_documento) {
        for (const paso of documento.value.pasos_documento) {
          try {
            const comentarios = await obtenerComentariosPaso(documentoId, paso.id);
            paso.comentarios = comentarios;
          } catch (error) {
            console.error(`Error cargando comentarios para paso ${paso.id}:`, error);
            paso.comentarios = [];
          }
        }
      }
    }
    
    // ✅ NUEVO: Cargar solicitudes pendientes desde la base de datos
    await cargarSolicitudesPendientes(documentoId);

    console.log ("Pasos cargados: ", anexosPorPaso.value)
    // Inicializar estados de expansión
    inicializarEstadosExpansion();
    
    // ✅ NUEVO: Establecer la primera pestaña como activa por defecto
    if (pasosConAnexos.value.length > 0) {
      cambiarPestana(pasosConAnexos.value[0].id);
    }
  } catch (err: any) {
    console.error('❌ Error cargando documento:', err);
    error.value = err;
  }
};

// Método para cargar tipos de anexos
const cargarTiposAnexos = async (documentoTipoId: string) => {
  try {
    tiposAnexos.value = await obtenerTiposAnexosPorDocumentoTipo(documentoTipoId)

    console.log('Tipos de anexos cargados:', tiposAnexos.value)
  } catch (error) {
    console.error('Error cargando tipos de anexos:', error)
    // Si no hay tipos, inicializar array vacío
    tiposAnexos.value = []
  }
}

// Router y Route
const route = useRoute()
const router = useRouter()

// Refs para inputs de archivo
const fileInput = ref<HTMLInputElement | null>(null)
const fileInputPaso = ref<HTMLInputElement | null>(null)

onMounted(async () => {
  console.log('🎬 Componente montado, cargando datos...', usuario123.value)
  
  // Primero cargar usuarios
  await cargarUsuariosDisponibles()
  
  // Luego cargar el documento
  await cargarDocumento()

  // Finalmente cargar notificaciones del usuario actual
  if (usuarioActual.value) {
    await cargarNotificacionesPorUsuario()
  }
  
  console.log('✅ Sistema de usuarios y documento cargados', usuarioActual)
})

// Watch para cambios en la ruta
watch(() => route.params.id, (newId) => {
  if (newId) {
    console.log('🔄 ID cambiado:', newId)
    cargarDocumento()
  }
})
</script>

<style scoped>
.bg-gradient-to-r {
  background-size: 200% 200%;
  animation: gradient 3s ease infinite;
}

/* Ocultar scrollbar pero mantener funcionalidad */
.scrollbar-hide {
  -ms-overflow-style: none;  /* IE and Edge */
  scrollbar-width: none;  /* Firefox */
}

.scrollbar-hide::-webkit-scrollbar {
  display: none; /* Chrome, Safari and Opera */
}

/* Transiciones suaves para pestañas */
.transition-all {
  transition: all 0.3s ease;
}

@keyframes gradient {
  0% {
    background-position: 0% 50%;
  }
  50% {
    background-position: 100% 50%;
  }
  100% {
    background-position: 0% 50%;
  }
}

::-webkit-scrollbar {
  width: 6px;
}

::-webkit-scrollbar-track {
  background: #f1f1f1;
}

::-webkit-scrollbar-thumb {
  background: #cbd5e0;
  border-radius: 3px;
}

::-webkit-scrollbar-thumb:hover {
  background: #a0aec0;
}

/* Estilos específicos para comentarios */
.comentario-observacion {
  border-left: 4px solid #f59e0b;
}

.comentario-levantamiento {
  border-left: 4px solid #8b5cf6;
}

.comentario-rechazo {
  border-left: 4px solid #ef4444;
}

/* Mejoras visuales para las pestañas */
.tab-active {
  position: relative;
}

.tab-active::after {
  content: '';
  position: absolute;
  bottom: -1px;
  left: 0;
  right: 0;
  height: 2px;
  background: currentColor;
  border-radius: 1px;
}

/* Efectos hover para pestañas */
.tab-hover:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
}

/* Animación para cambio de pestaña */
.tab-content {
  animation: fadeIn 0.3s ease-in-out;
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
</style>