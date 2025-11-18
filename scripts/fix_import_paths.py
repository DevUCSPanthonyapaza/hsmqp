#!/usr/bin/env python3
"""
Script para corregir paths de imports en archivos del módulo de secretaría
"""

import os
import re
from pathlib import Path

BASE_DIR = "/Users/anthonyjhon/Downloads/Desarrollos/HSMAQP/sistema_hsma/server/api/secretaria"

def calculate_relative_path(file_path):
    """Calcular el path relativo correcto desde el archivo hasta server/utils"""
    # Contar cuántos niveles de profundidad tiene el archivo
    relative_from_api = os.path.relpath(file_path, BASE_DIR)
    depth = relative_from_api.count(os.sep)
    
    # Construir el path relativo
    if depth == 0:
        # Está en la raíz de secretaria: ../utils/database
        return "../utils/database"
    elif depth == 1:
        # Está un nivel abajo: ../../utils/database
        return "../../utils/database"
    elif depth == 2:
        # Está dos niveles abajo: ../../../utils/database
        return "../../../utils/database"
    else:
        return f"{'../' * (depth + 1)}utils/database"

def fix_import_path(file_path):
    """Corregir el path de import en un archivo"""
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            content = f.read()
        
        # Buscar el import incorrecto
        if "import { executeQuery } from '~/server/utils/database'" in content:
            # Calcular el path correcto
            correct_path = calculate_relative_path(file_path)
            
            # Reemplazar
            content = content.replace(
                "import { executeQuery } from '~/server/utils/database'",
                f"import {{ executeQuery }} from '{correct_path}'"
            )
            
            # Guardar
            with open(file_path, 'w', encoding='utf-8') as f:
                f.write(content)
            
            print(f"✅ {os.path.relpath(file_path, BASE_DIR)}: {correct_path}")
            return True
        return False
    except Exception as e:
        print(f"❌ Error en {file_path}: {e}")
        return False

def main():
    print("🔧 Corrigiendo paths de imports...\n")
    
    ts_files = list(Path(BASE_DIR).rglob("*.ts"))
    fixed = 0
    
    for ts_file in ts_files:
        if fix_import_path(str(ts_file)):
            fixed += 1
    
    print(f"\n✨ Completado: {fixed} archivos corregidos")

if __name__ == "__main__":
    main()
