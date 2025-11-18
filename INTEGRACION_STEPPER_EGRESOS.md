# Integración Completa del Stepper de Egresos

## 📋 Resumen

Se ha completado la integración completa del flujo de creación de egresos conectando todos los componentes del wizard con el backend.

## ✅ Componentes Integrados

### 1. **useProveedores.ts** (Nuevo Composable)
**Ubicación:** `app/composables/useProveedores.ts`

**Funcionalidad:**
- Gestiona la carga de proveedores desde el backend
- Cachea la lista de proveedores
- Proporciona búsqueda y filtrado
- Maneja estados de carga y errores

**Endpoints utilizados:**
- `GET /api/proveedores` - Listar proveedores
- `GET /api/proveedores/:id` - Obtener proveedor por ID
- `POST /api/proveedores` - Crear nuevo proveedor

### 2. **StepperEgreso.vue** (Actualizado)
**Ubicación:** `app/components/egresos/StepperEgreso.vue`

**Nuevas características:**
- Auto-guardado en localStorage en cada cambio
- Recuperación de borradores al cargar
- Gestión centralizada del estado del formulario
- Estructura de datos compatible con backend

**Estructura de datos:**
```typescript
{
  // Paso 1
  proveedor_id: string
  proveedor_nombre: string
  tipoGasto: string
  categoria: string
  
  // Paso 2
  documento: {
    tipo: string
    serie: string
    numero: string
    fechaEmision: string
    fechaVencimiento: string
  }
  pago: {
    metodo: string
    moneda: string
    tipoCambio: number
  }
  descripcion: string
  
  // Paso 3
  items: Array<{
    descripcion: string
    cantidad: number
    precioUnitario: number
    subtotal: number
  }>
  configuracionIGV: 'incluido' | 'adicional' | 'sin'
  porcentajeIGV: number
  baseImponible: number
  igv: number
  total: number
  
  // Paso 4
  requiereAprobacion: boolean
  comentarios: string
  
  // Paso 5
  egresoCreado: any
  solicitudCreada: any
}
```

### 3. **Paso1ProveedorTipo.vue** (Actualizado)
**Ubicación:** `app/components/egresos/Paso1ProveedorTipo.vue`

**Cambios:**
- ✅ Carga proveedores desde el backend
- ✅ Carga categorías dinámicamente según tipo de gasto
- ✅ Almacena tanto el ID como el nombre del proveedor
- ✅ Validación de campos requeridos
- ✅ Estados de carga y error

**Endpoints utilizados:**
- `GET /api/proveedores` - Lista de proveedores
- `GET /api/egresos/categorias?tipo_gasto=xxx` - Categorías filtradas

### 4. **Paso2DocumentoConfig.vue** (Actualizado)
**Ubicación:** `app/components/egresos/Paso2DocumentoConfig.vue`

**Cambios:**
- ✅ Validación de formato de serie (F001, B001, etc.)
- ✅ Validación de número de documento (solo dígitos)
- ✅ Fecha de emisión automática
- ✅ Validación de fecha de vencimiento > fecha emisión
- ✅ Tipo de cambio automático según moneda

**Validaciones:**
- Serie debe tener formato: Letra + 3 dígitos (ej: F001)
- Número debe ser numérico
- Fecha de emisión requerida
- Tipo de documento y método de pago requeridos

### 5. **Paso3DetalleGasto.vue** (Sin cambios mayores)
**Ubicación:** `app/components/egresos/Paso3DetalleGasto.vue`

**Nota:** Ya estaba correctamente estructurado para el backend.
- Cálculo correcto de subtotales, IGV y totales
- Soporte para múltiples configuraciones de IGV
- Conversión automática de monedas

### 6. **Paso4ResumenAprobacion.vue** (Actualizado)
**Ubicación:** `app/components/egresos/Paso4ResumenAprobacion.vue`

**Cambios:**
- ✅ Lógica de decisión: solicitud vs egreso directo
- ✅ Integración con `POST /api/egresos/solicitudes`
- ✅ Integración con `POST /api/egresos`
- ✅ Manejo de estados de guardado
- ✅ Validación de usuario autenticado

**Flujo de decisión:**
```
Si monto > S/ 1,000 → Crear solicitud (requiere aprobación)
Si monto ≤ S/ 1,000 → Crear egreso directo (aprobado automáticamente)
```

**Endpoints utilizados:**
- `POST /api/egresos/solicitudes` - Crear solicitud (requiere aprobación)
- `POST /api/egresos` - Crear egreso directo

### 7. **Paso5ExitoEgreso.vue** (Actualizado)
**Ubicación:** `app/components/egresos/Paso5ExitoEgreso.vue`

**Cambios:**
- ✅ Muestra datos reales de la solicitud/egreso creado
- ✅ Adapta el ticket según tipo (solicitud o egreso)
- ✅ Limpia localStorage al completar
- ✅ Botones para nuevo egreso o volver al inicio

**Funciones:**
- Impresión de ticket
- Nuevo egreso (limpia borrador y recarga)
- Volver al inicio (navega a /egresos)

### 8. **pages/egresos/crear/index.vue** (Ya existente)
**Ubicación:** `app/pages/egresos/crear/index.vue`

**Nota:** Este archivo ya estaba correctamente configurado. Gestiona el flujo del stepper.

