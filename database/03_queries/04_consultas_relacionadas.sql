-- ============================================================================
-- PROYECTO: Sistema de monitoreo de estacionamiento universitario (UPB)
-- ARCHIVO: 03_consultas.sql (10 consultas relacionales para el Punto 9)
-- ============================================================================

-- CONSULTA 1: Disponibilidad y porcentaje de ocupación por lectura en cada zona
-- Objetivo: Calcular los cajones disponibles y el porcentaje de saturación uniendo zonas, nodos y registros.
-- Utilidad: Alimenta el tablero en tiempo real para indicar a los conductores si hay espacio antes de entrar.
SELECT 
    z.nombre_zona,
    n.codigo_identificador AS nodo,
    z.capacidad_total,
    r.vehiculos_detectados,
    (z.capacidad_total - r.vehiculos_detectados) AS cajones_disponibles,
    ROUND((r.vehiculos_detectados::NUMERIC / z.capacidad_total) * 100, 1) AS porcentaje_ocupacion,
    r.fecha_captura
FROM registros_monitoreo r
INNER JOIN nodos_iot n ON r.id_nodo = n.id_nodo
INNER JOIN zonas_estacionamiento z ON n.id_zona = z.id_zona
WHERE z.activa = true
ORDER BY r.fecha_captura DESC, porcentaje_ocupacion DESC;

-- CONSULTA 2: Promedio y pico máximo de vehículos detectados por zona
-- Objetivo: Obtener métricas agregadas (COUNT, AVG, MAX, MIN) del flujo vehicular por cada zona de estacionamiento.
-- Utilidad: Permite a la administración identificar qué áreas sufren mayor saturación histórica.
SELECT 
    z.nombre_zona,
    z.capacidad_total,
    COUNT(r.id_registro) AS total_lecturas,
    ROUND(AVG(r.vehiculos_detectados), 1) AS promedio_vehiculos,
    MAX(r.vehiculos_detectados) AS pico_maximo_vehiculos,
    MIN(r.vehiculos_detectados) AS minimo_vehiculos
FROM zonas_estacionamiento z
INNER JOIN nodos_iot n ON z.id_zona = n.id_zona
INNER JOIN registros_monitoreo r ON n.id_nodo = r.id_nodo
GROUP BY z.id_zona, z.nombre_zona, z.capacidad_total
ORDER BY promedio_vehiculos DESC;

-- CONSULTA 3: Diagnóstico de salud energética (baterías 18650) y red Wi-Fi por nodo
-- Objetivo: Evaluar el voltaje mínimo/promedio y señal Wi-Fi de los nodos que presentan desgaste energético (HAVING < 4.0V).
-- Utilidad: Previene caídas del sistema programando el cambio de baterías 18650 antes de que el ESP32-CAM se apague.
SELECT 
    n.codigo_identificador,
    n.mac_address,
    z.nombre_zona,
    n.estado_operativo,
    MIN(r.voltaje_bateria) AS voltaje_minimo,
    ROUND(AVG(r.voltaje_bateria), 2) AS voltaje_promedio,
    ROUND(AVG(r.rssi_wifi), 1) AS promedio_rssi_dbm
FROM nodos_iot n
INNER JOIN zonas_estacionamiento z ON n.id_zona = z.id_zona
INNER JOIN registros_monitoreo r ON n.id_nodo = r.id_nodo
GROUP BY n.id_nodo, n.codigo_identificador, n.mac_address, z.nombre_zona, n.estado_operativo
HAVING MIN(r.voltaje_bateria) < 4.00
ORDER BY voltaje_minimo ASC;

-- CONSULTA 4: Alertas operativas pendientes de atención con ubicación física
-- Objetivo: Listar todas las alertas no atendidas vinculando el nodo afectado y la zona donde se ubica.
-- Utilidad: Muestra al personal de soporte técnico y vigilancia qué cámaras requieren revisión física inmediata.
SELECT 
    a.id_alerta,
    a.tipo_alerta,
    a.descripcion,
    a.fecha_alerta,
    n.codigo_identificador AS nodo_afectado,
    n.estado_operativo,
    z.nombre_zona
FROM alertas_nodos a
INNER JOIN nodos_iot n ON a.id_nodo = n.id_nodo
INNER JOIN zonas_estacionamiento z ON n.id_zona = z.id_zona
WHERE a.atendida = false
ORDER BY a.fecha_alerta DESC;

-- CONSULTA 5: Rendimiento del modelo de visión artificial (YOLO) por zona
-- Objetivo: Analizar la certeza promedio de detección y los tiempos de inferencia en milisegundos por cada cámara.
-- Utilidad: Ayuda a detectar si una lente está sucia, desalineada o con contraluz cuando baja la confianza de la IA.
SELECT 
    z.nombre_zona,
    n.codigo_identificador,
    COUNT(r.id_registro) AS capturas_procesadas,
    ROUND(AVG(r.confianza_ia_promedio) * 100, 2) AS confianza_promedio_pct,
    MIN(r.tiempo_inferencia_ms) AS inferencia_min_ms,
    ROUND(AVG(r.tiempo_inferencia_ms), 0) AS inferencia_promedio_ms,
    MAX(r.tiempo_inferencia_ms) AS inferencia_max_ms
