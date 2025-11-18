// test-endpoints.mjs
// Script de prueba para endpoints API

const BASE_URL = 'http://localhost:3000'

const colors = {
  reset: '\x1b[0m',
  green: '\x1b[32m',
  red: '\x1b[31m',
  yellow: '\x1b[33m',
  cyan: '\x1b[36m'
}

async function testEndpoint(method, path, data = null, description) {
  console.log(`\n${colors.yellow}Probando:${colors.reset} ${description}`)
  console.log(`  Endpoint: ${method} ${BASE_URL}${path}`)
  
  try {
    const options = {
      method,
      headers: {
        'Content-Type': 'application/json'
      }
    }
    
    if (data && (method === 'POST' || method === 'PUT')) {
      options.body = JSON.stringify(data)
    }
    
    const response = await fetch(`${BASE_URL}${path}`, options)
    const result = await response.json()
    
    if (response.ok) {
      console.log(`  ${colors.green}✓ SUCCESS${colors.reset} (HTTP ${response.status})`)
      console.log(`  Success: ${result.success}`)
      if (result.data) {
        console.log(`  Data count: ${Array.isArray(result.data) ? result.data.length : 'object'}`)
      }
      if (result.total !== undefined) {
        console.log(`  Total: ${result.total}`)
      }
      return { success: true, data: result }
    } else {
      console.log(`  ${colors.red}✗ FAILED${colors.reset} (HTTP ${response.status})`)
      console.log(`  Message: ${result.message || 'No message'}`)
      return { success: false, data: result }
    }
  } catch (error) {
    console.log(`  ${colors.red}✗ ERROR${colors.reset}`)
    console.log(`  ${error.message}`)
    return { success: false, error: error.message }
  }
}

async function runTests() {
  console.log(`\n${colors.cyan}========================================`)
  console.log('PRUEBAS DE INTEGRACIÓN - ENDPOINTS API')
  console.log(`========================================${colors.reset}\n`)
  
  let passed = 0
  let failed = 0
  
  // Test 1: Solicitudes de egresos
  console.log(`\n${colors.cyan}===== 1. SOLICITUDES DE EGRESOS =====${colors.reset}`)
  
  let result = await testEndpoint(
    'GET',
    '/api/egresos/solicitudes',
    null,
    'Listar solicitudes de egresos'
  )
  result.success ? passed++ : failed++
  
  result = await testEndpoint(
    'GET',
    '/api/egresos/solicitudes?estado=pendiente',
    null,
    'Filtrar solicitudes pendientes'
  )
  result.success ? passed++ : failed++
  
  // Test 2: Salones
  console.log(`\n${colors.cyan}===== 2. SALONES =====${colors.reset}`)
  
  result = await testEndpoint(
    'GET',
    '/api/eventos/salones',
    null,
    'Listar todos los salones'
  )
  result.success ? passed++ : failed++
  
  result = await testEndpoint(
    'GET',
    '/api/eventos/salones?disponible=true',
    null,
    'Listar salones disponibles'
  )
  result.success ? passed++ : failed++
  
  // Test 3: Inventario
  console.log(`\n${colors.cyan}===== 3. INVENTARIO =====${colors.reset}`)
  
  result = await testEndpoint(
    'GET',
    '/api/inventario/movimientos/pendientes',
    null,
    'Listar movimientos pendientes'
  )
  result.success ? passed++ : failed++
  
  result = await testEndpoint(
    'GET',
    '/api/inventario/movimientos/pendientes?estado=completado',
    null,
    'Listar movimientos completados'
  )
  result.success ? passed++ : failed++
  
  // Test 4: Eventos
  console.log(`\n${colors.cyan}===== 4. EVENTOS =====${colors.reset}`)
  
  result = await testEndpoint(
    'GET',
    '/api/eventos',
    null,
    'Listar eventos'
  )
  result.success ? passed++ : failed++
  
  result = await testEndpoint(
    'GET',
    '/api/eventos?limit=5',
    null,
    'Listar eventos con límite'
  )
  result.success ? passed++ : failed++
  
  // Test 5: Egresos
  console.log(`\n${colors.cyan}===== 5. EGRESOS =====${colors.reset}`)
  
  result = await testEndpoint(
    'GET',
    '/api/egresos',
    null,
    'Listar egresos'
  )
  result.success ? passed++ : failed++
  
  // Resumen
  console.log(`\n${colors.cyan}========================================`)
  console.log('RESUMEN DE PRUEBAS')
  console.log(`========================================${colors.reset}`)
  console.log(`${colors.green}✓ Passed: ${passed}${colors.reset}`)
  console.log(`${colors.red}✗ Failed: ${failed}${colors.reset}`)
  console.log(`Total: ${passed + failed}`)
  
  if (failed === 0) {
    console.log(`\n${colors.green}¡TODAS LAS PRUEBAS PASARON!${colors.reset}\n`)
  } else {
    console.log(`\n${colors.yellow}Algunas pruebas fallaron. Verifica el servidor.${colors.reset}\n`)
  }
}

// Ejecutar pruebas
runTests().catch(console.error)
