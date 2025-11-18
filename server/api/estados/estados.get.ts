import { executeQuery } from '../../utils/database'

export default defineEventHandler(async (event) => {
  try {    
    // 1. Primero probemos la conexión básica
    const testConnection = await executeQuery('SELECT 1 as connection_test')
    
    // 2. Verificar si la tabla existe
    const tableCheck = await executeQuery(`
      SELECT TABLE_NAME 
      FROM information_schema.tables 
      WHERE table_schema = DATABASE() 
      AND table_name = 'estados'
    `)
    
    // 3. Verificar la estructura de la tabla
    const tableStructure = await executeQuery(`
      SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE, COLUMN_DEFAULT
      FROM information_schema.columns 
      WHERE table_schema = DATABASE() 
      AND table_name = 'estados'
      ORDER BY ORDINAL_POSITION
    `)
    
    // 4. Ejecutar tu query original
    const query = "SELECT id, codigo, nombre, tipo FROM estados WHERE activo = 1 ORDER BY orden_display, codigo;"
    const estados = await executeQuery(query)
    
    // 5. También ver todos los registros (sin filtro activo)
    const allEstados = await executeQuery("SELECT * FROM estados ORDER BY id")
    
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