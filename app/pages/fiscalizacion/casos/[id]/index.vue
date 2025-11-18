<template>
  <div class="min-h-screen bg-gradient-to-br from-red-50 via-white to-red-100 py-8">
    <div class="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
      
      <!-- Header --> 
      <div class="mb-8">
        <div class="flex items-center gap-2 text-sm text-gray-600 mb-4">
          <button @click="navigateTo('/fiscalizacion')" class="hover:text-red-600 transition-colors flex items-center gap-1">
            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
            </svg>
            Volver al Dashboard
          </button>
        </div>

        <!-- Selector de Usuario -->
        <div class="flex items-center gap-4">
          <div class="mr-4">
            <label class="block text-sm font-medium text-gray-700 mb-1">Usuario Actual:</label>
            <select 
              v-model="usuarioActual"
              @change="onUsuarioChange"
              class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors min-w-48"
            >
              <option value="">Seleccionar usuario...</option>
              <option 
                v-for="usuario in usuariosDisponibles" 
                :key="usuario.id" 
                :value="usuario"
              >
                {{ usuario.nombre }} ({{ usuario.rol.nombre }})
              </option>
            </select>
          </div>
          
          <!-- Muestra información del usuario seleccionado -->
          <div v-if="usuarioActual" class="flex items-center gap-3 bg-white rounded-lg p-2 border">
            <div class="w-8 h-8 bg-gradient-to-r from-purple-600 to-orange-500 rounded-full flex items-center justify-center text-white text-sm font-bold">
              {{ obtenerIniciales(usuarioActual.nombre) }}
            </div>
            <div class="text-sm">
              <div class="font-medium text-gray-900">{{ usuarioActual.nombre }}</div>
              <div class="text-gray-600 capitalize">{{ usuarioActual.rol.nombre }}</div>
            </div>
          </div>
        </div>
        
        <div class="flex justify-between items-start">
          <div>
            <h1 class="text-3xl font-bold text-gray-900 mb-2">{{ caso.titulo }}</h1>
            <div class="flex items-center gap-4 text-sm text-gray-600">
              <span class="flex items-center gap-1">
                <UserIcon class="w-4 h-4" />
                {{ caso.hermano_nombre }}
              </span>
              <span class="flex items-center gap-1">
                <CalendarIcon class="w-4 h-4" />
                {{ formatFecha(caso.fecha_reporte) }}
              </span>
              <span :class="['px-3 py-1 rounded-full text-sm font-medium', getEstadoBadgeClass(caso.estado)]">
                {{ getEstadoLabel(caso.estado) }}
              </span>
              <span :class="['px-3 py-1 rounded-full text-sm font-medium', getGravedadBadgeClass(caso.gravedad)]">
                {{ caso.gravedad?.toUpperCase() }}
              </span>
            </div>
          </div>
          
          <div class="flex gap-3">
            <button 
              v-if="caso.estado === 'investigacion' && tienePermisoFiscalizador"
              @click="aplicarSancion"
              class="px-4 py-2 bg-yellow-600 hover:bg-yellow-700 text-white rounded-lg transition-colors font-medium flex items-center gap-2"
            >
              <ExclamationTriangleIcon class="w-4 h-4" />
              Aplicar Sanción
            </button>
            <button 
              @click="generarReporte"
              class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors font-medium flex items-center gap-2"
            >
              <DocumentChartBarIcon class="w-4 h-4" />
              Generar Reporte
            </button>
          </div>
        </div>
      </div>

      <!-- Loading State -->
      <div v-if="cargando" class="text-center py-12">
        <div class="animate-spin rounded-full h-12 w-12 border-b-2 border-red-600 mx-auto"></div>
        <p class="text-gray-600 mt-4">Cargando información del caso...</p>
      </div>

      <!-- Error State -->
      <div v-else-if="error" class="bg-red-50 border border-red-200 rounded-xl p-6 text-center">
        <ExclamationTriangleIcon class="w-12 h-12 text-red-600 mx-auto mb-4" />
        <h3 class="text-lg font-semibold text-red-800 mb-2">Error al cargar el caso</h3>
        <p class="text-red-600 mb-4">{{ error }}</p>
        <button @click="cargarCaso" class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors">
          Reintentar
        </button>
      </div>

      <!-- Main Content -->
      <div v-else class="grid grid-cols-1 xl:grid-cols-3 gap-6">
        
        <!-- Información Principal -->
        <div class="xl:col-span-2 space-y-6">
          
          <!-- Descripción del Caso -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-xl font-bold text-gray-900 mb-4">📋 Descripción del Caso</h3>
            <div class="prose prose-gray max-w-none">
              <p class="text-gray-700 leading-relaxed">{{ caso.descripcion }}</p>
            </div>
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mt-6">
              <div>
                <h4 class="font-semibold text-gray-900 mb-2">Información del Hermano</h4>
                <div class="space-y-2 text-sm">
                  <div class="flex justify-between">
                    <span class="text-gray-600">Nombre completo:</span>
                    <span class="font-medium">{{ caso.hermano_nombre }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Cuadrilla:</span>
                    <span class="font-medium">{{ caso.hermano_cuadrilla }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Estado actual:</span>
                    <span class="font-medium">{{ caso.hermano_estado }}</span>
                  </div>
                </div>
              </div>
              
              <div>
                <h4 class="font-semibold text-gray-900 mb-2">Información del Reporte</h4>
                <div class="space-y-2 text-sm">
                  <div class="flex justify-between">
                    <span class="text-gray-600">Reportado por:</span>
                    <span class="font-medium">{{ caso.mayordomo_nombre }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Fecha de reporte:</span>
                    <span class="font-medium">{{ formatFecha(caso.fecha_reporte) }}</span>
                  </div>
                  <div class="flex justify-between">
                    <span class="text-gray-600">Asignado a:</span>
                    <span class="font-medium">{{ caso.fiscalizador_nombre }}</span>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Evidencia y Documentos -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <div class="flex justify-between items-center mb-6">
              <h3 class="text-xl font-bold text-gray-900">📎 Evidencia y Documentos</h3>
              <button 
                v-if="puedeSubirEvidencia"
                @click="mostrarModalSubida = true"
                class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors font-medium flex items-center gap-2"
              >
                <PlusIcon class="w-4 h-4" />
                Agregar Evidencia
              </button>
            </div>
            
            <div class="space-y-4">
              <div 
                v-for="evidencia in caso.evidencias" 
                :key="evidencia.id"
                class="flex items-center justify-between p-4 border border-gray-200 rounded-lg hover:border-gray-300 transition-colors"
              >
                <div class="flex items-center gap-4">
                  <div class="w-12 h-12 bg-red-100 rounded-lg flex items-center justify-center">
                    <DocumentIcon class="w-6 h-6 text-red-600" />
                  </div>
                  <div>
                    <p class="font-medium text-gray-900">{{ evidencia.nombre_original }}</p>
                    <p class="text-sm text-gray-600">{{ evidencia.descripcion }}</p>
                    <div class="flex items-center gap-2 mt-1">
                      <span class="text-xs text-gray-500">{{ formatFecha(evidencia.fecha_subida) }}</span>
                      <span class="text-xs text-gray-500">•</span>
                      <span class="text-xs text-gray-500">{{ evidencia.subido_por }}</span>
                    </div>
                  </div>
                </div>
                
                <div class="flex gap-2">
                  <button 
                    @click="descargarEvidencia(evidencia)"
                    class="px-3 py-1 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors text-sm flex items-center gap-1"
                  >
                    <ArrowDownTrayIcon class="w-4 h-4" />
                    Descargar
                  </button>
                  <button 
                    v-if="puedeEliminarEvidencia(evidencia)"
                    @click="eliminarEvidencia(evidencia.id)"
                    class="px-3 py-1 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm flex items-center gap-1"
                  >
                    <TrashIcon class="w-4 h-4" />
                    Eliminar
                  </button>
                </div>
              </div>
              
              <div v-if="caso.evidencias.length === 0" class="text-center py-8 border-2 border-dashed border-gray-300 rounded-lg">
                <DocumentIcon class="w-12 h-12 mx-auto text-gray-400 mb-3" />
                <p class="text-gray-500">No hay evidencias adjuntas</p>
                <p class="text-gray-400 text-sm mt-1">Agrega documentos, fotos o testimonios relacionados al caso</p>
              </div>
            </div>
          </div>

          <!-- Historial de Sanciones -->
          <div v-if="caso.sanciones.length > 0 && puedeVerSanciones" class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-xl font-bold text-gray-900 mb-6">⚖️ Historial de Sanciones</h3>
            
            <div class="space-y-4">
              <div 
                v-for="sancion in caso.sanciones" 
                :key="sancion.id"
                class="border-l-4 border-yellow-500 bg-yellow-50 p-4 rounded-r-lg"
              >
                <div class="flex justify-between items-start mb-2">
                  <div>
                    <h4 class="font-semibold text-gray-900">{{ sancion.tipo_sancion }}</h4>
                    <p class="text-sm text-gray-600">{{ sancion.descripcion }}</p>
                  </div>
                  <span :class="['px-2 py-1 rounded text-xs font-medium', getEstadoSancionBadgeClass(sancion.estado)]">
                    {{ getEstadoSancionLabel(sancion.estado) }}
                  </span>
                </div>
                
                <div class="grid grid-cols-2 md:grid-cols-4 gap-4 text-sm mt-3">
                  <div>
                    <span class="text-gray-500">Fecha inicio:</span>
                    <p class="font-medium">{{ formatFecha(sancion.fecha_inicio) }}</p>
                  </div>
                  <div>
                    <span class="text-gray-500">Fecha fin:</span>
                    <p class="font-medium">{{ formatFecha(sancion.fecha_fin) }}</p>
                  </div>
                  <div>
                    <span class="text-gray-500">Duración:</span>
                    <p class="font-medium">{{ sancion.duracion_dias }} días</p>
                  </div>
                  <div>
                    <span class="text-gray-500">Aplicada por:</span>
                    <p class="font-medium">{{ sancion.aplicada_por }}</p>
                  </div>
                </div>
                
                <div v-if="sancion.observaciones" class="mt-3 p-3 bg-white rounded border">
                  <p class="text-sm text-gray-700">{{ sancion.observaciones }}</p>
                </div>
                
                <div class="flex gap-2 mt-3">
                  <button 
                    v-if="sancion.estado === 'vigente' && tienePermisoFiscalizador"
                    @click="gestionarRevocacion(sancion.id)"
                    class="px-3 py-1 bg-green-600 text-white rounded-lg hover:bg-green-700 transition-colors text-sm flex items-center gap-1"
                  >
                    <CheckIcon class="w-4 h-4" />
                    Gestionar Revocación
                  </button>
                  <button 
                    @click="verDetalleSancion(sancion.id)"
                    class="px-3 py-1 bg-blue-600 text-white rounded-lg hover:bg-blue-700 transition-colors text-sm flex items-center gap-1"
                  >
                    <EyeIcon class="w-4 h-4" />
                    Ver Detalle
                  </button>
                </div>
              </div>
            </div>
          </div>

          <!-- Seguimiento del Caso -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-xl font-bold text-gray-900 mb-6">📝 Seguimiento del Caso</h3>
            
            <div class="space-y-6">
              <div 
                v-for="seguimiento in caso.seguimientos" 
                :key="seguimiento.id"
                class="flex gap-4"
              >
                <div class="flex flex-col items-center">
                  <div class="w-10 h-10 rounded-full bg-red-100 flex items-center justify-center">
                    <ScaleIcon class="w-5 h-5 text-red-600" />
                  </div>
                  <div class="w-0.5 h-full bg-gray-200 mt-2"></div>
                </div>
                
                <div class="flex-1 pb-6">
                  <div class="flex justify-between items-start mb-2">
                    <h4 class="font-semibold text-gray-900">{{ seguimiento.accion }}</h4>
                    <span class="text-sm text-gray-500">{{ formatFecha(seguimiento.fecha) }}</span>
                  </div>
                  <p class="text-gray-700 mb-2">{{ seguimiento.descripcion }}</p>
                  <div class="flex items-center gap-2 text-sm text-gray-500">
                    <UserCircleIcon class="w-4 h-4" />
                    <span>{{ seguimiento.usuario_nombre }}</span>
                  </div>
                </div>
              </div>
              
              <!-- Formulario para nuevo seguimiento -->
              <div v-if="puedeAgregarSeguimiento" class="border-t pt-6">
                <h4 class="font-semibold text-gray-900 mb-3">Agregar Nuevo Seguimiento</h4>
                <div class="space-y-3">
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Acción realizada</label>
                    <input 
                      v-model="nuevoSeguimiento.accion"
                      type="text" 
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
                      placeholder="Ej: Entrevista con testigo, Revisión de evidencia..."
                    >
                  </div>
                  <div>
                    <label class="block text-sm font-medium text-gray-700 mb-1">Descripción</label>
                    <textarea 
                      v-model="nuevoSeguimiento.descripcion"
                      rows="3"
                      class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
                      placeholder="Describe en detalle la acción realizada..."
                    ></textarea>
                  </div>
                  <button 
                    @click="agregarSeguimiento"
                    :disabled="!nuevoSeguimiento.accion || !nuevoSeguimiento.descripcion || agregandoSeguimiento"
                    :class="[
                      'px-4 py-2 rounded-lg font-medium transition-colors flex items-center gap-2',
                      nuevoSeguimiento.accion && nuevoSeguimiento.descripcion && !agregandoSeguimiento
                        ? 'bg-red-600 hover:bg-red-700 text-white'
                        : 'bg-gray-300 text-gray-500 cursor-not-allowed'
                    ]"
                  >
                    <PlusIcon v-if="!agregandoSeguimiento" class="w-4 h-4" />
                    <div v-else class="animate-spin rounded-full h-4 w-4 border-b-2 border-white"></div>
                    {{ agregandoSeguimiento ? 'Agregando...' : 'Agregar Seguimiento' }}
                  </button>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Sidebar de Acciones -->
        <div class="space-y-6">
          <!-- Notificaciones -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <div class="flex justify-between items-center mb-4">
              <h3 class="text-lg font-bold text-gray-900">🔔 Notificaciones</h3>
              <button 
                v-if="puedeEnviarNotificaciones"
                @click="mostrarModalNotificacion = true"
                class="text-red-600 hover:text-red-700"
              >
                <PlusIcon class="w-5 h-5" />
              </button>
            </div>
            
            <!-- Contenedor con altura fija y scroll -->
            <div class="space-y-3 max-h-64 overflow-y-auto scrollbar-thin scrollbar-thumb-gray-300 scrollbar-track-gray-100">
              <div 
                v-for="notificacion in notificacionesFiltradas" 
                :key="notificacion.id"
                class="p-3 border border-gray-200 rounded-lg"
              >
                <div class="flex justify-between items-start mb-1">
                  <span class="font-medium text-gray-900">{{ notificacion.titulo }}</span>
                  <span :class="['px-2 py-1 rounded text-xs', notificacion.leido ? 'bg-green-100 text-green-800' : 'bg-yellow-100 text-yellow-800']">
                    {{ notificacion.leido ? 'Leído' : 'Pendiente' }}
                  </span>
                </div>
                <p class="text-sm text-gray-600">{{ notificacion.mensaje }}</p>
                <div class="flex justify-between items-center mt-2 text-xs text-gray-500">
                  <span>{{ formatFecha(notificacion.created_at) }}</span>
                  <span>{{ notificacion.prioridad }}</span>
                </div>
              </div>
              
              <div v-if="notificacionesFiltradas.length === 0" class="text-center py-4 text-gray-500">
                <BellIcon class="w-8 h-8 mx-auto mb-2 opacity-50" />
                <p class="text-sm">No hay notificaciones</p>
              </div>
            </div>
          </div>
          <!-- Resumen del Caso -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-lg font-bold text-gray-900 mb-4">📊 Resumen del Caso</h3>
            
            <div class="space-y-4">
              <div class="flex justify-between items-center">
                <span class="text-gray-600">Estado:</span>
                <span :class="['px-2 py-1 rounded text-sm font-medium', getEstadoBadgeClass(caso.estado)]">
                  {{ getEstadoLabel(caso.estado) }}
                </span>
              </div>
              
              <div class="flex justify-between items-center">
                <span class="text-gray-600">Gravedad:</span>
                <span :class="['px-2 py-1 rounded text-sm font-medium', getGravedadBadgeClass(caso.gravedad)]">
                  {{ caso.gravedad?.toUpperCase() }}
                </span>
              </div>
              
              <div class="flex justify-between items-center">
                <span class="text-gray-600">Días transcurridos:</span>
                <span class="font-medium">{{ calcularDiasTranscurridos(caso.fecha_reporte) }} días</span>
              </div>
              
              <div class="flex justify-between items-center">
                <span class="text-gray-600">Evidencias:</span>
                <span class="font-medium">{{ caso.evidencias.length }} archivos</span>
              </div>
              
              <div class="flex justify-between items-center">
                <span class="text-gray-600">Sanciones aplicadas:</span>
                <span class="font-medium">{{ caso.sanciones.length }}</span>
              </div>
            </div>
          </div>

          <!-- Acciones Rápidas -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-lg font-bold text-gray-900 mb-4">🚀 Acciones Rápidas</h3>
            
            <div class="space-y-3">
              <button 
                v-if="caso.estado === 'investigacion' && tienePermisoFiscalizador"
                @click="aplicarSancion"
                class="w-full px-4 py-3 bg-yellow-50 text-yellow-700 rounded-xl hover:bg-yellow-100 border border-yellow-200 text-left transition-all font-medium"
              >
                <div class="flex items-center gap-3">
                  <div class="w-8 h-8 bg-yellow-600 rounded-lg flex items-center justify-center text-white">
                    <ExclamationTriangleIcon class="w-4 h-4" />
                  </div>
                  <div>
                    <div class="font-semibold">Aplicar Sanción</div>
                    <div class="text-sm opacity-75">Determinar y aplicar sanción al hermano</div>
                  </div>
                </div>
              </button>
              
              <button 
                v-if="puedeNotificar"
                @click="notificarHermano"
                class="w-full px-4 py-3 bg-blue-50 text-blue-700 rounded-xl hover:bg-blue-100 border border-blue-200 text-left transition-all font-medium"
              >
                <div class="flex items-center gap-3">
                  <div class="w-8 h-8 bg-blue-600 rounded-lg flex items-center justify-center text-white">
                    <BellIcon class="w-4 h-4" />
                  </div>
                  <div>
                    <div class="font-semibold">Notificar al Hermano</div>
                    <div class="text-sm opacity-75">Enviar comunicación formal</div>
                  </div>
                </div>
              </button>
              
              <button 
                @click="generarReporte"
                class="w-full px-4 py-3 bg-green-50 text-green-700 rounded-xl hover:bg-green-100 border border-green-200 text-left transition-all font-medium"
              >
                <div class="flex items-center gap-3">
                  <div class="w-8 h-8 bg-green-600 rounded-lg flex items-center justify-center text-white">
                    <DocumentChartBarIcon class="w-4 h-4" />
                  </div>
                  <div>
                    <div class="font-semibold">Generar Reporte</div>
                    <div class="text-sm opacity-75">Crear informe del caso</div>
                  </div>
                </div>
              </button>
              
              <button 
                v-if="caso.estado !== 'archivado' && tienePermisoFiscalizador"
                @click="archivarCaso"
                class="w-full px-4 py-3 bg-gray-50 text-gray-700 rounded-xl hover:bg-gray-100 border border-gray-200 text-left transition-all font-medium"
              >
                <div class="flex items-center gap-3">
                  <div class="w-8 h-8 bg-gray-600 rounded-lg flex items-center justify-center text-white">
                    <ArchiveBoxIcon class="w-4 h-4" />
                  </div>
                  <div>
                    <div class="font-semibold">Archivar Caso</div>
                    <div class="text-sm opacity-75">Marcar como finalizado</div>
                  </div>
                </div>
              </button>
            </div>
          </div>

          <!-- Información de Contacto -->
          <div class="bg-white rounded-2xl shadow-lg border border-gray-200 p-6">
            <h3 class="text-lg font-bold text-gray-900 mb-4">📞 Información de Contacto</h3>
            
            <div class="space-y-3">
              <div>
                <p class="font-medium text-gray-900">{{ caso.hermano_nombre }}</p>
                <p class="text-sm text-gray-600">Hermano involucrado</p>
                <div class="mt-2 space-y-1 text-sm">
                  <div class="flex items-center gap-2">
                    <PhoneIcon class="w-4 h-4 text-gray-400" />
                    <span>{{ caso.hermano_telefono || 'No disponible' }}</span>
                  </div>
                  <div class="flex items-center gap-2">
                    <EnvelopeIcon class="w-4 h-4 text-gray-400" />
                    <span>{{ caso.hermano_email || 'No disponible' }}</span>
                  </div>
                </div>
              </div>
              
              <div class="border-t pt-3">
                <p class="font-medium text-gray-900">{{ caso.mayordomo_nombre }}</p>
                <p class="text-sm text-gray-600">Mayordomo solicitante</p>
                <div class="mt-2 space-y-1 text-sm">
                  <div class="flex items-center gap-2">
                    <PhoneIcon class="w-4 h-4 text-gray-400" />
                    <span>{{ caso.mayordomo_telefono || 'No disponible' }}</span>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Modal para subir evidencia -->
    <div v-if="mostrarModalSubida" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl max-w-md w-full p-6">
        <h3 class="text-xl font-bold text-gray-900 mb-4">Agregar Evidencia</h3>
        
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Tipo de evidencia</label>
            <select 
              v-model="nuevaEvidencia.tipo"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
            >
              <option value="documento">Documento</option>
              <option value="foto">Fotografía</option>
              <option value="testimonio">Testimonio</option>
              <option value="otro">Otro</option>
            </select>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Descripción</label>
            <textarea 
              v-model="nuevaEvidencia.descripcion"
              rows="3"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
              placeholder="Describe la evidencia que estás agregando..."
            ></textarea>
          </div>
          
          <div class="border-2 border-dashed border-gray-300 rounded-lg p-6 text-center">
            <DocumentIcon class="w-12 h-12 text-gray-400 mx-auto mb-3" />
            <p class="text-gray-600 mb-2">Arrastra tu archivo aquí o</p>
            <input 
              type="file" 
              @change="seleccionarArchivo"
              class="hidden"
              ref="fileInput"
            >
            <button 
              @click="$refs.fileInput?.click()"
              class="px-4 py-2 bg-red-600 text-white rounded-lg hover:bg-red-700 transition-colors text-sm font-medium"
            >
              Seleccionar Archivo
            </button>
            <p class="text-xs text-gray-500 mt-2">PDF, JPG, PNG hasta 10MB</p>
            <p v-if="archivoSeleccionado" class="text-sm text-green-600 mt-2">
              Archivo seleccionado: {{ archivoSeleccionado.name }}
            </p>
          </div>
        </div>

        <div class="flex gap-3 justify-end mt-6">
          <button 
            @click="mostrarModalSubida = false"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
          >
            Cancelar
          </button>
          <button 
            @click="subirEvidencia"
            :disabled="!nuevaEvidencia.descripcion || !archivoSeleccionado || subiendoEvidencia"
            :class="[
              'px-4 py-2 text-white rounded-lg transition-all font-medium flex items-center gap-2',
              nuevaEvidencia.descripcion && archivoSeleccionado && !subiendoEvidencia
                ? 'bg-red-600 hover:bg-red-700'
                : 'bg-gray-400 cursor-not-allowed'
            ]"
          >
            <ArrowUpTrayIcon v-if="!subiendoEvidencia" class="w-4 h-4" />
            <div v-else class="animate-spin rounded-full h-4 w-4 border-b-2 border-white"></div>
            {{ subiendoEvidencia ? 'Subiendo...' : 'Subir Evidencia' }}
          </button>
        </div>
      </div>
    </div>

    <!-- Modal para notificación -->
    <div v-if="mostrarModalNotificacion" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
      <div class="bg-white rounded-2xl max-w-md w-full p-6">
        <h3 class="text-xl font-bold text-gray-900 mb-4">Enviar Notificación</h3>
        
        <div class="space-y-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Tipo de notificación</label>
            <select 
              v-model="nuevaNotificacion.tipo"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
            >
              <option value="informacion">Información</option>
              <option value="advertencia">Advertencia</option>
              <option value="urgente">Urgente</option>
            </select>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Título</label>
            <input 
              v-model="nuevaNotificacion.titulo"
              type="text"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
              placeholder="Asunto de la notificación..."
            >
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Mensaje</label>
            <textarea 
              v-model="nuevaNotificacion.mensaje"
              rows="4"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500 resize-none"
              placeholder="Escribe el mensaje de la notificación..."
            ></textarea>
          </div>
          
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-2">Prioridad</label>
            <select 
              v-model="nuevaNotificacion.prioridad"
              class="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-red-500 focus:border-red-500"
            >
              <option value="baja">Baja</option>
              <option value="normal">Normal</option>
              <option value="alta">Alta</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Enviar a:</label>
            <select 
              v-model="nuevaNotificacion.destinatario"
              @change="onUsuarioChange"
              class="px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-purple-500 transition-colors min-w-48"
            >
              <option value="">Seleccionar usuario...</option>
              <option 
                v-for="usuario in usuariosDisponibles" 
                :key="usuario.id" 
                :value="usuario"
              >
                {{ usuario.nombre }} ({{ usuario.rol.nombre }})
              </option>
            </select>
          </div>
        </div>

        <div class="flex gap-3 justify-end mt-6">
          <button 
            @click="mostrarModalNotificacion = false"
            class="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium"
          >
            Cancelar
          </button>
          <button 
            @click="enviarNotificacion"
            :disabled="!nuevaNotificacion.titulo || !nuevaNotificacion.mensaje || enviandoNotificacion"
            :class="[
              'px-4 py-2 text-white rounded-lg transition-all font-medium flex items-center gap-2',
              nuevaNotificacion.titulo && nuevaNotificacion.mensaje && !enviandoNotificacion
                ? 'bg-red-600 hover:bg-red-700'
                : 'bg-gray-400 cursor-not-allowed'
            ]"
          >
            <BellIcon v-if="!enviandoNotificacion" class="w-4 h-4" />
            <div v-else class="animate-spin rounded-full h-4 w-4 border-b-2 border-white"></div>
            {{ enviandoNotificacion ? 'Enviando...' : 'Enviar Notificación' }}
          </button>
        </div>
      </div>
    </div>
    <ReportePreview
      :visible="mostrarVistaPrevia"
      :caso="caso"
      :usuario="usuarioActual"
      :generandoPDF="generandoReporte"
      @close="mostrarVistaPrevia = false"
      @download-pdf="descargarPDFDesdeVistaPrevia"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import ReportePreview from '@/components/fiscalizacion/ReportePreview.vue'
