# Módulo de Secretaría - Sistema HSMA

## 📋 Resumen de Implementación

Se ha implementado exitosamente el módulo completo de Secretaría para la gestión documental de la organización HSMA, con énfasis en dos flujos principales: **Requerimientos de Compra** y **Eventos y Festividades**.

## ✨ Características Principales

### 1. **Dashboard Principal** (`/secretaria`)
- **Estadísticas en tiempo real**: Total documentos, en proceso, pendientes y completados
- **Flujos activos**: Vista de flujos de Requerimientos de Compra y Eventos en proceso
- **Documentos urgentes**: Alertas de cotizaciones, confirmaciones y aprobaciones pendientes
- **Acciones rápidas**: Botones directos para crear compras, eventos y documentos
- **Actividad reciente**: Registro de últimas acciones (cotizaciones, confirmaciones, aprobaciones)

### 2. **Gestión de Flujos** (`/secretaria/flujos`)
- **Lista completa** de todos los flujos con filtros por tipo y estado
- **Vista detallada** de cada flujo mostrando documentos en proceso y completados
- **Creación de nuevos flujos** con selección de 5 tipos predefinidos
- **Edición de flujos** (`/secretaria/flujos/editar/[id]`):
  - Modificar información general (nombre, descripción, icono, color)
  - Gestionar pasos del flujo (agregar, eliminar, reordenar)
  - Ver estadísticas de uso (documentos totales, en proceso, completados)

### 3. **Gestión de Documentos**
- **Nuevo documento** (`/secretaria/documentos/nuevo`):
  - Formularios dinámicos según tipo de flujo seleccionado
  - Campos específicos para Requerimientos de Compra (items, cantidades, presupuesto, justificación)
  - Campos específicos para Eventos (nombre, tipo, fecha, lugar, asistentes, presupuesto)
  - Carga de archivos adjuntos
  - Validación de campos requeridos

- **Detalle de documento** (`/secretaria/documentos/[id]`):
  - **Tres botones principales de acción**:
    - ✅ **Aprobar**: Modal con comentario de aprobación
    - ✍️ **Firmar Digitalmente**: Redirige a página de firma (`/secretaria/firmar/[id]`)
    - ⚠️ **Observar**: Modal para registrar observaciones
  - Estado del flujo con indicador de progreso
  - Aprobaciones por rol con estado
  - Formulario dinámico editable
  - Sistema de comentarios
  - Archivos adjuntos

### 4. **Firma Digital** (`/secretaria/firmar/[id]`)
- Canvas para firma manuscrita (mouse y táctil)
- Funciones: Limpiar, Deshacer, Ver firmas guardadas
- Metadata automática: IP, fecha/hora, hash
- Declaraciones legales con checkboxes
- Vista previa del documento

### 5. **Búsqueda Avanzada** (`/secretaria/buscar`)
- Filtros básicos: Texto, tipo de flujo, estado, rango de fechas
- Filtros avanzados: Usuario, prioridad, firmado, archivos adjuntos, código, etiquetas
- Resultados en vista de grilla o lista
- Paginación de resultados

### 6. **Configuración** (`/secretaria/configuracion`)
- **Dos pestañas principales**:
  
  **a) Tipos de Flujo**:
  - Crear, editar, activar/desactivar y eliminar tipos de flujo
  - Configurar: nombre, descripción, icono, color
  - Ver estadísticas: cantidad de pasos, documentos asociados
  
  **b) Tipos de Documento**:
  - Crear, editar, activar/desactivar y eliminar tipos de documento
  - Configurar: nombre, código, descripción, color
  - Definir requisitos: firma digital, aprobación
  - Establecer vigencia en días

## 🎨 Diseño y UX

