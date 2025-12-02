import { createError, defineEventHandler, readBody, getRouterParam, setResponseHeader } from 'h3'
import { useRuntimeConfig } from '#imports'
import { executeQuery } from '../../../../utils/database'
import puppeteer from 'puppeteer'

export default defineEventHandler(async (event) => {
  try {
    const documentoId = getRouterParam(event, 'id')
    const body = await readBody(event)
    const { formato, fecha_generacion } = body

    if (!documentoId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del documento es requerido'
      })
    }

    console.log(`📄 Generando reporte para documento: ${documentoId}, formato: ${formato}`)

    // Obtener datos completos del documento
    const documento = await obtenerDatosDocumento(documentoId)
    
    if (!documento) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Documento no encontrado'
      })
    }

    // Generar el contenido HTML del reporte
    const htmlContent = generarHTMLReporte(documento, fecha_generacion)

    let pdfBuffer: Buffer | null = null
    
    // Si el formato es PDF, generar el archivo
    if (formato === 'pdf') {
      console.log('🔄 Iniciando generación de PDF...')
      pdfBuffer = await generarPDF(htmlContent)
      console.log('✅ PDF generado exitosamente')
    }

    // Registrar en la base de datos que se generó el reporte
    await registrarGeneracionReporte(documentoId, formato, fecha_generacion)

    // Si es PDF, devolver el archivo
    if (formato === 'pdf' && pdfBuffer) {
      setResponseHeader(event, 'Content-Type', 'application/pdf')
      setResponseHeader(event, 'Content-Disposition', `attachment; filename="reporte-documento-${documentoId}-${Date.now()}.pdf"`)
      setResponseHeader(event, 'Content-Length', pdfBuffer.length.toString())
      
      return pdfBuffer
    }

    // Si es HTML, devolver el contenido
    return {
      success: true,
      data: {
        documento_id: documentoId,
        formato,
        fecha_generacion,
        html_content: htmlContent,
        mensaje: 'Reporte generado exitosamente'
      }
    }

  } catch (error: any) {
    console.error('❌ Error generando reporte:', error)
    
    return {
      success: false,
      message: error.message || 'Error interno del servidor'
    }
  }
})

// Función para generar PDF desde HTML
async function generarPDF(htmlContent: string): Promise<Buffer> {
  let browser = null
  
  try {
    console.log('🚀 Iniciando Puppeteer...')
    
    const launchOptions: any = {
      headless: 'new',
      args: [
        '--no-sandbox',
        '--disable-setuid-sandbox',
        '--disable-dev-shm-usage',
        '--disable-gpu',
        '--disable-web-security',
        '--font-render-hinting=none'
      ]
    }

    console.log('📋 Iniciando navegador...')
    browser = await puppeteer.launch(launchOptions)
    console.log('✅ Puppeteer iniciado correctamente')

    const page = await browser.newPage()
    console.log('📄 Nueva página creada')

    // Configurar el contenido HTML
    await page.setContent(htmlContent, {
      waitUntil: 'networkidle0',
      timeout: 30000
    })
    console.log('✅ Contenido HTML establecido')

    // Esperar a que las fuentes y estilos se carguen
    await page.evaluateHandle('document.fonts.ready')
    console.log('✅ Fuentes cargadas')

    // Generar PDF
    const pdfBuffer = await page.pdf({
      format: 'A4',
      printBackground: true,
      margin: {
        top: '20mm',
        right: '15mm',
        bottom: '20mm',
        left: '15mm'
      },
      displayHeaderFooter: false,
      preferCSSPageSize: true,
      timeout: 30000
    })
    console.log(`✅ PDF generado - Tamaño: ${pdfBuffer.length} bytes`)

    return pdfBuffer

  } catch (error: any) {
    console.error('❌ Error generando PDF:', error)
    throw new Error(`No se pudo generar el PDF: ${error.message}`)
  } finally {
    if (browser) {
      await browser.close()
      console.log('🔚 Navegador cerrado')
    }
  }
}

