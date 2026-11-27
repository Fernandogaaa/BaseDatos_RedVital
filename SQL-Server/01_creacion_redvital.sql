/* ==========================================================================
   RedVital - HomoRed
   4.3.1 Script de creación de la base de datos relacional (SQL Server)
   Curso: 1ASI0787 Base de Datos | Periodo 2026-20 | NRC 15622
   --------------------------------------------------------------------------
   Orden de creación según dependencias de llaves foráneas:
     Nivel 1: Rol, Institucion
     Nivel 2: Usuario, Sede
     Nivel 3: Donante, Voluntario, UbicacionAlmacenamiento, Campana,
              Solicitud, Notificacion
     Nivel 4: DisponibilidadVoluntario, CuestionarioAptitud, ReservaCita,
              AsignacionActividad, DetalleSolicitud, Despacho
     Nivel 5: UnidadSangre
     Nivel 6: PruebaLaboratorio, Hemocomponente
     Nivel 7: DetalleDespacho, RegistroTemperatura,
              HistorialEstadoHemocomponente
   ========================================================================== */

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;   -- requerido por el índice filtrado de Usuario
GO

USE master;
GO

IF DB_ID('RedVital') IS NOT NULL
BEGIN
    ALTER DATABASE RedVital SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE RedVital;
END
GO

CREATE DATABASE RedVital COLLATE Modern_Spanish_CI_AS;
GO

USE RedVital;
GO

/* ==========================================================================
   NIVEL 1
   ========================================================================== */

CREATE TABLE Rol (
    id_rol          INT IDENTITY(1,1) NOT NULL,
    nombre_rol      VARCHAR(30)  NOT NULL,
    descripcion     VARCHAR(200) NULL,
    CONSTRAINT PK_Rol PRIMARY KEY (id_rol),
    CONSTRAINT UQ_Rol_nombre UNIQUE (nombre_rol),
    CONSTRAINT CK_Rol_nombre CHECK (nombre_rol IN ('Administrador', 'BancoSangre', 'PersonalHospital', 'Donante', 'Voluntario'))
);
GO

