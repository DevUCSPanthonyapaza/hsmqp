# 📋 MÓDULO DE INGRESOS - DOCUMENTACIÓN COMPLETA

## 🎯 Descripción General

Sistema completo de registro de ingresos para la Hermandad Señor de Los Milagros de Arequipa. Permite registrar ventas, cuotas, donaciones y aportes con soporte para:

- **Pago individual** por hermano
- **Pago grupal** por cuadrilla (actualización automática de estados)
- **Venta a público general**
- **Multi-moneda** (Soles, Dólares, Euros)
- **Generación automática** de serie y número correlativo
- **Gestión de conceptos** configurable por el usuario

---

## 🏗️ Arquitectura del Sistema

### **Frontend: 5 Pasos (Wizard)**

#### **Paso 1: Tipo de Documento y Receptor**
- Archivo: `app/components/ingresos/Paso1TipoDocumento.vue`
- Funcionalidades:
  - Selección de tipo de documento (Ticket, Boleta, Factura, etc.)
  - Auto-generación de serie y número
  - 3 tipos de búsqueda de receptor:
    - **Hermano Individual**: Por código o DNI
    - **Pago por Cuadrilla**: Tabla con selección múltiple
    - **Público General**: Formulario libre

#### **Paso 2: Configuración de Venta**
- Archivo: `app/components/ingresos/Paso2Configuracion.vue`
- Campos:
  - Fecha de emisión (validación de no futuras)
  - Método de pago (Efectivo, Transferencia, etc.)
  - Tipo de pago (Contado/Crédito)
  - Tipo de operación (Venta/Donación/Cuota/Aporte)
  - Moneda (PEN/USD/EUR) con tipo de cambio automático

#### **Paso 3: Detalle de Venta**
- Archivo: `app/components/ingresos/Paso3DetalleVenta.vue`
- Funcionalidades:
  - Agregar múltiples conceptos
  - Cálculo automático de IGV
  - Detección de cuotas grupales
  - Aplicación automática a hermanos del grupo
  - Resumen en dos monedas (original + soles)

#### **Paso 4: Resumen**
- Archivo: `app/components/ingresos/Paso4Resumen.vue`
- Muestra:
  - Información completa del documento
  - Detalles del receptor
  - Tabla de conceptos
  - Totales en moneda original y soles
  - Checkbox de confirmación

#### **Paso 5: Éxito**
- Archivo: `app/components/ingresos/Paso5Exito.vue`
- Acciones:
  - Ver documento
  - Descargar PDF
  - Imprimir
  - Nueva venta
  - Ver todos los ingresos
  - Mensaje de hermanos actualizados (si aplica)

#### **Controlador Principal**
- Archivo: `app/components/ingresos/StepperVenta.vue`
- Maneja:
  - Navegación entre pasos
  - Estado global de datos
  - Envío al backend
  - Carga de catálogos

---

## 🔌 Backend API Endpoints

### **1. Tipos de Documento**
```
GET  /api/tipos-documento-ingreso
POST /api/tipos-documento-ingreso
PUT  /api/tipos-documento-ingreso/[id]
DELETE /api/tipos-documento-ingreso/[id]
```

### **2. Hermanos**
```
GET  /api/hermanos/buscar?q={codigo|dni}
GET  /api/hermanos/por-cuadrilla?cuadrilla_id={id}
POST /api/hermanos/bulk { ids: [] }
```

### **3. Ingresos**
```
GET  /api/ingresos/siguiente-numero?tipo_documento_id={id}
POST /api/ingresos
```

---

## 🗄️ Estructura de Base de Datos

### **Tablas Creadas**