// Iconos
import {
  ScaleIcon,
  UserIcon,
  CalendarIcon,
  ExclamationTriangleIcon,
  DocumentChartBarIcon,
  PlusIcon,
  DocumentIcon,
  ArrowDownTrayIcon,
  TrashIcon,
  CheckIcon,
  EyeIcon,
  UserCircleIcon,
  BellIcon,
  ArchiveBoxIcon,
  PhoneIcon,
  EnvelopeIcon,
  ArrowUpTrayIcon
} from '@heroicons/vue/24/outline'

// Composables y router
const fiscalizacion = useFiscalizacion()
const route = useRoute()
const router = useRouter()

// variables reactivas
const mostrarVistaPrevia = ref(false)
const generandoReporte = ref(false)
const reporteGenerator = useFiscalizacionReportGenerator()

// Usuario actual y lista de usuarios
const usuarioActual = ref<any>(null)
const usuariosDisponibles = ref<any[]>([])
const cargandoUsuarios = ref(false)

// Estado
const cargando = ref(true)
const error = ref('')
const caso = ref<any>({})
const mostrarModalSubida = ref(false)
const mostrarModalNotificacion = ref(false)
const archivoSeleccionado = ref<File | null>(null)
const subiendoEvidencia = ref(false)
const agregandoSeguimiento = ref(false)
const enviandoNotificacion = ref(false)