CREATE TABLE Institucion (
    id_institucion      INT IDENTITY(1,1) NOT NULL,
    nombre_institucion  VARCHAR(120) NOT NULL,
    tipo_institucion    VARCHAR(30)  NOT NULL,
    ruc_codigo          CHAR(11)     NOT NULL,
    telefono            VARCHAR(15)  NULL,
    email_contacto      VARCHAR(100) NULL,
    CONSTRAINT PK_Institucion PRIMARY KEY (id_institucion),
    CONSTRAINT UQ_Institucion_ruc UNIQUE (ruc_codigo),
    CONSTRAINT CK_Institucion_tipo CHECK (tipo_institucion IN ('Banco de Sangre', 'Centro Hemoterápico', 'Hospital', 'Clínica')),
    CONSTRAINT CK_Institucion_ruc CHECK (ruc_codigo LIKE '20[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
);
GO

/* ==========================================================================
   NIVEL 2
   ========================================================================== */

CREATE TABLE Usuario (
    id_usuario      INT IDENTITY(1,1) NOT NULL,
    email           VARCHAR(100) NOT NULL,
    password_hash   VARCHAR(255) NULL,
    google_id       VARCHAR(50)  NULL,
    id_rol          INT          NOT NULL,
    id_institucion  INT          NULL,   -- NULL para donantes y voluntarios
    estado_cuenta   VARCHAR(15)  NOT NULL CONSTRAINT DF_Usuario_estado DEFAULT 'Activo',
    fecha_registro  DATETIME2(0) NOT NULL CONSTRAINT DF_Usuario_fecha DEFAULT SYSDATETIME(),
    CONSTRAINT PK_Usuario PRIMARY KEY (id_usuario),
    CONSTRAINT UQ_Usuario_email UNIQUE (email),
    CONSTRAINT FK_Usuario_Rol FOREIGN KEY (id_rol) REFERENCES Rol (id_rol),
    CONSTRAINT FK_Usuario_Institucion FOREIGN KEY (id_institucion) REFERENCES Institucion (id_institucion),
    CONSTRAINT CK_Usuario_estado CHECK (estado_cuenta IN ('Activo', 'Inactivo', 'Bloqueado')),
    CONSTRAINT CK_Usuario_credencial CHECK (password_hash IS NOT NULL OR google_id IS NOT NULL),
    CONSTRAINT CK_Usuario_email CHECK (email LIKE '%_@_%._%')
);
GO

-- google_id es único solo cuando existe (permite varios NULL)
CREATE UNIQUE INDEX UX_Usuario_google_id ON Usuario (google_id) WHERE google_id IS NOT NULL;
GO

CREATE TABLE Sede (
    id_sede            INT IDENTITY(1,1) NOT NULL,
    id_institucion     INT          NOT NULL,
    nombre_sede        VARCHAR(80)  NOT NULL,
    direccion          VARCHAR(150) NOT NULL,
    distrito           VARCHAR(60)  NOT NULL,
    provincia          VARCHAR(60)  NOT NULL,
    departamento       VARCHAR(60)  NOT NULL,
    telefono_contacto  VARCHAR(15)  NULL,
    CONSTRAINT PK_Sede PRIMARY KEY (id_sede),
    CONSTRAINT FK_Sede_Institucion FOREIGN KEY (id_institucion) REFERENCES Institucion (id_institucion),
    CONSTRAINT UQ_Sede_nombre UNIQUE (id_institucion, nombre_sede)
);
GO

/* ==========================================================================
   NIVEL 3
   ========================================================================== */

CREATE TABLE Donante (
    id_donante           INT IDENTITY(1,1) NOT NULL,
    id_usuario           INT          NOT NULL,
    nombres              VARCHAR(60)  NOT NULL,
    apellidos            VARCHAR(60)  NOT NULL,
    tipo_documento       VARCHAR(10)  NOT NULL,
    numero_documento     VARCHAR(12)  NOT NULL,
    fecha_nacimiento     DATE         NOT NULL,
    sexo                 CHAR(1)      NOT NULL,
    grupo_sanguineo      VARCHAR(2)   NOT NULL,
    factor_rh            CHAR(1)      NOT NULL,
    telefono             CHAR(9)      NOT NULL,
    estado_elegibilidad  VARCHAR(25)  NOT NULL CONSTRAINT DF_Donante_estado DEFAULT 'Elegible',
    CONSTRAINT PK_Donante PRIMARY KEY (id_donante),
    CONSTRAINT UQ_Donante_usuario UNIQUE (id_usuario),
    CONSTRAINT UQ_Donante_documento UNIQUE (tipo_documento, numero_documento),
    CONSTRAINT FK_Donante_Usuario FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario),
    CONSTRAINT CK_Donante_tipo_doc CHECK (tipo_documento IN ('DNI', 'CE', 'Pasaporte')),
    CONSTRAINT CK_Donante_dni CHECK (tipo_documento <> 'DNI' OR numero_documento LIKE '[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'),
    CONSTRAINT CK_Donante_sexo CHECK (sexo IN ('M', 'F')),
    CONSTRAINT CK_Donante_grupo CHECK (grupo_sanguineo IN ('A', 'B', 'AB', 'O')),
    CONSTRAINT CK_Donante_rh CHECK (factor_rh IN ('+', '-')),
    CONSTRAINT CK_Donante_telefono CHECK (telefono LIKE '9[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'),
    CONSTRAINT CK_Donante_estado CHECK (estado_elegibilidad IN ('Elegible', 'Temporalmente Diferido', 'Definitivamente Diferido')),
    CONSTRAINT CK_Donante_mayor_edad CHECK (fecha_nacimiento <= DATEADD(YEAR, -18, CAST(GETDATE() AS DATE)))
);
GO

CREATE TABLE Voluntario (
    id_voluntario  INT IDENTITY(1,1) NOT NULL,
    id_usuario     INT          NOT NULL,
    nombres        VARCHAR(60)  NOT NULL,
    apellidos      VARCHAR(60)  NOT NULL,
    telefono       CHAR(9)      NOT NULL,
    CONSTRAINT PK_Voluntario PRIMARY KEY (id_voluntario),
    CONSTRAINT UQ_Voluntario_usuario UNIQUE (id_usuario),
    CONSTRAINT FK_Voluntario_Usuario FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario),
    CONSTRAINT CK_Voluntario_telefono CHECK (telefono LIKE '9[0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]')
);
GO

CREATE TABLE UbicacionAlmacenamiento (
    id_ubicacion     INT IDENTITY(1,1) NOT NULL,
    id_sede          INT          NOT NULL,
    equipo           VARCHAR(50)  NOT NULL,
    tipo_equipo      VARCHAR(25)  NOT NULL,
    compartimiento   VARCHAR(30)  NOT NULL,
    posicion         VARCHAR(20)  NOT NULL,
    temperatura_min  DECIMAL(5,1) NOT NULL,
    temperatura_max  DECIMAL(5,1) NOT NULL,
    CONSTRAINT PK_UbicacionAlmacenamiento PRIMARY KEY (id_ubicacion),
    CONSTRAINT FK_Ubicacion_Sede FOREIGN KEY (id_sede) REFERENCES Sede (id_sede),
    CONSTRAINT UQ_Ubicacion_posicion UNIQUE (id_sede, equipo, compartimiento, posicion),
    CONSTRAINT CK_Ubicacion_tipo CHECK (tipo_equipo IN ('Refrigerador', 'Congelador', 'Agitador de Plaquetas')),
    CONSTRAINT CK_Ubicacion_rango CHECK (temperatura_max > temperatura_min)
);
GO

