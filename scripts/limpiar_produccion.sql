-- ============================================
-- SCRIPT DE LIMPIEZA PRODUCCIÓN - HSMAQP
-- Elimina datos de transacciones, mantiene tablas maestras
-- ============================================

USE hsmaqp;

-- ============================================
-- LIMPIEZA COMPLETA DE BASE DE DATOS HSMAQP
-- MANTIENE TABLAS MAESTRAS - ELIMINA TRANSACCIONES
-- ============================================

-- Deshabilitar foreign key checks temporalmente
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_SAFE_UPDATES = 0;

-- ============================================
-- 1. ELIMINAR LOGS Y AUDITORÍA (primero)
-- ============================================
TRUNCATE TABLE actividades_log;
TRUNCATE TABLE audit_logs;
TRUNCATE TABLE fiscalizacion_actividades;
TRUNCATE TABLE notificaciones;

-- ============================================
-- 2. ELIMINAR SECRETARÍA (orden inverso por dependencias)
-- ============================================

-- Primero tablas que dependen de otras
DELETE FROM secretaria_documentos_anexos_estados;
DELETE FROM secretaria_documentos_adjuntos;
DELETE FROM secretaria_documentos_anexos;
DELETE FROM secretaria_documentos_aprobaciones;
DELETE FROM secretaria_documentos_campos;
DELETE FROM secretaria_documentos_comentarios;
DELETE FROM secretaria_documentos_firmas;
DELETE FROM secretaria_documentos_notificaciones;
DELETE FROM secretaria_documentos_historial;
DELETE FROM secretaria_documentos_pasos;

-- Tablas específicas
DELETE FROM secretaria_eventos;
DELETE FROM secretaria_ingresos_hermanos;
DELETE FROM secretaria_requerimientos_compra;
DELETE FROM secretaria_estadisticas;

-- Finalmente documentos
DELETE FROM secretaria_documentos;

-- Campos documento (no truncate por FK)
DELETE FROM secretaria_campos_documentos;

-- ============================================
-- 3. ELIMINAR FISCALIZACIÓN
-- ============================================
DELETE FROM fiscalizacion_comentarios_revocaciones;
DELETE FROM fiscalizacion_evidencias;
DELETE FROM fiscalizacion_seguimientos;
DELETE FROM fiscalizacion_historial_sanciones;
DELETE FROM fiscalizacion_sanciones;
DELETE FROM fiscalizacion_revocaciones;
DELETE FROM fiscalizacion_casos;
DELETE FROM fiscalizacion_notificaciones;

-- ============================================
-- 4. ELIMINAR EVENTOS
-- ============================================
DELETE FROM eventos_asistencias;
DELETE FROM eventos_requisitos;
DELETE FROM eventos_solicitudes;
DELETE FROM salones_reservas;
DELETE FROM eventos;

-- ============================================
-- 5. ELIMINAR CONTABILIDAD/INGRESOS
-- ============================================

-- Dependencias de ingreso
DELETE FROM ingreso_detalle_hermano;
DELETE FROM ingreso_detalle;
DELETE FROM hermano_cuota;

-- Egresos
DELETE FROM pago_egreso;
DELETE FROM detalle_egreso;
DELETE FROM egreso_solicitudes_documentos;
DELETE FROM egreso_solicitudes;
DELETE FROM egreso;

-- Ingresos
DELETE FROM ingreso_solicitudes_aprobacion;
DELETE FROM ingreso;

-- ============================================
-- 6. ELIMINAR VENTAS
-- ============================================
DELETE FROM venta_detalle;
DELETE FROM caja_ventapago;
DELETE FROM venta;

-- ============================================
-- 7. ELIMINAR INVENTARIO
-- ============================================
DELETE FROM inventario_movimientos;
DELETE FROM inventario;

-- ============================================
-- 8. ELIMINAR COLEGIADOS (datos transaccionales)
-- ============================================
DELETE FROM colegiado_asignaciones;
DELETE FROM colegiado_documentos;
DELETE FROM colegiado_deportes;
DELETE FROM colegiado_estados;
DELETE FROM colegiado_estudios;
DELETE FROM colegiado_familia;
DELETE FROM colegiado_residencia;
DELETE FROM colegiado_trabajo;
DELETE FROM colegiado_colegiacion;
DELETE FROM colegiado_auth;
DELETE FROM colegiado_data;

-- NOTA: colegiado_estado también es transaccional aunque tenga "estado" en nombre
DELETE FROM colegiado_estado;

-- ============================================
-- 9. ELIMINAR DOCUMENTOS/REQUERIMIENTOS
-- ============================================
DELETE FROM documentos_emitidos;
DELETE FROM documentos_recibidos;
DELETE FROM requerimientos;

-- ============================================
-- 10. HABILITAR RESTRICCIONES Y MODO SEGURO
-- ============================================
SET FOREIGN_KEY_CHECKS = 1;
SET SQL_SAFE_UPDATES = 1;

-- ============================================
-- MENSAJE FINAL
-- ============================================
SELECT 'PRODUCCIÓN LIMPIADA EXITOSAMENTE' AS mensaje;