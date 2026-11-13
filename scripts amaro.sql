-- ============================================================================
-- PROYECTO: Sistema de monitoreo de estacionamiento universitario
-- ARCHIVO: 02_seed_individual.sql (Población individual: 50 registros exactos)
-- MOTOR: PostgreSQL
-- DESCRIPCIÓN: Inserción de 50 registros coherentes utilizando subconsultas 
--              dinámicas para evitar conflictos de llaves primarias y foráneas
--              durante la integración colaborativa (Paso 7).
-- ============================================================================

BEGIN;

-- ----------------------------------------------------------------------------
-- 1. ZONAS DE ESTACIONAMIENTO (3 registros)
-- ----------------------------------------------------------------------------
INSERT INTO zonas_estacionamiento (nombre_zona, capacidad_total, descripcion_ubicacion, activa) VALUES
('Zona D - Alumnos Sur', 45, 'Estacionamiento posterior junto a los laboratorios de ingeniería y talleres', true),
('Zona E - Visitantes y Eventos', 25, 'Área frontal contigua al auditorio universitario y acceso peatonal', true),
('Zona F - Servicios y Carga', 15, 'Patio lateral de maniobras junto al comedor y almacén general', true);

-- ----------------------------------------------------------------------------
-- 2. NODOS IOT ESP32-CAM (3 registros)
-- ----------------------------------------------------------------------------
INSERT INTO nodos_iot (id_zona, codigo_identificador, mac_address, api_key_hash, intervalo_sueno_seg, estado_operativo, fecha_instalacion) VALUES
((SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona D - Alumnos Sur'), 'ESP32-UPB-N04', '3C:71:BF:4D:C2:11', 'sha256$7a9b2c4d6e8f1a3b5c7d9e0f2a4b6c8d1e3f5a7b9c0d2e4f6a8b1c3d5e7f9a01', 300, 'activo', '2026-10-19'),
((SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona E - Visitantes y Eventos'), 'ESP32-UPB-N05', '3C:71:BF:4D:C2:12', 'sha256$8b0c3d5e7f9a2b4c6d8e0f1a3b5c7d9e2f4a6b8c0d1e3f5a7b9c2d4e6f8a0b12', 300, 'activo', '2026-10-20'),
((SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona F - Servicios y Carga'), 'ESP32-UPB-N06', '3C:71:BF:4D:C2:13', 'sha256$9c1d4e6f8a0b3c5d7e9f1a2b4c6d8e0f3a5b7c9d1e2f4a6b8c0d3e5f7a9b1c23', 600, 'mantenimiento', '2026-10-21');

-- ----------------------------------------------------------------------------
-- 3. USUARIOS DEL SISTEMA (4 registros)
-- ----------------------------------------------------------------------------
INSERT INTO usuarios (id_perfil, nombre_completo, correo, password_hash, activo, fecha_registro) VALUES
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Administrador'), 'Alejandro May Cen', 'alejandro.may@upb.edu.mx', '$2b$12$P2B/b7Z3K5e2jP9q4tUv3S5cY6zA7bC8dE9fG0hI1jK2lM3nO4pQ5', true, '2026-10-11 08:30:00-05'),
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Operador'), 'Lucía Fernanda Chí Pool', 'vigilancia.sur@upb.edu.mx', '$2b$12$Q3C/c8A4L6f3kQ0r5uVw4T6dZ7aB8cD9eF0gH1iJ2kL3mN4oP5qR6', true, '2026-10-13 09:00:00-05'),
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Consulta'), 'Daniel Eduardo Dzib Noh', 'daniel.dzib@upb.edu.mx', '$2b$12$R4D/d9B5M7g4lR1s6vWx5U7eA8bC9dE0fG1hI2jK3lM4nO5pQ6rS7', true, '2026-10-23 10:15:00-05'),
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Consulta'), 'Valeria Guadalupe Ucan Ek', 'valeria.ucan@upb.edu.mx', '$2b$12$S5E/e0C6N8h5mS2t7wXy6V8fB9cD0eF1gH2iJ3kL4mN5oP6qR7sT8', true, '2026-10-24 12:20:00-05');

-- ----------------------------------------------------------------------------
-- 4. BITÁCORA DE ACCESOS (6 registros)
-- ----------------------------------------------------------------------------
INSERT INTO bitacora_accesos (id_usuario, direccion_ip, exitoso, fecha_intento) VALUES
((SELECT id_usuario FROM usuarios WHERE correo = 'alejandro.may@upb.edu.mx'), '192.168.10.18', true, '2026-11-12 06:55:10-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.sur@upb.edu.mx'), '192.168.10.29', false, '2026-11-12 07:02:19-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.sur@upb.edu.mx'), '192.168.10.29', true, '2026-11-12 07:03:05-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'daniel.dzib@upb.edu.mx'), '10.10.52.14', true, '2026-11-12 07:45:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'valeria.ucan@upb.edu.mx'), '10.10.54.91', true, '2026-11-12 08:20:40-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'alejandro.may@upb.edu.mx'), '192.168.10.18', true, '2026-11-12 17:10:00-05');

-- ----------------------------------------------------------------------------
-- 5. REGISTROS DE MONITOREO E INFERENCIA IA (24 registros)
-- ----------------------------------------------------------------------------
-- Lecturas del Nodo ESP32-UPB-N04 (Zona D - Capacidad: 45) - 10 lecturas
INSERT INTO registros_monitoreo (id_nodo, vehiculos_detectados, confianza_ia_promedio, tiempo_inferencia_ms, voltaje_bateria, rssi_wifi, ruta_imagen_temp, fecha_captura) VALUES
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N04'), 10, 0.948, 305, 4.15, -56, '/tmp/captures/n04_0700.jpg', '2026-11-12 07:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N04'), 24, 0.925, 325, 4.12, -58, '/tmp/captures/n04_0730.jpg', '2026-11-12 07:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N04'), 38, 0.902, 350, 4.09, -60, '/tmp/captures/n04_0800.jpg', '2026-11-12 08:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N04'), 43, 0.889, 370, 4.06, -61, '/tmp/captures/n04_0830.jpg', '2026-11-12 08:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N04'), 45, 0.881, 385, 4.02, -62, '/tmp/captures/n04_0900.jpg', '2026-11-12 09:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N04'), 45, 0.878, 390, 3.99, -63, '/tmp/captures/n04_1000.jpg', '2026-11-12 10:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N04'), 41, 0.894, 360, 3.95, -60, '/tmp/captures/n04_1100.jpg', '2026-11-12 11:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N04'), 33, 0.915, 340, 3.91, -59, '/tmp/captures/n04_1200.jpg', '2026-11-12 12:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N04'), 25, 0.930, 320, 3.88, -57, '/tmp/captures/n04_1300.jpg', '2026-11-12 13:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N04'), 14, 0.941, 310, 3.85, -56, '/tmp/captures/n04_1400.jpg', '2026-11-12 14:00:00-05'),

-- Lecturas del Nodo ESP32-UPB-N05 (Zona E - Capacidad: 25) - 8 lecturas
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N05'), 5,  0.960, 285, 4.05, -50, '/tmp/captures/n05_0700.jpg', '2026-11-12 07:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N05'), 12, 0.945, 300, 4.01, -52, '/tmp/captures/n05_0800.jpg', '2026-11-12 08:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N05'), 21, 0.931, 315, 3.97, -53, '/tmp/captures/n05_0900.jpg', '2026-11-12 09:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N05'), 24, 0.920, 325, 3.93, -55, '/tmp/captures/n05_1000.jpg', '2026-11-12 10:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N05'), 25, 0.914, 330, 3.89, -54, '/tmp/captures/n05_1100.jpg', '2026-11-12 11:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N05'), 22, 0.926, 320, 3.85, -53, '/tmp/captures/n05_1200.jpg', '2026-11-12 12:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N05'), 16, 0.938, 305, 3.81, -51, '/tmp/captures/n05_1300.jpg', '2026-11-12 13:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N05'), 8,  0.952, 290, 3.78, -50, '/tmp/captures/n05_1400.jpg', '2026-11-12 14:00:00-05'),

-- Lecturas del Nodo ESP32-UPB-N06 (Zona F - Capacidad: 15) - 6 lecturas (con degradación de batería y señal)
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N06'), 3,  0.875, 405, 3.60, -72, '/tmp/captures/n06_0700.jpg', '2026-11-12 07:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N06'), 7,  0.850, 420, 3.52, -75, '/tmp/captures/n06_0800.jpg', '2026-11-12 08:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N06'), 11, 0.825, 440, 3.44, -77, '/tmp/captures/n06_0900.jpg', '2026-11-12 09:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N06'), 13, 0.795, 455, 3.36, -80, '/tmp/captures/n06_1000.jpg', '2026-11-12 10:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N06'), 12, 0.760, 475, 3.29, -82, '/tmp/captures/n06_1100.jpg', '2026-11-12 11:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N06'), 9,  0.720, 490, 3.24, -84, '/tmp/captures/n06_1200.jpg', '2026-11-12 12:00:00-05');

-- ----------------------------------------------------------------------------
-- 6. ALERTAS DE NODOS (5 registros)
-- ----------------------------------------------------------------------------
INSERT INTO alertas_nodos (id_nodo, tipo_alerta, descripcion, atendida, fecha_alerta) VALUES
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N04'), 'sobrecupo', 'Zona D alcanzó el 100% de su capacidad física (45/45 vehículos).', true, '2026-11-12 09:00:05-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N05'), 'sobrecupo', 'Zona E de visitantes alcanzó su cupo límite (25/25 vehículos).', true, '2026-11-12 11:00:05-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N06'), 'bateria_baja', 'Voltaje en celda 18650 descendió a 3.36V en el nodo de Zona F.', false, '2026-11-12 10:00:08-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N06'), 'senal_debil', 'Atenuación severa de Wi-Fi (-84 dBm) en patio de maniobras.', false, '2026-11-12 12:00:10-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-N06'), 'bateria_baja', 'Voltaje crítico de 3.24V; dispositivo puesto en modo mantenimiento.', false, '2026-11-12 12:04:00-05');

-- ----------------------------------------------------------------------------
-- 7. HISTORIAL DE REPORTES GENERADOS (5 registros)
-- ----------------------------------------------------------------------------
INSERT INTO historial_reportes (id_usuario, id_zona, tipo_reporte, fecha_inicio_rango, fecha_fin_rango, formato_exportacion, fecha_generacion) VALUES
((SELECT id_usuario FROM usuarios WHERE correo = 'alejandro.may@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona D - Alumnos Sur'), 'ocupacion_diaria', '2026-11-12 07:00:00-05', '2026-11-12 14:00:00-05', 'PDF', '2026-11-12 14:20:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'alejandro.may@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona F - Servicios y Carga'), 'salud_baterias', '2026-11-12 07:00:00-05', '2026-11-12 12:00:00-05', 'CSV', '2026-11-12 14:25:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.sur@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona D - Alumnos Sur'), 'horas_pico', '2026-11-11 07:00:00-05', '2026-11-12 14:00:00-05', 'PDF', '2026-11-12 15:05:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.sur@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona E - Visitantes y Eventos'), 'ocupacion_diaria', '2026-11-12 07:00:00-05', '2026-11-12 14:00:00-05', 'PDF', '2026-11-12 15:15:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'alejandro.may@upb.edu.mx'), NULL, 'incidencias_nodos', '2026-11-01 00:00:00-05', '2026-11-12 23:59:59-05', 'CSV', '2026-11-12 17:05:00-05');

COMMIT;