CREATE TABLE Campana (
    id_campana      INT IDENTITY(1,1) NOT NULL,
    nombre_campana  VARCHAR(100) NOT NULL,
    id_sede         INT          NOT NULL,
    fecha_inicio    DATE         NOT NULL,
    fecha_fin       DATE         NOT NULL,
    hora_inicio     TIME(0)      NOT NULL,
    hora_fin        TIME(0)      NOT NULL,
    meta_unidades   SMALLINT     NOT NULL,
    descripcion     VARCHAR(500) NULL,
    CONSTRAINT PK_Campana PRIMARY KEY (id_campana),
    CONSTRAINT FK_Campana_Sede FOREIGN KEY (id_sede) REFERENCES Sede (id_sede),
    CONSTRAINT CK_Campana_fechas CHECK (fecha_fin >= fecha_inicio),
    CONSTRAINT CK_Campana_horas CHECK (hora_fin > hora_inicio),
    CONSTRAINT CK_Campana_meta CHECK (meta_unidades > 0)
);
GO

CREATE TABLE Solicitud (
    id_solicitud                 INT IDENTITY(1,1) NOT NULL,
    codigo_solicitud             CHAR(10)     NOT NULL,
    id_institucion_solicitante   INT          NOT NULL,
    id_institucion_proveedora    INT          NOT NULL,
    id_usuario_solicitante       INT          NOT NULL,
    servicio_solicitante         VARCHAR(60)  NOT NULL,
    nivel_urgencia               VARCHAR(12)  NOT NULL,
    codigo_anonimizado_paciente  CHAR(12)     NOT NULL,
    fecha_solicitud              DATETIME2(0) NOT NULL CONSTRAINT DF_Solicitud_fecha DEFAULT SYSDATETIME(),
    estado_solicitud             VARCHAR(25)  NOT NULL CONSTRAINT DF_Solicitud_estado DEFAULT 'Registrada',
    CONSTRAINT PK_Solicitud PRIMARY KEY (id_solicitud),
    CONSTRAINT UQ_Solicitud_codigo UNIQUE (codigo_solicitud),
    CONSTRAINT FK_Solicitud_InstSolicitante FOREIGN KEY (id_institucion_solicitante) REFERENCES Institucion (id_institucion),
    CONSTRAINT FK_Solicitud_InstProveedora FOREIGN KEY (id_institucion_proveedora) REFERENCES Institucion (id_institucion),
    CONSTRAINT FK_Solicitud_Usuario FOREIGN KEY (id_usuario_solicitante) REFERENCES Usuario (id_usuario),
    CONSTRAINT CK_Solicitud_codigo CHECK (codigo_solicitud LIKE 'SOL-[0-9][0-9][0-9][0-9][0-9][0-9]'),
    CONSTRAINT CK_Solicitud_paciente CHECK (codigo_anonimizado_paciente LIKE 'PAC-[A-Z0-9][A-Z0-9][A-Z0-9][A-Z0-9][A-Z0-9][A-Z0-9][A-Z0-9][A-Z0-9]'),
    CONSTRAINT CK_Solicitud_urgencia CHECK (nivel_urgencia IN ('Programada', 'Urgente', 'Emergencia')),
    CONSTRAINT CK_Solicitud_estado CHECK (estado_solicitud IN ('Registrada', 'Aceptada', 'Rechazada', 'Atendida Parcialmente', 'Completada', 'Cancelada')),
    CONSTRAINT CK_Solicitud_instituciones CHECK (id_institucion_solicitante <> id_institucion_proveedora)
);
GO