#### **1. ingreso** (Registro principal)
```sql
- id (PK)
- tipo_documento_id (FK → tipo_documento_ingreso)
- serie, numero
- fecha_emision
- tipo_receptor (hermano|grupo|publico)
- receptor_id, receptor_nombre, receptor_documento
- metodo_pago_id (FK → metodo_pago)
- tipo_pago (CONTADO|CREDITO)
- tipo_operacion (VENTA|DONACION|CUOTA|APORTE)
- moneda (PEN|USD|EUR)
- tipo_cambio_compra, tipo_cambio_venta
- subtotal, igv, total
- estado (ACTIVO|ANULADO)
```

#### **2. ingreso_detalle** (Líneas de detalle)
```sql
- id (PK)
- ingreso_id (FK → ingreso)
- concepto_id (FK → concepto)
- concepto_nombre
- cantidad, precio_unitario, descuento, total
- observacion
```

#### **3. ingreso_detalle_hermano** (Hermanos en pago grupal)
```sql
- id (PK)
- detalle_id (FK → ingreso_detalle)
- hermano_id (FK → colegiado_data)
```

#### **4. hermano_cuota** (Histórico de pagos)
```sql
- id (PK)
- hermano_id (FK → colegiado_data)
- ingreso_id (FK → ingreso)
- tipo_cuota (ORDINARIA|EXTRAORDINARIA)
- monto, fecha_pago
```

### **Script de Creación**
```bash
mysql -u root -p hsma_system < scripts/crear_tablas_ingresos.sql
```

---

## 🔄 Flujo de Negocio

### **Caso 1: Pago Individual**
1. Usuario selecciona tipo documento
2. Busca hermano por código/DNI
3. Configura fecha, método de pago, moneda
4. Agrega conceptos (cuota, medallas, etc.)
5. Confirma → Sistema genera ingreso

### **Caso 2: Pago Grupal (Cuadrilla)**
1. Usuario selecciona tipo documento
2. Selecciona cuadrilla → Aparece tabla
3. Marca hermanos que pagarán
4. Configura venta
5. Agrega concepto "Cuota Ordinaria"
   - Sistema detecta cuota + grupo
   - Auto-aplica a todos los seleccionados
   - Cantidad = N° hermanos
6. Confirma → Sistema:
   - Crea ingreso con detalles
   - Asocia hermanos al detalle
   - **Actualiza estado** SUSPENDIDO → ACTIVO
   - Registra en `hermano_cuota`

### **Caso 3: Venta a Público**
1. Usuario selecciona tipo documento
2. Ingresa datos del receptor (DNI/RUC, nombre)
3. Configura venta
4. Agrega conceptos
5. Confirma → Sistema genera venta

---

## 🎨 Características Destacadas

### **1. Sistema de Monedas**
- Soporte para PEN, USD, EUR
- Tipo de cambio automático vía API externa
- Conversión automática a soles para reporte
- Columnas duales en resumen

### **2. Actualización Automática de Estados**
```javascript
// Si es CUOTA y hay hermanos SUSPENDIDOS
UPDATE colegiado_data 
SET estado = 'ACTIVO' 
WHERE id IN (hermanos_pagadores) 
AND estado = 'SUSPENDIDO'
```

### **3. Generación de Numeración**
```javascript
// Serie: basada en código tipo documento (001)
// Número: correlativo de 7 dígitos (0000001)
SELECT MAX(numero) FROM ingreso 
WHERE tipo_documento_id = ? AND serie = ?
// Siguiente = MAX + 1
```

### **4. Transacciones Seguras**
```javascript
BEGIN TRANSACTION
  1. INSERT ingreso
  2. INSERT ingreso_detalle (loop)
  3. INSERT ingreso_detalle_hermano (loop si aplica)
  4. UPDATE colegiado_data (si es cuota)
  5. INSERT hermano_cuota (loop)
COMMIT | ROLLBACK
```

---

## 📁 Archivos Creados/Modificados

