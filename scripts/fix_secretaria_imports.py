#!/usr/bin/env python3
"""
Script para reemplazar imports incorrectos en archivos TypeScript del módulo de secretaría
"""

import os
import re
from pathlib import Path

# Directorio base
BASE_DIR = "/Users/anthonyjhon/Downloads/Desarrollos/HSMAQP/sistema_hsma/server/api/secretaria"

# Patrón a buscar y reemplazo
PATTERN_OLD = r"import \{ query \} from '~/server/utils/db'"
REPLACEMENT = "import { executeQuery } from '~/server/utils/database'"

# También necesitamos reemplazar todas las llamadas a query() por executeQuery()
QUERY_CALL_PATTERN = r'\bquery\('
QUERY_CALL_REPLACEMENT = 'executeQuery('

def fix_imports_in_file(file_path):
    """Corregir imports en un archivo TypeScript"""
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            content = f.read()
        
        # Verificar si necesita cambios
        if PATTERN_OLD in content or 'query(' in content:
            # Reemplazar import
            content = re.sub(PATTERN_OLD, REPLACEMENT, content)
            
            # Reemplazar llamadas a query() por executeQuery()
            content = re.sub(QUERY_CALL_PATTERN, QUERY_CALL_REPLACEMENT, content)
            
            # Guardar archivo
            with open(file_path, 'w', encoding='utf-8') as f:
                f.write(content)
            
            print(f"✅ Corregido: {file_path}")
            return True
        else:
            print(f"⏭️  Sin cambios: {file_path}")
            return False
    except Exception as e:
        print(f"❌ Error en {file_path}: {e}")
        return False

def main():
    """Función principal"""
    print("🔧 Iniciando corrección de imports...")
    print(f"📁 Directorio: {BASE_DIR}\n")
    
    # Buscar todos los archivos .ts
    ts_files = list(Path(BASE_DIR).rglob("*.ts"))
    
    if not ts_files:
        print("❌ No se encontraron archivos TypeScript")
        return
    
    print(f"📋 Encontrados {len(ts_files)} archivos TypeScript\n")
    
    # Procesar cada archivo
    fixed_count = 0
    for ts_file in ts_files:
        if fix_imports_in_file(str(ts_file)):
            fixed_count += 1
    
    print(f"\n✨ Proceso completado!")
    print(f"📊 Archivos corregidos: {fixed_count}/{len(ts_files)}")

if __name__ == "__main__":
    main()