CREATE TABLE Notificacion (
    id_notificacion    INT IDENTITY(1,1) NOT NULL,
    id_usuario         INT          NOT NULL,
    titulo             VARCHAR(100) NOT NULL,
    mensaje            VARCHAR(500) NOT NULL,
    tipo_notificacion  VARCHAR(25)  NOT NULL,
    leido              BIT          NOT NULL CONSTRAINT DF_Notificacion_leido DEFAULT 0,
    fecha_envio        DATETIME2(0) NOT NULL CONSTRAINT DF_Notificacion_fecha DEFAULT SYSDATETIME(),
    CONSTRAINT PK_Notificacion PRIMARY KEY (id_notificacion),
    CONSTRAINT FK_Notificacion_Usuario FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario),
    CONSTRAINT CK_Notificacion_tipo CHECK (tipo_notificacion IN ('Alerta Inventario', 'Alerta Temperatura', 'Estado Solicitud', 'Recordatorio Cita', 'Asignación Voluntario'))
);
GO

/* ==========================================================================
   NIVEL 4
   ========================================================================== */

CREATE TABLE DisponibilidadVoluntario (
    id_disponibilidad  INT IDENTITY(1,1) NOT NULL,
    id_voluntario      INT          NOT NULL,
    dia_semana         VARCHAR(10)  NOT NULL,
    hora_inicio        TIME(0)      NOT NULL,
    hora_fin           TIME(0)      NOT NULL,
    CONSTRAINT PK_DisponibilidadVoluntario PRIMARY KEY (id_disponibilidad),
    CONSTRAINT FK_Disponibilidad_Voluntario FOREIGN KEY (id_voluntario) REFERENCES Voluntario (id_voluntario),
    CONSTRAINT UQ_Disponibilidad UNIQUE (id_voluntario, dia_semana, hora_inicio),
    CONSTRAINT CK_Disponibilidad_dia CHECK (dia_semana IN ('Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo')),
    CONSTRAINT CK_Disponibilidad_horas CHECK (hora_fin > hora_inicio)
);
GO

CREATE TABLE CuestionarioAptitud (
    id_cuestionario         INT IDENTITY(1,1) NOT NULL,
    id_donante              INT          NOT NULL,
    id_usuario_evaluador    INT          NOT NULL,
    fecha_evaluacion        DATETIME2(0) NOT NULL,
    peso_kg                 DECIMAL(5,1) NOT NULL,
    hemoglobina             DECIMAL(4,1) NOT NULL,   -- g/dL
    presion_sistolica       SMALLINT     NOT NULL,   -- mmHg
    presion_diastolica      SMALLINT     NOT NULL,   -- mmHg
    resultado               VARCHAR(10)  NOT NULL,
    motivo_diferimiento     VARCHAR(200) NULL,
    fecha_fin_diferimiento  DATE         NULL,       -- NULL en diferimiento definitivo
    CONSTRAINT PK_CuestionarioAptitud PRIMARY KEY (id_cuestionario),
    CONSTRAINT FK_Cuestionario_Donante FOREIGN KEY (id_donante) REFERENCES Donante (id_donante),
    CONSTRAINT FK_Cuestionario_Evaluador FOREIGN KEY (id_usuario_evaluador) REFERENCES Usuario (id_usuario),
    CONSTRAINT CK_Cuestionario_peso CHECK (peso_kg BETWEEN 30 AND 200),
    CONSTRAINT CK_Cuestionario_hemoglobina CHECK (hemoglobina BETWEEN 5 AND 25),
    CONSTRAINT CK_Cuestionario_presion CHECK (presion_sistolica BETWEEN 60 AND 250 AND presion_diastolica BETWEEN 30 AND 150 AND presion_sistolica > presion_diastolica),
    CONSTRAINT CK_Cuestionario_resultado CHECK (resultado IN ('Apto', 'Diferido')),
    CONSTRAINT CK_Cuestionario_coherencia CHECK (
        (resultado = 'Apto' AND motivo_diferimiento IS NULL AND fecha_fin_diferimiento IS NULL)
        OR (resultado = 'Diferido' AND motivo_diferimiento IS NOT NULL)),
    CONSTRAINT CK_Cuestionario_fin_diferimiento CHECK (fecha_fin_diferimiento IS NULL OR fecha_fin_diferimiento > CAST(fecha_evaluacion AS DATE))
);
GO

CREATE TABLE ReservaCita (
    id_reserva      INT IDENTITY(1,1) NOT NULL,
    id_donante      INT          NOT NULL,
    id_campana      INT          NOT NULL,
    fecha_reserva   DATE         NOT NULL,
    hora_reserva    TIME(0)      NOT NULL,
    estado_reserva  VARCHAR(12)  NOT NULL CONSTRAINT DF_Reserva_estado DEFAULT 'Pendiente',
    CONSTRAINT PK_ReservaCita PRIMARY KEY (id_reserva),
    CONSTRAINT FK_Reserva_Donante FOREIGN KEY (id_donante) REFERENCES Donante (id_donante),
    CONSTRAINT FK_Reserva_Campana FOREIGN KEY (id_campana) REFERENCES Campana (id_campana),
    CONSTRAINT UQ_Reserva_donante_campana UNIQUE (id_donante, id_campana, fecha_reserva),
    CONSTRAINT CK_Reserva_estado CHECK (estado_reserva IN ('Pendiente', 'Confirmada', 'Atendida', 'Cancelada'))
);
GO

