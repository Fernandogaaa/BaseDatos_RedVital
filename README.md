# RedVital – HomoRed | Base de datos

Proyecto del curso **1ASI0787 Base de Datos** (UPC, periodo 2026-20, NRC 15622).

HomoRed es una plataforma que conecta a bancos de sangre, hospitales, donantes y voluntarios para seguir cada unidad de sangre desde la colecta hasta su entrega al hospital. Este repositorio contiene la implementación de su base de datos con dos enfoques:

- **Relacional:** SQL Server (22 tablas).
- **No relacional:** MongoDB (3 colecciones validadas con `$jsonSchema` y 10 consultas de consulta/agregación).

## Estructura
```
├── SQL-Server/
│   ├── 01_creacion_redvital.sql        # Crea la base RedVital, tablas, restricciones e índices
│   └── 02_carga_datos_redvital.sql     # Inserta 515 filas de datos de prueba
└── Mongo_DB/
    ├── 03_creacion_redvital_mongo.js   # Crea la base redvital, colecciones, validadores e índices
    └── 04_carga_datos_redvital_mongo.js # Inserta 53 documentos y prueba el validador
    └── 05_consultas_redvital_mongo.js   # 10 consultas (find y aggregate) sobre solicitudes, donantes y unidades_sangre
```

## Cómo ejecutar

### SQL Server
1. Abrir `01_creacion_redvital.sql` en SQL Server Management Studio y ejecutarlo (F5).
2. Abrir `02_carga_datos_redvital.sql` y ejecutarlo. Al final se muestra la cantidad de filas por tabla.

### MongoDB
Desde una terminal, en la carpeta `Mongo_DB/`:

```bash
mongosh 03_creacion_redvital_mongo.js
mongosh 04_carga_datos_redvital_mongo.js
mongosh 05_consultas_redvital_mongo.js
```

También se puede pegar el contenido de cada archivo en la pestaña **Mongosh** de MongoDB Compass.

## Datos de prueba

Los datos son ficticios, con fecha de corte **27/11/2026**. Ambas bases usan los mismos identificadores y códigos (`id_donante`, `id_unidad`, `SOL-000001`, `UNI-2026-000001`), de modo que un registro puede rastrearse en las dos.

## Integrantes

| Código | Apellidos y nombres |
|---|---|
| u2024li773 | Canales Rupay, Jose David |
| U20251f759 | Herrera Ambrosio, Lenin Mark |
| U20251f210 | Muñoz Zenizario, Yobi Eibi |
| u20251g118 | Ruiz Huaman, Joel David |
| u20251f554 | Cárdenas Blanco, Luis Fernando |

Docente: Lennin Percy Cenas Vasquez
