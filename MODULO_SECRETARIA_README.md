# Módulo de Gestión Documental - Secretaría HSMA

## 📋 Descripción General

Módulo completo para la gestión de flujos documentales de la Hermandad del Señor de los Milagros de Arequipa (HSMA). Permite a secretaria y mayordomo gestionar el ciclo completo de documentos desde la creación hasta la firma y archivo.

## 🎯 Características Principales

### 1. Dashboard de Secretaría
- Vista general de actividad documental
- Estadísticas en tiempo real (total, en proceso, pendientes, completados)
- Flujos activos y documentos urgentes
- Acciones rápidas para tareas comunes
- Actividad reciente del sistema

### 2. Gestión de Flujos
- **Tipos de Flujos Disponibles:**
  - 🤵 Ingreso de Hermanos
  - 🛒 Compras y Adquisiciones
  - 🎉 Eventos y Festividades
  - 💰 Control de Cuotas
  - 🏠 Solicitudes Internas

- **Funcionalidades:**
  - Crear nuevos flujos
  - Visualizar flujos activos
  - Ver detalle y secuencia de cada flujo
  - Seguimiento de progreso por etapas
  - Filtrado por tipo y estado

### 3. Gestión de Documentos
- Formularios dinámicos según tipo de flujo
- Carga de anexos y adjuntos
- Sistema de comentarios y observaciones
- Estados de aprobación por roles
- Historial de cambios
- Acciones: Aprobar, Rechazar, Solicitar Firma

### 4. Firma Digital
- Canvas interactivo para firma manuscrita
- Vista previa del documento a firmar
- Datos de certificación (IP, fecha, hash)
- Declaración jurada obligatoria
- Almacenamiento seguro de firmas

### 5. Búsqueda Avanzada
- Búsqueda por múltiples criterios
- Filtros: tipo, estado, fecha, usuario, prioridad
- Vista en grid o lista
- Exportación de resultados
- Paginación de resultados

## 📁 Estructura de Archivos

```
app/
├── pages/
│   └── secretaria/
│       ├── index.vue                    # Dashboard principal
│       ├── flujos/
│       │   ├── index.vue                # Lista de flujos activos
│       │   ├── [id].vue                 # Detalle de flujo específico
│       │   └── nuevo.vue                # Creación de nuevo flujo
│       ├── documentos/
│       │   └── [id].vue                 # Vista individual de documento
│       ├── firmar/
│       │   └── [id].vue                 # Interfaz de firma digital
│       └── buscar.vue                   # Búsqueda avanzada
│
└── components/
    └── secretaria/
        ├── DocumentCard.vue             # Tarjeta de documento
        ├── StatsCard.vue                # Tarjeta de estadística
        ├── DynamicForm.vue              # Formularios dinámicos
        ├── FileUpload.vue               # Carga de archivos
        ├── SignaturePad.vue             # Canvas de firma
        ├── SearchFilters.vue            # Filtros de búsqueda
        ├── ProgressIndicator.vue        # Indicador de progreso
        └── ActionButtons.vue            # Botones de acción rápida
```

## 🎨 Diseño y Estilos

