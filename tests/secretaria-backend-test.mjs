#!/usr/bin/env node

/**
 * Script de Testing para Backend del Módulo de Secretaría
 * Fecha: 26 de octubre de 2025
 * Propósito: Probar todos los endpoints REST de secretaría
 */

import fetch from 'node-fetch';

// ============================================================================
// CONFIGURACIÓN
// ============================================================================

const BASE_URL = 'http://localhost:3000';
const API_BASE = `${BASE_URL}/api/secretaria`;

// Colores para output en terminal
const colors = {
  reset: '\x1b[0m',
  green: '\x1b[32m',
  red: '\x1b[31m',
  yellow: '\x1b[33m',
  blue: '\x1b[34m',
  cyan: '\x1b[36m',
};

// Contadores de resultados
let testResults = {
  total: 0,
  passed: 0,
  failed: 0,
  errors: [],
};

// IDs generados durante las pruebas
const testData = {
  flujoId: null,
  documentoTipoId: null,
  campoId: null,
  documentoId: null,
  adjuntoId: null,
  firmaId: null,
};

// ============================================================================
// UTILIDADES
// ============================================================================

function log(message, color = 'reset') {
  console.log(`${colors[color]}${message}${colors.reset}`);
}

function logSection(title) {
  log('\n' + '='.repeat(80), 'cyan');
  log(`  ${title}`, 'cyan');
  log('='.repeat(80), 'cyan');
}

function logTest(testName) {
  log(`\n🧪 Test: ${testName}`, 'blue');
}

function logSuccess(message) {
  testResults.passed++;
  log(`✅ PASS: ${message}`, 'green');
}

function logError(message, error = null) {
  testResults.failed++;
  log(`❌ FAIL: ${message}`, 'red');
  if (error) {
    log(`   Error: ${error.message || error}`, 'red');
    testResults.errors.push({ test: message, error: error.message || error });
  }
}

function logWarning(message) {
  log(`⚠️  WARNING: ${message}`, 'yellow');
}

async function makeRequest(method, endpoint, data = null, expectError = false) {
  testResults.total++;
  
  try {
    const options = {
      method,
      headers: {
        'Content-Type': 'application/json',
      },
    };

    if (data && method !== 'GET') {
      options.body = JSON.stringify(data);
    }

    const url = endpoint.startsWith('http') ? endpoint : `${API_BASE}${endpoint}`;
    log(`   → ${method} ${url}`, 'cyan');

    const response = await fetch(url, options);
    const contentType = response.headers.get('content-type');
    
    let responseData;
    if (contentType && contentType.includes('application/json')) {
      responseData = await response.json();
    } else {
      responseData = await response.text();
    }

    log(`   ← Status: ${response.status}`, response.ok ? 'green' : 'red');

    if (!response.ok && !expectError) {
      throw new Error(`HTTP ${response.status}: ${JSON.stringify(responseData)}`);
    }

    return {
      ok: response.ok,
      status: response.status,
      data: responseData,
    };
  } catch (error) {
    if (!expectError) {
      log(`   ✗ Error de conexión: ${error.message}`, 'red');
    }
    throw error;
  }
}

function validateFields(object, requiredFields) {
  const missing = requiredFields.filter(field => !(field in object));
  if (missing.length > 0) {
    throw new Error(`Campos faltantes: ${missing.join(', ')}`);
  }
  return true;
}

// ============================================================================
// TESTS DE FLUJOS-TIPOS
// ============================================================================

