-- ============================================================================
-- ARCHIVO: 02_seed_integrante2.sql (Población individual: 50 registros)
-- AUTOR: (Mayra)
-- DESCRIPCIÓN: Inserción dinámica de 50 registros para Integración Colaborativa.
-- ============================================================================

BEGIN;

-- 1. ZONAS DE ESTACIONAMIENTO (3 registros)
INSERT INTO zonas_estacionamiento (nombre_zona, capacidad_total, descripcion_ubicacion, activa) VALUES
('Zona D - Visitantes', 15, 'Estacionamiento frontal para invitados externos y proveedores', true),
('Zona E - Posgrado', 25, 'Área reservada cerca del edificio de posgrados y laboratorios', true),
('Zona F - Polideportivo', 50, 'Estacionamiento masivo junto a las canchas deportivas', true);

-- 2. NODOS IOT ESP32-CAM (3 registros)
INSERT INTO nodos_iot (id_zona, codigo_identificador, mac_address, api_key_hash, intervalo_sueno_seg, estado_operativo, fecha_instalacion) VALUES
((SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona D - Visitantes'), 'ESP32-UPB-C01', 'A1:B2:C3:D4:E5:01', 'sha256$key1', 300, 'activo', '2026-10-25'),
((SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona E - Posgrado'), 'ESP32-UPB-C02', 'A1:B2:C3:D4:E5:02', 'sha256$key2', 300, 'activo', '2026-10-26'),
((SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona F - Polideportivo'), 'ESP32-UPB-C03', 'A1:B2:C3:D4:E5:03', 'sha256$key3', 600, 'activo', '2026-10-27');

-- 3. USUARIOS (4 registros)
INSERT INTO usuarios (id_perfil, nombre_completo, correo, password_hash, activo) VALUES
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Administrador'), 'Carlos Ruiz', 'carlos.ruiz@upb.edu.mx', '$2b$12$hash1', true),
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Operador'), 'Jorge Marin', 'vigilancia.sur@upb.edu.mx', '$2b$12$hash2', true),
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Consulta'), 'Luis Sosa', 'luis.sosa@upb.edu.mx', '$2b$12$hash3', true),
((SELECT id_perfil FROM perfiles WHERE nombre_perfil = 'Consulta'), 'Diana Gomez', 'diana.gomez@upb.edu.mx', '$2b$12$hash4', true);

-- 4. BITÁCORA DE ACCESOS (6 registros)
INSERT INTO bitacora_accesos (id_usuario, direccion_ip, exitoso) VALUES
((SELECT id_usuario FROM usuarios WHERE correo = 'carlos.ruiz@upb.edu.mx'), '192.168.1.10', true),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.sur@upb.edu.mx'), '192.168.1.11', false),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.sur@upb.edu.mx'), '192.168.1.11', true),
((SELECT id_usuario FROM usuarios WHERE correo = 'luis.sosa@upb.edu.mx'), '10.0.0.5', true),
((SELECT id_usuario FROM usuarios WHERE correo = 'diana.gomez@upb.edu.mx'), '10.0.0.6', true),
((SELECT id_usuario FROM usuarios WHERE correo = 'carlos.ruiz@upb.edu.mx'), '192.168.1.10', true);

-- 5. REGISTROS DE MONITOREO (24 registros - 8 por cada nodo para balancear)
INSERT INTO registros_monitoreo (id_nodo, vehiculos_detectados, confianza_ia_promedio, tiempo_inferencia_ms, voltaje_bateria, rssi_wifi, ruta_imagen_temp) VALUES
-- Nodo C01 (Visitantes)
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 2, 0.950, 310, 4.10, -55, '/img/c01_1.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 5, 0.930, 315, 4.05, -56, '/img/c01_2.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 10, 0.910, 320, 4.00, -55, '/img/c01_3.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 15, 0.890, 325, 3.95, -57, '/img/c01_4.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 15, 0.880, 330, 3.90, -58, '/img/c01_5.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 8, 0.920, 315, 3.85, -55, '/img/c01_6.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 3, 0.940, 310, 3.80, -54, '/img/c01_7.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 1, 0.960, 305, 3.75, -53, '/img/c01_8.jpg'),
-- Nodo C02 (Posgrado)
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 10, 0.900, 350, 4.15, -60, '/img/c02_1.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 18, 0.890, 355, 4.12, -61, '/img/c02_2.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 22, 0.880, 360, 4.08, -62, '/img/c02_3.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 25, 0.870, 365, 4.05, -60, '/img/c02_4.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 25, 0.860, 370, 4.01, -63, '/img/c02_5.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 20, 0.890, 355, 3.98, -61, '/img/c02_6.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 12, 0.910, 345, 3.95, -60, '/img/c02_7.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 5, 0.930, 340, 3.92, -59, '/img/c02_8.jpg'),
-- Nodo C03 (Polideportivo)
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C03'), 5, 0.950, 280, 4.20, -45, '/img/c03_1.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C03'), 15, 0.940, 285, 4.18, -46, '/img/c03_2.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C03'), 30, 0.920, 290, 4.15, -45, '/img/c03_3.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C03'), 45, 0.900, 295, 4.10, -47, '/img/c03_4.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C03'), 48, 0.890, 300, 4.08, -48, '/img/c03_5.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C03'), 25, 0.930, 285, 4.05, -45, '/img/c03_6.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C03'), 10, 0.940, 280, 4.02, -44, '/img/c03_7.jpg'),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C03'), 2, 0.960, 275, 4.00, -43, '/img/c03_8.jpg');

-- 6. ALERTAS DE NODOS (5 registros)
INSERT INTO alertas_nodos (id_nodo, tipo_alerta, descripcion, atendida) VALUES
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 'sobrecupo', 'Zona Visitantes llena', true),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 'sobrecupo', 'Zona Posgrado al límite', true),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C03'), 'desconexion', 'Pérdida de ping por 10 minutos', false),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C02'), 'error_camara', 'Imagen oscura o corrupta', false),
((SELECT id_nodo FROM nodos_iot WHERE codigo_identificador = 'ESP32-UPB-C01'), 'senal_debil', 'Latencia alta en red', true);

-- 7. HISTORIAL DE REPORTES (5 registros)
INSERT INTO historial_reportes (id_usuario, id_zona, tipo_reporte, fecha_inicio_rango, fecha_fin_rango, formato_exportacion) VALUES
((SELECT id_usuario FROM usuarios WHERE correo = 'carlos.ruiz@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona F - Polideportivo'), 'ocupacion_diaria', '2026-11-01 00:00:00', '2026-11-07 23:59:59', 'CSV'),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.sur@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona E - Posgrado'), 'horas_pico', '2026-11-01 00:00:00', '2026-11-07 23:59:59', 'PDF'),
((SELECT id_usuario FROM usuarios WHERE correo = 'carlos.ruiz@upb.edu.mx'), NULL, 'salud_baterias', '2026-11-01 00:00:00', '2026-11-12 23:59:59', 'PDF'),
((SELECT id_usuario FROM usuarios WHERE correo = 'vigilancia.sur@upb.edu.mx'), (SELECT id_zona FROM zonas_estacionamiento WHERE nombre_zona = 'Zona D - Visitantes'), 'incidencias_nodos', '2026-10-01 00:00:00', '2026-10-31 23:59:59', 'CSV'),
((SELECT id_usuario FROM usuarios WHERE correo = 'carlos.ruiz@upb.edu.mx'), NULL, 'ocupacion_diaria', '2026-11-12 00:00:00', '2026-11-12 23:59:59', 'PDF');

COMMIT;