### Paleta de Colores
- **Principal:** Purple (#9333ea, #a855f7, #c084fc)
- **Secundario:** Indigo (#4f46e5, #6366f1, #818cf8)
- **Estados:**
  - Success: Green (#10b981)
  - Warning: Yellow (#f59e0b)
  - Danger: Red (#ef4444)
  - Info: Blue (#3b82f6)

### Características de Diseño
- **Responsive:** Mobile-first approach con breakpoints (sm, md, lg, xl)
- **Gradientes:** from-purple-50 via-white to-indigo-50
- **Sombras:** shadow-sm, shadow-md con transiciones suaves
- **Bordes:** rounded-lg, rounded-xl para cards y modales
- **Transiciones:** duration-300, hover effects en todos los componentes

## 🔧 Componentes Reutilizables

### DocumentCard
```vue
<DocumentCard
  :document="documentData"
  @view="handleView"
  @action="handleAction"
/>
```

### StatsCard
```vue
<StatsCard
  title="Total Documentos"
  value="156"
  icon="pi pi-file"
  color="text-blue-600 bg-blue-100"
  trend="+12%"
  @click="handleClick"
/>
```

### DynamicForm
```vue
<DynamicForm
  :fields="formFields"
  @update="handleFieldUpdate"
/>
```

### FileUpload
```vue
<FileUpload
  @upload="handleFileUpload"
/>
```

### SignaturePad
```vue
<SignaturePad
  @update:signature="handleSignature"
  @clear="handleClear"
/>
```

### SearchFilters
```vue
<SearchFilters
  @search="handleSearch"
  @clear="clearFilters"
/>
```

### ProgressIndicator
```vue
<ProgressIndicator
  :steps="flowSteps"
  :currentStep="2"
  :vertical="true"
/>
```

### ActionButtons
```vue
<ActionButtons
  :action="actionData"
  @click="handleActionClick"
/>
```

## 🚀 Flujo de Trabajo

### 1. Crear Nuevo Flujo
1. Navegar a `/secretaria/flujos/nuevo`
2. Seleccionar tipo de flujo
3. Revisar secuencia de pasos
4. Crear flujo

### 2. Gestionar Documento
1. Acceder al documento desde flujo o búsqueda
2. Completar formulario dinámico
3. Adjuntar documentos requeridos
4. Agregar comentarios si es necesario
5. Enviar para aprobación

### 3. Aprobar/Firmar Documento
1. Revisar contenido del documento
2. Verificar anexos y requisitos
3. Firmar digitalmente si corresponde
4. Aprobar o rechazar con comentarios

### 4. Buscar Documentos
1. Navegar a `/secretaria/buscar`
2. Aplicar filtros deseados
3. Ver resultados en grid o lista
4. Acceder a documentos específicos

## 📊 Estados de Documentos

- **Pendiente:** Documento creado, esperando acción
- **En Proceso:** En revisión o aprobación
- **Completado:** Flujo finalizado exitosamente
- **Rechazado:** Documento rechazado con observaciones
- **Urgente:** Requiere atención inmediata

## 🔐 Roles y Permisos

### Secretaria
- Crear y editar documentos
- Gestionar flujos documentales
- Búsqueda y reportes
- Seguimiento de estados

### Mayordomo
- Aprobar documentos
- Firmar digitalmente
- Revisar flujos
- Gestión de aprobaciones

## 💡 Mejores Prácticas

### Para Desarrolladores
1. **Siempre usar composables** para lógica compartida
2. **Tipar props e emits** en TypeScript
3. **Componentes pequeños** y enfocados en una tarea
4. **Nomenclatura clara** siguiendo convenciones Vue 3
5. **Validación de formularios** antes de enviar

### Para Usuarios
1. **Completar todos los campos requeridos** (marcados con *)
2. **Adjuntar documentos obligatorios** antes de enviar
3. **Agregar comentarios descriptivos** para claridad
4. **Revisar vista previa** antes de firmar
5. **Usar búsqueda avanzada** para encontrar documentos específicos

## 🔄 Próximas Mejoras

- [ ] Integración con base de datos real
- [ ] Sistema de notificaciones en tiempo real
- [ ] Exportación a PDF de documentos
- [ ] Historial completo de cambios
- [ ] Tablero Kanban para flujos
- [ ] Métricas y analytics avanzados
- [ ] Integración con sistema de correos
- [ ] Plantillas de documentos
- [ ] Firma digital certificada
- [ ] Modo offline con sincronización

## 📝 Notas Técnicas

### Dependencias Principales
- **Nuxt 3:** Framework principal
- **Vue 3:** Composition API
- **PrimeVue:** Componentes UI
- **PrimeIcons:** Iconografía
- **Tailwind CSS:** Estilos utility-first

### Data Simulada
Actualmente el módulo usa datos simulados (`ref()`) para demostración. Para conectar a base de datos:

1. Crear composables con llamadas API (`$fetch`)
2. Implementar endpoints en `server/api/`
3. Reemplazar datos hardcoded con llamadas a composables
4. Agregar loading states y error handling

### Performance
- Lazy loading de componentes pesados
- Paginación en listados largos
- Debounce en búsquedas
- Optimistic updates para mejor UX

## 🤝 Contribución

Para agregar nuevos tipos de flujo:

1. Agregar definición en `/secretaria/flujos/nuevo.vue`
2. Definir campos en `DynamicForm`
3. Crear secuencia de pasos
4. Actualizar tipos de documento

## 📞 Soporte

Para preguntas o problemas:
- Revisar esta documentación
- Consultar código de componentes existentes
- Verificar console para errores
- Revisar network tab para problemas de API

---

**Desarrollado para:** Hermandad del Señor de los Milagros de Arequipa  
**Versión:** 1.0.0  
**Fecha:** Octubre 2025