CREATE TABLE AsignacionActividad (
    id_asignacion          INT IDENTITY(1,1) NOT NULL,
    id_voluntario          INT          NOT NULL,
    id_campana             INT          NOT NULL,
    tarea_asignada         VARCHAR(100) NOT NULL,
    turno                  VARCHAR(10)  NOT NULL,
    asistencia_confirmada  BIT          NOT NULL CONSTRAINT DF_Asignacion_asistencia DEFAULT 0,
    CONSTRAINT PK_AsignacionActividad PRIMARY KEY (id_asignacion),
    CONSTRAINT FK_Asignacion_Voluntario FOREIGN KEY (id_voluntario) REFERENCES Voluntario (id_voluntario),
    CONSTRAINT FK_Asignacion_Campana FOREIGN KEY (id_campana) REFERENCES Campana (id_campana),
    CONSTRAINT UQ_Asignacion UNIQUE (id_voluntario, id_campana, turno),
    CONSTRAINT CK_Asignacion_turno CHECK (turno IN ('Mañana', 'Tarde', 'Completo'))
);
GO

CREATE TABLE DetalleSolicitud (
    id_detalle_solicitud  INT IDENTITY(1,1) NOT NULL,
    id_solicitud          INT          NOT NULL,
    tipo_hemocomponente   VARCHAR(25)  NOT NULL,
    grupo_sanguineo       VARCHAR(2)   NOT NULL,
    factor_rh             CHAR(1)      NOT NULL,
    cantidad_solicitada   SMALLINT     NOT NULL,
    cantidad_atendida     SMALLINT     NOT NULL CONSTRAINT DF_DetalleSolicitud_atendida DEFAULT 0,
    CONSTRAINT PK_DetalleSolicitud PRIMARY KEY (id_detalle_solicitud),
    CONSTRAINT FK_DetalleSolicitud_Solicitud FOREIGN KEY (id_solicitud) REFERENCES Solicitud (id_solicitud),
    CONSTRAINT UQ_DetalleSolicitud_item UNIQUE (id_solicitud, tipo_hemocomponente, grupo_sanguineo, factor_rh),
    CONSTRAINT CK_DetalleSolicitud_tipo CHECK (tipo_hemocomponente IN ('Paquete Globular', 'Plasma Fresco Congelado', 'Plaquetas', 'Crioprecipitado')),
    CONSTRAINT CK_DetalleSolicitud_grupo CHECK (grupo_sanguineo IN ('A', 'B', 'AB', 'O')),
    CONSTRAINT CK_DetalleSolicitud_rh CHECK (factor_rh IN ('+', '-')),
    CONSTRAINT CK_DetalleSolicitud_cantidad CHECK (cantidad_solicitada BETWEEN 1 AND 20),
    CONSTRAINT CK_DetalleSolicitud_atendida CHECK (cantidad_atendida >= 0 AND cantidad_atendida <= cantidad_solicitada)
);
GO

CREATE TABLE Despacho (
    id_despacho             INT IDENTITY(1,1) NOT NULL,
    codigo_despacho         CHAR(10)     NOT NULL,
    id_solicitud            INT          NOT NULL,
    id_usuario_despachador  INT          NOT NULL,
    id_usuario_receptor     INT          NULL,
    fecha_salida            DATETIME2(0) NOT NULL,
    fecha_recepcion         DATETIME2(0) NULL,
    estado_despacho         VARCHAR(30)  NOT NULL CONSTRAINT DF_Despacho_estado DEFAULT 'En Tránsito',
    observaciones           VARCHAR(300) NULL,
    CONSTRAINT PK_Despacho PRIMARY KEY (id_despacho),
    CONSTRAINT UQ_Despacho_codigo UNIQUE (codigo_despacho),
    CONSTRAINT FK_Despacho_Solicitud FOREIGN KEY (id_solicitud) REFERENCES Solicitud (id_solicitud),
    CONSTRAINT FK_Despacho_Despachador FOREIGN KEY (id_usuario_despachador) REFERENCES Usuario (id_usuario),
    CONSTRAINT FK_Despacho_Receptor FOREIGN KEY (id_usuario_receptor) REFERENCES Usuario (id_usuario),
    CONSTRAINT CK_Despacho_codigo CHECK (codigo_despacho LIKE 'DES-[0-9][0-9][0-9][0-9][0-9][0-9]'),
    CONSTRAINT CK_Despacho_estado CHECK (estado_despacho IN ('En Tránsito', 'Entregado', 'Entregado con Observaciones')),
    CONSTRAINT CK_Despacho_fechas CHECK (fecha_recepcion IS NULL OR fecha_recepcion >= fecha_salida),
    CONSTRAINT CK_Despacho_recepcion CHECK (
        (estado_despacho = 'En Tránsito' AND fecha_recepcion IS NULL AND id_usuario_receptor IS NULL)
        OR (estado_despacho <> 'En Tránsito' AND fecha_recepcion IS NOT NULL AND id_usuario_receptor IS NOT NULL)),
    CONSTRAINT CK_Despacho_observaciones CHECK (estado_despacho <> 'Entregado con Observaciones' OR observaciones IS NOT NULL)
);
GO

