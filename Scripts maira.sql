CREATE TABLE perfiles (
    id_perfil SERIAL PRIMARY KEY,
    nombre_perfil VARCHAR(50) UNIQUE NOT NULL,
    descripcion TEXT
);

CREATE TABLE modulos (
    id_modulo SERIAL PRIMARY KEY,
    nombre_modulo VARCHAR(80) UNIQUE NOT NULL,
    ruta_ui VARCHAR(150) NOT NULL
);

CREATE TABLE permisos_perfil (
    id_perfil INTEGER NOT NULL,
    id_modulo INTEGER NOT NULL,
    puede_ver BOOLEAN NOT NULL DEFAULT TRUE,
    puede_crear BOOLEAN NOT NULL DEFAULT FALSE,
    puede_editar BOOLEAN NOT NULL DEFAULT FALSE,
    puede_eliminar BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (id_perfil, id_modulo),
    CONSTRAINT fk_permisos_perfil FOREIGN KEY (id_perfil) REFERENCES perfiles(id_perfil) ON DELETE CASCADE,
    CONSTRAINT fk_permisos_modulo FOREIGN KEY (id_modulo) REFERENCES modulos(id_modulo) ON DELETE CASCADE
);

CREATE TABLE usuarios (
    id_usuario SERIAL PRIMARY KEY,
    id_perfil INTEGER NOT NULL,
    nombre_completo VARCHAR(120) NOT NULL,
    correo VARCHAR(120) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_registro TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_usuario_perfil FOREIGN KEY (id_perfil) REFERENCES perfiles(id_perfil) ON DELETE RESTRICT
);

CREATE TABLE bitacora_accesos (
    id_acceso BIGSERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL,
    direccion_ip INET,
    exitoso BOOLEAN NOT NULL,
    fecha_intento TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_bitacora_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE CASCADE
);

CREATE TABLE zonas_estacionamiento (
    id_zona SERIAL PRIMARY KEY,
    nombre_zona VARCHAR(100) UNIQUE NOT NULL,
    capacidad_total SMALLINT NOT NULL CHECK (capacidad_total > 0),
    descripcion_ubicacion TEXT,
    activa BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE nodos_iot (
    id_nodo SERIAL PRIMARY KEY,
    id_zona INTEGER NOT NULL,
    codigo_identificador VARCHAR(50) UNIQUE NOT NULL,
    mac_address MACADDR UNIQUE NOT NULL,
    api_key_hash VARCHAR(255) NOT NULL,
    intervalo_sueno_seg INTEGER NOT NULL DEFAULT 300 CHECK (intervalo_sueno_seg > 0),
    estado_operativo VARCHAR(30) NOT NULL CHECK (estado_operativo IN ('activo', 'inactivo', 'mantenimiento')),
    fecha_instalacion DATE,
    CONSTRAINT fk_nodo_zona FOREIGN KEY (id_zona) REFERENCES zonas_estacionamiento(id_zona) ON DELETE RESTRICT
);

CREATE TABLE registros_monitoreo (
    id_registro BIGSERIAL PRIMARY KEY,
    id_nodo INTEGER NOT NULL,
    vehiculos_detectados SMALLINT NOT NULL CHECK (vehiculos_detectados >= 0),
    confianza_ia_promedio NUMERIC(4,3) CHECK (confianza_ia_promedio BETWEEN 0 AND 1),
    tiempo_inferencia_ms INTEGER CHECK (tiempo_inferencia_ms >= 0),
    voltaje_bateria NUMERIC(3,2) CHECK (voltaje_bateria >= 0),
    rssi_wifi SMALLINT,
    ruta_imagen_temp VARCHAR(255),
    fecha_captura TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_registro_nodo FOREIGN KEY (id_nodo) REFERENCES nodos_iot(id_nodo) ON DELETE CASCADE
);

CREATE TABLE alertas_nodos (
    id_alerta BIGSERIAL PRIMARY KEY,
    id_nodo INTEGER NOT NULL,
    tipo_alerta VARCHAR(50) NOT NULL,
    descripcion TEXT NOT NULL,
    atendida BOOLEAN NOT NULL DEFAULT FALSE,
    fecha_alerta TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_alerta_nodo FOREIGN KEY (id_nodo) REFERENCES nodos_iot(id_nodo) ON DELETE CASCADE
);

CREATE TABLE historial_reportes (
    id_reporte SERIAL PRIMARY KEY,
    id_usuario INTEGER NOT NULL,
    id_zona INTEGER NULL,
    tipo_reporte VARCHAR(60) NOT NULL,
    fecha_inicio_rango TIMESTAMPTZ NOT NULL,
    fecha_fin_rango TIMESTAMPTZ NOT NULL,
    formato_exportacion VARCHAR(10) NOT NULL CHECK (formato_exportacion IN ('PDF', 'CSV')),
    fecha_generacion TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_reporte_usuario FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario) ON DELETE RESTRICT,
    CONSTRAINT fk_reporte_zona FOREIGN KEY (id_zona) REFERENCES zonas_estacionamiento(id_zona) ON DELETE SET NULL
);