// Función para obtener datos completos del documento
async function obtenerDatosDocumento(documentoId: string) {
  const query = `
    SELECT 
      sd.id,
      sd.folio,
      sd.codigo,
      sd.titulo,
      sd.asunto,
      sd.descripcion,
      sd.estado,
      sd.prioridad,
      sd.progreso_porcentaje,
      sd.fecha_solicitud,
      sd.fecha_vencimiento,
      sd.fecha_completado,
      sd.created_at,
      sd.updated_at,
      sd.solicitante_id,
      sd.solicitante_nombre,
      sd.usuario_asignado_id,
      sd.responsable_actual_nombre,
      sd.created_by,
      
      -- Tipo de documento
      sdt.id as tipo_documento_id,
      sdt.nombre as tipo_documento_nombre,
      sdt.icono as tipo_documento_icono,
      sdt.color as tipo_documento_color,
      sdt.flujo_tipo_id,
      
      -- Flujo del documento
      sft.nombre as flujo_tipo_nombre,
      
      -- Usuario asignado (si existe)
      ua.name as usuario_asignado_nombre,
      ua.email as usuario_asignado_email,
      
      -- Usuario creador
      uc.name as creador_nombre,
      uc.email as creador_email,
      
      -- Solicitante (si es un usuario del sistema)
      us.name as solicitante_usuario_nombre,
      us.email as solicitante_usuario_email,
      
      -- Pasos del documento
      (
        SELECT JSON_ARRAYAGG(
          JSON_OBJECT(
            'id', sdp.id,
            'codigo', sdp.codigo,
            'nombre', sdp.nombre,
            'descripcion', sdp.descripcion,
            'orden', sdp.orden,
            'estado', sdp.estado,
            'responsable', sdp.rol_responsable,
            'dias_estimados', sdp.dias_estimados,
            'requiere_firma', sdp.requiere_firma,
            'permite_delegacion', sdp.permite_delegacion
          )
        )
        FROM secretaria_documentos_pasos sdp
        WHERE sdp.documento_id = sd.id
        ORDER BY sdp.orden
      ) as pasos_documento,
      
      -- Anexos del documento
      (
        SELECT JSON_ARRAYAGG(
          JSON_OBJECT(
            'id', sda.id,
            'anexo_tipo_id', sda.anexo_tipo_id,
            'paso_orden', sda.paso_orden,
            'nombre_archivo', sda.nombre_archivo,
            'nombre_original', sda.nombre_original,
            'ruta_archivo', sda.ruta_archivo,
            'tipo_mime', sda.tipo_mime,
            'tamano_bytes', sda.tamano_bytes,
            'estado_actual', sda.estado_actual,
            'observaciones', sda.observaciones,
            'uploaded_by', sda.uploaded_by,
            'created_at', sda.created_at
          )
        )
        FROM secretaria_documentos_anexos sda
        WHERE sda.documento_id = sd.id
        ORDER BY sda.paso_orden, sda.created_at
      ) as anexos,
      
      -- Comentarios del documento
      (
        SELECT JSON_ARRAYAGG(
          JSON_OBJECT(
            'id', sdc.id,
            'paso_id', sdc.paso_id,
            'usuario_id', sdc.usuario_id,
            'usuario_nombre', sdc.usuario_nombre,
            'texto', sdc.texto,
            'tipo', sdc.tipo,
            'created_at', sdc.created_at
          )
        )
        FROM secretaria_documentos_comentarios sdc
        WHERE sdc.documento_id = sd.id
        ORDER BY sdc.created_at DESC
      ) as comentarios,
      
      -- Historial del documento
      (
        SELECT JSON_ARRAYAGG(
          JSON_OBJECT(
            'id', sdh.id,
            'accion', sdh.accion,
            'accion_tipo', sdh.accion_tipo,
            'paso_numero', sdh.paso_numero,
            'paso_nombre', sdh.paso_nombre,
            'estado_anterior', sdh.estado_anterior,
            'estado_nuevo', sdh.estado_nuevo,
            'usuario_id', sdh.usuario_id,
            'usuario_nombre', sdh.usuario_nombre,
            'comentarios', sdh.comentarios,
            'created_at', sdh.created_at
          )
        )
        FROM secretaria_documentos_historial sdh
        WHERE sdh.documento_id = sd.id
        ORDER BY sdh.created_at DESC
        LIMIT 20
      ) as historial,
      
      -- Firmas del documento
      (
        SELECT JSON_ARRAYAGG(
          JSON_OBJECT(
            'id', sdf.id,
            'paso_numero', sdf.paso_numero,
            'firmante_id', sdf.firmante_id,
            'firmante_nombre', sdf.firmante_nombre,
            'firmante_cargo', sdf.firmante_cargo,
            'fecha_firma', sdf.fecha_firma,
            'comentarios', sdf.comentarios
          )
        )
        FROM secretaria_documentos_firmas sdf
        WHERE sdf.documento_id = sd.id
        ORDER BY sdf.paso_numero, sdf.fecha_firma
      ) as firmas,
      
      -- Aprobaciones del documento
      (
        SELECT JSON_ARRAYAGG(
          JSON_OBJECT(
            'id', sda.id,
            'paso_numero', sda.paso_numero,
            'aprobador_id', sda.aprobador_id,
            'aprobador_nombre', sda.aprobador_nombre,
            'aprobador_cargo', sda.aprobador_cargo,
            'accion', sda.accion,
            'motivo', sda.motivo,
            'recomendaciones', sda.recomendaciones,
            'fecha_accion', sda.fecha_accion
          )
        )
        FROM secretaria_documentos_aprobaciones sda
        WHERE sda.documento_id = sd.id
        ORDER BY sda.paso_numero, sda.fecha_accion
      ) as aprobaciones

    FROM secretaria_documentos sd
    
    LEFT JOIN secretaria_documentos_tipos sdt ON sd.documento_tipo_id = sdt.id
    LEFT JOIN secretaria_flujos_tipos sft ON sdt.flujo_tipo_id = sft.id
    LEFT JOIN users ua ON sd.usuario_asignado_id = ua.id
    LEFT JOIN users uc ON sd.created_by = uc.id
    LEFT JOIN users us ON sd.solicitante_id = us.id
    
    WHERE sd.id = ?
  `

  const result = await executeQuery(query, [documentoId])
  
  if (result.length === 0) {
    return null
  }

  const documento = result[0]
  
  // Parsear JSON strings a objetos
  documento.pasos_documento = parseJSONField(documento.pasos_documento, [])
  documento.anexos = parseJSONField(documento.anexos, [])
  documento.comentarios = parseJSONField(documento.comentarios, [])
  documento.historial = parseJSONField(documento.historial, [])
  documento.firmas = parseJSONField(documento.firmas, [])
  documento.aprobaciones = parseJSONField(documento.aprobaciones, [])
  documento.campos = parseJSONField(documento.campos, {})

  // Estructurar datos relacionados
  documento.tipo_documento = {
    id: documento.tipo_documento_id,
    nombre: documento.tipo_documento_nombre,
    icono: documento.tipo_documento_icono,
    color: documento.tipo_documento_color,
    flujo_tipo_id: documento.flujo_tipo_id
  }

  documento.flujo_tipo = documento.flujo_tipo_nombre ? {
    nombre: documento.flujo_tipo_nombre
  } : null

  documento.usuario_asignado = documento.usuario_asignado_id ? {
    id: documento.usuario_asignado_id,
    nombre: documento.usuario_asignado_nombre,
    email: documento.usuario_asignado_email
  } : null

  documento.creador = documento.created_by ? {
    id: documento.created_by,
    nombre: documento.creador_nombre,
    email: documento.creador_email
  } : null

  documento.solicitante_usuario = documento.solicitante_id ? {
    id: documento.solicitante_id,
    nombre: documento.solicitante_usuario_nombre,
    email: documento.solicitante_usuario_email
  } : null

  // Limpiar campos temporales
  const camposTemporales = [
    'tipo_documento_id', 'tipo_documento_nombre', 'tipo_documento_icono', 'tipo_documento_color',
    'flujo_tipo_id', 'flujo_tipo_nombre',
    'usuario_asignado_nombre', 'usuario_asignado_email',
    'creador_nombre', 'creador_email',
    'solicitante_usuario_nombre', 'solicitante_usuario_email'
  ]
  
  camposTemporales.forEach(campo => delete documento[campo])

  return documento
}