/* ==========================================================================
   NIVEL 5
   ========================================================================== */

CREATE TABLE UnidadSangre (
    id_unidad         INT IDENTITY(1,1) NOT NULL,
    codigo_unidad     CHAR(15)     NOT NULL,   -- código de barras de la bolsa
    id_donante        INT          NOT NULL,
    id_cuestionario   INT          NOT NULL,   -- evaluación de aptitud que autorizó la extracción
    id_sede_colecta   INT          NOT NULL,
    id_campana        INT          NULL,       -- NULL si se donó fuera de campaña
    fecha_extraccion  DATETIME2(0) NOT NULL,
    volumen_ml        SMALLINT     NOT NULL,
    estado            VARCHAR(15)  NOT NULL CONSTRAINT DF_UnidadSangre_estado DEFAULT 'Extraída',
    CONSTRAINT PK_UnidadSangre PRIMARY KEY (id_unidad),
    CONSTRAINT UQ_UnidadSangre_codigo UNIQUE (codigo_unidad),
    CONSTRAINT UQ_UnidadSangre_cuestionario UNIQUE (id_cuestionario),
    CONSTRAINT FK_UnidadSangre_Donante FOREIGN KEY (id_donante) REFERENCES Donante (id_donante),
    CONSTRAINT FK_UnidadSangre_Cuestionario FOREIGN KEY (id_cuestionario) REFERENCES CuestionarioAptitud (id_cuestionario),
    CONSTRAINT FK_UnidadSangre_Sede FOREIGN KEY (id_sede_colecta) REFERENCES Sede (id_sede),
    CONSTRAINT FK_UnidadSangre_Campana FOREIGN KEY (id_campana) REFERENCES Campana (id_campana),
    CONSTRAINT CK_UnidadSangre_codigo CHECK (codigo_unidad LIKE 'UNI-[0-9][0-9][0-9][0-9]-[0-9][0-9][0-9][0-9][0-9][0-9]'),
    CONSTRAINT CK_UnidadSangre_volumen CHECK (volumen_ml BETWEEN 300 AND 500),
    CONSTRAINT CK_UnidadSangre_estado CHECK (estado IN ('Extraída', 'En Análisis', 'Procesada', 'Descartada'))
);
GO

/* ==========================================================================
   NIVEL 6
   ========================================================================== */

CREATE TABLE PruebaLaboratorio (
    id_prueba            INT IDENTITY(1,1) NOT NULL,
    id_unidad            INT          NOT NULL,
    id_usuario_analista  INT          NOT NULL,
    tipo_prueba          VARCHAR(15)  NOT NULL,
    resultado            VARCHAR(12)  NOT NULL,
    fecha_resultado      DATETIME2(0) NOT NULL,
    observaciones        VARCHAR(300) NULL,
    CONSTRAINT PK_PruebaLaboratorio PRIMARY KEY (id_prueba),
    CONSTRAINT FK_Prueba_Unidad FOREIGN KEY (id_unidad) REFERENCES UnidadSangre (id_unidad),
    CONSTRAINT FK_Prueba_Analista FOREIGN KEY (id_usuario_analista) REFERENCES Usuario (id_usuario),
    CONSTRAINT UQ_Prueba_unidad_tipo UNIQUE (id_unidad, tipo_prueba),
    CONSTRAINT CK_Prueba_tipo CHECK (tipo_prueba IN ('VIH', 'Hepatitis B', 'Hepatitis C', 'Sífilis', 'Chagas', 'HTLV', 'Grupo/Rh')),
    CONSTRAINT CK_Prueba_resultado CHECK (resultado IN ('No Reactivo', 'Reactivo'))
);
GO

