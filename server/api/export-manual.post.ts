import puppeteer from 'puppeteer'
import type { H3Event } from 'h3'

// Función para obtener el HTML del manual
function getManualHTML(): string {
  return `<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manual de Usuario - Sistema Administrativo Web</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@400;700&family=Lato:wght@300;400;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @media print {
            body { margin: 0; padding: 0; background: white; }
            .page { 
                page-break-after: always; 
                margin: 0;
                box-shadow: none;
            }
        }
        
        body { 
            background: #f5f5f5; 
            padding: 20px; 
            font-family: 'Lato', sans-serif; 
            font-size: 12px;
        }
        
        .font-title { font-family: 'Cinzel', serif; }
        .nazareno-bg { background-color: #4b0082; }
        .nazareno-text { color: #4b0082; }
        .dorado-bg { background-color: #d4af37; }
        .dorado-text { color: #d4af37; }
        .dorado-border { border-color: #d4af37; }
        .morado-claro-bg { background-color: #f3edf7; }
        
        .page {
            width: 210mm;
            min-height: 297mm;
            background: white;
            margin: 0 auto 20px auto;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            position: relative;
            overflow: hidden;
            display: flex;
            flex-direction: column;
            padding: 0;
        }

        /* Patrón decorativo */
        .cover-pattern {
            background-image: radial-gradient(#ffffff 1px, transparent 1px);
            background-size: 30px 30px;
            opacity: 0.05;
        }

        /* Encabezado de página interna */
        .page-header {
            height: 50px;
            background: linear-gradient(to right, #4b0082, #5a1a9a);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 25px;
            color: white;
            border-bottom: 2px solid #d4af37;
        }
        
        /* Pie de página */
        .page-footer {
            height: 30px;
            background: #f9f9f9;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 25px;
            font-size: 10px;
            color: #666;
            border-top: 1px solid #eee;
        }
        
        /* Contenido principal */
        .page-content {
            flex: 1;
            padding: 25px;
        }
        
        /* Tablas estilizadas */
        .custom-table { 
            width: 100%; 
            border-collapse: collapse; 
            font-size: 11px;
            margin: 10px 0;
        }
        .custom-table th { 
            background: #4b0082; 
            color: white; 
            padding: 8px 10px; 
            text-align: left; 
            font-weight: 600;
            border-right: 1px solid #5a1a9a;
        }
        .custom-table td { 
            border-bottom: 1px solid #eee; 
            padding: 8px 10px; 
            vertical-align: top; 
        }
        .custom-table tr:nth-child(even) { background: #f9f9f9; }
        .custom-table tr:hover { background: #f0e6f5; }
        
        /* Tarjetas de información */
        .info-card {
            background: white;
            border-radius: 6px;
            border-left: 4px solid #d4af37;
            padding: 15px;
            margin-bottom: 15px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
        }
        
        /* Pasos numerados */
        .step-container {
            counter-reset: step-counter;
            margin: 20px 0;
        }
        .step {
            display: flex;
            margin-bottom: 20px;
            position: relative;
        }
        .step-number {
            flex-shrink: 0;
            width: 28px;
            height: 28px;
            background: #4b0082;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 14px;
            margin-right: 15px;
            position: relative;
            z-index: 2;
        }
        .step-content {
            flex: 1;
            padding-bottom: 15px;
            border-bottom: 1px dashed #ddd;
        }
        .step:last-child .step-content {
            border-bottom: none;
        }
        .step-connector {
            position: absolute;
            left: 14px;
            top: 28px;
            bottom: 0;
            width: 2px;
            background: #ddd;
            z-index: 1;
        }
        .step:last-child .step-connector {
            display: none;
        }
        
        /* Área para imágenes */
        .image-placeholder {
            background: #f8f9fa;
            border: 2px dashed #ddd;
            border-radius: 8px;
            padding: 25px;
            text-align: center;
            margin: 15px 0;
            color: #888;
            font-size: 11px;
        }
        
        /* Barra de progreso para pasos */
        .progress-steps {
            display: flex;
            justify-content: space-between;
            margin: 20px 0;
            position: relative;
        }
        .progress-steps::before {
            content: '';
            position: absolute;
            top: 15px;
            left: 10%;
            right: 10%;
            height: 3px;
            background: #eee;
            z-index: 1;
        }
        .progress-step {
            position: relative;
            z-index: 2;
            text-align: center;
            width: 20%;
        }
        .progress-step-circle {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: #eee;
            color: #999;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 8px;
            font-weight: bold;
            font-size: 14px;
            border: 3px solid white;
        }
        .progress-step.active .progress-step-circle {
            background: #4b0082;
            color: white;
        }
        .progress-step.completed .progress-step-circle {
            background: #d4af37;
            color: white;
        }
        .progress-step-label {
            font-size: 10px;
            color: #666;
        }
        .progress-step.active .progress-step-label {
            color: #4b0082;
            font-weight: bold;
        }
        
        /* Notas importantes */
        .note {
            background: #fff8e1;
            border-left: 4px solid #ffc107;
            padding: 12px 15px;
            margin: 15px 0;
            border-radius: 0 4px 4px 0;
            font-size: 11px;
        }
        
        .warning {
            background: #fff3f3;
            border-left: 4px solid #f44336;
            padding: 12px 15px;
            margin: 15px 0;
            border-radius: 0 4px 4px 0;
            font-size: 11px;
        }
        
        /* Iconos */
        .icon {
            display: inline-block;
            width: 18px;
            height: 18px;
            text-align: center;
            margin-right: 5px;
            color: #4b0082;
        }
        
        /* Títulos de sección */
        .section-title {
            font-family: 'Cinzel', serif;
            color: #4b0082;
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 10px;
            padding-bottom: 5px;
            border-bottom: 2px solid #d4af37;
        }
        
        /* Subtítulos */
        .subsection-title {
            font-family: 'Cinzel', serif;
            color: #5a1a9a;
            font-size: 15px;
            font-weight: bold;
            margin: 15px 0 10px 0;
        }
        
        /* Listas */
        .feature-list {
            list-style: none;
            padding-left: 0;
        }
        .feature-list li {
            padding: 5px 0 5px 25px;
            position: relative;
        }
        .feature-list li:before {
            content: "✓";
            position: absolute;
            left: 0;
            color: #4b0082;
            font-weight: bold;
        }
    </style>
</head>
<body>

<!-- PORTADA -->
<div class="page bg-purple-900 text-white relative">
    <div class="absolute inset-0 cover-pattern"></div>
    <div class="absolute inset-8 border-4 dorado-border rounded-lg"></div>
    
    <div class="relative z-10 flex flex-col h-full p-16 text-center justify-between items-center">
        <div class="mt-10">
            <div class="w-32 h-32 bg-white rounded-full mx-auto flex items-center justify-center nazareno-text font-bold text-lg border-6 dorado-border mb-8 shadow-xl">
                <i class="fas fa-church text-4xl"></i>
            </div>
            <h2 class="font-title text-2xl text-dorado tracking-widest mb-2">HERMANDAD DEL SEÑOR DE LOS MILAGROS</h2>
            <p class="text-sm uppercase tracking-widest opacity-90">AREQUIPA</p>
        </div>

        <div class="flex-1 flex flex-col justify-center">
            <h1 class="font-title text-7xl font-bold leading-tight mb-8">MANUAL DE<br><span class="text-dorado">USUARIO</span></h1>
            <div class="w-48 h-2 dorado-bg mx-auto mb-8"></div>
            <p class="text-2xl font-light tracking-wide mb-4">SISTEMA ADMINISTRATIVO WEB</p>
            <p class="text-lg opacity-90 max-w-xl mx-auto">Gestión integral de la hermandad: Tesorería, Secretaría, Fiscalización y más</p>
        </div>

        <div class="mb-10">
            <p class="text-lg font-bold mb-2">Versión 1.0 | 10 de Diciembre de 2025</p>
            <p class="text-sm opacity-80 mb-1">Desarrollado por <span class="font-bold text-dorado">GOBY Agencia Digital</span></p>
            <p class="text-xs opacity-70">Contacto: +51 947 375 986 | goby.agencia@gmail.com</p>
        </div>
    </div>
</div>

<!-- PÁGINA 2: TABLA DE CONTENIDO -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">CONTENIDO</span>
        <span class="text-xs opacity-70">02</span>
    </div>
    
    <div class="page-content">
        <h2 class="font-title text-2xl nazareno-text font-bold mb-6 text-center">Índice de Contenidos</h2>
        
        <div class="grid grid-cols-2 gap-6">
            <div>
                <h3 class="subsection-title mb-3">1. INTRODUCCIÓN</h3>
                <ul class="space-y-1 text-sm">
                    <li>1.1 Propósito del Sistema</li>
                    <li>1.2 Alcance del Sistema</li>
                    <li>1.3 Público Objetivo</li>
                    <li>1.4 Requisitos Técnicos</li>
                </ul>
                
                <h3 class="subsection-title mt-4 mb-3">2. ACCESO AL SISTEMA</h3>
                <ul class="space-y-1 text-sm">
                    <li>2.1 Gestión y Creación de Usuarios</li>
                    <li>2.2 Página de Inicio</li>
                    <li>2.3 Inicio de Sesión</li>
                    <li>2.4 Recuperación de Contraseña</li>
                </ul>
                
                <h3 class="subsection-title mt-4 mb-3">3. ESTRUCTURA DEL SISTEMA</h3>
                <ul class="space-y-1 text-sm">
                    <li>3.1 Navegación General</li>
                    <li>3.2 Roles y Permisos</li>
                    <li>3.3 Dashboard Principal</li>
                </ul>
                
                <h3 class="subsection-title mt-4 mb-3">4. MÓDULO DE TESORERÍA</h3>
                <ul class="space-y-1 text-sm">
                    <li>4.1 Navegación y Dashboard</li>
                    <li>4.2 Gestión de Ingresos</li>
                    <li>4.3 Gestión de Egresos</li>
                    <li>4.4 Gestión de Solicitudes</li>
                    <li>4.5 Kardex</li>
                    <li>4.6 Gestión de Inventario</li>
                </ul>
            </div>
            
            <div>
                <h3 class="subsection-title mb-3">5. MÓDULO DE SECRETARÍA</h3>
                <ul class="space-y-1 text-sm">
                    <li>5.1 Navegación y Acceso</li>
                    <li>5.2 Submódulo de Hermandad</li>
                    <li>5.3 Submódulo de Secretaría</li>
                    <li>5.4 Submódulo de Asistencia</li>
                </ul>
                
                <h3 class="subsection-title mt-4 mb-3">6. MÓDULO DE FISCALIZACIÓN</h3>
                <ul class="space-y-1 text-sm">
                    <li>6.1 Navegación y Dashboard</li>
                    <li>6.2 Gestión de Casos</li>
                    <li>6.3 Gestión de Sanciones</li>
                    <li>6.4 Auditoría Interna</li>
                </ul>
                
                <h3 class="subsection-title mt-4 mb-3">7. ADMINISTRACIÓN DEL SISTEMA</h3>
                <ul class="space-y-1 text-sm">
                    <li>7.1 Gestión de Usuarios</li>
                    <li>7.2 Configuración del Sistema</li>
                    <li>7.3 Mantenimiento y Seguridad</li>
                </ul>
                
                <h3 class="subsection-title mt-4 mb-3">8. SOPORTE Y ANEXOS</h3>
                <ul class="space-y-1 text-sm">
                    <li>8.1 Contacto de Soporte</li>
                    <li>A. Glosario de Términos</li>
                    <li>B. Preguntas Frecuentes (FAQ)</li>
                    <li>C. Contactos de Emergencia</li>
                </ul>
            </div>
        </div>
        
        <div class="mt-8 p-4 bg-purple-50 rounded-lg border border-purple-100">
            <p class="text-xs text-center text-gray-600">
                <i class="fas fa-info-circle dorado-text mr-1"></i>
                Este manual contiene 28 páginas con instrucciones detalladas paso a paso para cada módulo del sistema.
            </p>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Hermandad del Señor de los Milagros de Arequipa</span>
        <span>Página 2</span>
    </div>
</div>

<!-- PÁGINA 3: INTRODUCCIÓN -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">INTRODUCCIÓN</span>
        <span class="text-xs opacity-70">03</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">1. Introducción</h2>
        
        <div class="info-card">
            <h3 class="subsection-title"><i class="fas fa-bullseye icon"></i> 1.1 Propósito del Sistema</h3>
            <p class="text-sm text-justify mb-3">
                El Sistema Administrativo Web de la Hermandad del Señor de los Milagros de Arequipa ha sido diseñado para centralizar, agilizar y asegurar la gestión de la información institucional. Su propósito principal es facilitar las labores administrativas de la Mayordomía, Fiscalía, Secretaría y Tesorería, garantizando la transparencia en el manejo de recursos y la eficiencia en la gestión de hermanos, cuotas y eventos.
            </p>
        </div>
        
        <div class="info-card">
            <h3 class="subsection-title"><i class="fas fa-expand-arrows-alt icon"></i> 1.2 Alcance del Sistema</h3>
            <p class="text-sm mb-3">El sistema abarca la gestión integral de:</p>
            
            <div class="grid grid-cols-2 gap-3">
                <div class="bg-gray-50 p-3 rounded">
                    <p class="font-bold text-xs nazareno-text mb-1"><i class="fas fa-money-bill-wave mr-1"></i> Recursos Financieros</p>
                    <p class="text-xs">Control detallado de ingresos (ofrendas, donaciones) y egresos.</p>
                </div>
                
                <div class="bg-gray-50 p-3 rounded">
                    <p class="font-bold text-xs nazareno-text mb-1"><i class="fas fa-users mr-1"></i> Talento Humano</p>
                    <p class="text-xs">Administración del padrón de hermanos, postulantes y cuadrillas.</p>
                </div>
                
                <div class="bg-gray-50 p-3 rounded">
                    <p class="font-bold text-xs nazareno-text mb-1"><i class="fas fa-file-alt mr-1"></i> Gestión Documental</p>
                    <p class="text-xs">Flujo de aprobación de documentos, firmas digitales y archivo.</p>
                </div>
                
                <div class="bg-gray-50 p-3 rounded">
                    <p class="font-bold text-xs nazareno-text mb-1"><i class="fas fa-boxes mr-1"></i> Logística</p>
                    <p class="text-xs">Control de inventarios y activos de la Hermandad.</p>
                </div>
                
                <div class="bg-gray-50 p-3 rounded">
                    <p class="font-bold text-xs nazareno-text mb-1"><i class="fas fa-calendar-alt mr-1"></i> Eventos y Asistencia</p>
                    <p class="text-xs">Planificación de actividades, control de asistencia mediante códigos QR.</p>
                </div>
                
                <div class="bg-gray-50 p-3 rounded">
                    <p class="font-bold text-xs nazareno-text mb-1"><i class="fas fa-search mr-1"></i> Fiscalización</p>
                    <p class="text-xs">Herramientas de auditoría interna, registro de incidencias y control de sanciones.</p>
                </div>
            </div>
        </div>
        
        <div class="grid grid-cols-2 gap-6 mt-4">
            <div class="info-card">
                <h3 class="subsection-title"><i class="fas fa-user-friends icon"></i> 1.3 Público Objetivo</h3>
                <ul class="feature-list mt-2">
                    <li>Mayordomo General</li>
                    <li>Secretaria(o)</li>
                    <li>Tesorero(a)</li>
                    <li>Fiscalizadores</li>
                    <li>Personal de apoyo administrativo</li>
                </ul>
            </div>
            
            <div class="info-card">
                <h3 class="subsection-title"><i class="fas fa-laptop icon"></i> 1.4 Requisitos Técnicos</h3>
                <ul class="feature-list mt-2">
                    <li><strong>Dispositivo:</strong> Computadora, laptop o tablet</li>
                    <li><strong>Navegador:</strong> Chrome, Firefox, Safari o Edge (actualizados)</li>
                    <li><strong>Conexión:</strong> Internet estable, preferiblemente banda ancha</li>
                    <li><strong>Software:</strong> Lector de PDF para reportes</li>
                </ul>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Manual de Usuario - Sistema Administrativo Web</span>
        <span>Página 3</span>
    </div>
</div>

<!-- PÁGINA 4: ACCESO AL SISTEMA -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">ACCESO AL SISTEMA</span>
        <span class="text-xs opacity-70">04</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">2. Acceso al Sistema</h2>
        
        <div class="info-card">
            <h3 class="subsection-title"><i class="fas fa-user-plus icon"></i> 2.1 Gestión y Creación de Usuarios</h3>
            <p class="text-sm mb-3">El acceso al sistema está restringido y su gestión inicial es responsabilidad exclusiva del <strong>Superadministrador</strong>.</p>
            
            <div class="progress-steps">
                <div class="progress-step completed">
                    <div class="progress-step-circle">1</div>
                    <div class="progress-step-label">Ingreso Admin</div>
                </div>
                <div class="progress-step completed">
                    <div class="progress-step-circle">2</div>
                    <div class="progress-step-label">Módulo Usuarios</div>
                </div>
                <div class="progress-step active">
                    <div class="progress-step-circle">3</div>
                    <div class="progress-step-label">Registro Datos</div>
                </div>
                <div class="progress-step">
                    <div class="progress-step-circle">4</div>
                    <div class="progress-step-label">Entrega Credenciales</div>
                </div>
            </div>
            
            <div class="step-container">
                <div class="step">
                    <div class="step-number">1</div>
                    <div class="step-content">
                        <h4 class="font-bold text-sm nazareno-text mb-1">Ingreso del Administrador</h4>
                        <p class="text-sm">El Superadministrador accede al sistema con sus credenciales maestras.</p>
                    </div>
                    <div class="step-connector"></div>
                </div>
                
                <div class="step">
                    <div class="step-number">2</div>
                    <div class="step-content">
                        <h4 class="font-bold text-sm nazareno-text mb-1">Acceso al Módulo</h4>
                        <p class="text-sm">Se dirige a la sección de "Gestión de Usuarios" en el panel de administración.</p>
                    </div>
                    <div class="step-connector"></div>
                </div>
                
                <div class="step">
                    <div class="step-number">3</div>
                    <div class="step-content">
                        <h4 class="font-bold text-sm nazareno-text mb-1">Registro de Nuevo Usuario</h4>
                        <p class="text-sm">Selecciona "Crear Nuevo Usuario" e ingresa la información del personal (Nombres, Apellidos, Correo Institucional, DNI) y asigna el rol correspondiente.</p>
                    </div>
                    <div class="step-connector"></div>
                </div>
                
                <div class="step">
                    <div class="step-number">4</div>
                    <div class="step-content">
                        <h4 class="font-bold text-sm nazareno-text mb-1">Entrega de Credenciales</h4>
                        <p class="text-sm">Una vez creado el usuario, el sistema genera una contraseña temporal. El Superadministrador entrega estas credenciales al nuevo usuario de manera segura y personal.</p>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="grid grid-cols-2 gap-6 mt-6">
            <div>
                <div class="info-card">
                    <h3 class="subsection-title"><i class="fas fa-sign-in-alt icon"></i> 2.3 Inicio de Sesión</h3>
                    <p class="text-sm mb-3">Una vez que el usuario cuenta con sus credenciales:</p>
                    <ol class="list-decimal ml-4 text-sm space-y-1">
                        <li>Ingrese su Correo Electrónico registrado</li>
                        <li>Ingrese su Contraseña</li>
                        <li>Haga clic en el botón "Ingresar"</li>
                        <li>Será redirigido al Dashboard principal de su rol</li>
                    </ol>
                    
                    <div class="image-placeholder mt-3">
                        <i class="fas fa-sign-in-alt text-3xl mb-2 text-gray-400"></i>
                        <p>[CAPTURA DE PANTALLA: PANTALLA DE LOGIN]</p>
                        <p class="text-xs mt-1">Formulario de acceso con campos para email y contraseña</p>
                    </div>
                </div>
            </div>
            
            <div>
                <div class="info-card">
                    <h3 class="subsection-title"><i class="fas fa-key icon"></i> 2.4 Recuperación de Contraseña</h3>
                    <p class="text-sm mb-3">En caso de olvidar la contraseña personal:</p>
                    <ol class="list-decimal ml-4 text-sm space-y-1">
                        <li>Haga clic en "¿Olvidaste tu contraseña?" en la pantalla de inicio</li>
                        <li>Ingrese su correo electrónico registrado</li>
                        <li>El sistema enviará un enlace de restauración</li>
                        <li>Siga las instrucciones del correo para establecer una nueva clave segura</li>
                    </ol>
                </div>
                
                <div class="note mt-4">
                    <p><strong>Nota:</strong> Para emergencias técnicas, contacte a GOBY Agencia Digital al +51 947 375 986.</p>
                </div>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Hermandad del Señor de los Milagros de Arequipa</span>
        <span>Página 4</span>
    </div>
</div>

<!-- PÁGINA 5: ESTRUCTURA DEL SISTEMA -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">ESTRUCTURA DEL SISTEMA</span>
        <span class="text-xs opacity-70">05</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">3. Estructura del Sistema</h2>
        
        <div class="info-card">
            <h3 class="subsection-title"><i class="fas fa-bars icon"></i> 3.1 Navegación General (Sidebar Dinámico)</h3>
            <p class="text-sm mb-3">
                La navegación principal se realiza a través de una barra lateral izquierda (Sidebar) de color morado institucional. Esta barra es dinámica e inteligente, lo que significa que las opciones visibles cambian automáticamente dependiendo del rol asignado al usuario que ha iniciado sesión.
            </p>
            
            <div class="image-placeholder">
                <i class="fas fa-columns text-3xl mb-2 text-gray-400"></i>
                <p>[CAPTURA DE PANTALLA: SIDEBAR DE NAVEGACIÓN]</p>
                <p class="text-xs mt-1">Barra lateral con iconos y menús según el rol del usuario</p>
            </div>
        </div>
        
        <div class="info-card mt-4">
            <h3 class="subsection-title"><i class="fas fa-user-tag icon"></i> 3.2 Roles y Permisos de Acceso</h3>
            <p class="text-sm mb-3">A continuación, se detalla el acceso a módulos según el perfil de usuario:</p>
            
            <table class="custom-table">
                <thead>
                    <tr>
                        <th>Rol de Usuario</th>
                        <th>Acceso a Módulos</th>
                        <th>Funciones Específicas</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td class="font-bold">Mayordomo</td>
                        <td>Acceso Total a Módulos Operativos</td>
                        <td>Visión global, aprobación final de documentos y gastos, monitoreo de KPIs</td>
                    </tr>
                    <tr>
                        <td class="font-bold">Tesorero</td>
                        <td>Módulo de Tesorería, Gestión de Inventarios</td>
                        <td>Registro de ingresos, gestión de egresos, control de activos, reportes financieros</td>
                    </tr>
                    <tr>
                        <td class="font-bold">Secretaria</td>
                        <td>Gestión Documentaria, Eventos, Padrón</td>
                        <td>Emisión de documentos, actualización de fichas, control de asistencia, calendario</td>
                    </tr>
                    <tr>
                        <td class="font-bold">Fiscalizador</td>
                        <td>Gestión Fiscalizadora</td>
                        <td>Registro de incidencias y sanciones, visualización de reportes (solo lectura)</td>
                    </tr>
                    <tr>
                        <td class="font-bold">Superadministrador</td>
                        <td>Acceso Total + Configuración Avanzada</td>
                        <td>Gestión de usuarios, mantenimiento, configuración global del sistema</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Manual de Usuario - Sistema Administrativo Web</span>
        <span>Página 5</span>
    </div>
</div>

<!-- PÁGINA 6: DASHBOARD PRINCIPAL -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">DASHBOARD PRINCIPAL</span>
        <span class="text-xs opacity-70">06</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">3.3 Dashboard Principal</h2>
        
        <p class="text-sm mb-4">
            Al ingresar, el usuario verá el Dashboard, un panel de control personalizado que resume la información más relevante para su trabajo diario según su tipo de Rol.
        </p>
        
        <div class="image-placeholder h-48">
            <i class="fas fa-tachometer-alt text-4xl mb-3 text-gray-400"></i>
            <p>[CAPTURA DE PANTALLA: DASHBOARD PRINCIPAL]</p>
            <p class="text-xs mt-1">Panel de control con widgets, gráficos y métricas según el rol del usuario</p>
        </div>
        
        <div class="grid grid-cols-2 gap-4 mt-6">
            <div class="info-card">
                <h4 class="font-bold nazareno-text mb-2"><i class="fas fa-bell dorado-text mr-2"></i> Alertas Inteligentes</h4>
                <p class="text-xs">Notificaciones sobre documentos pendientes de firma o aprobación urgente.</p>
            </div>
            
            <div class="info-card">
                <h4 class="font-bold nazareno-text mb-2"><i class="fas fa-chart-line dorado-text mr-2"></i> Resumen Financiero</h4>
                <p class="text-xs">Gráficos de ingresos vs. egresos (visible para Tesorería y Mayordomía).</p>
            </div>
            
            <div class="info-card">
                <h4 class="font-bold nazareno-text mb-2"><i class="fas fa-calendar-alt dorado-text mr-2"></i> Agenda Institucional</h4>
                <p class="text-xs">Calendario de próximos eventos, reuniones y cumpleaños de hermanos.</p>
            </div>
            
            <div class="info-card">
                <h4 class="font-bold nazareno-text mb-2"><i class="fas fa-chart-bar dorado-text mr-2"></i> Indicadores de Gestión (KPIs)</h4>
                <p class="text-xs">Métricas en tiempo real sobre el estado de la Hermandad.</p>
            </div>
        </div>
        
        <div class="mt-6 p-4 bg-gradient-to-r from-purple-50 to-blue-50 rounded-lg border border-purple-200">
            <h3 class="font-bold nazareno-text mb-2"><i class="fas fa-lightbulb dorado-text mr-2"></i> Personalización por Rol</h3>
            <p class="text-xs">
                Cada rol visualiza información diferente en su dashboard. Por ejemplo, el Tesorero verá gráficos financieros, mientras que la Secretaria verá el calendario de eventos y documentos pendientes.
            </p>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Hermandad del Señor de los Milagros de Arequipa</span>
        <span>Página 6</span>
    </div>
</div>

<!-- PÁGINA 7: MÓDULO DE TESORERÍA - INTRODUCCIÓN -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">MÓDULO DE TESORERÍA</span>
        <span class="text-xs opacity-70">07</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">4. Módulo de Tesorería</h2>
        
        <p class="text-sm mb-4">
            Este módulo está diseñado para el control exhaustivo de los recursos financieros. En la barra de navegación lateral (Sidebar), el Tesorero encontrará las siguientes opciones: <strong>Gestión de Ingresos, Gestión de Egresos, Gestión de Solicitudes, Kardex e Inventario</strong>.
        </p>
        
        <div class="info-card">
            <h3 class="subsection-title"><i class="fas fa-tachometer-alt icon"></i> 4.1 Navegación y Dashboard</h3>
            <p class="text-sm mb-3">
                Al ingresar al módulo, el usuario visualizará un Dashboard General de Tesorería. Este panel muestra Indicadores Clave de Desempeño (KPIs) en tiempo real, incluyendo el balance actual, gráficos comparativos de ingresos vs. egresos del mes y alertas sobre solicitudes pendientes.
            </p>
            
            <div class="image-placeholder h-40">
                <i class="fas fa-coins text-3xl mb-2 text-gray-400"></i>
                <p>[CAPTURA DE PANTALLA: DASHBOARD DE TESORERÍA]</p>
                <p class="text-xs mt-1">Panel financiero con KPIs, gráficos y alertas</p>
            </div>
        </div>
        
        <div class="grid grid-cols-2 gap-4 mt-4">
            <div class="info-card">
                <h4 class="font-bold nazareno-text mb-2"><i class="fas fa-file-invoice-dollar dorado-text mr-2"></i> Resumen de Ingresos</h4>
                <p class="text-xs">Pantalla principal que lista todos los ingresos registrados. Permite filtrar por período, tipo de operación y estado.</p>
            </div>
            
            <div class="info-card">
                <h4 class="font-bold nazareno-text mb-2"><i class="fas fa-receipt dorado-text mr-2"></i> Resumen de Egresos</h4>
                <p class="text-xs">Muestra el historial de gastos. Incluye filtros por período y filtros avanzados para búsquedas específicas.</p>
            </div>
        </div>
        
        <div class="note mt-4">
            <p><strong>Importante:</strong> Solo el Superadministrador tiene permisos para editar o eliminar registros de ingresos y egresos una vez guardados, garantizando la integridad de la información.</p>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Manual de Usuario - Sistema Administrativo Web</span>
        <span>Página 7</span>
    </div>
</div>

<!-- PÁGINA 8: CREACIÓN DE NUEVO INGRESO -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">NUEVO INGRESO - PASO A PASO</span>
        <span class="text-xs opacity-70">08</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">4.2 Gestión de Ingresos - Nuevo Ingreso</h2>
        
        <div class="progress-steps">
            <div class="progress-step completed">
                <div class="progress-step-circle">1</div>
                <div class="progress-step-label">Configuración</div>
            </div>
            <div class="progress-step completed">
                <div class="progress-step-circle">2</div>
                <div class="progress-step-label">Modo de Pago</div>
            </div>
            <div class="progress-step active">
                <div class="progress-step-circle">3</div>
                <div class="progress-step-label">Validación</div>
            </div>
            <div class="progress-step">
                <div class="progress-step-circle">4</div>
                <div class="progress-step-label">Registro</div>
            </div>
        </div>
        
        <div class="step-container">
            <div class="step">
                <div class="step-number">1</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Configuración Inicial</h4>
                    <p class="text-sm mb-2">El Tesorero selecciona el Tipo de Documento (Ticket, Factura, Boleta), el Tipo de Pago (Yape, Transferencia, Efectivo) y el Método de Pago.</p>
                    
                    <div class="image-placeholder h-32">
                        <p>[CAPTURA: FORMULARIO CONFIGURACIÓN INGRESO]</p>
                        <p class="text-xs mt-1">Selección de tipo de documento y método de pago</p>
                    </div>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">2</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Selección del Modo de Pago</h4>
                    <p class="text-sm mb-2">Seleccione entre:</p>
                    <ul class="list-disc ml-5 text-sm space-y-1">
                        <li><strong>Pago Individual:</strong> Para un hermano específico</li>
                        <li><strong>Pago Grupal:</strong> Para cuadrillas o grupos</li>
                        <li><strong>Pago del Exterior:</strong> Para donaciones o hermanos no registrados</li>
                    </ul>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">3</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Validación de Usuario</h4>
                    <p class="text-sm mb-2">El sistema verifica automáticamente si el usuario seleccionado está habilitado para realizar pagos:</p>
                    
                    <div class="grid grid-cols-2 gap-3 mt-2">
                        <div class="bg-green-50 p-3 rounded border border-green-200">
                            <p class="font-bold text-xs text-green-700 mb-1"><i class="fas fa-check-circle mr-1"></i> Usuario Habilitado</p>
                            <p class="text-xs">El Tesorero procede a ingresar el monto y el concepto.</p>
                        </div>
                        
                        <div class="bg-red-50 p-3 rounded border border-red-200">
                            <p class="font-bold text-xs text-red-700 mb-1"><i class="fas fa-times-circle mr-1"></i> Usuario No Habilitado</p>
                            <p class="text-xs">Si el sistema bloquea el pago, el Tesorero debe generar una Solicitud de Ingreso dirigida al Mayordomo.</p>
                        </div>
                    </div>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">4</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Registro y Emisión</h4>
                    <p class="text-sm mb-2">Una vez completados los datos, se guarda el registro y el sistema permite descargar o imprimir el ticket de ingreso inmediatamente.</p>
                    
                    <div class="image-placeholder h-32">
                        <p>[CAPTURA: TICKET DE INGRESO GENERADO]</p>
                        <p class="text-xs mt-1">Comprobante de ingreso con datos del hermano y monto</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Hermandad del Señor de los Milagros de Arequipa</span>
        <span>Página 8</span>
    </div>
</div>

<!-- PÁGINA 9: CREACIÓN DE NUEVO EGRESO -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">NUEVO EGRESO - PASO A PASO</span>
        <span class="text-xs opacity-70">09</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">4.3 Gestión de Egresos - Nuevo Egreso</h2>
        
        <div class="progress-steps">
            <div class="progress-step completed">
                <div class="progress-step-circle">1</div>
                <div class="progress-step-label">Formulario</div>
            </div>
            <div class="progress-step active">
                <div class="progress-step-circle">2</div>
                <div class="progress-step-label">Detalle</div>
            </div>
            <div class="progress-step">
                <div class="progress-step-circle">3</div>
                <div class="progress-step-label">Finalización</div>
            </div>
        </div>
        
        <div class="step-container">
            <div class="step">
                <div class="step-number">1</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Formulario de Registro</h4>
                    <p class="text-sm mb-2">Se configura el Tipo de Egreso (Gasto Corriente, Gasto de Capital, etc.), se selecciona al Proveedor, y se define el Método de Pago.</p>
                    
                    <div class="image-placeholder h-32">
                        <p>[CAPTURA: FORMULARIO EGRESO]</p>
                        <p class="text-xs mt-1">Selección de tipo de egreso y proveedor</p>
                    </div>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">2</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Detalle del Gasto</h4>
                    <p class="text-sm mb-2">Se ingresa el monto exacto y el concepto del gasto. Es recomendable adjuntar comprobante del gasto si está disponible.</p>
                    
                    <div class="bg-blue-50 p-4 rounded mt-2">
                        <p class="text-xs font-bold text-blue-800 mb-1"><i class="fas fa-info-circle mr-1"></i> Tipos de Egreso Comunes</p>
                        <ul class="text-xs text-blue-700 list-disc ml-4">
                            <li>Gastos de Mantenimiento</li>
                            <li>Compras de Suministros</li>
                            <li>Pagos de Servicios</li>
                            <li>Inversiones en Activos</li>
                        </ul>
                    </div>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">3</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Finalización y Comprobante</h4>
                    <p class="text-sm mb-2">Se registra el pago en el sistema y se habilita la opción de imprimir o descargar el comprobante del egreso.</p>
                    
                    <div class="image-placeholder h-32">
                        <p>[CAPTURA: COMPROBANTE DE EGRESO]</p>
                        <p class="text-xs mt-1">Documento con detalles del gasto, proveedor y autorización</p>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="warning mt-6">
            <p><strong>Restricción:</strong> Al igual que en los ingresos, la edición o eliminación de egresos está restringida exclusivamente al Superadministrador para garantizar la trazabilidad de los gastos.</p>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Manual de Usuario - Sistema Administrativo Web</span>
        <span>Página 9</span>
    </div>
</div>

<!-- PÁGINA 10: MÓDULO DE SECRETARÍA - INTRODUCCIÓN -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">MÓDULO DE SECRETARÍA</span>
        <span class="text-xs opacity-70">10</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">5. Módulo de Secretaría</h2>
        
        <p class="text-sm mb-4">
            Este módulo es el centro de operaciones para la gestión institucional y es accesible por los usuarios con rol de Secretaria y Mayordomo. Al ingresar, la interfaz se divide en tres submódulos principales:
        </p>
        
        <div class="grid grid-cols-3 gap-4 mb-6">
            <div class="text-center">
                <div class="w-16 h-16 rounded-full nazareno-bg text-white flex items-center justify-center text-xl mx-auto mb-2">
                    <i class="fas fa-users"></i>
                </div>
                <h4 class="font-bold nazareno-text">Hermandad</h4>
                <p class="text-xs">Gestión de miembros, padrón y búsqueda</p>
            </div>
            
            <div class="text-center">
                <div class="w-16 h-16 rounded-full nazareno-bg text-white flex items-center justify-center text-xl mx-auto mb-2">
                    <i class="fas fa-file-alt"></i>
                </div>
                <h4 class="font-bold nazareno-text">Secretaría</h4>
                <p class="text-xs">Gestión documentaria y flujo de trámites</p>
            </div>
            
            <div class="text-center">
                <div class="w-16 h-16 rounded-full nazareno-bg text-white flex items-center justify-center text-xl mx-auto mb-2">
                    <i class="fas fa-calendar-check"></i>
                </div>
                <h4 class="font-bold nazareno-text">Asistencia</h4>
                <p class="text-xs">Gestión de eventos, salas y solicitudes de uso</p>
            </div>
        </div>
        
        <div class="info-card">
            <h3 class="subsection-title"><i class="fas fa-user-plus icon"></i> 5.2.1 Registro de Nuevos Hermanos</h3>
            <p class="text-sm mb-3">Proceso guiado mediante un formulario de 5 pasos para dar de alta a un integrante:</p>
            
            <div class="progress-steps">
                <div class="progress-step completed">
                    <div class="progress-step-circle">1</div>
                    <div class="progress-step-label">Datos Básicos</div>
                </div>
                <div class="progress-step completed">
                    <div class="progress-step-circle">2</div>
                    <div class="progress-step-label">Datos Obligatorios</div>
                </div>
                <div class="progress-step active">
                    <div class="progress-step-circle">3</div>
                    <div class="progress-step-label">Adjuntos</div>
                </div>
                <div class="progress-step">
                    <div class="progress-step-circle">4</div>
                    <div class="progress-step-label">Código</div>
                </div>
                <div class="progress-step">
                    <div class="progress-step-circle">5</div>
                    <div class="progress-step-label">Entregables</div>
                </div>
            </div>
            
            <div class="grid grid-cols-2 gap-4 mt-4">
                <div class="bg-gray-50 p-3 rounded">
                    <p class="font-bold text-xs nazareno-text mb-1"><i class="fas fa-id-card mr-1"></i> Datos Obligatorios</p>
                    <p class="text-xs">Es indispensable ingresar el DNI y el Nombre completo. No es necesario llenar todos los campos, salvo los marcados como obligatorios.</p>
                </div>
                
                <div class="bg-gray-50 p-3 rounded">
                    <p class="font-bold text-xs nazareno-text mb-1"><i class="fas fa-paperclip mr-1"></i> Validación y Adjuntos</p>
                    <p class="text-xs">El sistema valida automáticamente los datos. Es obligatorio subir la Ficha de Registro firmada (PDF, PNG o DOCS, máx. 2MB).</p>
                </div>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Hermandad del Señor de los Milagros de Arequipa</span>
        <span>Página 10</span>
    </div>
</div>

<!-- PÁGINA 11: REGISTRO DE NUEVO HERMANO -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">REGISTRO DE NUEVO HERMANO</span>
        <span class="text-xs opacity-70">11</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">5.2.1 Registro de Nuevos Hermanos (Continuación)</h2>
        
        <div class="step-container">
            <div class="step">
                <div class="step-number">3</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Adjuntos y Validación</h4>
                    <p class="text-sm mb-2">El sistema valida automáticamente la consistencia de los datos. Es obligatorio subir la Ficha de Registro firmada (formatos PDF, PNG o DOCS, máx. 2MB).</p>
                    
                    <div class="image-placeholder h-32">
                        <p>[CAPTURA: SUBIDA DE DOCUMENTOS]</p>
                        <p class="text-xs mt-1">Área para arrastrar o seleccionar archivos adjuntos</p>
                    </div>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">4</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Generación de Código</h4>
                    <p class="text-sm mb-2">Al finalizar el registro, el sistema genera automáticamente un código único con la estructura: <strong>HSM-[DNI]-A</strong></p>
                    <div class="bg-yellow-100 p-3 rounded text-center my-2">
                        <p class="font-bold text-lg">HSM-12345678-A</p>
                        <p class="text-xs">Ejemplo de código generado automáticamente</p>
                    </div>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">5</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Entregables</h4>
                    <p class="text-sm mb-2">Automáticamente se genera el Código QR y el Fotocheck digital del nuevo hermano.</p>
                    
                    <div class="grid grid-cols-2 gap-4">
                        <div class="bg-white p-3 rounded border text-center">
                            <div class="w-24 h-24 bg-gray-200 mx-auto mb-2 flex items-center justify-center">
                                <i class="fas fa-qrcode text-2xl text-gray-500"></i>
                            </div>
                            <p class="text-xs font-bold">Código QR</p>
                        </div>
                        
                        <div class="bg-white p-3 rounded border text-center">
                            <div class="w-24 h-32 bg-gray-100 mx-auto mb-2 flex items-center justify-center">
                                <i class="fas fa-id-card text-2xl text-gray-500"></i>
                            </div>
                            <p class="text-xs font-bold">Fotocheck Digital</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="mt-6 p-4 bg-green-50 rounded-lg border border-green-200">
            <h4 class="font-bold text-green-800 mb-1"><i class="fas fa-check-circle mr-1"></i> Acciones Disponibles</h4>
            <div class="grid grid-cols-2 gap-2 mt-2">
                <div class="text-center">
                    <div class="w-8 h-8 rounded-full nazareno-bg text-white flex items-center justify-center text-sm mx-auto mb-1">
                        <i class="fas fa-download"></i>
                    </div>
                    <p class="text-xs">Descargar Ficha, QR y Fotocheck</p>
                </div>
                <div class="text-center">
                    <div class="w-8 h-8 rounded-full nazareno-bg text-white flex items-center justify-center text-sm mx-auto mb-1">
                        <i class="fas fa-edit"></i>
                    </div>
                    <p class="text-xs">Editar información del hermano</p>
                </div>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Manual de Usuario - Sistema Administrativo Web</span>
        <span>Página 11</span>
    </div>
</div>

<!-- PÁGINA 12: NUEVO DOCUMENTO PARA SECRETARÍA -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">NUEVO DOCUMENTO - SECRETARÍA</span>
        <span class="text-xs opacity-70">12</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">5.3.2 Nuevo Documento</h2>
        <p class="text-sm mb-4">El proceso de creación sigue un flujo de 4 pasos:</p>
        
        <div class="progress-steps">
            <div class="progress-step completed">
                <div class="progress-step-circle">1</div>
                <div class="progress-step-label">Tipo de Proceso</div>
            </div>
            <div class="progress-step active">
                <div class="progress-step-circle">2</div>
                <div class="progress-step-label">Detalles y Pasos</div>
            </div>
            <div class="progress-step">
                <div class="progress-step-circle">3</div>
                <div class="progress-step-label">Información</div>
            </div>
            <div class="progress-step">
                <div class="progress-step-circle">4</div>
                <div class="progress-step-label">Creación</div>
            </div>
        </div>
        
        <div class="step-container">
            <div class="step">
                <div class="step-number">1</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Tipo de Proceso</h4>
                    <p class="text-sm mb-2">Selección de la naturaleza del documento (ej. Solicitud de Ingreso, Oficio, Carta).</p>
                    
                    <div class="image-placeholder h-32">
                        <p>[CAPTURA: SELECCIÓN TIPO DOCUMENTO]</p>
                        <p class="text-xs mt-1">Menú desplegable con tipos de documentos disponibles</p>
                    </div>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">2</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Detalles y Pasos</h4>
                    <p class="text-sm mb-2">Definición de los mini-procesos que el documento debe cumplir.</p>
                    
                    <div class="bg-blue-50 p-4 rounded my-2">
                        <p class="text-xs font-bold text-blue-800 mb-1">Ejemplo: Para registrar un hermano</p>
                        <ol class="list-decimal ml-4 text-xs text-blue-700 space-y-1">
                            <li>Llenar Formulario</li>
                            <li>Revisión Mayordomo</li>
                            <li>Aprobación</li>
                            <li>Registro en Sistema</li>
                        </ol>
                    </div>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">3</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Información Detallada</h4>
                    <p class="text-sm mb-2">Ingreso de datos del solicitante, motivo, fechas y otros campos específicos según el tipo de documento.</p>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">4</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Creación</h4>
                    <p class="text-sm mb-2">Confirmación y generación del documento, redirigiendo a la vista de detalle.</p>
                    
                    <div class="image-placeholder h-32">
                        <p>[CAPTURA: VISTA PREVIA DEL DOCUMENTO]</p>
                        <p class="text-xs mt-1">Documento generado listo para revisión o impresión</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Hermandad del Señor de los Milagros de Arequipa</span>
        <span>Página 12</span>
    </div>
</div>

<!-- PÁGINA 13: MÓDULO DE FISCALIZACIÓN -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">MÓDULO DE FISCALIZACIÓN</span>
        <span class="text-xs opacity-70">13</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">6. Módulo de Fiscalización</h2>
        
        <p class="text-sm mb-4">
            Este módulo está diseñado para velar por el orden, la disciplina y la transparencia institucional. Está compuesto por las secciones: <strong>Dashboard, Nuevo Caso, Gestión de Casos y Gestión de Sanciones</strong>.
        </p>
        
        <div class="info-card">
            <h3 class="subsection-title"><i class="fas fa-tachometer-alt icon"></i> 6.1 Navegación y Dashboard</h3>
            <p class="text-sm mb-3">
                El Dashboard de Fiscalización es el panel de control principal del Fiscalizador, donde puede visualizar métricas clave actualizadas dinámicamente:
            </p>
            
            <div class="grid grid-cols-3 gap-3 text-center">
                <div class="bg-purple-100 p-3 rounded">
                    <p class="text-2xl font-bold nazareno-text">24</p>
                    <p class="text-xs font-bold">Total de Casos</p>
                </div>
                <div class="bg-yellow-100 p-3 rounded">
                    <p class="text-2xl font-bold text-yellow-700">8</p>
                    <p class="text-xs font-bold">Sanciones Vigentes</p>
                </div>
                <div class="bg-green-100 p-3 rounded">
                    <p class="text-2xl font-bold text-green-700">3</p>
                    <p class="text-xs font-bold">Revocaciones</p>
                </div>
            </div>
            
            <div class="image-placeholder h-32 mt-3">
                <p>[CAPTURA: DASHBOARD FISCALIZACIÓN]</p>
                <p class="text-xs mt-1">Panel con gráficos, filtros y botón para nuevo caso</p>
            </div>
        </div>
        
        <div class="info-card mt-4">
            <h3 class="subsection-title"><i class="fas fa-plus-circle icon"></i> Acceso Rápido</h3>
            <p class="text-sm mb-2">Desde el dashboard, el Fiscalizador puede acceder directamente a:</p>
            <div class="flex space-x-2 mt-2">
                <span class="bg-nazareno-bg text-white text-xs px-3 py-1 rounded">Agregar Nuevo Caso</span>
                <span class="bg-gray-200 text-gray-700 text-xs px-3 py-1 rounded">Ver Casos Activos</span>
                <span class="bg-gray-200 text-gray-700 text-xs px-3 py-1 rounded">Sanciones Pendientes</span>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Manual de Usuario - Sistema Administrativo Web</span>
        <span>Página 13</span>
    </div>
</div>

<!-- PÁGINA 14: NUEVO CASO DE FISCALIZACIÓN -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">NUEVO CASO - FISCALIZACIÓN</span>
        <span class="text-xs opacity-70">14</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">6.2.1 Nuevo Caso (Flujo de 4 Pasos)</h2>
        <p class="text-sm mb-4">Para registrar una incidencia o abrir un proceso disciplinario, se sigue un formulario estructurado:</p>
        
        <div class="progress-steps">
            <div class="progress-step completed">
                <div class="progress-step-circle">1</div>
                <div class="progress-step-label">Información</div>
            </div>
            <div class="progress-step active">
                <div class="progress-step-circle">2</div>
                <div class="progress-step-label">Detalles</div>
            </div>
            <div class="progress-step">
                <div class="progress-step-circle">3</div>
                <div class="progress-step-label">Evidencias</div>
            </div>
            <div class="progress-step">
                <div class="progress-step-circle">4</div>
                <div class="progress-step-label">Resumen</div>
            </div>
        </div>
        
        <div class="step-container">
            <div class="step">
                <div class="step-number">1</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Información Básica</h4>
                    <p class="text-sm mb-2">Ingreso de datos del hermano implicado, selección del Tipo de Caso, nivel de Gravedad y asignación del Fiscalizador responsable.</p>
                    
                    <div class="image-placeholder h-32">
                        <p>[CAPTURA: FORMULARIO DATOS BÁSICOS]</p>
                        <p class="text-xs mt-1">Campos para seleccionar hermano y tipo de caso</p>
                    </div>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">2</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Detalles del Suceso</h4>
                    <p class="text-sm mb-2">Registro de la Descripción de los hechos, Ubicación, Fecha y Testigos del evento.</p>
                    
                    <div class="bg-gray-50 p-3 rounded my-2">
                        <p class="text-xs font-bold text-gray-700 mb-1">Campos requeridos:</p>
                        <ul class="text-xs text-gray-600 list-disc ml-4">
                            <li>Descripción detallada de los hechos</li>
                            <li>Fecha y hora exacta del incidente</li>
                            <li>Lugar específico donde ocurrió</li>
                            <li>Nombres de testigos (si los hay)</li>
                        </ul>
                    </div>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">3</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Evidencias</h4>
                    <p class="text-sm mb-2">Carga de pruebas (fotos, documentos, videos) e información adicional que respalde el caso.</p>
                </div>
                <div class="step-connector"></div>
            </div>
            
            <div class="step">
                <div class="step-number">4</div>
                <div class="step-content">
                    <h4 class="font-bold text-sm nazareno-text mb-1">Resumen</h4>
                    <p class="text-sm mb-2">Vista previa de toda la información para confirmar. Una vez registrado, el sistema redirige automáticamente a la página de Detalle del Caso.</p>
                    
                    <div class="image-placeholder h-32">
                        <p>[CAPTURA: VISTA PREVIA DEL CASO]</p>
                        <p class="text-xs mt-1">Resumen con toda la información antes de confirmar</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Hermandad del Señor de los Milagros de Arequipa</span>
        <span>Página 14</span>
    </div>
</div>

<!-- PÁGINA 15: GESTIÓN DE SANCIONES -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">GESTIÓN DE SANCIONES</span>
        <span class="text-xs opacity-70">15</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">6.3 Gestión de Sanciones</h2>
        
        <div class="info-card">
            <h3 class="subsection-title"><i class="fas fa-gavel icon"></i> 6.3.1 Generar Sanción</h3>
            <p class="text-sm mb-3">Desde el detalle del caso, el Fiscalizador puede emitir una sanción completando un formulario que requiere:</p>
            
            <div class="grid grid-cols-2 gap-3">
                <div class="bg-red-50 p-3 rounded border border-red-100">
                    <p class="font-bold text-xs text-red-700 mb-1">Motivo de la sanción</p>
                    <p class="text-xs">Descripción clara de la infracción cometida</p>
                </div>
                
                <div class="bg-red-50 p-3 rounded border border-red-100">
                    <p class="font-bold text-xs text-red-700 mb-1">Fecha de inicio</p>
                    <p class="text-xs">Fecha en que la sanción entra en vigencia</p>
                </div>
                
                <div class="bg-red-50 p-3 rounded border border-red-100">
                    <p class="font-bold text-xs text-red-700 mb-1">Días de penalidad</p>
                    <p class="text-xs">Cantidad de días que durará la sanción</p>
                </div>
                
                <div class="bg-red-50 p-3 rounded border border-red-100">
                    <p class="font-bold text-xs text-red-700 mb-1">Descripción detallada</p>
                    <p class="text-xs">Información completa sobre la medida disciplinaria</p>
                </div>
            </div>
            
            <div class="image-placeholder h-32 mt-3">
                <p>[CAPTURA: FORMULARIO DE SANCIÓN]</p>
                <p class="text-xs mt-1">Pantalla para registrar una nueva sanción</p>
            </div>
        </div>
        
        <div class="info-card mt-4">
            <h3 class="subsection-title"><i class="fas fa-clipboard-list icon"></i> 6.3.2 Bandeja de Gestión de Sanciones</h3>
            <p class="text-sm mb-2">Permite administrar las penalidades aplicadas:</p>
            
            <table class="custom-table">
                <thead>
                    <tr>
                        <th>Hermano</th>
                        <th>Tipo Sanción</th>
                        <th>Fecha Inicio</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Juan Pérez</td>
                        <td>Suspensión</td>
                        <td>15/12/2025</td>
                        <td><span class="bg-yellow-100 text-yellow-800 text-xs px-2 py-1 rounded">Vigente</span></td>
                        <td>
                            <span class="text-xs text-blue-600 font-bold cursor-pointer">Levantar</span> | 
                            <span class="text-xs text-purple-600 font-bold cursor-pointer">Detalle</span>
                        </td>
                    </tr>
                    <tr>
                        <td>María López</td>
                        <td>Amonestación</td>
                        <td>01/12/2025</td>
                        <td><span class="bg-green-100 text-green-800 text-xs px-2 py-1 rounded">Finalizada</span></td>
                        <td>
                            <span class="text-xs text-purple-600 font-bold cursor-pointer">Detalle</span>
                        </td>
                    </tr>
                </tbody>
            </table>
            
            <div class="mt-3 p-3 bg-gray-50 rounded text-xs">
                <p class="font-bold mb-1">Acciones disponibles en el detalle de sanción:</p>
                <ul class="list-disc ml-4">
                    <li><strong>Levantar Sanción:</strong> Dar por terminada la medida disciplinaria</li>
                    <li><strong>Gestionar Revocaciones:</strong> Revisar, aprobar o desaprobar solicitudes del Mayordomo</li>
                    <li><strong>Revocar:</strong> Anular la sanción si corresponde</li>
                </ul>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Manual de Usuario - Sistema Administrativo Web</span>
        <span>Página 15</span>
    </div>
</div>

<!-- PÁGINA 16: ADMINISTRACIÓN DEL SISTEMA -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">ADMINISTRACIÓN DEL SISTEMA</span>
        <span class="text-xs opacity-70">16</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">7. Administración del Sistema</h2>
        
        <p class="text-sm mb-4">
            Este módulo es exclusivo para el Superadministrador. Su finalidad es garantizar la integridad de los datos, la gestión de la seguridad y la personalización de los parámetros operativos de toda la plataforma.
        </p>
        
        <div class="info-card">
            <h3 class="subsection-title"><i class="fas fa-users-cog icon"></i> 7.1 Gestión de Usuarios</h3>
            
            <div class="grid grid-cols-2 gap-4">
                <div>
                    <h4 class="font-bold text-sm nazareno-text mb-2">7.1.1 Panel de Control de Usuarios</h4>
                    <p class="text-xs mb-3">El Superadministrador puede visualizar, editar y eliminar cualquier cuenta registrada en el sistema.</p>
                    
                    <div class="image-placeholder h-32">
                        <p>[CAPTURA: LISTADO DE USUARIOS]</p>
                        <p class="text-xs mt-1">Tabla con todos los usuarios y opciones de gestión</p>
                    </div>
                </div>
                
                <div>
                    <h4 class="font-bold text-sm nazareno-text mb-2">7.1.2 Creación de Nuevos Usuarios</h4>
                    <p class="text-xs mb-2">Para dar de alta a un miembro del equipo directivo o administrativo:</p>
                    
                    <div class="bg-gray-50 p-3 rounded text-xs">
                        <p class="font-bold mb-1">Campos obligatorios:</p>
                        <ul class="list-disc ml-4">
                            <li>Nombres Completos</li>
                            <li>Nombre de Usuario único</li>
                            <li>Email Institucional (validado)</li>
                            <li>Contraseña segura</li>
                            <li>Rol (único por usuario)</li>
                            <li>Estado (Activo/Inactivo)</li>
                        </ul>
                    </div>
                </div>
            </div>
            
            <div class="note mt-3">
                <p><strong>Entrega de Credenciales:</strong> Una vez creado el usuario, es responsabilidad del Superadministrador entregar las credenciales (usuario y contraseña) de manera segura y confidencial al titular.</p>
            </div>
        </div>
        
        <div class="info-card mt-4">
            <h3 class="subsection-title"><i class="fas fa-cogs icon"></i> 7.2 Configuración del Sistema</h3>
            <p class="text-sm mb-3">Permite personalizar los catálogos y listas maestras que utilizan los demás módulos:</p>
            
            <div class="grid grid-cols-3 gap-2 text-center">
                <div class="bg-purple-50 p-2 rounded">
                    <div class="w-10 h-10 rounded-full nazareno-bg text-white flex items-center justify-center mx-auto mb-1">
                        <i class="fas fa-money-bill"></i>
                    </div>
                    <p class="text-xs font-bold">Tesorería</p>
                </div>
                
                <div class="bg-purple-50 p-2 rounded">
                    <div class="w-10 h-10 rounded-full nazareno-bg text-white flex items-center justify-center mx-auto mb-1">
                        <i class="fas fa-calendar"></i>
                    </div>
                    <p class="text-xs font-bold">Eventos</p>
                </div>
                
                <div class="bg-purple-50 p-2 rounded">
                    <div class="w-10 h-10 rounded-full nazareno-bg text-white flex items-center justify-center mx-auto mb-1">
                        <i class="fas fa-box"></i>
                    </div>
                    <p class="text-xs font-bold">Inventario</p>
                </div>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Hermandad del Señor de los Milagros de Arequipa</span>
        <span>Página 16</span>
    </div>
</div>

<!-- PÁGINA 17: CONFIGURACIÓN DEL SISTEMA -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">CONFIGURACIÓN DEL SISTEMA</span>
        <span class="text-xs opacity-70">17</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">7.2 Configuración del Sistema (Continuación)</h2>
        
        <div class="info-card">
            <h3 class="subsection-title"><i class="fas fa-money-check-alt icon"></i> 7.2.1 Configuración de Tesorería</h3>
            <p class="text-sm mb-3">Herramientas para adaptar el módulo financiero:</p>
            
            <div class="grid grid-cols-3 gap-3">
                <div class="bg-white p-3 rounded border">
                    <h4 class="font-bold text-xs nazareno-text mb-1">Conceptos</h4>
                    <p class="text-xs">Crear, editar o eliminar Conceptos de Ingresos y Egresos.</p>
                </div>
                
                <div class="bg-white p-3 rounded border">
                    <h4 class="font-bold text-xs nazareno-text mb-1">Documentos</h4>
                    <p class="text-xs">Gestión de Tipos de Documento de Ingreso (Ticket, Factura) y Egreso.</p>
                </div>
                
                <div class="bg-white p-3 rounded border">
                    <h4 class="font-bold text-xs nazareno-text mb-1">Pagos</h4>
                    <p class="text-xs">Administración de Métodos de Pago disponibles (Yape, Transferencia, Efectivo).</p>
                </div>
            </div>
        </div>
        
        <div class="info-card mt-4">
            <h3 class="subsection-title"><i class="fas fa-calendar-alt icon"></i> 7.2.2 Configuración de Eventos y Secretaría</h3>
            <p class="text-sm mb-3">Personalización de la gestión institucional:</p>
            
            <div class="grid grid-cols-2 gap-3">
                <div class="bg-white p-3 rounded border">
                    <h4 class="font-bold text-xs nazareno-text mb-1">Tipos de Eventos</h4>
                    <p class="text-xs">Definir categorías (Misas, Procesiones, Reuniones).</p>
                </div>
                
                <div class="bg-white p-3 rounded border">
                    <h4 class="font-bold text-xs nazareno-text mb-1">Documentos y Requerimientos</h4>
                    <p class="text-xs">Crear o modificar los tipos de documentos y requerimientos que la Secretaría puede gestionar.</p>
                </div>
            </div>
        </div>
        
        <div class="info-card mt-4">
            <h3 class="subsection-title"><i class="fas fa-boxes icon"></i> 7.2.3 Configuración de Inventario</h3>
            <p class="text-sm mb-3">Estandarización de la logística:</p>
            
            <div class="grid grid-cols-3 gap-2">
                <div class="bg-white p-3 rounded border">
                    <h4 class="font-bold text-xs nazareno-text mb-1">Catálogos</h4>
                    <p class="text-xs">Crear, editar y eliminar Tipos de Inventario y Categorías.</p>
                </div>
                
                <div class="bg-white p-3 rounded border">
                    <h4 class="font-bold text-xs nazareno-text mb-1">Logística</h4>
                    <p class="text-xs">Definir Ubicaciones de almacenamiento y Unidades de Medida.</p>
                </div>
                
                <div class="bg-white p-3 rounded border">
                    <h4 class="font-bold text-xs nazareno-text mb-1">Movimientos</h4>
                    <p class="text-xs">Tipos de Movimiento permitidos en el Kardex.</p>
                </div>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Manual de Usuario - Sistema Administrativo Web</span>
        <span>Página 17</span>
    </div>
</div>

<!-- PÁGINA 18: MANTENIMIENTO Y SEGURIDAD -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">MANTENIMIENTO Y SEGURIDAD</span>
        <span class="text-xs opacity-70">18</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">7.3 Mantenimiento y Seguridad</h2>
        
        <p class="text-sm mb-4">
            Herramientas avanzadas para la protección y limpieza de datos:
        </p>
        
        <div class="grid grid-cols-2 gap-4">
            <div class="info-card">
                <h3 class="subsection-title"><i class="fas fa-database icon"></i> Copias de Seguridad (Backups)</h3>
                <p class="text-sm mb-3">Opción para generar un respaldo completo de la base de datos en cualquier momento.</p>
                
                <div class="image-placeholder h-40">
                    <p>[CAPTURA: PANTALLA DE BACKUPS]</p>
                    <p class="text-xs mt-1">Listado de backups disponibles con opciones para descargar o eliminar</p>
                </div>
                
                <div class="bg-yellow-50 p-3 rounded mt-3">
                    <p class="text-xs font-bold text-yellow-700 mb-1"><i class="fas fa-exclamation-triangle mr-1"></i> Recomendación</p>
                    <p class="text-xs">Realice copias de seguridad semanales y antes de actualizaciones importantes del sistema.</p>
                </div>
            </div>
            
            <div class="info-card">
                <h3 class="subsection-title"><i class="fas fa-broom icon"></i> Limpieza de Base de Datos</h3>
                <p class="text-sm mb-3">Funcionalidad crítica para reiniciar o depurar el sistema.</p>
                
                <div class="warning">
                    <p><strong>¡ADVERTENCIA!</strong> Esta acción requiere una contraseña de seguridad especial para ser ejecutada, evitando borrados accidentales de información sensible.</p>
                </div>
                
                <div class="bg-red-50 p-3 rounded mt-3">
                    <p class="text-xs font-bold text-red-700 mb-1">Acciones de limpieza disponibles:</p>
                    <ul class="text-xs text-red-600 list-disc ml-4">
                        <li>Eliminar registros temporales</li>
                        <li>Depurar logs antiguos</li>
                        <li>Reiniciar contadores</li>
                        <li>Optimizar base de datos</li>
                    </ul>
                </div>
            </div>
        </div>
        
        <div class="info-card mt-4">
            <h3 class="subsection-title"><i class="fas fa-shield-alt icon"></i> 6.4 Auditoría Interna</h3>
            <p class="text-sm mb-3">
                El sistema registra automáticamente un Log de Auditoría de todas las acciones críticas (quién eliminó un registro, quién autorizó un gasto y la fecha/hora exacta), proporcionando evidencia inmutable para procesos de control.
            </p>
            
            <div class="bg-gray-800 text-white p-3 rounded font-mono text-xs overflow-x-auto">
                <p>2025-12-10 14:30:15 | USER: admin | ACTION: DELETE_RECORD | MODULE: TESORERIA | ID: 4587</p>
                <p>2025-12-10 14:25:03 | USER: mayordomo | ACTION: APPROVE_EXPENSE | MODULE: TESORERIA | ID: 3241</p>
                <p>2025-12-10 14:20:18 | USER: secretaria | ACTION: CREATE_DOCUMENT | MODULE: SECRETARIA | ID: 8912</p>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Hermandad del Señor de los Milagros de Arequipa</span>
        <span>Página 18</span>
    </div>
</div>

<!-- PÁGINA 19: SOPORTE Y CONTACTOS -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">SOPORTE Y CONTACTOS</span>
        <span class="text-xs opacity-70">19</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">8. Soporte y Mantenimiento</h2>
        
        <div class="info-card">
            <h3 class="subsection-title"><i class="fas fa-headset icon"></i> 8.1 Contacto de Soporte</h3>
            <p class="text-sm mb-4">Para emergencias técnicas, contacte a GOBY Agencia Digital:</p>
            
            <div class="grid grid-cols-2 gap-4">
                <div class="bg-gradient-to-r from-purple-50 to-blue-50 p-4 rounded-lg border border-purple-200">
                    <h4 class="font-bold text-lg nazareno-text mb-2">Soporte Técnico</h4>
                    <p class="text-sm font-bold mb-1">GOBY Agencia Digital</p>
                    
                    <div class="space-y-2 mt-3">
                        <div class="flex items-start">
                            <i class="fas fa-phone-alt dorado-text mt-1 mr-2"></i>
                            <div>
                                <p class="text-xs font-bold">Línea Directa / WhatsApp</p>
                                <p class="text-sm">+51 947 375 986 / +51 939 127 033</p>
                            </div>
                        </div>
                        
                        <div class="flex items-start">
                            <i class="fas fa-envelope dorado-text mt-1 mr-2"></i>
                            <div>
                                <p class="text-xs font-bold">Correo Electrónico</p>
                                <p class="text-sm">goby.agencia@gmail.com</p>
                            </div>
                        </div>
                        
                        <div class="flex items-start">
                            <i class="fas fa-clock dorado-text mt-1 mr-2"></i>
                            <div>
                                <p class="text-xs font-bold">Horario de Atención</p>
                                <p class="text-sm">Lunes a Viernes de 9:00 AM a 2:00 PM</p>
                            </div>
                        </div>
                        
                        <div class="flex items-start">
                            <i class="fas fa-exclamation-triangle dorado-text mt-1 mr-2"></i>
                            <div>
                                <p class="text-xs font-bold">Atención de Urgencias</p>
                                <p class="text-sm">Disponibilidad 24/7 (Solo vía telefónica)</p>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="bg-gray-50 p-4 rounded-lg border">
                    <h4 class="font-bold text-lg nazareno-text mb-2">Administración Hermandad</h4>
                    
                    <div class="space-y-3 mt-3">
                        <div>
                            <p class="text-xs font-bold">Secretaría</p>
                            <div class="flex items-center mt-1">
                                <i class="fas fa-envelope text-gray-400 mr-2"></i>
                                <p class="text-sm">--- (Correo de secretaría)</p>
                            </div>
                        </div>
                        
                        <div>
                            <p class="text-xs font-bold">Tesorería</p>
                            <div class="flex items-center mt-1">
                                <i class="fas fa-envelope text-gray-400 mr-2"></i>
                                <p class="text-sm">--- (Correo de tesorería)</p>
                            </div>
                        </div>
                        
                        <div class="mt-4 pt-3 border-t">
                            <p class="text-xs font-bold">Mayordomía</p>
                            <div class="flex items-center mt-1">
                                <i class="fas fa-user-tie text-gray-400 mr-2"></i>
                                <p class="text-sm">Contacto directo según organización interna</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="mt-6 p-4 bg-blue-50 rounded-lg">
            <h4 class="font-bold nazareno-text mb-2"><i class="fas fa-lightbulb dorado-text mr-2"></i> Recomendaciones para Reportar Problemas</h4>
            <ul class="text-xs list-disc ml-4 space-y-1">
                <li>Describa el problema con el mayor detalle posible</li>
                <li>Indique el módulo y la acción que estaba realizando</li>
                <li>Adjunte capturas de pantalla si es posible</li>
                <li>Proporcione información sobre el navegador y sistema operativo</li>
                <li>Mencione si el problema es recurrente o aislado</li>
            </ul>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Manual de Usuario - Sistema Administrativo Web</span>
        <span>Página 19</span>
    </div>
</div>

<!-- PÁGINA 20: GLOSARIO DE TÉRMINOS -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">GLOSARIO DE TÉRMINOS</span>
        <span class="text-xs opacity-70">20</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">A. Glosario de Términos</h2>
        
        <p class="text-sm mb-4">A continuación se definen los términos clave utilizados en el sistema y en la gestión de la Hermandad:</p>
        
        <div class="grid grid-cols-2 gap-3">
            <div class="bg-white p-3 rounded border">
                <h4 class="font-bold text-sm nazareno-text mb-1">Activo Fijo</h4>
                <p class="text-xs">Bienes tangibles y de larga duración que la Hermandad utiliza para sus actividades (ej. andas, joyas, mobiliario).</p>
            </div>
            
            <div class="bg-white p-3 rounded border">
                <h4 class="font-bold text-sm nazareno-text mb-1">Cuadrilla</h4>
                <p class="text-xs">Grupo organizado de hermanos cargadores, identificados por un número (01-38), responsables del traslado de las andas.</p>
            </div>
            
            <div class="bg-white p-3 rounded border">
                <h4 class="font-bold text-sm nazareno-text mb-1">Fiscalizador</h4>
                <p class="text-xs">Miembro de la Hermandad encargado de velar por la disciplina, el orden y el cumplimiento de los estatutos.</p>
            </div>
            
            <div class="bg-white p-3 rounded border">
                <h4 class="font-bold text-sm nazareno-text mb-1">Fotocheck</h4>
                <p class="text-xs">Carnet de identificación personal con código QR generado por el sistema, indispensable para el control de asistencia.</p>
            </div>
            
            <div class="bg-white p-3 rounded border">
                <h4 class="font-bold text-sm nazareno-text mb-1">Kardex</h4>
                <p class="text-xs">Registro estructurado que controla los movimientos (entradas y salidas) de inventario y mercancías en almacén.</p>
            </div>
            
            <div class="bg-white p-3 rounded border">
                <h4 class="font-bold text-sm nazareno-text mb-1">Mayordomo</h4>
                <p class="text-xs">Máxima autoridad ejecutiva de la Hermandad, responsable de la aprobación final de documentos, gastos y sanciones.</p>
            </div>
            
            <div class="bg-white p-3 rounded border">
                <h4 class="font-bold text-sm nazareno-text mb-1">Ofrenda Extraordinaria</h4>
                <p class="text-xs">Ingreso monetario no recurrente o recibido fuera de las actividades litúrgicas habituales.</p>
            </div>
            
            <div class="bg-white p-3 rounded border">
                <h4 class="font-bold text-sm nazareno-text mb-1">Sahumadora/Cantora</h4>
                <p class="text-xs">Grupos de hermanas con funciones litúrgicas específicas en los cultos y procesiones.</p>
            </div>
            
            <div class="bg-white p-3 rounded border col-span-2">
                <h4 class="font-bold text-sm nazareno-text mb-1">Superadministrador</h4>
                <p class="text-xs">Perfil técnico con acceso total a la configuración y mantenimiento del sistema web. Responsable de la gestión de usuarios, seguridad y respaldos del sistema.</p>
            </div>
        </div>
        
        <div class="mt-6 p-4 bg-purple-50 rounded-lg">
            <h4 class="font-bold nazareno-text mb-2"><i class="fas fa-book dorado-text mr-2"></i> Términos Adicionales</h4>
            <div class="grid grid-cols-3 gap-2 text-xs">
                <div><strong>HSM:</strong> Hermandad Señor de los Milagros</div>
                <div><strong>KPI:</strong> Indicador Clave de Desempeño</div>
                <div><strong>QR:</strong> Código de Respuesta Rápida</div>
                <div><strong>DNI:</strong> Documento Nacional de Identidad</div>
                <div><strong>Backup:</strong> Copia de seguridad</div>
                <div><strong>Log:</strong> Registro de actividades</div>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Hermandad del Señor de los Milagros de Arequipa</span>
        <span>Página 20</span>
    </div>
</div>

<!-- PÁGINA 21: PREGUNTAS FRECUENTES -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">PREGUNTAS FRECUENTES</span>
        <span class="text-xs opacity-70">21</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">B. Preguntas Frecuentes (FAQ)</h2>
        
        <div class="space-y-4">
            <div class="bg-white p-4 rounded-lg border border-gray-200 shadow-sm">
                <h4 class="font-bold text-sm nazareno-text mb-2">1. ¿Qué hago si olvidé mi contraseña de acceso?</h4>
                <p class="text-sm">Diríjase a la pantalla de inicio de sesión y haga clic en el enlace "¿Olvidaste tu contraseña?". Ingrese su correo institucional y el sistema le enviará instrucciones para restablecerla.</p>
            </div>
            
            <div class="bg-white p-4 rounded-lg border border-gray-200 shadow-sm">
                <h4 class="font-bold text-sm nazareno-text mb-2">2. ¿Por qué no puedo registrar un pago para un hermano específico?</h4>
                <p class="text-sm">El sistema bloquea automáticamente los pagos de hermanos que tienen sanciones vigentes o estado "Inactivo". Debe contactar al Mayordomo o consultar el Módulo de Fiscalización para regularizar la situación.</p>
            </div>
            
            <div class="bg-white p-4 rounded-lg border border-gray-200 shadow-sm">
                <h4 class="font-bold text-sm nazareno-text mb-2">3. ¿Cómo puedo consultar documentos de años anteriores?</h4>
                <p class="text-sm">En el Módulo de Secretaría > Gestión Documentaria, utilice los filtros de "Fecha de Inicio" y "Fecha Fin" para buscar registros históricos.</p>
            </div>
            
            <div class="bg-white p-4 rounded-lg border border-gray-200 shadow-sm">
                <h4 class="font-bold text-sm nazareno-text mb-2">4. ¿El sistema funciona en dispositivos móviles?</h4>
                <p class="text-sm">Sí, el sistema es "Responsive" y se adapta a pantallas de tablets y smartphones, permitiendo realizar consultas y aprobaciones desde cualquier lugar.</p>
            </div>
            
            <div class="bg-white p-4 rounded-lg border border-gray-200 shadow-sm">
                <h4 class="font-bold text-sm nazareno-text mb-2">5. ¿Es posible eliminar un documento emitido por error?</h4>
                <p class="text-sm">No. Por seguridad y trazabilidad (auditoría), los documentos no se eliminan. Deben ser anulados o archivados con una nota de observación. Solo el Superadministrador puede realizar eliminaciones físicas en casos muy excepcionales.</p>
            </div>
            
            <div class="bg-white p-4 rounded-lg border border-gray-200 shadow-sm">
                <h4 class="font-bold text-sm nazareno-text mb-2">6. ¿Cómo genero un reporte financiero mensual?</h4>
                <p class="text-sm">En el Módulo de Tesorería > Resumen de Ingresos/Egresos, seleccione el período deseado y haga clic en "Generar Reporte". Puede exportarlo en formato PDF o Excel.</p>
            </div>
            
            <div class="bg-white p-4 rounded-lg border border-gray-200 shadow-sm">
                <h4 class="font-bold text-sm nazareno-text mb-2">7. ¿Qué hago si no puedo acceder a un módulo que necesito?</h4>
                <p class="text-sm">Cada rol tiene permisos específicos. Si necesita acceso adicional, contacte al Superadministrador para evaluar la ampliación de permisos.</p>
            </div>
            
            <div class="bg-white p-4 rounded-lg border border-gray-200 shadow-sm">
                <h4 class="font-bold text-sm nazareno-text mb-2">8. ¿Cómo tomo asistencia en un evento?</h4>
                <p class="text-sm">En el Módulo de Secretaría > Submódulo de Asistencia, seleccione el evento y utilice la opción "Tomar Asistencia". Puede escanear códigos QR, ingresar DNI o código de hermano.</p>
            </div>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Manual de Usuario - Sistema Administrativo Web</span>
        <span>Página 21</span>
    </div>
</div>

<!-- PÁGINA 22: CONTACTOS DE EMERGENCIA -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">CONTACTOS DE EMERGENCIA</span>
        <span class="text-xs opacity-70">22</span>
    </div>
    
    <div class="page-content">
        <h2 class="section-title">C. Contactos de Emergencia</h2>
        
        <div class="bg-gradient-to-br from-red-50 to-orange-50 border border-red-200 rounded-lg p-6 mb-6">
            <h3 class="font-bold text-xl text-red-700 mb-2 text-center"><i class="fas fa-exclamation-triangle mr-2"></i> EMERGENCIAS TÉCNICAS</h3>
            <p class="text-sm text-center mb-4">Para problemas críticos que impidan el funcionamiento normal del sistema</p>
            
            <div class="text-center mb-4">
                <div class="inline-flex items-center bg-red-600 text-white px-6 py-3 rounded-lg">
                    <i class="fas fa-phone-alt text-2xl mr-3"></i>
                    <div class="text-left">
                        <p class="text-xs">LÍNEA DE EMERGENCIA 24/7</p>
                        <p class="text-xl font-bold">+51 947 375 986</p>
                    </div>
                </div>
            </div>
            
            <p class="text-xs text-center text-red-600">Disponible las 24 horas, los 7 días de la semana para casos de sistemas caídos o fallas críticas</p>
        </div>
        
        <div class="grid grid-cols-2 gap-4 mb-6">
            <div class="bg-white p-4 rounded-lg border">
                <h4 class="font-bold text-lg nazareno-text mb-3 text-center">Soporte Técnico Prioritario</h4>
                
                <div class="space-y-3">
                    <div class="flex items-center">
                        <div class="w-8 h-8 rounded-full bg-purple-100 text-purple-600 flex items-center justify-center mr-3">
                            <i class="fas fa-phone"></i>
                        </div>
                        <div>
                            <p class="text-xs font-bold">Teléfono / WhatsApp</p>
                            <p class="text-sm">+51 947 375 986</p>
                        </div>
                    </div>
                    
                    <div class="flex items-center">
                        <div class="w-8 h-8 rounded-full bg-blue-100 text-blue-600 flex items-center justify-center mr-3">
                            <i class="fas fa-envelope"></i>
                        </div>
                        <div>
                            <p class="text-xs font-bold">Correo Electrónico</p>
                            <p class="text-sm">goby.agencia@gmail.com</p>
                        </div>
                    </div>
                    
                    <div class="flex items-center">
                        <div class="w-8 h-8 rounded-full bg-green-100 text-green-600 flex items-center justify-center mr-3">
                            <i class="fas fa-clock"></i>
                        </div>
                        <div>
                            <p class="text-xs font-bold">Horario Regular</p>
                            <p class="text-sm">Lun-Vie: 9:00 AM - 2:00 PM</p>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="bg-white p-4 rounded-lg border">
                <h4 class="font-bold text-lg nazareno-text mb-3 text-center">Administración Hermandad</h4>
                
                <div class="space-y-4">
                    <div>
                        <p class="text-xs font-bold text-gray-500">Secretaría</p>
                        <div class="flex items-center mt-1">
                            <i class="fas fa-user-circle text-gray-400 mr-2"></i>
                            <p class="text-sm">Contacto según organización interna</p>
                        </div>
                    </div>
                    
                    <div>
                        <p class="text-xs font-bold text-gray-500">Tesorería</p>
                        <div class="flex items-center mt-1">
                            <i class="fas fa-user-circle text-gray-400 mr-2"></i>
                            <p class="text-sm">Contacto según organización interna</p>
                        </div>
                    </div>
                    
                    <div>
                        <p class="text-xs font-bold text-gray-500">Mayordomía</p>
                        <div class="flex items-center mt-1">
                            <i class="fas fa-user-tie text-gray-400 mr-2"></i>
                            <p class="text-sm">Contacto directo interno</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="bg-blue-50 p-4 rounded-lg border border-blue-200">
            <h4 class="font-bold text-blue-800 mb-2"><i class="fas fa-info-circle mr-2"></i> Información para Reportar Problemas</h4>
            <p class="text-xs mb-2">Al contactar al soporte técnico, tenga disponible la siguiente información:</p>
            <ul class="text-xs list-disc ml-4 space-y-1">
                <li>Nombre de usuario y rol en el sistema</li>
                <li>Módulo donde ocurre el problema</li>
                <li>Descripción detallada del error</li>
                <li>Pasos para reproducir el problema</li>
                <li>Capturas de pantalla (si es posible)</li>
                <li>Navegador y sistema operativo utilizado</li>
            </ul>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Hermandad del Señor de los Milagros de Arequipa</span>
        <span>Página 22</span>
    </div>
</div>

<!-- PÁGINA 23: PÁGINA FINAL -->
<div class="page">
    <div class="page-header">
        <span class="font-title text-sm text-dorado">FIN DEL MANUAL</span>
        <span class="text-xs opacity-70">23</span>
    </div>
    
    <div class="page-content flex flex-col items-center justify-center text-center">
        <div class="w-32 h-32 rounded-full nazareno-bg text-white flex items-center justify-center text-4xl mb-8">
            <i class="fas fa-check"></i>
        </div>
        
        <h2 class="font-title text-3xl nazareno-text font-bold mb-4">Manual Completado</h2>
        
        <div class="w-48 h-1 dorado-bg mb-6"></div>
        
        <p class="text-lg mb-6 max-w-lg">
            Ha llegado al final del Manual de Usuario del Sistema Administrativo Web de la Hermandad del Señor de los Milagros de Arequipa.
        </p>
        
        <div class="bg-purple-50 p-6 rounded-lg border border-purple-200 max-w-lg mb-8">
            <h3 class="font-bold text-lg nazareno-text mb-3">Recuerde:</h3>
            <ul class="text-sm text-left space-y-2">
                <li class="flex items-start">
                    <i class="fas fa-key dorado-text mt-1 mr-2"></i>
                    <span>Mantenga sus credenciales de acceso en un lugar seguro</span>
                </li>
                <li class="flex items-start">
                    <i class="fas fa-save dorado-text mt-1 mr-2"></i>
                    <span>Realice respaldos periódicos de información importante</span>
                </li>
                <li class="flex items-start">
                    <i class="fas fa-user-shield dorado-text mt-1 mr-2"></i>
                    <span>Utilice solo las funciones correspondientes a su rol asignado</span>
                </li>
                <li class="flex items-start">
                    <i class="fas fa-history dorado-text mt-1 mr-2"></i>
                    <span>El sistema registra todas las acciones para auditoría</span>
                </li>
            </ul>
        </div>
        
        <div class="mt-8 p-4 bg-gradient-to-r from-purple-600 to-blue-600 text-white rounded-lg max-w-lg">
            <p class="font-bold text-lg mb-1">¡Gracias por utilizar nuestro sistema!</p>
            <p class="text-sm">Para cualquier duda o consulta adicional, no dude en contactar al soporte técnico.</p>
        </div>
    </div>
    
    <div class="page-footer">
        <span>Manual de Usuario - Sistema Administrativo Web - Versión 1.0 - Diciembre 2025</span>
        <span>Página 23</span>
    </div>
</div>

</body>
</html>`
}