// Datos del formulario
const nuevoSeguimiento = reactive({
  accion: '',
  descripcion: ''
})

const nuevaEvidencia = reactive({
  tipo: 'documento',
  descripcion: ''
})

const nuevaNotificacion = reactive({
  tipo: 'informacion',
  titulo: '',
  mensaje: '',
  prioridad: 'normal',
  destinatario: ''
})

// Computed properties para permisos dinámicos
const tienePermisoFiscalizador = computed(() => {
  return usuarioActual.value?.rol?.nombre === 'Fiscalizador'
})

const esMayordomo = computed(() => {

  return usuarioActual.value?.rol?.nombre === 'Mayordomo'
})

const puedeSubirEvidencia = computed(() => {
  // Ambos roles pueden subir evidencia
  return tienePermisoFiscalizador.value || esMayordomo.value
})

const puedeEliminarEvidencia = (evidencia: any) => {
  // Solo el fiscalizador puede eliminar cualquier evidencia
  // El mayordomo solo puede eliminar sus propias evidencias
  if (tienePermisoFiscalizador.value) return true
  if (esMayordomo.value) {
    return evidencia.subido_por === usuarioActual.value?.nombre
  }
  return false
}

const puedeVerSanciones = computed(() => {
  // Ambos pueden ver sanciones
  return tienePermisoFiscalizador.value || esMayordomo.value
})

