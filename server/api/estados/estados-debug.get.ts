import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {
    console.log('🔍 Iniciando debug de estados...')
    
    // 1. Primero probemos la conexión básica
    const testConnection = await executeQuery('SELECT 1 as connection_test')
    console.log('✅ Test conexión:', testConnection)
    
    // 2. Verificar si la tabla existe
    const tableCheck = await executeQuery(`
      SELECT TABLE_NAME 
      FROM information_schema.tables 
      WHERE table_schema = DATABASE() 
      AND table_name = 'estados'
    `)
    console.log('📋 Tabla existe?:', tableCheck)
    
    // 3. Verificar la estructura de la tabla
    const tableStructure = await executeQuery(`
      SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE, COLUMN_DEFAULT
      FROM information_schema.columns 
      WHERE table_schema = DATABASE() 
      AND table_name = 'estados'
      ORDER BY ORDINAL_POSITION
    `)
    console.log('🏗️ Estructura tabla:', tableStructure)
    
    // 4. Ejecutar tu query original
    console.log('🚀 Ejecutando query original...')
    const query = "SELECT id, nombre, tipo FROM estados WHERE activo = 1 ORDER BY orden_display, nombre;"
    const estados = await executeQuery(query)
    console.log('📊 Resultados estados:', estados)
    
    // 5. También ver todos los registros (sin filtro activo)
    const allEstados = await executeQuery("SELECT * FROM estados ORDER BY id")
    console.log('🗂️ Todos los estados:', allEstados)
    
    return {
      success: true,
      debug: {
        connectionTest: testConnection,
        tableExists: tableCheck.length > 0,
        tableStructure: tableStructure,
        queryResults: estados,
        allRecords: allEstados
      },
      data: estados
    }
    
  } catch (err: any) {
    console.error('💥 ERROR en debug:', err)
    
    return {
      success: false,
      error: {
        message: err.message,
        stack: err.stack,
        code: err.code
      },
      data: []
    }
  }
})