FROM nodos_iot n
INNER JOIN zonas_estacionamiento z ON n.id_zona = z.id_zona
INNER JOIN registros_monitoreo r ON n.id_nodo = r.id_nodo
GROUP BY z.nombre_zona, n.codigo_identificador
ORDER BY confianza_promedio_pct ASC;

-- CONSULTA 6: Auditoría de accesos e intentos de inicio de sesión por usuario y perfil
-- Objetivo: Contabilizar los inicios de sesión exitosos y fallidos asociando a cada usuario con su rol.
-- Utilidad: Garantiza la seguridad del panel administrativo detectando intentos de acceso no autorizados.
SELECT 
    u.nombre_completo,
    u.correo,
    p.nombre_perfil AS rol,
    COUNT(b.id_acceso) AS total_intentos_login,
    SUM(CASE WHEN b.exitoso = true THEN 1 ELSE 0 END) AS accesos_exitosos,
    SUM(CASE WHEN b.exitoso = false THEN 1 ELSE 0 END) AS accesos_fallidos,
    MAX(b.fecha_intento) AS ultimo_acceso
FROM usuarios u
INNER JOIN perfiles p ON u.id_perfil = p.id_perfil
LEFT JOIN bitacora_accesos b ON u.id_usuario = b.id_usuario
GROUP BY u.id_usuario, u.nombre_completo, u.correo, p.nombre_perfil
ORDER BY total_intentos_login DESC;

-- CONSULTA 7: Matriz de control de acceso basado en roles (RBAC)
-- Objetivo: Consultar qué permisos específicos (ver, crear, editar, eliminar) tiene cada perfil sobre cada módulo.
-- Utilidad: El backend utiliza esta consulta al iniciar sesión para construir el menú dinámico y proteger las rutas.
SELECT 
    p.nombre_perfil,
    m.nombre_modulo,
    m.ruta_ui,
    pp.puede_ver,
    pp.puede_crear,
    pp.puede_editar,
    pp.puede_eliminar
FROM permisos_perfil pp
INNER JOIN perfiles p ON pp.id_perfil = p.id_perfil
INNER JOIN modulos m ON pp.id_modulo = m.id_modulo
WHERE pp.puede_ver = true
ORDER BY p.id_perfil ASC, m.id_modulo ASC;

-- CONSULTA 8: Trazabilidad de reportes exportados por usuario y zona (con LEFT JOIN)
-- Objetivo: Mostrar el historial de reportes generados, quién los solicitó, su rol y si aplican a una zona o a todas.
-- Utilidad: Audita la descarga de información estadística para la toma de decisiones en la universidad.
SELECT 
    hr.id_reporte,
    u.nombre_completo AS generado_por,
    p.nombre_perfil AS rol_usuario,
    COALESCE(z.nombre_zona, 'Todas las zonas (Global)') AS zona_analizada,
    hr.tipo_reporte,
    hr.formato_exportacion,
    hr.fecha_generacion
FROM historial_reportes hr
INNER JOIN usuarios u ON hr.id_usuario = u.id_usuario
INNER JOIN perfiles p ON u.id_perfil = p.id_perfil
LEFT JOIN zonas_estacionamiento z ON hr.id_zona = z.id_zona
ORDER BY hr.fecha_generacion DESC;

-- CONSULTA 9: Identificación de momentos críticos de saturación (>= 85% de capacidad)
-- Objetivo: Filtrar únicamente las lecturas donde la ocupación del estacionamiento superó el 85% de su límite físico.
-- Utilidad: Determina las horas pico exactas en las que los automóviles comienzan a quedarse sin lugar dentro del campus.
SELECT 
    z.nombre_zona,
    n.codigo_identificador,
    r.vehiculos_detectados,
    z.capacidad_total,
    ROUND((r.vehiculos_detectados::NUMERIC / z.capacidad_total) * 100, 1) AS porcentaje_saturacion,
    r.fecha_captura AS hora_critica
FROM registros_monitoreo r
INNER JOIN nodos_iot n ON r.id_nodo = n.id_nodo
INNER JOIN zonas_estacionamiento z ON n.id_zona = z.id_zona
WHERE (r.vehiculos_detectados::NUMERIC / z.capacidad_total) >= 0.85
ORDER BY porcentaje_saturacion DESC, r.fecha_captura ASC;

-- CONSULTA 10: Resumen integral de incidencias por zona de estacionamiento
-- Objetivo: Contar el total de alertas generadas en cada zona (incluyendo zonas sin alertas mediante LEFT JOIN).
-- Utilidad: Evalúa qué sectores del estacionamiento presentan más fallos técnicos o saturaciones recurrentes.
SELECT 
    z.nombre_zona,
    COUNT(DISTINCT n.id_nodo) AS cantidad_nodos_instalados,
    COUNT(a.id_alerta) AS total_alertas_registradas,
    SUM(CASE WHEN a.atendida = false THEN 1 ELSE 0 END) AS alertas_pendientes
FROM zonas_estacionamiento z
LEFT JOIN nodos_iot n ON z.id_zona = n.id_zona
LEFT JOIN alertas_nodos a ON n.id_nodo = a.id_nodo
GROUP BY z.id_zona, z.nombre_zona
ORDER BY total_alertas_registradas DESC;