const puedeAgregarSeguimiento = computed(() => {
  // Solo el fiscalizador puede agregar seguimiento
  return tienePermisoFiscalizador.value
})

const puedeNotificar = computed(() => {
  // Solo el fiscalizador puede notificar formalmente
  return tienePermisoFiscalizador.value
})

const puedeEnviarNotificaciones = computed(() => {
  // Ambos roles pueden enviar notificaciones manuales
  return tienePermisoFiscalizador.value || esMayordomo.value
})

const notificacionesFiltradas = computed(() => {
  if (!caso.value.notificaciones) return []
  
  // Fiscalizador ve todas las notificaciones
  if (tienePermisoFiscalizador.value) {
    return caso.value.notificaciones
  }
  
  // Mayordomo solo ve notificaciones dirigidas a él
  if (esMayordomo.value) {
    return caso.value.notificaciones.filter((n: any) => 
      n.destinatario_id === usuarioActual.value?.id || 
      n.destinatario_tipo === 'mayordomo'
    )
  }
  
  return []
})

const casoId = computed(() => route.params.id as string)

// Métodos
const cargarCaso = async () => {
  try {
    cargando.value = true
    error.value = ''
    const response = await fiscalizacion.obtenerCasoPorId(casoId.value)
    
    if (response.success) {
      caso.value = response.data
    } else {
      error.value = response.message || 'Error al cargar el caso'
    }
  } catch (err: any) {
    error.value = err.message || 'Error de conexión'
    console.error('Error cargando caso:', err)
  } finally {
    cargando.value = false
  }
}