CREATE TABLE Hemocomponente (
    id_hemocomponente      INT IDENTITY(1,1) NOT NULL,
    codigo_hemocomponente  VARCHAR(20)  NOT NULL,
    id_unidad              INT          NOT NULL,
    tipo_hemocomponente    VARCHAR(25)  NOT NULL,
    grupo_sanguineo        VARCHAR(2)   NOT NULL,
    factor_rh              CHAR(1)      NOT NULL,
    volumen_ml             SMALLINT     NOT NULL,
    fecha_procesamiento    DATETIME2(0) NOT NULL,
    fecha_vencimiento      DATE         NOT NULL,
    id_ubicacion           INT          NULL,   -- NULL cuando ya salió del almacén
    id_solicitud_reserva   INT          NULL,   -- solicitud para la que está reservado
    estado                 VARCHAR(15)  NOT NULL CONSTRAINT DF_Hemocomponente_estado DEFAULT 'En Evaluación',
    CONSTRAINT PK_Hemocomponente PRIMARY KEY (id_hemocomponente),
    CONSTRAINT UQ_Hemocomponente_codigo UNIQUE (codigo_hemocomponente),
    CONSTRAINT UQ_Hemocomponente_unidad_tipo UNIQUE (id_unidad, tipo_hemocomponente),
    CONSTRAINT FK_Hemocomponente_Unidad FOREIGN KEY (id_unidad) REFERENCES UnidadSangre (id_unidad),
    CONSTRAINT FK_Hemocomponente_Ubicacion FOREIGN KEY (id_ubicacion) REFERENCES UbicacionAlmacenamiento (id_ubicacion),
    CONSTRAINT FK_Hemocomponente_Reserva FOREIGN KEY (id_solicitud_reserva) REFERENCES Solicitud (id_solicitud),
    CONSTRAINT CK_Hemocomponente_codigo CHECK (codigo_hemocomponente LIKE 'UNI-[0-9][0-9][0-9][0-9]-[0-9][0-9][0-9][0-9][0-9][0-9]-[A-Z][A-Z]'),
    CONSTRAINT CK_Hemocomponente_tipo CHECK (tipo_hemocomponente IN ('Paquete Globular', 'Plasma Fresco Congelado', 'Plaquetas', 'Crioprecipitado')),
    CONSTRAINT CK_Hemocomponente_grupo CHECK (grupo_sanguineo IN ('A', 'B', 'AB', 'O')),
    CONSTRAINT CK_Hemocomponente_rh CHECK (factor_rh IN ('+', '-')),
    CONSTRAINT CK_Hemocomponente_volumen CHECK (volumen_ml BETWEEN 10 AND 400),
    CONSTRAINT CK_Hemocomponente_vencimiento CHECK (fecha_vencimiento > CAST(fecha_procesamiento AS DATE)),
    CONSTRAINT CK_Hemocomponente_estado CHECK (estado IN ('En Evaluación', 'Disponible', 'Reservado', 'Despachado', 'Vencido', 'Descartado')),
    CONSTRAINT CK_Hemocomponente_reserva CHECK (
        (estado = 'Reservado' AND id_solicitud_reserva IS NOT NULL)
        OR (estado <> 'Reservado' AND id_solicitud_reserva IS NULL)),
    CONSTRAINT CK_Hemocomponente_ubicacion CHECK (
        (estado IN ('En Evaluación', 'Disponible', 'Reservado') AND id_ubicacion IS NOT NULL)
        OR (estado = 'Despachado' AND id_ubicacion IS NULL)
        OR (estado IN ('Vencido', 'Descartado')))
);
GO

/* ==========================================================================
   NIVEL 7
   ========================================================================== */

CREATE TABLE DetalleDespacho (
    id_detalle_despacho   INT IDENTITY(1,1) NOT NULL,
    id_despacho           INT          NOT NULL,
    id_hemocomponente     INT          NOT NULL,
    id_detalle_solicitud  INT          NOT NULL,   -- ítem de la solicitud que atiende
    estado_recepcion      VARCHAR(12)  NULL,       -- NULL mientras está en tránsito
    observacion           VARCHAR(200) NULL,
    CONSTRAINT PK_DetalleDespacho PRIMARY KEY (id_detalle_despacho),
    CONSTRAINT UQ_DetalleDespacho_hemocomponente UNIQUE (id_hemocomponente),
    CONSTRAINT FK_DetalleDespacho_Despacho FOREIGN KEY (id_despacho) REFERENCES Despacho (id_despacho),
    CONSTRAINT FK_DetalleDespacho_Hemocomponente FOREIGN KEY (id_hemocomponente) REFERENCES Hemocomponente (id_hemocomponente),
    CONSTRAINT FK_DetalleDespacho_DetalleSolicitud FOREIGN KEY (id_detalle_solicitud) REFERENCES DetalleSolicitud (id_detalle_solicitud),
    CONSTRAINT CK_DetalleDespacho_recepcion CHECK (estado_recepcion IS NULL OR estado_recepcion IN ('Conforme', 'Observado')),
    CONSTRAINT CK_DetalleDespacho_observacion CHECK (estado_recepcion IS NULL OR estado_recepcion <> 'Observado' OR observacion IS NOT NULL)
);
GO