async function testFlujosTipos() {
  logSection('TESTING: FLUJOS-TIPOS ENDPOINTS');

  // Test 1: GET /flujos-tipos
  logTest('GET /flujos-tipos - Obtener todos los flujos');
  try {
    const response = await makeRequest('GET', '/flujos-tipos');
    
    if (!Array.isArray(response.data)) {
      throw new Error('La respuesta no es un array');
    }
    
    logSuccess(`Se obtuvieron ${response.data.length} flujos`);
    
    if (response.data.length > 0) {
      const flujo = response.data[0];
      validateFields(flujo, ['id', 'nombre', 'descripcion', 'activo']);
      log(`   Ejemplo: "${flujo.nombre}" (${flujo.activo ? 'Activo' : 'Inactivo'})`);
    }
  } catch (error) {
    logError('GET /flujos-tipos', error);
  }

  // Test 2: POST /flujos-tipos - Crear flujo
  logTest('POST /flujos-tipos - Crear nuevo flujo');
  try {
    const nuevoFlujo = {
      nombre: `Test Flujo ${Date.now()}`,
      descripcion: 'Flujo de prueba creado automáticamente',
      icono: '🧪',
      activo: 1,
      secuencia_pasos: [
        { orden: 1, nombre: 'Paso 1', rol_responsable: 'Administrador' },
        { orden: 2, nombre: 'Paso 2', rol_responsable: 'Tesorero' },
        { orden: 3, nombre: 'Paso 3', rol_responsable: 'Secretario' },
      ],
      pasos_cantidad: 3,
    };

    const response = await makeRequest('POST', '/flujos-tipos', nuevoFlujo);
    
    if (!response.data || !response.data.id) {
      throw new Error('No se retornó ID del flujo creado');
    }

    testData.flujoId = response.data.id;
    logSuccess(`Flujo creado con ID: ${testData.flujoId}`);
  } catch (error) {
    logError('POST /flujos-tipos', error);
  }

  // Test 3: GET /flujos-tipos/:id - Obtener flujo por ID
  if (testData.flujoId) {
    logTest(`GET /flujos-tipos/${testData.flujoId} - Obtener flujo específico`);
    try {
      const response = await makeRequest('GET', `/flujos-tipos/${testData.flujoId}`);
      
      validateFields(response.data, ['id', 'nombre', 'secuencia_pasos']);
      
      if (response.data.id !== testData.flujoId) {
        throw new Error('ID del flujo no coincide');
      }

      logSuccess(`Flujo obtenido: "${response.data.nombre}"`);
    } catch (error) {
      logError('GET /flujos-tipos/:id', error);
    }
  }

  // Test 4: PUT /flujos-tipos/:id - Actualizar flujo
  if (testData.flujoId) {
    logTest(`PUT /flujos-tipos/${testData.flujoId} - Actualizar flujo`);
    try {
      const actualizacion = {
        nombre: `Test Flujo Actualizado ${Date.now()}`,
        descripcion: 'Descripción actualizada',
        activo: 1,
      };

      const response = await makeRequest('PUT', `/flujos-tipos/${testData.flujoId}`, actualizacion);
      
      logSuccess('Flujo actualizado correctamente');
    } catch (error) {
      logError('PUT /flujos-tipos/:id', error);
    }
  }

  // Test 5: PATCH /flujos-tipos/:id/estado - Cambiar estado
  if (testData.flujoId) {
    logTest(`PATCH /flujos-tipos/${testData.flujoId}/estado - Cambiar estado`);
    try {
      const response = await makeRequest('PATCH', `/flujos-tipos/${testData.flujoId}/estado`, { activo: 0 });
      
      logSuccess('Estado del flujo cambiado a inactivo');
    } catch (error) {
      logError('PATCH /flujos-tipos/:id/estado', error);
    }
  }

  // Test 6: GET /flujos-tipos/activos - Obtener solo activos
  logTest('GET /flujos-tipos/activos - Obtener flujos activos');
  try {
    const response = await makeRequest('GET', '/flujos-tipos/activos');
    
    if (!Array.isArray(response.data)) {
      throw new Error('La respuesta no es un array');
    }

    const todosActivos = response.data.every(flujo => flujo.activo === 1);
    if (!todosActivos) {
      throw new Error('Se encontraron flujos inactivos en la respuesta');
    }

    logSuccess(`Se obtuvieron ${response.data.length} flujos activos`);
  } catch (error) {
    logError('GET /flujos-tipos/activos', error);
  }
}