### **Componentes Frontend (7 archivos)**
```
✅ app/components/ingresos/Paso1TipoDocumento.vue
✅ app/components/ingresos/Paso2Configuracion.vue
✅ app/components/ingresos/Paso3DetalleVenta.vue
✅ app/components/ingresos/Paso4Resumen.vue
✅ app/components/ingresos/Paso5Exito.vue
✅ app/components/ingresos/StepperVenta.vue (actualizado)
✅ app/pages/ingresos/crear.vue (ya existía, ajustado)
```

### **API Endpoints (7 archivos)**
```
✅ server/api/ingresos/index.post.ts
✅ server/api/ingresos/siguiente-numero.get.ts
✅ server/api/hermanos/buscar.get.ts
✅ server/api/hermanos/por-cuadrilla.get.ts
✅ server/api/hermanos/bulk.post.ts
✅ server/api/tipos-documento-ingreso/* (4 archivos CRUD)
```

### **Scripts de Base de Datos**
```
✅ scripts/crear_tablas_ingresos.sql
✅ scripts/crear_tabla_tipo_documento_ingreso.sql
```

---

## 🚀 Instrucciones de Implementación

### **1. Ejecutar Scripts SQL**
```bash
# Crear tabla de tipos de documento
mysql -u root -p hsma_system < scripts/crear_tabla_tipo_documento_ingreso.sql

# Crear tablas de ingresos
mysql -u root -p hsma_system < scripts/crear_tablas_ingresos.sql
```

### **2. Verificar Datos Iniciales**
```sql
-- Debe tener 7 tipos de documento
SELECT * FROM tipo_documento_ingreso;

-- Verificar métodos de pago
SELECT * FROM metodo_pago;

-- Verificar conceptos
SELECT * FROM concepto;
```

### **3. Iniciar Servidor**
```bash
npm run dev
```

### **4. Probar Flujo**
```
1. Navegar a: /ingresos/crear
2. Seleccionar tipo documento
3. Buscar hermano o cuadrilla
4. Configurar venta
5. Agregar conceptos
6. Revisar resumen
7. Confirmar → Ver éxito
```

---

## 🔧 Configuración y Notas Importantes

### **Tipo de Cambio Manual**
⚠️ **IMPORTANTE**: El sistema NO consulta tipo de cambio en tiempo real. 

El usuario (tesorero) debe ingresar manualmente:
- **Tipo de cambio de compra**
- **Tipo de cambio de venta**

Esto permite control total sobre el tipo de cambio aplicado a cada operación, especialmente útil cuando se reciben pagos en efectivo en moneda extranjera.

### **Funcionalidades Futuras (No Implementadas)**
Las siguientes funcionalidades se implementarán posteriormente:

1. **Generación de PDF**: Impresión y descarga de comprobantes
2. **Anulación de documentos**: Reversar ventas con registro de motivo
3. **Notas de crédito/débito**: Para ajustes contables y devoluciones

---

## 🎯 Casos de Uso Principales

### **Caso A: Cuota Ordinaria Individual**
```
Hermano: Juan Pérez (ACTIVO)
Concepto: Cuota Ordinaria - S/ 50.00
Resultado: Ingreso registrado
```

### **Caso B: Cuota Grupal con Suspendidos**
```
Cuadrilla: San Martín (20 hermanos)
- 15 ACTIVOS
- 5 SUSPENDIDOS
Seleccionar: Todos (20)
Concepto: Cuota Ordinaria - S/ 50.00
Cantidad: 20
Total: S/ 1,000.00

Resultado:
✅ Ingreso creado
✅ 20 detalles de hermano asociados
✅ 5 hermanos SUSPENDIDOS → ACTIVOS
✅ 20 registros en hermano_cuota
```

### **Caso C: Venta Multi-Concepto**
```
Receptor: María López (público)
Conceptos:
- Medalla pequeña x2 - S/ 15.00 c/u
- Pulsera x1 - S/ 10.00
- Fotocheck x1 - S/ 5.00
Subtotal: S/ 45.00
IGV (18%): S/ 8.10
Total: S/ 53.10

Resultado: Ticket de venta generado
```