const getEstadoBadgeClass = (estado: string) => {
  return fiscalizacion.getEstadoBadgeClass(estado)
}

const getGravedadBadgeClass = (gravedad: string) => {
  return fiscalizacion.getGravedadBadgeClass(gravedad)
}

const getEstadoSancionBadgeClass = (estado: string) => {
  const classes = {
    'vigente': 'bg-yellow-100 text-yellow-800',
    'completada': 'bg-green-100 text-green-800',
    'revocada': 'bg-blue-100 text-blue-800'
  }
  return classes[estado as keyof typeof classes] || 'bg-gray-100 text-gray-800'
}

const getEstadoLabel = (estado: string) => {
  return fiscalizacion.getEstadoLabel(estado)
}

const getEstadoSancionLabel = (estado: string) => {
  const labels = {
    'vigente': 'Vigente',
    'completada': 'Completada',
    'revocada': 'Revocada'
  }
  return labels[estado as keyof typeof labels] || estado
}

const formatFecha = (fecha: string) => {
  return fiscalizacion.formatearFecha(fecha)
}

const notificacionesLimitadas = computed(() => {
  return notificacionesFiltradas.value.slice(0, 2);
});

const calcularDiasTranscurridos = (fechaInicio: string) => {
  return fiscalizacion.calcularDiasTranscurridos(fechaInicio)
}