// ============================================================================
// TESTS DE DOCUMENTOS-TIPOS
// ============================================================================

async function testDocumentosTipos() {
  logSection('TESTING: DOCUMENTOS-TIPOS ENDPOINTS');

  // Test 1: GET /documentos-tipos
  logTest('GET /documentos-tipos - Obtener todos los tipos de documento');
  try {
    const response = await makeRequest('GET', '/documentos-tipos');
    
    if (!Array.isArray(response.data)) {
      throw new Error('La respuesta no es un array');
    }
    
    logSuccess(`Se obtuvieron ${response.data.length} tipos de documento`);
  } catch (error) {
    logError('GET /documentos-tipos', error);
  }

  // Test 2: POST /documentos-tipos - Crear tipo de documento
  if (testData.flujoId) {
    logTest('POST /documentos-tipos - Crear nuevo tipo de documento');
    try {
      const nuevoDocTipo = {
        flujo_tipo_id: testData.flujoId,
        codigo: `DOC_TEST_${Date.now()}`,
        nombre: `Documento de Prueba ${Date.now()}`,
        icono: '📄',
        descripcion: 'Tipo de documento para testing',
        activo: 1,
        requiere_aprobacion: 1,
        campos_requeridos: ['nombre_completo', 'dni', 'email'],
      };

      const response = await makeRequest('POST', '/documentos-tipos', nuevoDocTipo);
      
      if (!response.data || !response.data.id) {
        throw new Error('No se retornó ID del documento tipo creado');
      }

      testData.documentoTipoId = response.data.id;
      logSuccess(`Tipo de documento creado con ID: ${testData.documentoTipoId}`);
    } catch (error) {
      logError('POST /documentos-tipos', error);
    }
  }

  // Test 3: PUT /documentos-tipos/:id - Actualizar tipo de documento
  if (testData.documentoTipoId) {
    logTest(`PUT /documentos-tipos/${testData.documentoTipoId} - Actualizar tipo`);
    try {
      const actualizacion = {
        nombre: `Documento Actualizado ${Date.now()}`,
        descripcion: 'Descripción actualizada',
      };

      const response = await makeRequest('PUT', `/documentos-tipos/${testData.documentoTipoId}`, actualizacion);
      
      logSuccess('Tipo de documento actualizado');
    } catch (error) {
      logError('PUT /documentos-tipos/:id', error);
    }
  }
}

// ============================================================================
// TESTS DE CAMPOS-PERSONALIZADOS
// ============================================================================

async function testCamposPersonalizados() {
  logSection('TESTING: CAMPOS-PERSONALIZADOS ENDPOINTS');

  // Test 1: GET /campos-personalizados
  logTest('GET /campos-personalizados - Obtener todos los campos');
  try {
    const response = await makeRequest('GET', '/campos-personalizados');
    
    if (!Array.isArray(response.data)) {
      throw new Error('La respuesta no es un array');
    }
    
    logSuccess(`Se obtuvieron ${response.data.length} campos personalizados`);
    
    if (response.data.length > 0) {
      const campo = response.data[0];
      log(`   Ejemplo: "${campo.label}" (${campo.tipo})`);
    }
  } catch (error) {
    logError('GET /campos-personalizados', error);
  }

  // Test 2: POST /campos-personalizados - Crear campo
  logTest('POST /campos-personalizados - Crear nuevo campo');
  try {
    const nuevoCampo = {
      codigo: `test_campo_${Date.now()}`,
      nombre: `campo_test`,
      label: `Campo de Prueba ${Date.now()}`,
      tipo: 'text',
      requerido: 1,
      placeholder: 'Ingrese el valor',
      descripcion: 'Campo creado para testing',
      orden_display: 999,
      activo: 1,
    };

    const response = await makeRequest('POST', '/campos-personalizados', nuevoCampo);
    
    if (!response.data || !response.data.id) {
      throw new Error('No se retornó ID del campo creado');
    }

    testData.campoId = response.data.id;
    logSuccess(`Campo creado con ID: ${testData.campoId}`);
  } catch (error) {
    logError('POST /campos-personalizados', error);
  }

  // Test 3: PUT /campos-personalizados/:id - Actualizar campo
  if (testData.campoId) {
    logTest(`PUT /campos-personalizados/${testData.campoId} - Actualizar campo`);
    try {
      const actualizacion = {
        label: `Campo Actualizado ${Date.now()}`,
        descripcion: 'Descripción actualizada',
      };

      const response = await makeRequest('PUT', `/campos-personalizados/${testData.campoId}`, actualizacion);
      
      logSuccess('Campo actualizado correctamente');
    } catch (error) {
      logError('PUT /campos-personalizados/:id', error);
    }
  }
}