CREATE TABLE RegistroTemperatura (
    id_registro_temp        INT IDENTITY(1,1) NOT NULL,
    id_despacho             INT          NULL,   -- lectura durante el traslado
    id_ubicacion            INT          NULL,   -- lectura en el almacén
    temperatura_registrada  DECIMAL(5,1) NOT NULL,
    fecha_hora              DATETIME2(0) NOT NULL,
    alerta_generada         BIT          NOT NULL CONSTRAINT DF_RegistroTemp_alerta DEFAULT 0,
    CONSTRAINT PK_RegistroTemperatura PRIMARY KEY (id_registro_temp),
    CONSTRAINT FK_RegistroTemp_Despacho FOREIGN KEY (id_despacho) REFERENCES Despacho (id_despacho),
    CONSTRAINT FK_RegistroTemp_Ubicacion FOREIGN KEY (id_ubicacion) REFERENCES UbicacionAlmacenamiento (id_ubicacion),
    CONSTRAINT CK_RegistroTemp_origen CHECK (
        (id_despacho IS NOT NULL AND id_ubicacion IS NULL)
        OR (id_despacho IS NULL AND id_ubicacion IS NOT NULL)),
    CONSTRAINT CK_RegistroTemp_rango CHECK (temperatura_registrada BETWEEN -80 AND 50)
);
GO

-- Tabla de auditoría: la llenará el trigger histórico de la sección 4.4
CREATE TABLE HistorialEstadoHemocomponente (
    id_historial       INT IDENTITY(1,1) NOT NULL,
    id_hemocomponente  INT          NOT NULL,
    estado_anterior    VARCHAR(15)  NULL,
    estado_nuevo       VARCHAR(15)  NOT NULL,
    fecha_cambio       DATETIME2(0) NOT NULL CONSTRAINT DF_Historial_fecha DEFAULT SYSDATETIME(),
    usuario_bd         VARCHAR(128) NOT NULL CONSTRAINT DF_Historial_usuario DEFAULT SUSER_SNAME(),
    CONSTRAINT PK_HistorialEstadoHemocomponente PRIMARY KEY (id_historial),
    CONSTRAINT FK_Historial_Hemocomponente FOREIGN KEY (id_hemocomponente) REFERENCES Hemocomponente (id_hemocomponente)
);
GO

/* ==========================================================================
   ÍNDICES PARA LAS CONSULTAS MÁS FRECUENTES
   ========================================================================== */

-- Búsqueda de stock disponible por tipo y grupo sanguíneo (emergencias)
CREATE INDEX IX_Hemocomponente_stock ON Hemocomponente (estado, tipo_hemocomponente, grupo_sanguineo, factor_rh) INCLUDE (fecha_vencimiento, id_ubicacion);
-- Control de vencimientos
CREATE INDEX IX_Hemocomponente_vencimiento ON Hemocomponente (fecha_vencimiento);
-- Bandeja de solicitudes pendientes por urgencia
CREATE INDEX IX_Solicitud_estado ON Solicitud (estado_solicitud, nivel_urgencia);
CREATE INDEX IX_Solicitud_proveedora ON Solicitud (id_institucion_proveedora, fecha_solicitud);
-- Historial de donaciones de un donante
CREATE INDEX IX_UnidadSangre_donante ON UnidadSangre (id_donante, fecha_extraccion);
-- Lecturas de temperatura por despacho y por equipo
CREATE INDEX IX_RegistroTemp_despacho ON RegistroTemperatura (id_despacho, fecha_hora);
CREATE INDEX IX_RegistroTemp_ubicacion ON RegistroTemperatura (id_ubicacion, fecha_hora);
-- Notificaciones no leídas de un usuario
CREATE INDEX IX_Notificacion_usuario ON Notificacion (id_usuario, leido);
GO

PRINT 'Base de datos RedVital creada correctamente: 22 tablas.';
GO