const aplicarSancion = () => {
  navigateTo(`/fiscalizacion/casos/${casoId.value}/sancion`)
}

const generarReporte = async () => {
  try {
    generandoReporte.value = true
    
    // Mostrar vista previa primero
    mostrarVistaPrevia.value = true
    
    // También puedes generar directamente sin vista previa:
    // await generarPDFDirecto()
    
  } catch (error: any) {
    alert(`Error al generar reporte: ${error.message}`)
  } finally {
    generandoReporte.value = false
  }
}

const generarPDFDirecto = async () => {
  try {
    generandoReporte.value = true
    
    const reportData = {
      caso: caso.value,
      usuario: usuarioActual.value,
      fechaGeneracion: new Date().toISOString()
    }
    
    const pdfBlob = await reporteGenerator.generarReportePDF(reportData)
    
    const filename = `reporte-caso-${caso.value.titulo.replace(/\s+/g, '-').toLowerCase()}-${Date.now()}.pdf`
    
    reporteGenerator.descargarPDF(pdfBlob, filename)
    
    // Registrar en base de datos
    await fiscalizacion.generarReporteCaso(casoId.value, 'pdf')
    
    // Generar notificación automática
    await generarNotificacionAutomatica(
      'Reporte Generado', 
      `Se ha generado un reporte del caso por ${usuarioActual.value?.nombre}`
    )
    
    alert('Reporte generado y descargado exitosamente')
    
  } catch (error: any) {
    alert(`Error al generar PDF: ${error.message}`)
  } finally {
    generandoReporte.value = false
  }
}