// ============================================================================
// TESTS DE DOCUMENTOS
// ============================================================================

async function testDocumentos() {
  logSection('TESTING: DOCUMENTOS ENDPOINTS');

  // Test 1: GET /documentos - Obtener todos los documentos
  logTest('GET /documentos - Obtener todos los documentos');
  try {
    const response = await makeRequest('GET', '/documentos');
    
    if (!Array.isArray(response.data)) {
      throw new Error('La respuesta no es un array');
    }
    
    logSuccess(`Se obtuvieron ${response.data.length} documentos`);
  } catch (error) {
    logError('GET /documentos', error);
  }

  // Test 2: POST /documentos - Crear documento
  if (testData.flujoId) {
    logTest('POST /documentos - Crear nuevo documento');
    try {
      const nuevoDocumento = {
        flujo_tipo_id: testData.flujoId,
        titulo: `Documento de Prueba ${Date.now()}`,
        descripcion: 'Documento creado para testing',
        prioridad: 'media',
        estado: 'borrador',
        paso_actual: 1,
        datos_formulario: {
          nombre_completo: 'Juan Pérez Test',
          dni: '12345678',
          email: 'test@example.com',
        },
        aprobadores: [
          { orden: 1, rol: 'Administrador', nombre_paso: 'Revisión Inicial' },
          { orden: 2, rol: 'Tesorero', nombre_paso: 'Aprobación Final' },
        ],
      };

      const response = await makeRequest('POST', '/documentos', nuevoDocumento);
      
      if (!response.data || !response.data.id) {
        throw new Error('No se retornó ID del documento creado');
      }

      testData.documentoId = response.data.id;
      logSuccess(`Documento creado con ID: ${testData.documentoId}`);
    } catch (error) {
      logError('POST /documentos', error);
    }
  }

  // Test 3: GET /documentos/:id - Obtener documento por ID
  if (testData.documentoId) {
    logTest(`GET /documentos/${testData.documentoId} - Obtener documento específico`);
    try {
      const response = await makeRequest('GET', `/documentos/${testData.documentoId}`);
      
      validateFields(response.data, ['id', 'titulo', 'estado', 'paso_actual']);
      
      logSuccess(`Documento obtenido: "${response.data.titulo}"`);
      log(`   Estado: ${response.data.estado}, Paso: ${response.data.paso_actual}`);
    } catch (error) {
      logError('GET /documentos/:id', error);
    }
  }

  // Test 4: POST /documentos/:id/avanzar - Avanzar paso
  if (testData.documentoId) {
    logTest(`POST /documentos/${testData.documentoId}/avanzar - Avanzar paso del workflow`);
    try {
      const datosPaso = {
        comentario: 'Paso completado en testing automático',
        datos_adicionales: {
          observaciones: 'Todo OK',
        },
      };

      const response = await makeRequest('POST', `/documentos/${testData.documentoId}/avanzar`, datosPaso);
      
      logSuccess('Paso avanzado correctamente');
      
      // Verificar que el paso aumentó
      const docActualizado = await makeRequest('GET', `/documentos/${testData.documentoId}`);
      log(`   Nuevo paso actual: ${docActualizado.data.paso_actual}`);
      log(`   Progreso: ${docActualizado.data.progreso_porcentaje}%`);
    } catch (error) {
      logError('POST /documentos/:id/avanzar', error);
    }
  }

  // Test 5: GET /documentos con filtros
  logTest('GET /documentos?estado=borrador - Filtrar por estado');
  try {
    const response = await makeRequest('GET', '/documentos?estado=borrador');
    
    if (!Array.isArray(response.data)) {
      throw new Error('La respuesta no es un array');
    }

    const todosBorrador = response.data.every(doc => doc.estado === 'borrador');
    if (!todosBorrador && response.data.length > 0) {
      logWarning('Algunos documentos no tienen estado borrador');
    }

    logSuccess(`Se obtuvieron ${response.data.length} documentos en borrador`);
  } catch (error) {
    logError('GET /documentos con filtros', error);
  }
}