## 🔄 Flujo Completo

```
1. Usuario entra a /egresos/crear
   ↓
2. StepperEgreso carga borrador de localStorage (si existe)
   ↓
3. Paso 1: Selecciona proveedor y tipo de gasto
   - Carga proveedores desde backend
   - Carga categorías según tipo de gasto
   - Auto-guarda en localStorage
   ↓
4. Paso 2: Configura documento y pago
   - Valida formato de serie y número
   - Configura método de pago y moneda
   - Auto-guarda en localStorage
   ↓
5. Paso 3: Agrega items del gasto
   - Calcula subtotales, IGV y totales
   - Valida que haya al menos 1 item
   - Auto-guarda en localStorage
   ↓
6. Paso 4: Revisa y aprueba
   - Muestra resumen completo
   - Decide si crear solicitud o egreso directo
   - Envía datos al backend:
     * Si monto > S/ 1,000 → POST /api/egresos/solicitudes
     * Si monto ≤ S/ 1,000 → POST /api/egresos
   ↓
7. Paso 5: Confirmación
   - Muestra ticket con datos reales
   - Limpia localStorage
   - Opciones: imprimir, nuevo egreso, volver
```

## 📊 Mapeo de Campos Backend

### Solicitud de Egreso (`POST /api/egresos/solicitudes`)
```typescript
{
  solicitante_id: string          // user.id
  solicitante_nombre: string      // user.name
  proveedor_id: string           // datos.proveedor_id
  proveedor_nombre: string       // datos.proveedor_nombre
  tipo_gasto: string             // datos.tipoGasto
  categoria: string              // datos.categoria
  descripcion: string            // datos.descripcion
  monto_total: number            // totalSoles (calculado)
  moneda: string                 // datos.pago.moneda
  tipo_cambio: number            // datos.pago.tipoCambio
  justificacion: string          // comentarios
  metodo_pago: string            // datos.pago.metodo
  items: Array<{                 // datos.items
    descripcion: string
    cantidad: number
    precio_unitario: number
    subtotal: number
  }>
}
```

### Egreso Directo (`POST /api/egresos`)
```typescript
{
  idproveedor: string            // datos.proveedor_id
  tipo_documento: string         // datos.documento.tipo
  serie: string                  // datos.documento.serie
  numero: string                 // datos.documento.numero
  fecha: string                  // datos.documento.fechaEmision
  observaciones: string          // datos.descripcion
  moneda: string                 // datos.pago.moneda
  detalles: Array<{              // datos.items
    descripcion: string
    cantidad: number
    precio: number
  }>
  pagos: Array<{                 // opcional
    fecha: string
    monto: number
    moneda: string
    metodo_pago: string
  }>
}
```

## 🎨 Estados de Interfaz

### Loading States
- Carga de proveedores: spinner en select
- Carga de categorías: spinner en select
- Guardando: spinner + texto en botón
- Disabled: botones deshabilitados durante guardado

### Error States
- Alertas para errores de validación
- Alertas para errores de red
- Mensajes contextuales

### Success States
- Ticket de confirmación
- Mensaje de éxito según tipo (solicitud o egreso)
- Navegación a siguiente paso

## 🔧 Funcionalidades Adicionales

### Auto-guardado
- Se guarda en localStorage después de cada cambio
- Se recupera automáticamente al entrar a la página
- Se limpia al completar el proceso

### Validaciones
1. **Paso 1:**
   - Proveedor requerido
   - Tipo de gasto requerido
   - Categoría requerida

2. **Paso 2:**
   - Formato de serie correcto
   - Número solo dígitos
   - Fecha de emisión requerida

3. **Paso 3:**
   - Al menos 1 item
   - Items con descripción, cantidad y precio
   - Totales válidos

4. **Paso 4:**
   - Usuario autenticado
   - Datos completos para envío

### Conversión de Monedas
- Automática según tipo de cambio configurado
- Se muestra equivalente en soles en todos los pasos
- Decisión de aprobación basada en monto en soles

## 🐛 Errores Corregidos

1. ✅ Cambio de `usuario` a `user` en useAuth
2. ✅ Validación de paso indefinido en stepper
3. ✅ Tipo de string | undefined en fecha de emisión
4. ✅ Formato correcto de campos para backend
5. ✅ line-clamp CSS con prefijo estándar

## 📝 Notas Importantes

1. **LocalStorage:** Se usa `egreso_borrador` como key
2. **Límite de aprobación:** S/ 1,000 (configurable en Paso4)
3. **IGV por defecto:** 18% (configurable)
4. **Moneda por defecto:** PEN (soles)
5. **Tipo de cambio:** Se actualiza automáticamente según moneda seleccionada

## 🚀 Próximos Pasos (Opcionales)

- [ ] Agregar upload de documentos adjuntos
- [ ] Implementar validación de presupuesto disponible
- [ ] Agregar notificaciones en tiempo real
- [ ] Implementar firma digital para aprobaciones
- [ ] Historial de modificaciones del borrador

## 🎯 Estado Final

✅ **100% INTEGRADO**

Todos los componentes están conectados al backend y funcionan correctamente. El flujo completo desde la selección de proveedor hasta la creación del egreso/solicitud está operativo.

---
**Fecha de integración:** 24 de octubre de 2025  
**Desarrollador:** Sistema de Gestión HSMAQP
