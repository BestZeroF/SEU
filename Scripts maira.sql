-- ============================================================================
-- ARCHIVO: 02_seed_carlos.sql (Población individual Integrante 2)
-- AUTOR: Mayra
-- ============================================================================
BEGIN;

-- 1. ZONAS DE ESTACIONAMIENTO (2 registros)
INSERT INTO zonas_estacionamiento (nombre_zona, capacidad_total, descripcion_ubicacion, activa) VALUES
('Zona D - Polideportivo', 50, 'Estacionamiento descubierto frente a canchas deportivas', true),
('Zona E - Biblioteca', 25, 'Área reservada junto a la biblioteca central', true);

-- 2. NODOS IOT (2 registros)
INSERT INTO nodos_iot (id_zona, codigo_identificador, mac_address, api_key_hash, intervalo_sueno_seg, estado_operativo, fecha_instalacion) VALUES
((SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona D - Polideportivo'), 'ESP32-UPB-C01', 'AA:BB:CC:DD:EE:01', 'hash_carlos_01', 300, 'activo', '2026-10-25'),
((SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona E - Biblioteca'), 'ESP32-UPB-C02', 'AA:BB:CC:DD:EE:02', 'hash_carlos_02', 300, 'activo', '2026-10-26');

-- 3. USUARIOS (3 registros)
INSERT INTO usuarios (id_perfil, nombre_completo, correo, password_hash, activo, fecha_registro) VALUES
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Administrador'), 'Carlos Ramírez', 'carlos.ramirez@upb.edu.mx', 'pwd_hash_c1', true, '2026-11-01 10:00:00-05'),
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Operador'), 'Sofía Castro', 'sofia.castro@upb.edu.mx', 'pwd_hash_c2', true, '2026-11-02 11:00:00-05'),
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Consulta'), 'Miguel Herrera', 'miguel.herrera@upb.edu.mx', 'pwd_hash_c3', true, '2026-11-03 12:00:00-05');

-- 4. BITÁCORA DE ACCESOS (6 registros)
INSERT INTO bitacora_accesos (id_usuario, direccion_ip, exitoso, fecha_intento) VALUES
((SELECT id_usuario FROM usuarios WHERE correo = 'carlos.ramirez@upb.edu.mx'), '192.168.20.15', true, '2026-11-12 08:00:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'carlos.ramirez@upb.edu.mx'), '192.168.20.15', true, '2026-11-13 08:15:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'sofia.castro@upb.edu.mx'), '192.168.20.50', false, '2026-11-12 09:00:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'sofia.castro@upb.edu.mx'), '192.168.20.50', true, '2026-11-12 09:05:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'miguel.herrera@upb.edu.mx'), '10.20.30.40', true, '2026-11-12 14:00:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'miguel.herrera@upb.edu.mx'), '10.20.30.40', true, '2026-11-13 10:30:00-05');

-- 5. REGISTROS DE MONITOREO (30 registros - 15 por nodo)
INSERT INTO registros_monitoreo (id_nodo, vehiculos_detectados, confianza_ia_promedio, tiempo_inferencia_ms, voltaje_bateria, rssi_wifi, ruta_imagen_temp, fecha_captura) VALUES
-- Nodo C01
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 10, 0.95, 300, 4.15, -50, '/tmp/c01_1.jpg', '2026-11-13 07:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 15, 0.94, 305, 4.14, -51, '/tmp/c01_2.jpg', '2026-11-13 07:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 25, 0.93, 310, 4.12, -52, '/tmp/c01_3.jpg', '2026-11-13 08:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 30, 0.92, 315, 4.10, -50, '/tmp/c01_4.jpg', '2026-11-13 08:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 40, 0.90, 320, 4.08, -55, '/tmp/c01_5.jpg', '2026-11-13 09:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 45, 0.89, 325, 4.05, -58, '/tmp/c01_6.jpg', '2026-11-13 09:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 50, 0.88, 330, 4.02, -60, '/tmp/c01_7.jpg', '2026-11-13 10:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 50, 0.87, 335, 4.00, -62, '/tmp/c01_8.jpg', '2026-11-13 10:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 48, 0.86, 340, 3.98, -60, '/tmp/c01_9.jpg', '2026-11-13 11:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 42, 0.88, 325, 3.95, -58, '/tmp/c01_10.jpg', '2026-11-13 11:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 35, 0.90, 315, 3.92, -55, '/tmp/c01_11.jpg', '2026-11-13 12:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 28, 0.92, 305, 3.90, -53, '/tmp/c01_12.jpg', '2026-11-13 12:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 20, 0.93, 300, 3.88, -51, '/tmp/c01_13.jpg', '2026-11-13 13:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 15, 0.94, 295, 3.85, -50, '/tmp/c01_14.jpg', '2026-11-13 13:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 10, 0.95, 290, 3.82, -49, '/tmp/c01_15.jpg', '2026-11-13 14:00:00-05'),
-- Nodo C02
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 5,  0.96, 280, 4.18, -45, '/tmp/c02_1.jpg', '2026-11-13 07:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 10, 0.95, 285, 4.15, -46, '/tmp/c02_2.jpg', '2026-11-13 07:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 15, 0.94, 290, 4.12, -47, '/tmp/c02_3.jpg', '2026-11-13 08:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 20, 0.92, 295, 4.10, -48, '/tmp/c02_4.jpg', '2026-11-13 08:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 25, 0.91, 300, 4.08, -50, '/tmp/c02_5.jpg', '2026-11-13 09:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 25, 0.90, 305, 4.05, -52, '/tmp/c02_6.jpg', '2026-11-13 09:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 23, 0.92, 300, 4.02, -50, '/tmp/c02_7.jpg', '2026-11-13 10:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 20, 0.93, 295, 4.00, -48, '/tmp/c02_8.jpg', '2026-11-13 10:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 18, 0.94, 290, 3.98, -47, '/tmp/c02_9.jpg', '2026-11-13 11:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 15, 0.95, 285, 3.95, -46, '/tmp/c02_10.jpg', '2026-11-13 11:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 12, 0.96, 280, 3.92, -45, '/tmp/c02_11.jpg', '2026-11-13 12:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 10, 0.97, 275, 3.90, -44, '/tmp/c02_12.jpg', '2026-11-13 12:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 8,  0.97, 270, 3.88, -44, '/tmp/c02_13.jpg', '2026-11-13 13:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 5,  0.98, 265, 3.85, -43, '/tmp/c02_14.jpg', '2026-11-13 13:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 3,  0.98, 260, 3.82, -42, '/tmp/c02_15.jpg', '2026-11-13 14:00:00-05');

-- 6. ALERTAS DE NODOS (4 registros)
INSERT INTO alertas_nodos (id_nodo, tipo_alerta, descripcion, atendida, fecha_alerta) VALUES
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 'sobrecupo', 'Capacidad máxima alcanzada en Polideportivo', false, '2026-11-13 10:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 'senal_debil', 'Pérdida de paquetes por ruido en red WiFi', true, '2026-11-13 10:30:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 'sobrecupo', 'Capacidad máxima alcanzada en Biblioteca', true, '2026-11-13 09:00:00-05'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 'desconexion', 'Microcorte de energía detectado', false, '2026-11-13 14:05:00-05');

-- 7. HISTORIAL DE REPORTES (3 registros)
INSERT INTO historial_reportes (id_usuario, id_zona, tipo_reporte, fecha_inicio_rango, fecha_fin_rango, formato_exportacion, fecha_generacion) VALUES
((SELECT id_usuario FROM usuarios WHERE correo = 'carlos.ramirez@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona D - Polideportivo'), 'ocupacion_diaria', '2026-11-12 00:00:00-05', '2026-11-12 23:59:59-05', 'PDF', '2026-11-13 08:00:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'sofia.castro@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona E - Biblioteca'), 'horas_pico', '2026-11-10 00:00:00-05', '2026-11-13 00:00:00-05', 'CSV', '2026-11-13 09:10:00-05'),
((SELECT id_usuario FROM usuarios WHERE correo = 'carlos.ramirez@upb.edu.mx'), NULL, 'incidencias_nodos', '2026-11-01 00:00:00-05', '2026-11-13 23:59:59-05', 'PDF', '2026-11-13 14:30:00-05');

COMMIT;