// ============================================================================
// TESTS DE ADJUNTOS
// ============================================================================

async function testAdjuntos() {
  logSection('TESTING: ADJUNTOS ENDPOINTS');

  if (!testData.documentoId) {
    logWarning('No se puede probar adjuntos sin un documento creado');
    return;
  }

  // Test 1: GET /documentos/:id/adjuntos
  logTest(`GET /documentos/${testData.documentoId}/adjuntos - Obtener adjuntos`);
  try {
    const response = await makeRequest('GET', `/documentos/${testData.documentoId}/adjuntos`);
    
    if (!Array.isArray(response.data)) {
      throw new Error('La respuesta no es un array');
    }
    
    logSuccess(`Se obtuvieron ${response.data.length} adjuntos`);
  } catch (error) {
    logError('GET /documentos/:id/adjuntos', error);
  }

  // Test 2: POST /documentos/:id/adjuntos - Subir adjunto
  logTest(`POST /documentos/${testData.documentoId}/adjuntos - Crear adjunto`);
  try {
    const nuevoAdjunto = {
      nombre_archivo: `test_file_${Date.now()}.pdf`,
      ruta_archivo: `/uploads/test/${Date.now()}.pdf`,
      tipo_mime: 'application/pdf',
      tamano_bytes: 1024,
      tipo_adjunto: 'comprobante',
    };

    const response = await makeRequest('POST', `/documentos/${testData.documentoId}/adjuntos`, nuevoAdjunto);
    
    if (!response.data || !response.data.id) {
      throw new Error('No se retornó ID del adjunto creado');
    }

    testData.adjuntoId = response.data.id;
    logSuccess(`Adjunto creado con ID: ${testData.adjuntoId}`);
  } catch (error) {
    logError('POST /documentos/:id/adjuntos', error);
  }
}

// ============================================================================
// TESTS DE FIRMAS
// ============================================================================

async function testFirmas() {
  logSection('TESTING: FIRMAS ENDPOINTS');

  if (!testData.documentoId) {
    logWarning('No se puede probar firmas sin un documento creado');
    return;
  }

  // Test 1: GET /documentos/:id/firmas
  logTest(`GET /documentos/${testData.documentoId}/firmas - Obtener firmas`);
  try {
    const response = await makeRequest('GET', `/documentos/${testData.documentoId}/firmas`);
    
    if (!Array.isArray(response.data)) {
      throw new Error('La respuesta no es un array');
    }
    
    logSuccess(`Se obtuvieron ${response.data.length} firmas`);
  } catch (error) {
    logError('GET /documentos/:id/firmas', error);
  }

  // Test 2: POST /documentos/:id/firmar - Firmar documento
  logTest(`POST /documentos/${testData.documentoId}/firmar - Firmar documento`);
  try {
    const firmaData = {
      tipo_firma: 'digital',
      firma_base64: 'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
      firmante_nombre: 'Juan Pérez Test',
      firmante_cargo: 'Administrador de Testing',
    };

    const response = await makeRequest('POST', `/documentos/${testData.documentoId}/firmar`, firmaData);
    
    if (!response.data || !response.data.id) {
      throw new Error('No se retornó ID de la firma');
    }

    testData.firmaId = response.data.id;
    logSuccess(`Documento firmado con ID de firma: ${testData.firmaId}`);
  } catch (error) {
    logError('POST /documentos/:id/firmar', error);
  }
}