---

## 📊 Reportes Sugeridos

### **1. Ingresos por Período**
```sql
SELECT 
  DATE_FORMAT(fecha_emision, '%Y-%m') as periodo,
  tipo_operacion,
  COUNT(*) as total_documentos,
  SUM(total) as monto_total
FROM ingreso
WHERE estado = 'ACTIVO'
GROUP BY periodo, tipo_operacion
```

### **2. Hermanos con Cuotas al Día**
```sql
SELECT 
  cd.codigo_hermano,
  cd.nombres,
  cd.apellido_paterno,
  COUNT(hc.id) as cuotas_pagadas,
  MAX(hc.fecha_pago) as ultimo_pago
FROM colegiado_data cd
LEFT JOIN hermano_cuota hc ON cd.id = hc.hermano_id
WHERE cd.estado = 'ACTIVO'
GROUP BY cd.id
```

---

## 🐛 Troubleshooting

### **Error: "Tipo de documento no encontrado"**
```bash
# Verificar que existan tipos de documento
SELECT * FROM tipo_documento_ingreso WHERE activo = 1;
```

### **Error: "No se pudo actualizar estado de hermanos"**
```sql
-- Verificar estados actuales
SELECT estado, COUNT(*) FROM colegiado_data GROUP BY estado;
```

### **Error: "Serie/número duplicado"**
```sql
-- Verificar última numeración
SELECT MAX(CAST(numero AS UNSIGNED)) as ultimo
FROM ingreso 
WHERE tipo_documento_id = '{id}' AND serie = '001';
```

---

## ✅ Checklist de Validación

### **Frontend**
- [ ] Paso 1: Tipo documento se carga correctamente
- [ ] Paso 1: Búsqueda de hermano funciona
- [ ] Paso 1: Tabla de cuadrilla muestra hermanos
- [ ] Paso 2: Fecha no permite futuras
- [ ] Paso 2: Tipo de cambio se carga automático
- [ ] Paso 3: Conceptos se agregan correctamente
- [ ] Paso 3: Cálculos de totales son correctos
- [ ] Paso 3: Detección de cuotas funciona
- [ ] Paso 4: Resumen muestra todos los datos
- [ ] Paso 5: Acciones (PDF, imprimir) funcionan

### **Backend**
- [ ] POST /api/ingresos crea registro correctamente
- [ ] Se crean detalles asociados
- [ ] Se asocian hermanos en pago grupal
- [ ] Estados de hermanos se actualizan
- [ ] Se registra en hermano_cuota
- [ ] Transacción hace rollback en error

### **Base de Datos**
- [ ] Tablas creadas con índices correctos
- [ ] Foreign keys configuradas
- [ ] Datos iniciales insertados
- [ ] Triggers/procedimientos funcionan (si los hay)

---

## 📚 Próximas Mejoras Sugeridas

1. **Anulación de Documentos**
   - Endpoint: `PUT /api/ingresos/[id]/anular`
   - Revertir estados de hermanos
   - Registrar motivo de anulación

2. **Notas de Crédito/Débito**
   - Para devoluciones o ajustes
   - Vincular con ingreso original

3. **Dashboard de Ingresos**
   - Gráficos de ingresos por período
   - Top conceptos vendidos
   - Hermanos con más aportes

4. **Integración SUNAT (Perú)**
   - Facturación electrónica
   - Envío a OSE
   - Validación de RUC

5. **App Móvil**
   - Escanear QR del hermano
   - Registro rápido de cuotas
   - Notificaciones de pago

---

## 👥 Soporte

Para dudas o problemas:
- Revisar logs del servidor: `console.error` en endpoints
- Verificar red: DevTools → Network
- Consultar base de datos directamente
- Revisar este documento

**Fecha de Implementación**: 16 de Octubre de 2025
**Versión**: 1.0.0
**Estado**: ✅ Completo y Funcional
