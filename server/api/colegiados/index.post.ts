import { v4 as uuidv4 } from 'uuid'
import { hashPassword } from '../../utils/auth'
import { executeQuery, executeQuerySingle, getConnection } from '../../utils/database'
import type { CrearColegiadoRequest, ColegiadoResponse } from '~/shared/types/colegiado'
import { colegiadoSchemas, validateData } from '../../utils/validation'
import { applySanitization } from '../../utils/dataSanitization'
import { logResourceAccess, AuditEventType } from '../../utils/auditLogger'
import { getClientIPAddress } from '../../utils/auth'
import { promises as fs } from 'fs'
import { join } from 'path'

export default defineEventHandler(async (event) => {
  let connection: any = null
  
  try {
    // Manejar tanto FormData como JSON
    const contentType = getHeader(event, 'content-type') || ''
    let body: CrearColegiadoRequest
    
    if (contentType.includes('multipart/form-data')) {
      // Procesar FormData
      const formData = await readMultipartFormData(event)
      body = {} as CrearColegiadoRequest
      
      if (formData) {
        for (const field of formData) {
          const fieldName = field.name
          if (fieldName) {
            if (field.filename) {
              // Es un archivo
              (body as any)[fieldName] = field
            } else {
              // Es un campo de texto
              const value = field.data.toString('utf-8')
              try {
                // Intentar parsear como JSON si es un objeto
                (body as any)[fieldName] = JSON.parse(value)
              } catch {
                // Si no es JSON, usar como string
                (body as any)[fieldName] = value
              }
            }
          }
        }
      }
    } else {
      // Procesar JSON normal
      body = await readBody<CrearColegiadoRequest>(event)
    }
    
    const ipAddress = getClientIPAddress(event)
    const userAgent = getHeader(event, 'user-agent') || 'unknown'

    // Sanitización de datos (solo campos principales)
    const sanitizedData = {
      ...body,
      nombres: applySanitization({ nombres: body.nombres }, { nombres: 'fullName' }).nombres,
      apellidos: applySanitization({ apellidos: body.apellidos }, { apellidos: 'fullName' }).apellidos,
      email: applySanitization({ email: body.email }, { email: 'email' }).email,
      dni: applySanitization({ dni: body.dni }, { dni: 'dni' }).dni,
      ...(body.telefono && { telefono: applySanitization({ telefono: body.telefono }, { telefono: 'phone' }).telefono }),
      ...(body.celular && { celular: applySanitization({ celular: body.celular }, { celular: 'phone' }).celular }),
      ...(body.codigo && { codigo: applySanitization({ codigo: body.codigo }, { codigo: 'plainText' }).codigo })
    }

    // Validación con Zod
    const validation = validateData(colegiadoSchemas.crear, sanitizedData)
    if (!validation.success) {
      await logResourceAccess(
        AuditEventType.COLEGIADO_CREATE,
        'create',
        'colegiados',
        'unknown',
        undefined,
        sanitizedData.email,
        ipAddress,
        userAgent,
        { errors: validation.errors },
        false,
        'Validation failed'
      )
      
      return {
        success: false,
        message: 'Datos de entrada inválidos',
        errors: validation.errors
      } as ColegiadoResponse
    }

    const validatedData = validation.data

    // Generar username automáticamente
    const username = validatedData.nombres.charAt(0).toLowerCase() + validatedData.apellidos.split(' ')[0].toLowerCase()
    
    // Verificar si el email ya existe
    const existingUser = await executeQuerySingle(`
      SELECT id FROM colegiado_auth WHERE email = ?
    `, [validatedData.email])

    if (existingUser) {
      return {
        success: false,
        message: 'El email ya está registrado'
      } as ColegiadoResponse
    }

    // Verificar si el username ya existe
    const existingUsername = await executeQuerySingle(`
      SELECT id FROM colegiado_auth WHERE username = ?
    `, [username])

    if (existingUsername) {
      return {
        success: false,
        message: 'Ya existe un usuario con esas iniciales. Por favor, contacte al administrador.'
      } as ColegiadoResponse
    }

    // Verificar DNI único si se proporciona
    if (validatedData.dni) {
      const existingDni = await executeQuerySingle(`
        SELECT colegiado_id FROM colegiado_data WHERE dni = ?
      `, [validatedData.dni])

      if (existingDni) {
        return {
          success: false,
          message: 'El DNI ya está registrado'
        } as ColegiadoResponse
      }
    }

    // Verificar código único si se proporciona
    if (validatedData.codigo) {
      const existingCodigo = await executeQuerySingle(`
        SELECT colegiado_id FROM colegiado_data WHERE codigo = ?
      `, [validatedData.codigo])

      if (existingCodigo) {
        return {
          success: false,
          message: 'El código ya está registrado'
        } as ColegiadoResponse
      }
    }

    const defaultPassword = validatedData.dni // Usar DNI como contraseña por defecto
    
    const colegiadoId = uuidv4()
    const hashedPassword = await hashPassword(defaultPassword)

    // Obtener rol de usuario por defecto
    const userRole = await executeQuerySingle(`
      SELECT id FROM roles WHERE name = 'user'
    `)

    if (!userRole) {
      return {
        success: false,
        message: 'Error de configuración: rol de usuario no encontrado'
      } as ColegiadoResponse
    }

    // Iniciar transacción
    connection = await getConnection()
    await connection.beginTransaction()

    try {

      
      // Crear registro de autenticación
      await executeQuery(`
        INSERT INTO colegiado_auth (id, email, username, password, active, role_id, email_verified)
        VALUES (?, ?, ?, ?, 1, ?, 0)
      `, [colegiadoId, validatedData.email, username, hashedPassword, userRole.id])

      // Crear datos del colegiado
      const colegiadoDataParams = [
        colegiadoId, validatedData.nombres, validatedData.apellidos, validatedData.dni, validatedData.codigo || null,
        validatedData.sexo || null, validatedData.fecha_nacimiento || null, validatedData.lugar_nacimiento || null,
        validatedData.region_nacimiento || null, validatedData.provincia_nacimiento || null, validatedData.distrito_nacimiento || null,
        validatedData.grupo_sanguineo || null, validatedData.estado_civil || null, validatedData.licencia_conducir || null,
        validatedData.regimen_pension || null, validatedData.telefono || null, validatedData.celular || null
      ]
      
      await executeQuery(`
        INSERT INTO colegiado_data (
          colegiado_id, nombres, apellidos, dni, codigo, sexo, fecha_nacimiento,
          lugar_nacimiento, region_nacimiento, provincia_nacimiento, distrito_nacimiento,
          grupo_sanguineo, estado_civil, licencia_conducir, regimen_pension,
          telefono, celular, data_update, grupo
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 0, 0)
      `, colegiadoDataParams)

      // Crear residencia si se proporciona
      if (body.residencia) {
        await executeQuery(`
          INSERT INTO colegiado_residencia (colegiado_id, direccion, referencia, region, provincia, distrito)
          VALUES (?, ?, ?, ?, ?, ?)
        `, [
          colegiadoId, 
          body.residencia.direccion || null, 
          body.residencia.referencia || null,
          body.residencia.region || null, 
          body.residencia.provincia || null, 
          body.residencia.distrito || null
        ])
      }

      // Crear familia si se proporciona
      if (body.familia && body.familia.length > 0) {
        for (const familiar of body.familia) {
          await executeQuery(`
            INSERT INTO colegiado_familia (colegiado_id, tipo, nombres, apellidos, dni, sexo, grupo_sanguineo, fecha_nacimiento)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?)
          `, [
            colegiadoId, familiar.tipo, familiar.nombres, familiar.apellidos,
            familiar.dni, familiar.sexo, familiar.grupo_sanguineo, familiar.fecha_nacimiento
          ])
        }
      }

      // Crear estudios si se proporciona
      if (body.estudios && body.estudios.length > 0) {
        for (const estudio of body.estudios) {
          await executeQuery(`
            INSERT INTO colegiado_estudios (colegiado_id, tipo, grado_academico, titulo_profesional, mencion, universidad, fecha_expedicion)
            VALUES (?, ?, ?, ?, ?, ?, ?)
          `, [
            colegiadoId, estudio.tipo, estudio.grado_academico, estudio.titulo_profesional,
            estudio.mencion, estudio.universidad, estudio.fecha_expedicion
          ])
        }
      }

      // Crear trabajo si se proporciona
      if (body.trabajo) {
        await executeQuery(`
          INSERT INTO colegiado_trabajo (colegiado_id, centro_trabajo, sector, cargo, direccion, region, provincia, distrito)
          VALUES (?, ?, ?, ?, ?, ?, ?, ?)
        `, [
          colegiadoId, body.trabajo.centro_trabajo, body.trabajo.sector, body.trabajo.cargo,
          body.trabajo.direccion, body.trabajo.region, body.trabajo.provincia, body.trabajo.distrito
        ])
      }

      // Crear deportes si se proporciona
      if (body.deportes && body.deportes.length > 0) {
        for (const deporte of body.deportes) {
          await executeQuery(`
            INSERT INTO colegiado_deportes (colegiado_id, deporte)
            VALUES (?, ?)
          `, [colegiadoId, deporte.deporte])
        }
      }

      // Crear estado inicial (todos los valores en false)
      await executeQuery(`
        INSERT INTO colegiado_estado (
          colegiado_id, fecha_documento, ultima_fecha_pago, codigo, concepto, habilitado, incorrecto, compromiso, vitalicio, fallecido
        ) VALUES (?, CURDATE(), CURDATE(), ?, '1', 0, 0, 0, 0, 0)
      `, [colegiadoId, validatedData.codigo])

      // Crear colegiación si se proporciona
      if (body.colegiacion) {
        await executeQuery(`
          INSERT INTO colegiado_colegiacion (colegiado_id, fecha_colegiacion, codigo_colegiacion, fecha_colegiatura_regional, codigo_colegiatura_regional)
          VALUES (?, ?, ?, ?, ?)
        `, [
          colegiadoId, body.colegiacion.fecha_colegiacion, body.colegiacion.codigo_colegiacion,
          body.colegiacion.fecha_colegiatura_regional, body.colegiacion.codigo_colegiatura_regional
        ])
      }

      // =====================================================
      // MANEJO DE ARCHIVOS: Foto de perfil y documentos
      // =====================================================
      
      // Procesar foto de perfil si existe
      if ((body as any).foto_perfil && typeof (body as any).foto_perfil === 'object' && 'data' in (body as any).foto_perfil) {
        try {
          const fotoFile = (body as any).foto_perfil as any
          const uploadsDir = join(process.cwd(), 'public', 'uploads', 'fotos_perfil')
          
          // Crear directorio si no existe
          await fs.mkdir(uploadsDir, { recursive: true })
          
          // Generar nombre único para el archivo
          const timestamp = Date.now()
          const extension = fotoFile.filename ? fotoFile.filename.split('.').pop() : 'jpg'
          const filename = `${colegiadoId}_${timestamp}.${extension}`
          const filePath = join(uploadsDir, filename)
          
          // Guardar archivo
          await fs.writeFile(filePath, fotoFile.data)
          
          // Actualizar registro con la ruta de la foto
          await executeQuery(`
            UPDATE colegiado_data SET pic_user = ? WHERE colegiado_id = ?
          `, [`/uploads/fotos_perfil/${filename}`, colegiadoId])
          
        } catch (error) {
          console.error('Error al procesar foto de perfil:', error)
          // No fallar el registro por error en foto
        }
      }
      
      // Procesar documentos si existen
      const documentTypes = ['bautizo', 'primera_comunion', 'confirmacion']
      for (const docType of documentTypes) {
        const documento = (body as any)[docType]
        if (documento && typeof documento === 'object' && 'data' in documento) {
          try {
            const docFile = documento as any
            const uploadsDir = join(process.cwd(), 'public', 'uploads', 'documentos')
            
            // Crear directorio si no existe
            await fs.mkdir(uploadsDir, { recursive: true })
            
            // Generar nombre único para el archivo
            const timestamp = Date.now()
            const extension = docFile.filename ? docFile.filename.split('.').pop() : 'pdf'
            const filename = `${colegiadoId}_${docType}_${timestamp}.${extension}`
            const filePath = join(uploadsDir, filename)
            
            // Guardar archivo
            await fs.writeFile(filePath, docFile.data)
            
            // Insertar registro del documento
            await executeQuery(`
              INSERT INTO colegiado_documentos (colegiado_id, tipo_documento, nombre_archivo, ruta_archivo, fecha_subida)
              VALUES (?, ?, ?, ?, NOW())
            `, [colegiadoId, docType, docFile.filename || filename, `/uploads/documentos/${filename}`])
            
          } catch (error) {
            console.error(`Error al procesar documento ${docType}:`, error)
            // No fallar el registro por error en documentos
          }
        }
      }

      // =====================================================
      // NUEVO: Asignar categoría de hermano si se especifica
      // =====================================================
      if (body.categoria_hermano && body.categoria_hermano !== 'aspirante') {
        try {
          // Obtener el ID de la categoría por nombre
          const categoria = await executeQuerySingle(`
            SELECT id, nombre FROM colegiado_categorias WHERE nombre = ? AND activa = 1
          `, [body.categoria_hermano])
          
          if (categoria) {
            // Crear asignación de categoría
            const asignacionId = uuidv4()
            
            // Preparar valores, convirtiendo undefined a null
            let cuadrillaId = null
            let instrumentoId = null
            
            // Validar y obtener cuadrilla si se especifica
            if (body.cuadrilla_hermano) {
              const cuadrilla = await executeQuerySingle(`
                SELECT id FROM colegiado_cuadrillas WHERE id = ? AND activa = 1
              `, [body.cuadrilla_hermano])
              
              if (cuadrilla) {
                cuadrillaId = body.cuadrilla_hermano
              }
            }
            
            // Validar y obtener instrumento si se especifica
            if (body.instrumento_hermano) {
              const instrumento = await executeQuerySingle(`
                SELECT id FROM colegiado_instrumentos WHERE id = ? AND activo = 1
              `, [body.instrumento_hermano])
              
              if (instrumento) {
                instrumentoId = body.instrumento_hermano
              }
            }
            
            const rolEspecifico = body.rol_hermano || null
            
            await executeQuery(`
              INSERT INTO colegiado_asignaciones (
                id, colegiado_id, categoria_id, cuadrilla_id, instrumento_id, 
                rol_especifico, fecha_asignacion, activa, observaciones, asignado_por
              ) VALUES (?, ?, ?, ?, ?, ?, NOW(), 1, 'Asignación automática durante registro', ?)
            `, [
              asignacionId, 
              colegiadoId, 
              categoria.id,
              cuadrillaId,
              instrumentoId,
              rolEspecifico,
              colegiadoId // Auto-asignado
            ])
            
            console.log(`Categoría '${categoria.nombre}' asignada exitosamente al hermano ${colegiadoId}`)
          } else {
            console.warn(`Categoría '${body.categoria_hermano}' no encontrada o inactiva`)
          }
        } catch (categoriaError) {
          console.error('Error al asignar categoría de hermano:', categoriaError)
          // No fallar el registro por esto, pero registrar el error
        }
      } else {
        // Asignar categoría base automáticamente para aspirantes
        try {
          await executeQuery(`CALL AsignarCategoriaBase(?)`, [colegiadoId])
          console.log(`Categoría base 'aspirante' asignada automáticamente al hermano ${colegiadoId}`)
        } catch (categoriaError) {
          console.warn('Error al asignar categoría base automáticamente:', categoriaError)
        }
      }

      await connection.commit()

      // Log successful creation
      await logResourceAccess(
        AuditEventType.COLEGIADO_CREATE,
        'create',
        'colegiados',
        colegiadoId,
        undefined,
        sanitizedData.email,
        ipAddress,
        userAgent,
        { nombres: sanitizedData.nombres, apellidos: sanitizedData.apellidos },
        true,
        'Colegiado created successfully'
      )

      return {
        success: true,
        message: 'Colegiado creado exitosamente'
      } as ColegiadoResponse

    } catch (error) {
      await connection.rollback()
      
      // Log failed creation
      await logResourceAccess(
        AuditEventType.COLEGIADO_CREATE,
        'create',
        'colegiados',
        'unknown',
        undefined,
        sanitizedData?.email || 'unknown',
        ipAddress,
        userAgent,
        { error: (error as Error).message || 'Unknown error' },
        false,
        'Failed to create colegiado'
      )
      
      throw error
    }

  } catch (error) {
    console.error('Error al crear colegiado:', error)
    
    return {
      success: false,
      message: 'Error interno del servidor:' + error
    } as ColegiadoResponse
  } finally {
    if (connection) {
      connection.release() // Liberar la conexión del pool
    }
  }
})