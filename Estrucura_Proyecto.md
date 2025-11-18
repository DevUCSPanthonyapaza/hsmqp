pages/
├── fiscalizacion/
│   ├── index.vue                    # Dashboard principal
│   ├── nuevo.vue                    # Crear nuevo caso
│   ├── casos/
│   │   ├── [id]/
│   │   │   ├── index.vue            # Detalle del caso
│   │   │   └── sancion.vue          # Aplicar sanción al caso
│   │   └── index.vue                # Lista de todos los casos
│   ├── sanciones/
│   │   ├── [id]/
│   │   │   └── index.vue            # Detalle de sanción
│   │   └── index.vue                # Lista de sanciones
│   └── revocaciones/
│       ├── [id]/
│       │   └── index.vue            # Detalle de revocación
│       └── index.vue                # Lista de revocaciones



api/
├── fiscalizacion/
│   ├── casos/
│   │   ├── index.get.ts
│   │   ├── index.post.ts
│   │   ├── [id]/
│   │   │   ├── index.get.ts
│   │   │   ├── index.post.ts
│   │   │   ├── index.delete.ts
│   │   │   ├── docevidencias.post.ts
│   │   │   └── sancion.post.ts
│   ├── sanciones/
│   │   ├── index.get.ts
│   │   ├── [id].get.ts
│   │   ├── [id]/
│   │   │   ├── levantar.post.ts
│   │   │   ├── notificar.post.ts
│   │   │   └── reporte.get.ts
│   │   ├── tipos.get.ts
│   │   └── vigentes.get.ts
│   ├── revocaciones/
│   │   ├── index.get.ts
│   │   ├── index.post.ts
│   │   ├── [id].get.ts
│   │   ├── [id]/
│   │   │   └── evaluar.post.ts
│   │   └── pendientes.get.ts
│   ├── estadisticas.get.ts
│   └── actividades.get.ts


Base de datos para fiscalizacion views revisar cuando implementes

-- =============================================
-- VISTAS ÚTILES
-- =============================================

-- Vista para estadísticas de fiscalización
CREATE VIEW v_fiscalizacion_estadisticas AS
SELECT 
    COUNT(*) as total_casos,
    SUM(CASE WHEN estado = 'investigacion' THEN 1 ELSE 0 END) as casos_investigacion,
    SUM(CASE WHEN estado = 'sancionado' THEN 1 ELSE 0 END) as casos_sancionados,
    SUM(CASE WHEN estado = 'resuelto' THEN 1 ELSE 0 END) as casos_resueltos,
    SUM(CASE WHEN estado = 'archivado' THEN 1 ELSE 0 END) as casos_archivados,
    (SELECT COUNT(*) FROM fiscalizacion_sanciones WHERE estado = 'vigente') as sanciones_vigentes,
    (SELECT COUNT(*) FROM fiscalizacion_revocaciones WHERE estado = 'pendiente') as revocaciones_pendientes,
    (SELECT COUNT(*) FROM fiscalizacion_casos WHERE fecha_reporte >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)) as casos_este_mes
FROM fiscalizacion_casos;

-- Vista para sanciones vigentes con información del hermano
CREATE VIEW v_fiscalizacion_sanciones_vigentes AS
SELECT 
    s.id,
    s.tipo_sancion_id,
    ts.nombre as tipo_sancion,
    s.descripcion,
    s.hermano_id,
    cd.nombres as hermano_nombres,
    cd.apellidos as hermano_apellidos,
    CONCAT(cd.nombres, ' ', cd.apellidos) as hermano_nombre,
    cd.fecha_ingreso_cuadrilla,  -- Cambiado de cuadrilla a fecha_ingreso_cuadrilla
    s.fecha_inicio,
    s.fecha_fin,
    s.duracion_dias,
    DATEDIFF(s.fecha_fin, CURDATE()) as dias_restantes,
    s.estado,
    s.caso_id,
    c.titulo as caso_titulo
FROM fiscalizacion_sanciones s
INNER JOIN fiscalizacion_tipos_sancion ts ON s.tipo_sancion_id = ts.id
INNER JOIN colegiado_data cd ON s.hermano_id = cd.colegiado_id
INNER JOIN fiscalizacion_casos c ON s.caso_id = c.id
WHERE s.estado = 'vigente' AND s.fecha_fin >= CURDATE();

-- Vista para revocaciones pendientes
CREATE VIEW v_fiscalizacion_revocaciones_pendientes AS
SELECT 
    r.id,
    r.sancion_id,
    r.hermano_id,
    CONCAT(cd.nombres, ' ', cd.apellidos) as hermano_nombre,
    cd.fecha_ingreso_cuadrilla,  -- Cambiado de cuadrilla a fecha_ingreso_cuadrilla
    r.motivo,
    r.fecha_solicitud,
    r.estado,
    r.prioridad,
    s.tipo_sancion_id,
    ts.nombre as tipo_sancion,
    DATEDIFF(CURDATE(), r.fecha_solicitud) as dias_pendientes
FROM fiscalizacion_revocaciones r
INNER JOIN colegiado_data cd ON r.hermano_id = cd.colegiado_id
INNER JOIN fiscalizacion_sanciones s ON r.sancion_id = s.id
INNER JOIN fiscalizacion_tipos_sancion ts ON s.tipo_sancion_id = ts.id
WHERE r.estado = 'pendiente';


-----------------------Modulo de fiscalizacion------------------
Promt en general
- Se esta trabajando con useFiscalizacion
- No se usa types, todo se centraliza en useFiscalizacion