### Paleta de Colores
- **Primario**: Púrpura (#9333ea, #a855f7, #c084fc) - Acciones principales
- **Secundario**: Índigo (#4f46e5, #6366f1) - Estados y badges
- **Éxito**: Verde (#10b981) - Aprobaciones y completados
- **Advertencia**: Amarillo/Naranja (#f59e0b) - En proceso y observaciones
- **Peligro**: Rojo (#ef4444) - Urgente y rechazos
- **Fondo**: Gradiente de púrpura-50 a índigo-50

### Componentes Reutilizables

1. **DocumentCard**: Tarjeta de documento con icono, estado, progreso
2. **StatsCard**: Tarjeta estadística con valor, tendencia y badge
3. **DynamicForm**: Generador de formularios con 8 tipos de campo
4. **FileUpload**: Carga de archivos drag-and-drop con progreso
5. **SignaturePad**: Canvas de firma con soporte táctil y historial
6. **SearchFilters**: Filtros de búsqueda expandibles
7. **ProgressIndicator**: Indicador de pasos (horizontal/vertical)
8. **ActionButtons**: Botones de acción rápida personalizables

### Responsive Design
- **Mobile First**: Diseñado primero para móviles
- **Breakpoints**: sm (640px), md (768px), lg (1024px), xl (1280px)
- **Grillas adaptativas**: De 1 columna en móvil hasta 4 en desktop
- **Navegación táctil**: Botones grandes, áreas de toque amplias

## 📊 Datos Simulados

### Flujos de Requerimientos de Compra
```javascript
{
  name: 'Compra de Sistema de Audio Profesional',
  code: 'REQ-COMP-2024-012',
  items: [
    { item: 'Mixer digital 32 canales', cantidad: 1, precio: 8500 },
    { item: 'Parlantes activos 15"', cantidad: 4, precio: 1200 },
    { item: 'Micrófonos inalámbricos', cantidad: 6, precio: 450 }
  ],
  presupuesto: 15000,
  justificacion: 'Renovación de equipo audiovisual para eventos',
  prioridad: 'alta'
}
```

### Flujos de Eventos y Festividades
```javascript
{
  name: 'Festividad de San Juan',
  code: 'EVT-2024-003',
  tipo: 'Celebración Religiosa',
  fecha: '24/06/2024',
  lugar: 'Salón Principal - Sede Central',
  asistentes: 350,
  presupuesto: 12000,
  actividades: ['Misa', 'Almuerzo', 'Ceremonia', 'Presentaciones']
}
```

## 🔧 Navegación del Menú

El sidebar de Secretaría ahora incluye **4 opciones**:

1. **Dashboard** - `/secretaria` - Vista general del sistema
2. **Flujos** - `/secretaria/flujos` - Gestión de flujos de trabajo
3. **Búsqueda** - `/secretaria/buscar` - Búsqueda avanzada de documentos
4. **Configuración** - `/secretaria/configuracion` - Administrar tipos de flujo y documento

> **Nota**: Se eliminaron las opciones "Documentos" y "Requerimientos" del menú por solicitud del usuario.

## 📁 Estructura de Archivos

```
app/
├── pages/
│   └── secretaria/
│       ├── index.vue                    # Dashboard principal
│       ├── buscar.vue                   # Búsqueda avanzada
│       ├── configuracion.vue            # Gestión de tipos
│       ├── flujos/
│       │   ├── index.vue                # Lista de flujos
│       │   ├── [id].vue                 # Detalle de flujo
│       │   ├── nuevo.vue                # Crear flujo
│       │   └── editar/
│       │       └── [id].vue             # Editar flujo
│       ├── documentos/
│       │   ├── [id].vue                 # Detalle de documento
│       │   └── nuevo.vue                # Crear documento
│       └── firmar/
│           └── [id].vue                 # Firma digital
├── components/
│   ├── AppSidebar.vue                   # Sidebar actualizado
│   └── secretaria/
│       ├── DocumentCard.vue
│       ├── StatsCard.vue
│       ├── DynamicForm.vue
│       ├── FileUpload.vue
│       ├── SignaturePad.vue
│       ├── SearchFilters.vue
│       ├── ProgressIndicator.vue
│       └── ActionButtons.vue
└── ...
```

## 🚀 Flujo de Trabajo

### Flujo de Requerimiento de Compra
1. **Solicitud Inicial** (Solicitante) - Completa formulario con items, cantidades, presupuesto
2. **Revisión Administrativa** (Secretaría) - Verifica documentación
3. **Evaluación de Cotizaciones** (Comisión) - Solicita y evalúa 3 cotizaciones mínimo
4. **Aprobación Económica** (Tesorero) - Verifica disponibilidad presupuestal
5. **Aprobación Final** (Mayordomo) - Autorización definitiva
6. **Orden de Compra** (Secretaría) - Emite orden oficial

### Flujo de Evento/Festividad
1. **Propuesta Inicial** (Organizador) - Define evento, fecha, lugar, presupuesto
2. **Revisión Logística** (Secretaría) - Verifica disponibilidad de sede
3. **Aprobación Presupuestal** (Tesorero) - Autoriza gastos
4. **Aprobación Final** (Mayordomo) - Autorización definitiva
5. **Coordinación** (Comisión de Eventos) - Planificación detallada
6. **Ejecución** (Equipo) - Realización del evento

## ✅ Estado de Implementación

### Completado
- ✅ Dashboard con datos simulados de compras y eventos
- ✅ Sistema completo de gestión de flujos (CRUD)
- ✅ Formularios dinámicos para crear documentos
- ✅ Página de detalle con botones Aprobar/Firmar/Observar
- ✅ Sistema de firma digital
- ✅ Búsqueda avanzada con múltiples filtros
- ✅ Página de configuración para gestionar tipos
- ✅ Página de edición de flujos con reordenamiento de pasos
- ✅ Integración con AppSidebar (eliminadas opciones innecesarias)
- ✅ Diseño responsive y consistente
- ✅ 8 componentes reutilizables
- ✅ Validaciones TypeScript completas
- ✅ 0 errores de compilación

### Próximos Pasos (Para conexión con Backend)
- 🔄 Conectar con API REST para persistencia
- 🔄 Implementar autenticación y autorización por roles
- 🔄 Agregar notificaciones en tiempo real
- 🔄 Implementar sistema de adjuntos con storage
- 🔄 Agregar exportación a PDF de documentos
- 🔄 Implementar historial de cambios (audit trail)

## 🎯 Casos de Uso Principales

### 1. Solicitar Compra de Material
1. Usuario va a `/secretaria/documentos/nuevo`
2. Selecciona "Requerimientos de Compra"
3. Completa formulario: items, cantidades, presupuesto, justificación
4. Adjunta cotizaciones (si tiene)
5. Envía solicitud
6. Sistema notifica a Secretaría para revisión

### 2. Organizar un Evento
1. Usuario va a `/secretaria/documentos/nuevo`
2. Selecciona "Eventos y Festividades"
3. Completa: nombre, tipo, fecha, lugar, asistentes, presupuesto
4. Describe requerimientos especiales
5. Envía propuesta
6. Sistema inicia flujo de aprobaciones

### 3. Aprobar un Documento
1. Usuario recibe notificación de documento pendiente
2. Accede a `/secretaria/documentos/[id]`
3. Revisa información y adjuntos
4. Click en botón "Aprobar"
5. Agrega comentario de aprobación
6. Confirma - Sistema actualiza estado y notifica siguiente paso

### 4. Configurar Nuevo Tipo de Flujo
1. Usuario con permisos va a `/secretaria/configuracion`
2. Pestaña "Tipos de Flujo"
3. Click en "Nuevo Flujo"
4. Define: nombre, descripción, icono, color
5. Guarda - Flujo disponible para usar

## 📱 Experiencia de Usuario

- **Carga inicial rápida**: Datos simulados sin latencia de red
- **Navegación intuitiva**: Breadcrumbs y botones de retorno
- **Feedback visual**: Badges de estado, barras de progreso, iconos descriptivos
- **Validación en tiempo real**: Campos requeridos marcados, mensajes de error claros
- **Acciones confirmadas**: Modales para acciones críticas (aprobar, eliminar)
- **Historial transparente**: Comentarios y actividad reciente visible

## 🔐 Roles y Permisos (Simulado)

- **Solicitante**: Crear documentos, ver propios documentos
- **Secretaría**: Revisar, crear, editar todos los documentos y flujos
- **Tesorero**: Aprobar documentos con impacto presupuestal
- **Mayordomo**: Aprobación final, firmar documentos oficiales
- **Comisiones**: Evaluar y emitir dictámenes según competencia

---

## 📞 Soporte

Para preguntas o soporte sobre el módulo de Secretaría:
- Ver documentación técnica en `/MODULO_SECRETARIA_README.md`
- Revisar código fuente en `/app/pages/secretaria/`
- Consultar componentes en `/app/components/secretaria/`

**Última actualización**: Enero 2024  
**Versión**: 2.0.0  
**Estado**: ✅ Producción (con datos simulados)
