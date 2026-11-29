-- ============================================================================
-- PROYECTO: Sistema de monitoreo de estacionamiento universitario (UPB)
-- ARCHIVO: 02_seed_victoria.sql (Población individual: 50 registros)
-- DESCRIPCIÓN: Inserción de 50 registros utilizando subconsultas dinámicas para garantizar compatibilidad en la integración colaborativa.
-- ============================================================================

BEGIN;

-- ----------------------------------------------------------------------------
-- 1. ZONAS DE ESTACIONAMIENTO (3 registros)
-- ----------------------------------------------------------------------------
INSERT INTO zonas_estacionamiento (nombre_zona, capacidad_total, descripcion_ubicacion, activa) VALUES
('Zona A - Alumnos Norte', 40, 'Estacionamiento interno principal frente al edificio académico A', true),
('Zona B - Docentes y Administrativos', 20, 'Área techada lateral junto a rectoría y dirección académica', true),
('Zona C - Motocicletas y Bicicletas', 30, 'Bahía pavimentada junto a la caseta de vigilancia principal', true);

-- ----------------------------------------------------------------------------
-- 2. NODOS IOT ESP32-CAM (3 registros)
-- ----------------------------------------------------------------------------
INSERT INTO nodos_iot (id_zona, codigo_identificador, mac_address, api_key_hash, intervalo_sueno_seg, estado_operativo, fecha_instalacion) VALUES
((SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona A - Alumnos Norte'), 'ESP32-UPB-V01', '24:6F:28:1A:B1:01', 'sha256$9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a01', 300, 'activo', '2026-10-15'),
((SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona B - Docentes y Administrativos'), 'ESP32-UPB-V02', '24:6F:28:1A:B1:02', 'sha256$4b227777d4dd1fc61c6f884f48641d02b4d121d3fd328cb08b5531fcacdabf8a', 300, 'activo', '2026-10-16'),
((SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona C - Motocicletas y Bicicletas'), 'ESP32-UPB-V03', '24:6F:28:1A:B1:03', 'sha256$ef2d127de37b942baad06145e54b0c619a1f22327b2ebbcfbec78f5564afe39d', 600, 'mantenimiento', '2026-10-18');

-- ----------------------------------------------------------------------------
-- 3. USUARIOS DEL SISTEMA (4 registros)
-- ----------------------------------------------------------------------------
INSERT INTO usuarios (id_perfil, nombre_completo, correo, password_hash, activo, fecha_registro) VALUES
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Administrador'), 'Victoria Piña Poot', 'victoria.pina@upb.edu.mx', '$2b$12$KIX/x3V9G1a8fL5m0pQr9O1yU2vW3xY4zA5bC6dE7fG8hI9jK0lM1', true, '2026-10-10 08:00:00-05'),
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Operador'), 'Roberto Carlos Méndez Tuz', 'vigilancia.norte@upb.edu.mx', '$2b$12$L9Y/y4W0H2b9gM6n1qRs0P2zV3wX4yZ5aB6cD7eF8gH9iJ0kL1mN2', true, '2026-10-12 09:15:00-05'),
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Consulta'), 'Elena Sofía Cauich Chan', 'elena.cauich@upb.edu.mx', '$2b$12$M0Z/z5X1I3c0hN7o2rSt1Q3aW4xY5zA6bC7dE8fG9hI0jK1lM2nO3', true, '2026-10-20 11:30:00-05'),
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Consulta'), 'Marco Antonio Balam Pech', 'marco.balam@upb.edu.mx', '$2b$12$N1A/a6Y2J4d1iO8p3sTu2R4bX5yZ6aB7cD8eF9gH0iJ1kL2mN3oP4', true, '2026-10-22 14:45:00-05');

-- ----------------------------------------------------------------------------
-- 4. BITÁCORA DE ACCESOS (6 registros)
-- ----------------------------------------------------------------------------
INSERT INTO bitacora_accesos (id_usuario, direccion_ip, exitoso, fecha_intento) VALUES
((SELECT id_usuario FROM usuarios WHERE correo = 'victoria.pina@upb.edu.mx'), '192.168.10.14', true, '2026-11-10 07:05:12-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.norte@upb.edu.mx'), '192.168.10.25', false, '2026-11-10 07:10:04-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.norte@upb.edu.mx'), '192.168.10.25', true, '2026-11-10 07:10:45-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'elena.cauich@upb.edu.mx'), '10.10.45.88', true, '2026-11-10 07:50:30-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'marco.balam@upb.edu.mx'), '10.10.48.102', true, '2026-11-11 08:15:20-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'victoria.pina@upb.edu.mx'), '192.168.10.14', true, '2026-11-11 16:40:00-05');

-- ----------------------------------------------------------------------------
-- 5. REGISTROS DE MONITOREO E INFERENCIA YOLO (24 registros)
-- ----------------------------------------------------------------------------
-- Lecturas del Nodo ESP32-UPB-V01 (Zona A - Capacidad: 40) - 10 lecturas
INSERT INTO registros_monitoreo (id_nodo, vehiculos_detectados, confianza_ia_promedio, tiempo_inferencia_ms, voltaje_bateria, rssi_wifi, ruta_imagen_temp, fecha_captura) VALUES
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V01'), 8,  0.942, 310, 4.12, -58, '/tmp/captures/v01_0700.jpg', '2026-11-11 07:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V01'), 19, 0.918, 335, 4.10, -60, '/tmp/captures/v01_0730.jpg', '2026-11-11 07:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V01'), 34, 0.895, 360, 4.08, -61, '/tmp/captures/v01_0800.jpg', '2026-11-11 08:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V01'), 39, 0.884, 385, 4.05, -62, '/tmp/captures/v01_0830.jpg', '2026-11-11 08:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V01'), 40, 0.876, 390, 4.01, -63, '/tmp/captures/v01_0900.jpg', '2026-11-11 09:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V01'), 40, 0.871, 395, 3.98, -64, '/tmp/captures/v01_1000.jpg', '2026-11-11 10:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V01'), 36, 0.890, 355, 3.94, -60, '/tmp/captures/v01_1100.jpg', '2026-11-11 11:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V01'), 28, 0.912, 340, 3.89, -59, '/tmp/captures/v01_1200.jpg', '2026-11-11 12:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V01'), 22, 0.925, 325, 3.85, -58, '/tmp/captures/v01_1300.jpg', '2026-11-11 13:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V01'), 11, 0.938, 315, 3.82, -57, '/tmp/captures/v01_1400.jpg', '2026-11-11 14:00:00-05'),

-- Lecturas del Nodo ESP32-UPB-V02 (Zona B - Capacidad: 20) - 8 lecturas
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V02'), 4,  0.955, 290, 3.95, -52, '/tmp/captures/v02_0700.jpg', '2026-11-11 07:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V02'), 11, 0.940, 305, 3.92, -54, '/tmp/captures/v02_0800.jpg', '2026-11-11 08:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V02'), 17, 0.928, 320, 3.88, -55, '/tmp/captures/v02_0900.jpg', '2026-11-11 09:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V02'), 19, 0.915, 330, 3.84, -56, '/tmp/captures/v02_1000.jpg', '2026-11-11 10:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V02'), 20, 0.910, 335, 3.79, -55, '/tmp/captures/v02_1100.jpg', '2026-11-11 11:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V02'), 18, 0.922, 325, 3.75, -54, '/tmp/captures/v02_1200.jpg', '2026-11-11 12:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V02'), 14, 0.934, 310, 3.71, -53, '/tmp/captures/v02_1300.jpg', '2026-11-11 13:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V02'), 9,  0.948, 295, 3.68, -52, '/tmp/captures/v02_1400.jpg', '2026-11-11 14:00:00-05'),

-- Lecturas del Nodo ESP32-UPB-V03 (Zona C - Capacidad: 30) - 6 lecturas (batería degradándose)
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V03'), 6,  0.865, 410, 3.55, -74, '/tmp/captures/v03_0700.jpg', '2026-11-11 07:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V03'), 15, 0.840, 430, 3.48, -76, '/tmp/captures/v03_0800.jpg', '2026-11-11 08:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V03'), 23, 0.815, 445, 3.41, -78, '/tmp/captures/v03_0900.jpg', '2026-11-11 09:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V03'), 25, 0.790, 460, 3.35, -79, '/tmp/captures/v03_1000.jpg', '2026-11-11 10:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V03'), 21, 0.745, 480, 3.28, -81, '/tmp/captures/v03_1100.jpg', '2026-11-11 11:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V03'), 18, 0.710, 495, 3.22, -83, '/tmp/captures/v03_1200.jpg', '2026-11-11 12:00:00-05');

-- ----------------------------------------------------------------------------
-- 6. ALERTAS DE NODOS (5 registros)
-- ----------------------------------------------------------------------------
INSERT INTO alertas_nodos (id_nodo, tipo_alerta, descripcion, atendida, fecha_alerta) VALUES
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V01'), 'sobrecupo', 'Zona A alcanzó el 100% de su capacidad (40/40 vehículos detectados).', true, '2026-11-11 09:00:05-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V02'), 'sobrecupo', 'Zona B alcanzó el 100% de su capacidad (20/20 vehículos detectados).', true, '2026-11-11 11:00:05-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V03'), 'bateria_baja', 'Voltaje de celdas 18650 por debajo del umbral preventivo (3.35V).', false, '2026-11-11 10:00:10-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V03'), 'senal_debil', 'Nivel de señal Wi-Fi crítico (-83 dBm) dificultando envío de telemetría.', false, '2026-11-11 12:00:12-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-V03'), 'bateria_baja', 'Voltaje crítico de batería en 3.22V; nodo pasado a mantenimiento.', false, '2026-11-11 12:05:00-05');

-- ----------------------------------------------------------------------------
-- 7. HISTORIAL DE REPORTES GENERADOS (5 registros)
-- ----------------------------------------------------------------------------
INSERT INTO historial_reportes (id_usuario, id_zona, tipo_reporte, fecha_inicio_rango, fecha_fin_rango, formato_exportacion, fecha_generacion) VALUES
((SELECT id_usuario FROM usuarios WHERE correo = 'victoria.pina@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona A - Alumnos Norte'), 'ocupacion_diaria', '2026-11-11 07:00:00-05', '2026-11-11 14:00:00-05', 'PDF', '2026-11-11 14:30:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'victoria.pina@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona C - Motocicletas y Bicicletas'), 'salud_baterias', '2026-11-11 07:00:00-05', '2026-11-11 12:00:00-05', 'CSV', '2026-11-11 14:35:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.norte@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona A - Alumnos Norte'), 'horas_pico', '2026-11-10 07:00:00-05', '2026-11-11 14:00:00-05', 'PDF', '2026-11-11 15:00:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.norte@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona B - Docentes y Administrativos'), 'ocupacion_diaria', '2026-11-11 07:00:00-05', '2026-11-11 14:00:00-05', 'PDF', '2026-11-11 15:10:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'victoria.pina@upb.edu.mx'), NULL, 'incidencias_nodos', '2026-11-01 00:00:00-05', '2026-11-11 23:59:59-05', 'CSV', '2026-11-11 16:45:00-05');

COMMIT;