const descargarPDFDesdeVistaPrevia = async () => {
  try {
    generandoReporte.value = true
    
    // Opción 1: Generar desde HTML (captura la vista previa)
    await reporteGenerator.generarReporteHTML(
      'reporte-content',
      `reporte-caso-${caso.value.titulo.replace(/\s+/g, '-').toLowerCase()}-${Date.now()}.pdf`
    )
    
    // Opción 2: O usar el método directo
    // await generarPDFDirecto()
    
    // Registrar en base de datos
    await fiscalizacion.generarReporteCaso(casoId.value, 'pdf')
    
    // Generar notificación automática
    await generarNotificacionAutomatica(
      'Reporte Generado', 
      `Se ha generado un reporte del caso por ${usuarioActual.value?.nombre}`
    )
    
    mostrarVistaPrevia.value = false
    alert('Reporte descargado exitosamente')
    
  } catch (error: any) {
    alert(`Error al descargar PDF: ${error.message}`)
  } finally {
    generandoReporte.value = false
  }
}

const notificarHermano = () => {
  mostrarModalNotificacion.value = true
}

const archivarCaso = async () => {
  if (confirm('¿Estás seguro de que quieres archivar este caso?')) {
    try {
      const datosArchivo = {
        usuario_id: usuarioActual.value?.id,
        usuario_nombre: usuarioActual.value?.nombre,
        motivo: 'Caso resuelto'
      }

      const response = await fiscalizacion.archivarCaso(casoId.value, datosArchivo)
      
      if (response.success) {
        alert('Caso archivado exitosamente')
        // Generar notificación automática
        await generarNotificacionAutomatica('Caso Archivado', `El caso ha sido archivado por ${usuarioActual.value?.nombre}`)
        await cargarCaso() // Recargar datos
      } else {
        alert(`Error: ${response.message}`)
      }
    } catch (err: any) {
      alert(`Error al archivar caso: ${err.message}`)
    }
  }
}

const seleccionarArchivo = (event: Event) => {
  const target = event.target as HTMLInputElement
  if (target.files && target.files[0]) {
    archivoSeleccionado.value = target.files[0]
  }
}

const subirEvidencia = async () => {
  if (!nuevaEvidencia.descripcion || !archivoSeleccionado.value) return
  
  try {
    subiendoEvidencia.value = true
    const response = await fiscalizacion.subirEvidenciaCaso(
      casoId.value,
      archivoSeleccionado.value,
      nuevaEvidencia.descripcion,
      nuevaEvidencia.tipo,
      usuarioActual.value?.id,
    )
    
    if (response.success) {
      alert('Evidencia subida exitosamente')
      mostrarModalSubida.value = false
      
      // Generar notificación automática
      await generarNotificacionAutomatica(
        'Nueva Evidencia', 
        `Se ha agregado nueva evidencia al caso por ${usuarioActual.value?.nombre}`
      )
      
      nuevaEvidencia.descripcion = ''
      nuevaEvidencia.tipo = 'documento'
      archivoSeleccionado.value = null
      await cargarCaso() // Recargar datos
    } else {
      alert(`Error: ${response.message}`)
    }
  } catch (err: any) {
    alert(`Error al subir evidencia: ${err.message}`)
  } finally {
    subiendoEvidencia.value = false
  }
}

const descargarEvidencia = async (evidencia: any) => {
  try {
    await fiscalizacion.descargarEvidenciaCaso(evidencia)
  } catch (err: any) {
    alert(`Error al descargar evidencia: ${err.message}`)
  }
}