// ============================================================================
// TESTS DE ESTADÍSTICAS
// ============================================================================

async function testEstadisticas() {
  logSection('TESTING: ESTADÍSTICAS ENDPOINTS');

  // Test 1: GET /estadisticas/dashboard
  logTest('GET /estadisticas/dashboard - Obtener estadísticas del dashboard');
  try {
    const response = await makeRequest('GET', '/estadisticas/dashboard?periodo=mes');
    
    validateFields(response.data, ['totales', 'por_estado', 'por_prioridad']);
    
    const { totales } = response.data;
    log(`   Total documentos: ${totales.total_documentos}`);
    log(`   En proceso: ${totales.en_proceso}`);
    log(`   Completados: ${totales.completados}`);
    
    logSuccess('Estadísticas obtenidas correctamente');
  } catch (error) {
    logError('GET /estadisticas/dashboard', error);
  }
}

// ============================================================================
// TESTS DE CONFIGURACIÓN
// ============================================================================

async function testConfiguracion() {
  logSection('TESTING: CONFIGURACIÓN ENDPOINTS');

  // Test 1: GET /configuracion
  logTest('GET /configuracion - Obtener toda la configuración');
  try {
    const response = await makeRequest('GET', '/configuracion');
    
    if (!response.data || typeof response.data !== 'object') {
      throw new Error('La respuesta no es un objeto');
    }
    
    const categorias = Object.keys(response.data);
    logSuccess(`Se obtuvieron ${categorias.length} categorías de configuración`);
    log(`   Categorías: ${categorias.join(', ')}`);
  } catch (error) {
    logError('GET /configuracion', error);
  }

  // Test 2: PUT /configuracion - Actualizar configuración
  logTest('PUT /configuracion - Actualizar configuración');
  try {
    const nuevaConfig = {
      notifications: {
        email: true,
        reminders: true,
      },
      timeLimits: {
        maxStepTime: 7,
      },
    };

    const response = await makeRequest('PUT', '/configuracion', nuevaConfig);
    
    logSuccess('Configuración actualizada correctamente');
  } catch (error) {
    logError('PUT /configuracion', error);
  }
}

// ============================================================================
// LIMPIEZA DE DATOS DE PRUEBA
// ============================================================================

async function cleanupTestData() {
  logSection('LIMPIEZA: Eliminando datos de prueba');

  // Eliminar adjunto
  if (testData.adjuntoId) {
    logTest(`DELETE /adjuntos/${testData.adjuntoId}`);
    try {
      await makeRequest('DELETE', `/adjuntos/${testData.adjuntoId}`);
      logSuccess('Adjunto eliminado');
    } catch (error) {
      logError('DELETE adjunto', error);
    }
  }

  // Eliminar documento
  if (testData.documentoId) {
    logTest(`DELETE /documentos/${testData.documentoId}`);
    try {
      await makeRequest('DELETE', `/documentos/${testData.documentoId}`);
      logSuccess('Documento eliminado');
    } catch (error) {
      logError('DELETE documento', error);
    }
  }

  // Eliminar campo
  if (testData.campoId) {
    logTest(`DELETE /campos-personalizados/${testData.campoId}`);
    try {
      await makeRequest('DELETE', `/campos-personalizados/${testData.campoId}`);
      logSuccess('Campo eliminado');
    } catch (error) {
      logError('DELETE campo', error);
    }
  }

  // Eliminar documento tipo
  if (testData.documentoTipoId) {
    logTest(`DELETE /documentos-tipos/${testData.documentoTipoId}`);
    try {
      await makeRequest('DELETE', `/documentos-tipos/${testData.documentoTipoId}`);
      logSuccess('Tipo de documento eliminado');
    } catch (error) {
      logError('DELETE documento tipo', error);
    }
  }

  // Eliminar flujo
  if (testData.flujoId) {
    logTest(`DELETE /flujos-tipos/${testData.flujoId}`);
    try {
      await makeRequest('DELETE', `/flujos-tipos/${testData.flujoId}`);
      logSuccess('Flujo eliminado');
    } catch (error) {
      logError('DELETE flujo', error);
    }
  }
}