// Función auxiliar para parsear campos JSON
function parseJSONField(field: any, defaultValue: any) {
  if (Array.isArray(field)) return field
  if (typeof field === 'string') {
    try {
      return JSON.parse(field)
    } catch (e) {
      console.warn('Error parsing JSON field:', e)
      return defaultValue
    }
  }
  return defaultValue
}

// Función para generar el HTML del reporte
function generarHTMLReporte(documento: any, fechaGeneracion: string): string {
  const fechaReporte = new Date(fechaGeneracion).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })

  return `
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reporte Documental - ${documento.titulo}</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            line-height: 1.6; 
            color: #333;
            margin: 0;
            padding: 20px;
        }
        .header { 
            text-align: center; 
            border-bottom: 3px solid #8b5cf6; 
            padding-bottom: 20px; 
            margin-bottom: 30px; 
        }
        .section { 
            margin-bottom: 25px; 
        }
        .section-title { 
            font-size: 18px; 
            font-weight: bold; 
            color: #8b5cf6; 
            margin-bottom: 15px; 
            border-bottom: 1px solid #e5e7eb; 
            padding-bottom: 8px; 
        }
        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 15px;
            margin-bottom: 20px;
        }
        .info-item {
            margin-bottom: 10px;
        }
        .info-label {
            font-weight: bold;
            color: #666;
        }
        .table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        .table th, .table td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        .table th {
            background-color: #f8f9fa;
            font-weight: bold;
        }
        .estado-activo { color: #10b981; }
        .estado-pendiente { color: #f59e0b; }
        .estado-completado { color: #3b82f6; }
        .estado-rechazado { color: #ef4444; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>REPORTE DOCUMENTAL</h1>
            <h2>${documento.titulo}</h2>
            <p>Sistema de Gestión Documental - ${fechaReporte}</p>
        </div>

        <div class="section">
            <div class="section-title">Información General del Documento</div>
            <div class="info-grid">
                <div class="info-item">
                    <span class="info-label">Código:</span> ${documento.codigo || 'N/A'}
                </div>
                <div class="info-item">
                    <span class="info-label">Folio:</span> ${documento.folio || 'N/A'}
                </div>
                <div class="info-item">
                    <span class="info-label">Estado:</span> 
                    <span class="estado-${documento.estado}">${documento.estado}</span>
                </div>
                <div class="info-item">
                    <span class="info-label">Prioridad:</span> ${documento.prioridad}
                </div>
                <div class="info-item">
                    <span class="info-label">Progreso:</span> ${documento.progreso_porcentaje}%
                </div>
                <div class="info-item">
                    <span class="info-label">Fecha Solicitud:</span> ${new Date(documento.fecha_solicitud).toLocaleDateString('es-ES')}
                </div>
                <div class="info-item">
                    <span class="info-label">Fecha Vencimiento:</span> ${documento.fecha_vencimiento ? new Date(documento.fecha_vencimiento).toLocaleDateString('es-ES') : 'N/A'}
                </div>
            </div>
        </div>

        <div class="section">
            <div class="section-title">Tipo de Documento</div>
            <div class="info-grid">
                <div class="info-item">
                    <span class="info-label">Tipo:</span> ${documento.tipo_documento?.nombre || 'N/A'}
                </div>
                <div class="info-item">
                    <span class="info-label">Flujo:</span> ${documento.flujo_tipo?.nombre || 'N/A'}
                </div>
            </div>
        </div>

        ${documento.asunto ? `
        <div class="section">
            <div class="section-title">Asunto</div>
            <p>${documento.asunto}</p>
        </div>
        ` : ''}

        ${documento.descripcion ? `
        <div class="section">
            <div class="section-title">Descripción</div>
            <p>${documento.descripcion}</p>
        </div>
        ` : ''}

        ${documento.pasos_documento && documento.pasos_documento.length > 0 ? `
        <div class="section">
            <div class="section-title">Flujo de Trabajo</div>
            <table class="table">
                <thead>
                    <tr>
                        <th>Orden</th>
                        <th>Paso</th>
                        <th>Responsable</th>
                        <th>Estado</th>
                        <th>Días Estimados</th>
                    </tr>
                </thead>
                <tbody>
                    ${documento.pasos_documento.map((paso: any) => `
                    <tr>
                        <td>${paso.orden}</td>
                        <td>${paso.nombre}</td>
                        <td>${paso.responsable}</td>
                        <td class="estado-${paso.estado}">${paso.estado}</td>
                        <td>${paso.dias_estimados}</td>
                    </tr>
                    `).join('')}
                </tbody>
            </table>
        </div>
        ` : ''}

        ${documento.historial && documento.historial.length > 0 ? `
        <div class="section">
            <div class="section-title">Historial de Actividades</div>
            <table class="table">
                <thead>
                    <tr>
                        <th>Fecha</th>
                        <th>Acción</th>
                        <th>Usuario</th>
                        <th>Comentarios</th>
                    </tr>
                </thead>
                <tbody>
                    ${documento.historial.map((item: any) => `
                    <tr>
                        <td>${new Date(item.created_at).toLocaleString('es-ES')}</td>
                        <td>${item.accion}</td>
                        <td>${item.usuario_nombre}</td>
                        <td>${item.comentarios || ''}</td>
                    </tr>
                    `).join('')}
                </tbody>
            </table>
        </div>
        ` : ''}
    </div>
</body>
</html>
  `
}

// Función para registrar la generación del reporte
async function registrarGeneracionReporte(documentoId: string, formato: string, fechaGeneracion: string) {
  const query = `
    INSERT INTO actividades_log (
      id, usuario_id, usuario_nombre, tabla, accion, entidad_tipo, entidad_id, entidad_nombre, descripcion
    ) VALUES (
      UUID(), NULL, 'Sistema', 'secretaria_documentos', 'generar_reporte', 'documento', ?, ?, ?
    )
  `
  
  const entidadNombre = `Documento ${documentoId}`
  const descripcion = `Se generó reporte en formato ${formato.toUpperCase()} del documento ${documentoId}`
  
  await executeQuery(query, [documentoId, entidadNombre, descripcion])
}