// Función principal del endpoint
export default defineEventHandler(async (event: H3Event) => {
  try {
    console.log('Iniciando generación de PDF del manual de usuario...')
    
    // Obtener el HTML del manual
    const htmlContent = getManualHTML()
    
    // Configurar Puppeteer para producción (con puppeteer-core)
    let browser
    try {
      // Intenta usar puppeteer si está instalado
      browser = await puppeteer.launch({
        headless: 'new',
        args: ['--no-sandbox', '--disable-setuid-sandbox'],
        executablePath: process.env.PUPPETEER_EXECUTABLE_PATH || undefined
      })
    } catch (error) {
      console.error('Error al lanzar Puppeteer:', error)
      throw new Error('No se pudo inicializar Puppeteer. Verifica la instalación.')
    }
    
    const page = await browser.newPage()
    
    // Configurar el viewport para formato A4
    await page.setViewport({
      width: 1240,
      height: 1754,
      deviceScaleFactor: 2
    })
    
    // Establecer el contenido HTML
    await page.setContent(htmlContent, {
      waitUntil: 'networkidle0'
    })
    
    // Esperar a que las fuentes y recursos se carguen
    await page.evaluateHandle('document.fonts.ready')
    await new Promise(resolve => setTimeout(resolve, 1000))
    
    // Generar el PDF
    const pdfBuffer = await page.pdf({
      format: 'A4',
      printBackground: true,
      margin: {
        top: '0.5in',
        right: '0.5in',
        bottom: '0.5in',
        left: '0.5in'
      },
      displayHeaderFooter: false,
      preferCSSPageSize: true
    })
    
    // Cerrar el navegador
    await browser.close()
    
    // Configurar los headers para la descarga
    setResponseHeaders(event, {
      'Content-Type': 'application/pdf',
      'Content-Disposition': 'attachment; filename="Manual_de_Usuario_Hermandad_Milagros.pdf"',
      'Content-Length': pdfBuffer.length.toString()
    })
    
    console.log('PDF generado exitosamente')
    return pdfBuffer
    
  } catch (error: any) {
    console.error('Error al generar el PDF:', error)
    
    // Devolver un error más descriptivo
    throw createError({
      statusCode: 500,
      statusMessage: 'Error interno del servidor',
      message: `No se pudo generar el PDF: ${error.message}`
    })
  }
})