Para el index.vue
- Primero conectar al endpoint
- Obtener estadísticas generales
- Obtener lista de casos con filtros
- Obtener lista de sanciones vigentes
- Obtener lista de revocaciones pendientes
- Obtener lista de actividad reciente
- conectar el boton nuevo caso a la ruta /fiscalizacion/nuevo
- Conectar ver detalle caso a la ruta /fiscalizacion/casos/id/index.vue
- Conectar aplicar sancion a la ruta /fiscalizacion/casos/id/sancion.vue
- Conectar ver detalle de la seccion de sanciones vigentes a la ruta /fiscalizacion/sanciones/id.vue
- Conectar revisar revocacion a la ruta /fiscalizacion/revocaciones/id.vue
- Formatear fechas y tiempos adecuadamente
- Implementar lógica de progreso basada en el estado del caso

Para el nuevo.vue
- Conectar al endpoint correspondiente
- El select de Selecionar hermano se debe de conectar al endpoint de hermanos segun la base de datos, te voy a pasar la base de datos y debes crear el endpoint
- Luego de crear el endpoint debes conectar el select al endpoint creado
- Verificar que exista una tabla para subir los archivos o la ruta
- Para los archivos crear una ruta de fiscalizacion/upload donde se puedan subir los archivos y guardar la ruta en la base de datos
- Al crear el paso debe de direccionar al detalle del caso creado
- Verificar que los datos se guarden correctamente en la base de datos
- 

Para detalle de caso
- Conectar al endpoint real para obtener los datos del caso.
- Implementar las funciones de descarga y notificación.
- Integrar con el sistema de rutas real para la navegación.
- El boton de aplicar sancion debe redirigir a la pagina de aplicacion de sancion pages/fiscalizacion/casos/[id]/sancion.
- El boton de gestionar revocacion debe redirigir a la pagina pages/fiscalizacion/revocacion/[id].
- El boton de ver detalle sancion debe redirigir a la pagina pages/fiscalizacion/sanciones/[id].
-  dar funcionalidad a agregar evidencia conectar con la base de datos con la tabla de fiscalizacion_evidencias
- Dar funcionalidad a archivar caso conectar con la base de datos con la tabla de fiscalizacion_casos
- Dar funcionalidad a agregar seguimiento conectar con la base de datos con la tabla de fiscalizacion_seguimientos
- Dar funcionalidad a generar reporte conectar con el sistema de reportes
- Dar funcionalidad a notificar hermano conectar a la tabla de fiscalizacion_notificaciones
- Agregar la seccion de notificaciones en el sidebar con un boton para ver el historial de notificaciones enviadas al hermano
- Conectar al endpoint real para obtener los datos del caso.
- Capturar el usuario y determinar si es mayordomo o fiscalizador para mostrar opciones segun el rol.
- El superadministrador puede ver todas las opciones.
- El fiscalizador puede aplicar sanciones, agregar seguimientos y archivar casos.
- El mayordomo solo puede ver el caso y generar reportes.


Para id/sancion.vue
- conectar al endpoint correspondiente para ver la finroacion de caso y aplicar la sancion
- conectar el tipo de sancion al endpoint correspondiente para obtener los tipos de sancion disponibles
- implementar la logica para guardar el borrador y aplicar la sancion mediante llamadas a la API
- conectar la notificacion a la tabla de fiscalizacion_notificaciones dirigida al mayordomo y guardarlo como actividad en la tabla de fiscalizacion_actividades y fiscalizacion_historial_sanciones
- Implementar el guardar borrador y tambien implementar el boton de aplicar sancion
- 



Para sanciones/id
- Conectar al endpoint correspondiente
- El boton de solicitar revocacion conectar al endpoint correspondiente
- El boton de gestionar revocacion enviar a la pagina pages/fiscalizacion/sanciones/[id]/evaluar.vue
- La pestaña mostrar la inforacion de la sancion y conectar a la tabla de fiscalizacion_sanciones
- La pestaña de revocaciones conectar a la tabla fiscalizacion_revocaciones
- La pestaña de historial conectar a la tabla fiscalizacion_sanciones_historial
- La seccion de hermano sancionado conectar a la tabla de colegiado_data, estados, colegiado_categorias y demas tablas necesarias
- En la seccion de Informacion de aplicacion conectar al usuario que aplico la sancion en la tabla users
- El formulario de solicitar revocacion conectar al endpoint correspondiente para crear una nueva revocacion
- El boton de notificar hermano conectar al endpoint correspondiente para enviar la notificacion y conectar a la tabla de fiscalizacion_notificaciones
- El boton de generar reporte conectar al endpoint correspondiente para generar el reporte
- El boton de levantar sancion conectar al endpoint correspondiente para actualizar el estado de la sancion
- Cada que se solicitice, gestione (rechazar solicitud de revocacion) o levante una sancion agregar un nuevo registro en la tabla fiscalizacion_historial_sanciones y automaticamente agregar a la tabla de fiscalizacion_notificaciones





----------------Para el dashboard--------------

pages/
├── api/
│   └── dashboard-general/
│       ├── index.get.ts          # Estadísticas generales
│       ├── hermanos.get.ts       # Datos de hermanos
│       ├── tesoreria.get.ts      # Datos financieros
│       ├── documentos.get.ts     # Gestión documental
│       ├── eventos.get.ts        # Eventos y calendario
│       └── reportes.get.ts       # Reportes y analytics