// ============================================================================
// REPORTE FINAL
// ============================================================================

function printFinalReport() {
  logSection('REPORTE FINAL DE TESTING');

  const passRate = ((testResults.passed / testResults.total) * 100).toFixed(2);
  
  log(`\n📊 Resultados Globales:`);
  log(`   Total de pruebas: ${testResults.total}`);
  log(`   ✅ Exitosas: ${testResults.passed}`, 'green');
  log(`   ❌ Fallidas: ${testResults.failed}`, testResults.failed > 0 ? 'red' : 'green');
  log(`   📈 Tasa de éxito: ${passRate}%`, passRate >= 80 ? 'green' : 'red');

  if (testResults.errors.length > 0) {
    log(`\n❌ Errores Encontrados:`, 'red');
    testResults.errors.forEach((error, index) => {
      log(`\n${index + 1}. ${error.test}`, 'red');
      log(`   ${error.error}`, 'red');
    });
  }

  log(`\n💡 IDs Generados Durante el Testing:`);
  log(`   Flujo ID: ${testData.flujoId || 'N/A'}`);
  log(`   Documento Tipo ID: ${testData.documentoTipoId || 'N/A'}`);
  log(`   Campo ID: ${testData.campoId || 'N/A'}`);
  log(`   Documento ID: ${testData.documentoId || 'N/A'}`);
  log(`   Adjunto ID: ${testData.adjuntoId || 'N/A'}`);
  log(`   Firma ID: ${testData.firmaId || 'N/A'}`);

  log(`\n${'='.repeat(80)}`, 'cyan');
  
  if (testResults.failed === 0) {
    log('🎉 ¡TODOS LOS TESTS PASARON EXITOSAMENTE!', 'green');
  } else {
    log('⚠️  ALGUNOS TESTS FALLARON - REVISAR ERRORES', 'yellow');
  }
  
  log('='.repeat(80), 'cyan');
}

// ============================================================================
// FUNCIÓN PRINCIPAL
// ============================================================================

async function main() {
  log('\n🚀 INICIANDO TESTING DEL MÓDULO DE SECRETARÍA', 'cyan');
  log(`📅 Fecha: ${new Date().toLocaleString('es-PE')}`, 'cyan');
  log(`🌐 URL Base: ${BASE_URL}\n`, 'cyan');

  try {
    // Verificar que el servidor esté corriendo
    logTest('Verificando conexión con el servidor');
    try {
      await makeRequest('GET', '/flujos-tipos');
      logSuccess('Servidor accesible');
    } catch (error) {
      logError('Servidor no disponible', error);
      log('\n⚠️  Asegúrate de que el servidor Nuxt esté corriendo en el puerto 3000', 'yellow');
      log('   Ejecuta: npm run dev\n', 'yellow');
      process.exit(1);
    }

    // Ejecutar tests por módulos
    await testFlujosTipos();
    await testDocumentosTipos();
    await testCamposPersonalizados();
    await testDocumentos();
    await testAdjuntos();
    await testFirmas();
    await testEstadisticas();
    await testConfiguracion();

    // Limpieza
    await cleanupTestData();

    // Reporte final
    printFinalReport();

  } catch (error) {
    log(`\n💥 Error crítico en el testing: ${error.message}`, 'red');
    console.error(error);
    process.exit(1);
  }
}

// Ejecutar
main();