const eliminarEvidencia = async (evidenciaId: string) => {
  if (confirm('¿Estás seguro de que quieres eliminar esta evidencia?')) {
    try {
      const response = await fiscalizacion.eliminarEvidenciaCaso(evidenciaId)
      
      if (response.success) {
        alert('Evidencia eliminada exitosamente')
        // Generar notificación automática
        await generarNotificacionAutomatica(
          'Evidencia Eliminada', 
          `Se ha eliminado una evidencia del caso por ${usuarioActual.value?.nombre}`
        )
        await cargarCaso() // Recargar datos
      } else {
        alert(`Error: ${response.message}`)
      }
    } catch (err: any) {
      alert(`Error al eliminar evidencia: ${err.message}`)
    }
  }
}

const agregarSeguimiento = async () => {
  if (!nuevoSeguimiento.accion || !nuevoSeguimiento.descripcion) return
  
  try {
    agregandoSeguimiento.value = true
    
    const datosSeguimiento = {
      accion: nuevoSeguimiento.accion,
      descripcion: nuevoSeguimiento.descripcion,
      usuario_id: usuarioActual.value?.id,
      usuario_nombre: usuarioActual.value?.nombre
    }

    const response = await fiscalizacion.agregarSeguimientoCaso(casoId.value, datosSeguimiento)
    
    if (response.success) {
      // Generar notificación automática
      await generarNotificacionAutomatica(
        'Nuevo Seguimiento', 
        `Se ha agregado nuevo seguimiento al caso por ${usuarioActual.value?.nombre}: ${nuevoSeguimiento.accion}`
      )
      
      nuevoSeguimiento.accion = ''
      nuevoSeguimiento.descripcion = ''
      await cargarCaso() // Recargar datos
    } else {
      alert(`Error: ${response.message}`)
    }
  } catch (err: any) {
    alert(`Error al agregar seguimiento: ${err.message}`)
  } finally {
    agregandoSeguimiento.value = false
  }
}

const enviarNotificacion = async () => {
  if (!nuevaNotificacion.titulo || !nuevaNotificacion.mensaje) return
  
  try {
    enviandoNotificacion.value = true
    const datosNotificacion = {
      destinatario_id: nuevaNotificacion.destinatario.id,
      destinatario_tipo: esMayordomo.value ? 'fiscalizador' : 'mayordomo', // Notificación cruzada
      tipo: nuevaNotificacion.tipo,
      titulo: nuevaNotificacion.titulo,
      mensaje: nuevaNotificacion.mensaje,
      prioridad: nuevaNotificacion.prioridad,
      usuario_id: usuarioActual.value?.id,
      usuario_nombre: usuarioActual.value?.nombre
    }

    const response = await fiscalizacion.agregarNotificacionCaso(casoId.value, datosNotificacion)
    
    if (response.success) {
      alert('Notificación enviada exitosamente')
      mostrarModalNotificacion.value = false
      Object.assign(nuevaNotificacion, {
        tipo: 'informacion',
        titulo: '',
        mensaje: '',
        prioridad: 'normal'
      })
      await cargarCaso() // Recargar datos
    } else {
      alert(`Error: ${response.message}`)
    }
  } catch (err: any) {
    alert(`Error al enviar notificación: ${err.message}`)
  } finally {
    enviandoNotificacion.value = false
  }
}

const generarNotificacionAutomatica = async (titulo: string, mensaje: string) => {
  try {
    const datosNotificacion = {
      destinatario_id: esMayordomo.value ? caso.value.fiscalizador_id : caso.value.mayordomo_id,
      destinatario_tipo: esMayordomo.value ? 'fiscalizador' : 'mayordomo',
      tipo: 'informacion',
      titulo: titulo,
      mensaje: mensaje,
      prioridad: 'normal',
      automatica: true,
      usuario_id: usuarioActual.value?.id,
      usuario_nombre: usuarioActual.value?.nombre
    }

    await fiscalizacion.agregarNotificacionCaso(casoId.value, datosNotificacion)
  } catch (error) {
    console.error('Error generando notificación automática:', error)
  }
}

const gestionarRevocacion = (sancionId: string) => {
  navigateTo(`/fiscalizacion/revocacion/${sancionId}`)
}

const verDetalleSancion = (sancionId: string) => {
  navigateTo(`/fiscalizacion/sanciones/${sancionId}`)
}

const navigateTo = (path: string) => {
  router.push(path)
}

// Cargar usuarios disponibles
const cargarUsuariosDisponibles = async () => {
  try {
    cargandoUsuarios.value = true
    usuariosDisponibles.value = await fiscalizacion.obtenerUsuariosActivos()
    // Si hay usuarios, seleccionar el primero por defecto
    if (usuariosDisponibles.value.length > 0 && !usuarioActual.value) {
      usuarioActual.value = usuariosDisponibles.value[0]
    }
  } catch (error) {
    console.error('Error cargando usuarios:', error)
    // Para pruebas, crear usuarios de ejemplo
    usuariosDisponibles.value = []
  } finally {
    cargandoUsuarios.value = false
  }
}

const onUsuarioChange = () => {
  // Recargar el caso para actualizar permisos y vistas
  cargarCaso()
}

const obtenerIniciales = (nombre: string) => {
  if (!nombre) return '??'
  return nombre
    .split(' ')
    .map(word => word.charAt(0).toUpperCase())
    .join('')
    .substring(0, 2)
}

// Lifecycle
onMounted(() => {
  cargarCaso()
  cargarUsuariosDisponibles()
})

// Watch para cambios en el usuario
watch(usuarioActual, () => {
  // Actualizar permisos cuando cambia el usuario
  cargarCaso()
})
</script>

<style scoped>
.prose {
  max-width: none;
}

.prose p {
  margin-bottom: 1em;
  line-height: 1.6;
}
</style>