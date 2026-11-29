-- Consulta de validación de registros por tabla
SELECT 'perfiles' AS tabla, COUNT(*) AS total_registros FROM perfiles
UNION ALL SELECT 'modulos', COUNT(*) FROM modulos
UNION ALL SELECT 'permisos_perfil', COUNT(*) FROM permisos_perfil
UNION ALL SELECT 'usuarios', COUNT(*) FROM usuarios
UNION ALL SELECT 'bitacora_accesos', COUNT(*) FROM bitacora_accesos
UNION ALL SELECT 'zonas_estacionamiento', COUNT(*) FROM zonas_estacionamiento
UNION ALL SELECT 'nodos_iot', COUNT(*) FROM nodos_iot
UNION ALL SELECT 'registros_monitoreo', COUNT(*) FROM registros_monitoreo
UNION ALL SELECT 'alertas_nodos', COUNT(*) FROM alertas_nodos
UNION ALL SELECT 'historial_reportes', COUNT(*) FROM historial_reportes;
