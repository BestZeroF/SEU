# SEU - Sistema de Estacionamiento Universitario (UPB)

Repositorio oficial del proyecto **Sistema de monitoreo de estacionamiento universitario** para la Universidad Politécnica de Bacalar (UPB), desarrollado en la asignatura **Optativa I: Bases de datos en la nube**.

El sistema permite monitorear en tiempo real la disponibilidad de cajones mediante nodos IoT (ESP32-CAM) e inferencia con visión artificial (YOLO), almacenando telemetría, alertas, control de acceso (RBAC) e historial de reportes en PostgreSQL.

## Integrantes del equipo
* **Gerardo Amaro Buitrón** (`@BestZeroF`)
* **Victoria Piña Poot** (`@vanillebunnie`)
* **Mayra Liliana Mendoza Chávez** (`@strxwlilyy`)

## Estructura del repositorio

```text
SEU/
├── database/
│   ├── 01_schema/
│   │   └── 01_schema.sql               # Creación de las 10 tablas (3FN), vista y catálogos base
│   ├── 02_seeds/
│   │   ├── 02_seed_victoria.sql        # 50 registros individuales (Victoria Piña)
│   │   ├── 02_seed_mayra.sql           # 50 registros individuales (Mayra Mendoza)
│   │   └── 02_seed_gerardo.sql         # 50 registros individuales (Gerardo Amaro)
│   └── 03_queries/
│       ├── 03_validacion_registros.sql # Verificación de conteos e integridad referencial
│       └── 04_consultas_relacionadas.sql # 10 consultas relacionales (JOIN, GROUP BY, HAVING)
└── README.md
