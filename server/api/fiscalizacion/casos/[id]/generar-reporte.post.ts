import { createError, defineEventHandler, readBody, getRouterParam, setResponseHeader } from 'h3'
import { useRuntimeConfig } from '#imports'
import { executeQuery } from '../../../../utils/database'
import puppeteer from 'puppeteer'
import chromium from '@sparticuz/chrome-aws-lambda'

export default defineEventHandler(async (event) => {
  try {
    const casoId = getRouterParam(event, 'id')
    const body = await readBody(event)
    const { formato, fecha_generacion } = body

    if (!casoId) {
      throw createError({
        statusCode: 400,
        statusMessage: 'ID del caso es requerido'
      })
    }

    console.log(`📄 Generando reporte para caso: ${casoId}, formato: ${formato}`)

    // Obtener datos completos del caso
    const caso = await obtenerDatosCaso(casoId)
    
    if (!caso) {
      throw createError({
        statusCode: 404,
        statusMessage: 'Caso no encontrado'
      })
    }

    // Generar el contenido HTML del reporte
    const htmlContent = generarHTMLReporte(caso, fecha_generacion)

    let pdfBuffer: Buffer | null = null
    
    // Si el formato es PDF, generar el archivo
    if (formato === 'pdf') {
      console.log('🔄 Iniciando generación de PDF...')
      pdfBuffer = await generarPDF(htmlContent)
      console.log('✅ PDF generado exitosamente')
    }

    // Registrar en la base de datos que se generó el reporte
    await registrarGeneracionReporte(casoId, formato, fecha_generacion)

    // Si es PDF, devolver el archivo
    if (formato === 'pdf' && pdfBuffer) {
      setResponseHeader(event, 'Content-Type', 'application/pdf')
      setResponseHeader(event, 'Content-Disposition', `attachment; filename="reporte-caso-${casoId}-${Date.now()}.pdf"`)
      setResponseHeader(event, 'Content-Length', pdfBuffer.length.toString())
      
      return pdfBuffer
    }

    // Si es HTML, devolver el contenido
    return {
      success: true,
      data: {
        caso_id: casoId,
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
    
    // Configuración simplificada para puppeteer (no puppeteer-core)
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

// Función para obtener datos completos del caso
async function obtenerDatosCaso(casoId: string) {
  const query = `
    SELECT 
      fc.id,
      fc.titulo,
      fc.descripcion,
      fc.estado,
      fc.gravedad,
      fc.fecha_reporte,
      fc.fecha_hechos,
      fc.lugar_hechos,
      fc.testigos,
      fc.informacion_adicional,
      fc.total_sanciones,
      fc.created_at,
      fc.updated_at,
      
      -- Información del hermano
      hd.colegiado_id as hermano_id,
      CONCAT(hd.nombres, ' ', hd.apellidos) as hermano_nombre,
      hd.dni as hermano_dni,
      hd.telefono as hermano_telefono,
      hd.celular as hermano_celular,
      hd.email as hermano_email,
      hd.direccion as hermano_direccion,
      cc.nombre as hermano_cuadrilla,
      cat.nombre as hermano_categoria,
      he.estado_id as hermano_estado_id,
      est.nombre as hermano_estado,
      
      -- Información del mayordomo
      um.id as mayordomo_id,
      um.name as mayordomo_nombre,
      um.email as mayordomo_email,
      
      -- Información del fiscalizador
      uf.id as fiscalizador_id,
      uf.name as fiscalizador_nombre,
      uf.email as fiscalizador_email,
      
      -- Evidencias
      (
        SELECT JSON_ARRAYAGG(
          JSON_OBJECT(
            'id', fe.id,
            'tipo', fe.tipo,
            'nombre_original', fe.nombre_original,
            'descripcion', fe.descripcion,
            'fecha_subida', fe.fecha_subida,
            'subido_por', usu.name,
            'tamano_bytes', fe.tamano_bytes,
            'estado', fe.estado
          )
        )
        FROM fiscalizacion_evidencias fe
        LEFT JOIN users usu ON fe.subido_por = usu.id
        WHERE fe.caso_id = fc.id AND fe.estado != 'eliminado'
      ) as evidencias,
      
      -- Sanciones
      (
        SELECT JSON_ARRAYAGG(
          JSON_OBJECT(
            'id', fs.id,
            'tipo_sancion', fts.nombre,
            'descripcion', fs.descripcion,
            'fecha_inicio', fs.fecha_inicio,
            'fecha_fin', fs.fecha_fin,
            'duracion_dias', fs.duracion_dias,
            'estado', fs.estado,
            'observaciones', fs.observaciones,
            'aplicada_por', uap.name,
            'fecha_aplicacion', fs.fecha_aplicacion,
            'condiciones_levantamiento', fs.condiciones_levantamiento
          )
        )
        FROM fiscalizacion_sanciones fs
        LEFT JOIN fiscalizacion_tipos_sancion fts ON fs.tipo_sancion_id = fts.id
        LEFT JOIN users uap ON fs.aplicada_por = uap.id
        WHERE fs.caso_id = fc.id
      ) as sanciones,
      
      -- Seguimientos
      (
        SELECT JSON_ARRAYAGG(
          JSON_OBJECT(
            'id', fse.id,
            'accion', fse.accion,
            'descripcion', fse.descripcion,
            'fecha', fse.fecha,
            'usuario_nombre', fse.usuario_nombre,
            'tipo_seguimiento', fse.tipo_seguimiento,
            'created_at', fse.created_at
          )
        )
        FROM fiscalizacion_seguimientos fse
        WHERE fse.caso_id = fc.id
        ORDER BY fse.fecha DESC, fse.created_at DESC
      ) as seguimientos,
      
      -- Notificaciones
      (
        SELECT JSON_ARRAYAGG(
          JSON_OBJECT(
            'id', fn.id,
            'tipo', fn.tipo,
            'titulo', fn.titulo,
            'mensaje', fn.mensaje,
            'prioridad', fn.prioridad,
            'leido', fn.leido,
            'created_at', fn.created_at
          )
        )
        FROM fiscalizacion_notificaciones fn
        WHERE fn.entidad_id = fc.id AND fn.entidad_tipo = 'caso'
        ORDER BY fn.created_at DESC
      ) as notificaciones

    FROM fiscalizacion_casos fc
    
    -- Joins para información del hermano
    LEFT JOIN colegiado_data hd ON fc.hermano_id = hd.colegiado_id
    LEFT JOIN colegiado_asignaciones ca ON hd.colegiado_id = ca.colegiado_id AND ca.activa = 1
    LEFT JOIN colegiado_cuadrillas cc ON ca.cuadrilla_id = cc.id
    LEFT JOIN colegiado_categorias cat ON ca.categoria_id = cat.id
    LEFT JOIN colegiado_estados he ON hd.colegiado_id = he.colegiado_id AND he.fecha_fin_estado IS NULL
    LEFT JOIN estados est ON he.estado_id = est.id
    
    -- Joins para información del mayordomo
    LEFT JOIN users um ON fc.mayordomo_id = um.id
    
    -- Joins para información del fiscalizador
    LEFT JOIN users uf ON fc.fiscalizador_id = uf.id
    
    WHERE fc.id = ?
  `

  const result = await executeQuery(query, [casoId])
  
  if (result.length === 0) {
    return null
  }

  const caso = result[0]
  
  // Parsear JSON strings a objetos
  caso.evidencias = Array.isArray(caso.evidencias) ? caso.evidencias : 
                   (typeof caso.evidencias === 'string' ? JSON.parse(caso.evidencias) : [])
  
  caso.sanciones = Array.isArray(caso.sanciones) ? caso.sanciones : 
                  (typeof caso.sanciones === 'string' ? JSON.parse(caso.sanciones) : [])
  
  caso.seguimientos = Array.isArray(caso.seguimientos) ? caso.seguimientos : 
                     (typeof caso.seguimientos === 'string' ? JSON.parse(caso.seguimientos) : [])
  
  caso.notificaciones = Array.isArray(caso.notificaciones) ? caso.notificaciones : 
                       (typeof caso.notificaciones === 'string' ? JSON.parse(caso.notificaciones) : [])

  return caso
}

// Función para generar el HTML del reporte
function generarHTMLReporte(caso: any, fechaGeneracion: string) {
  const fechaReporte = new Date(fechaGeneracion).toLocaleDateString('es-ES', {
    year: 'numeric',
    month: 'long',
    day: 'numeric'
  })

  // Funciones auxiliares dentro del scope
  function escapeHtml(text: string): string {
    if (!text) return ''
    return text
      .replace(/&/g, '&amp;')
      .replace(/</g, '&lt;')
      .replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;')
      .replace(/'/g, '&#039;')
  }

  function obtenerEtiquetaEstado(estado: string): string {
    const estados: { [key: string]: string } = {
      'investigacion': 'En Investigación',
      'sancionado': 'Sancionado',
      'resuelto': 'Resuelto',
      'archivado': 'Archivado'
    }
    return estados[estado] || estado
  }

  function obtenerEtiquetaEstadoSancion(estado: string): string {
    const estados: { [key: string]: string } = {
      'vigente': 'Vigente',
      'completada': 'Completada',
      'revocada': 'Revocada'
    }
    return estados[estado] || estado
  }

  function formatearFecha(fecha: string): string {
    if (!fecha) return 'No especificada'
    try {
      return new Date(fecha).toLocaleDateString('es-ES', {
        year: 'numeric',
        month: 'long',
        day: 'numeric'
      })
    } catch {
      return 'Fecha inválida'
    }
  }

  function formatearTamañoArchivo(bytes: number): string {
    if (!bytes) return 'Tamaño desconocido'
    const sizes = ['Bytes', 'KB', 'MB', 'GB']
    const i = Math.floor(Math.log(bytes) / Math.log(1024))
    return Math.round(bytes / Math.pow(1024, i) * 100) / 100 + ' ' + sizes[i]
  }

  function calcularDiasTranscurridos(fechaInicio: string): number {
    if (!fechaInicio) return 0
    try {
      const inicio = new Date(fechaInicio)
      const hoy = new Date()
      const diffTime = Math.abs(hoy.getTime() - inicio.getTime())
      return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
    } catch {
      return 0
    }
  }

  // Asegurarse de que los arrays existan
  const evidencias = Array.isArray(caso.evidencias) ? caso.evidencias : []
  const sanciones = Array.isArray(caso.sanciones) ? caso.sanciones : []
  const seguimientos = Array.isArray(caso.seguimientos) ? caso.seguimientos : []

  return `
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reporte de Caso - ${escapeHtml(caso.titulo)}</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
            color: #333;
            background: #fff;
            font-size: 12px;
        }
        
        .container {
            max-width: 210mm;
            margin: 0 auto;
            padding: 15mm;
        }
        
        .header {
            text-align: center;
            border-bottom: 3px solid #dc2626;
            padding-bottom: 15px;
            margin-bottom: 20px;
        }
        
        .logo {
            font-size: 20px;
            font-weight: bold;
            color: #dc2626;
            margin-bottom: 8px;
        }
        
        .title {
            font-size: 22px;
            font-weight: bold;
            color: #1f2937;
            margin-bottom: 8px;
        }
        
        .subtitle {
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 15px;
        }
        
        .section {
            margin-bottom: 20px;
            page-break-inside: avoid;
        }
        
        .section-title {
            font-size: 16px;
            font-weight: bold;
            color: #dc2626;
            margin-bottom: 10px;
            padding-bottom: 3px;
            border-bottom: 1px solid #fecaca;
        }
        
        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 15px;
        }
        
        .info-item {
            margin-bottom: 8px;
        }
        
        .info-label {
            font-weight: 600;
            color: #4b5563;
            margin-bottom: 3px;
            font-size: 11px;
        }
        
        .info-value {
            color: #1f2937;
            font-size: 11px;
        }
        
        .badge {
            display: inline-block;
            padding: 3px 8px;
            border-radius: 12px;
            font-size: 10px;
            font-weight: 600;
            text-transform: uppercase;
        }
        
        .badge-investigacion {
            background-color: #dbeafe;
            color: #1e40af;
        }
        
        .badge-sancionado {
            background-color: #fef3c7;
            color: #92400e;
        }
        
        .badge-resuelto {
            background-color: #d1fae5;
            color: #065f46;
        }
        
        .badge-archivado {
            background-color: #f3f4f6;
            color: #374151;
        }
        
        .badge-leve {
            background-color: #d1fae5;
            color: #065f46;
        }
        
        .badge-media {
            background-color: #fef3c7;
            color: #92400e;
        }
        
        .badge-grave {
            background-color: #fecaca;
            color: #dc2626;
        }
        
        .descripcion {
            background-color: #f8fafc;
            padding: 15px;
            border-radius: 6px;
            border-left: 3px solid #dc2626;
            font-size: 11px;
        }
        
        .evidencia-item {
            padding: 12px;
            border: 1px solid #e5e7eb;
            border-radius: 6px;
            margin-bottom: 8px;
            background-color: #f9fafb;
            font-size: 11px;
        }
        
        .sancion-item {
            padding: 12px;
            border: 1px solid #fef3c7;
            border-radius: 6px;
            margin-bottom: 8px;
            background-color: #fffbeb;
            border-left: 3px solid #f59e0b;
            font-size: 11px;
        }
        
        .seguimiento-item {
            padding: 12px;
            border-left: 2px solid #dc2626;
            margin-bottom: 12px;
            background-color: #fef2f2;
            font-size: 11px;
        }
        
        .timeline {
            position: relative;
            padding-left: 25px;
        }
        
        .timeline::before {
            content: '';
            position: absolute;
            left: 12px;
            top: 0;
            bottom: 0;
            width: 1px;
            background-color: #dc2626;
        }
        
        .timeline-item {
            position: relative;
            margin-bottom: 15px;
        }
        
        .timeline-item::before {
            content: '';
            position: absolute;
            left: -18px;
            top: 4px;
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background-color: #dc2626;
            border: 1px solid #fff;
        }
        
        .footer {
            margin-top: 30px;
            padding-top: 15px;
            border-top: 1px solid #e5e7eb;
            text-align: center;
            color: #6b7280;
            font-size: 10px;
        }
        
        .page-break {
            page-break-before: always;
        }
        
        @media print {
            body {
                font-size: 12px;
            }
            .container {
                padding: 15mm;
            }
            .page-break {
                page-break-before: always;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header -->
        <div class="header">
            <div class="logo">HERMANDAD DEL SEÑOR DE LOS MILAGROS</div>
            <h1 class="title">REPORTE DE CASO DE FISCALIZACIÓN</h1>
            <div class="subtitle">Sistema de Gestión de Fiscalización</div>
            <div style="margin-top: 8px; color: #6b7280; font-size: 11px;">
                Generado el ${fechaReporte}
            </div>
        </div>

        <!-- Información Principal del Caso -->
        <div class="section">
            <h2 class="section-title">📋 Información del Caso</h2>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Título del Caso</div>
                    <div class="info-value">${escapeHtml(caso.titulo)}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Estado</div>
                    <div class="info-value">
                        <span class="badge badge-${caso.estado}">
                            ${obtenerEtiquetaEstado(caso.estado)}
                        </span>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Gravedad</div>
                    <div class="info-value">
                        <span class="badge badge-${caso.gravedad}">
                            ${(caso.gravedad || '').toUpperCase()}
                        </span>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-label">Fecha de Reporte</div>
                    <div class="info-value">${formatearFecha(caso.fecha_reporte)}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Fecha de los Hechos</div>
                    <div class="info-value">${formatearFecha(caso.fecha_hechos)}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Lugar de los Hechos</div>
                    <div class="info-value">${escapeHtml(caso.lugar_hechos || 'No especificado')}</div>
                </div>
            </div>
        </div>

        <!-- Descripción del Caso -->
        <div class="section">
            <h2 class="section-title">📝 Descripción del Caso</h2>
            <div class="descripcion">
                ${escapeHtml(caso.descripcion || '').replace(/\n/g, '<br>')}
            </div>
        </div>

        <!-- Información del Hermano -->
        <div class="section">
            <h2 class="section-title">👤 Hermano Involucrado</h2>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Nombre Completo</div>
                    <div class="info-value">${escapeHtml(caso.hermano_nombre || 'No disponible')}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">DNI</div>
                    <div class="info-value">${escapeHtml(caso.hermano_dni || 'No disponible')}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Cuadrilla</div>
                    <div class="info-value">${escapeHtml(caso.hermano_cuadrilla || 'No asignada')}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Categoría</div>
                    <div class="info-value">${escapeHtml(caso.hermano_categoria || 'No asignada')}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Estado Actual</div>
                    <div class="info-value">${escapeHtml(caso.hermano_estado || 'No especificado')}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Contacto</div>
                    <div class="info-value">
                        ${escapeHtml(caso.hermano_telefono || caso.hermano_celular || 'No disponible')}
                        ${caso.hermano_email ? `<br>${escapeHtml(caso.hermano_email)}` : ''}
                    </div>
                </div>
            </div>
        </div>

        <!-- Información de Reporte -->
        <div class="section">
            <h2 class="section-title">📊 Información del Reporte</h2>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Reportado por (Mayordomo)</div>
                    <div class="info-value">${escapeHtml(caso.mayordomo_nombre || 'No especificado')}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Fiscalizador Asignado</div>
                    <div class="info-value">${escapeHtml(caso.fiscalizador_nombre || 'No asignado')}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Testigos</div>
                    <div class="info-value">${escapeHtml(caso.testigos || 'No especificados')}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Información Adicional</div>
                    <div class="info-value">${escapeHtml(caso.informacion_adicional || 'No hay información adicional')}</div>
                </div>
            </div>
        </div>

        <!-- Evidencias -->
        ${evidencias.length > 0 ? `
        <div class="section">
            <h2 class="section-title">📎 Evidencias Adjuntas</h2>
            ${evidencias.map((evidencia: any) => `
                <div class="evidencia-item">
                    <div style="font-weight: 600; margin-bottom: 3px;">${escapeHtml(evidencia.nombre_original || 'Sin nombre')}</div>
                    <div style="color: #6b7280; font-size: 10px; margin-bottom: 3px;">
                        ${escapeHtml(evidencia.descripcion || 'Sin descripción')}
                    </div>
                    <div style="color: #9ca3af; font-size: 9px;">
                        Subido por: ${escapeHtml(evidencia.subido_por || 'Sistema')} | 
                        ${formatearFecha(evidencia.fecha_subida)} | 
                        ${formatearTamañoArchivo(evidencia.tamano_bytes)}
                    </div>
                </div>
            `).join('')}
        </div>
        ` : '<div class="section"><p style="font-size: 11px;">No hay evidencias adjuntas</p></div>'}

        <!-- Sanciones -->
        ${sanciones.length > 0 ? `
        <div class="section">
            <h2 class="section-title">⚖️ Sanciones Aplicadas</h2>
            ${sanciones.map((sancion: any) => `
                <div class="sancion-item">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 8px;">
                        <div style="flex: 1;">
                            <div style="font-weight: 600; font-size: 13px; margin-bottom: 3px;">
                                ${escapeHtml(sancion.tipo_sancion || 'Sin tipo')}
                            </div>
                            <div style="color: #6b7280; margin-bottom: 8px; font-size: 10px;">
                                ${escapeHtml(sancion.descripcion || 'Sin descripción')}
                            </div>
                        </div>
                        <span class="badge ${sancion.estado === 'vigente' ? 'badge-sancionado' : sancion.estado === 'completada' ? 'badge-resuelto' : 'badge-archivado'}">
                            ${obtenerEtiquetaEstadoSancion(sancion.estado)}
                        </span>
                    </div>
                    
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 10px; font-size: 10px;">
                        <div>
                            <strong>Fecha inicio:</strong> ${formatearFecha(sancion.fecha_inicio)}
                        </div>
                        <div>
                            <strong>Fecha fin:</strong> ${formatearFecha(sancion.fecha_fin)}
                        </div>
                        <div>
                            <strong>Duración:</strong> ${sancion.duracion_dias || 0} días
                        </div>
                        <div>
                            <strong>Aplicada por:</strong> ${escapeHtml(sancion.aplicada_por || 'Sistema')}
                        </div>
                    </div>
                    
                    ${sancion.observaciones ? `
                        <div style="margin-top: 8px; padding: 8px; background: white; border-radius: 3px; font-size: 10px;">
                            <strong>Observaciones:</strong> ${escapeHtml(sancion.observaciones)}
                        </div>
                    ` : ''}
                    
                    ${sancion.condiciones_levantamiento ? `
                        <div style="margin-top: 8px; padding: 8px; background: #f0f9ff; border-radius: 3px; font-size: 10px;">
                            <strong>Condiciones para levantamiento:</strong> ${escapeHtml(sancion.condiciones_levantamiento)}
                        </div>
                    ` : ''}
                </div>
            `).join('')}
        </div>
        ` : '<div class="section"><p style="font-size: 11px;">No hay sanciones aplicadas</p></div>'}

        <!-- Seguimiento del Caso -->
        ${seguimientos.length > 0 ? `
        <div class="section">
            <h2 class="section-title">📝 Seguimiento del Caso</h2>
            <div class="timeline">
                ${seguimientos.map((seguimiento: any) => `
                    <div class="timeline-item">
                        <div style="display: flex; justify-content: space-between; margin-bottom: 3px;">
                            <strong style="flex: 1; font-size: 11px;">${escapeHtml(seguimiento.accion)}</strong>
                            <span style="color: #6b7280; font-size: 10px;">
                                ${formatearFecha(seguimiento.fecha)}
                            </span>
                        </div>
                        <div style="color: #4b5563; margin-bottom: 3px; font-size: 10px;">
                            ${escapeHtml(seguimiento.descripcion || 'Sin descripción')}
                        </div>
                        <div style="color: #9ca3af; font-size: 9px;">
                            Registrado por: ${escapeHtml(seguimiento.usuario_nombre || 'Sistema')}
                        </div>
                    </div>
                `).join('')}
            </div>
        </div>
        ` : '<div class="section"><p style="font-size: 11px;">No hay registros de seguimiento</p></div>'}

        <!-- Resumen Estadístico -->
        <div class="section">
            <h2 class="section-title">📊 Resumen del Caso</h2>
            <div class="info-grid">
                <div class="info-item">
                    <div class="info-label">Total de Evidencias</div>
                    <div class="info-value">${evidencias.length}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Total de Sanciones</div>
                    <div class="info-value">${sanciones.length}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Registros de Seguimiento</div>
                    <div class="info-value">${seguimientos.length}</div>
                </div>
                <div class="info-item">
                    <div class="info-label">Días desde Reporte</div>
                    <div class="info-value">${calcularDiasTranscurridos(caso.fecha_reporte)} días</div>
                </div>
            </div>
        </div>

        <!-- Footer -->
        <div class="footer">
            <div>Reporte generado automáticamente por el Sistema de Fiscalización</div>
            <div>Hermandad del Señor de los Milagros - Todos los derechos reservados</div>
            <div style="margin-top: 8px;">Página 1 de 1</div>
        </div>
    </div>
</body>
</html>
  `
}

// Función para registrar la generación del reporte en la base de datos
async function registrarGeneracionReporte(casoId: string, formato: string, fechaGeneracion: string) {
  const query = `
    INSERT INTO fiscalizacion_actividades (
      id, usuario_id, usuario_nombre, tabla, accion, 
      entidad_tipo, entidad_id, entidad_nombre, descripcion
    ) VALUES (
      UUID(), NULL, 'Sistema', 'fiscalizacion_casos', 'generar_reporte',
      'caso', ?, NULL, ?
    )
  `
  
  const descripcion = `Se generó reporte en formato ${formato.toUpperCase()} del caso ${casoId}`
  
  await executeQuery(query, [casoId, descripcion])
}