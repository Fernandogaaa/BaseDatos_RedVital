/* ==========================================================================
   RedVital - HomoRed
   4.3.1 Script de carga de datos de la base de datos relacional (SQL Server)
   Curso: 1ASI0787 Base de Datos | Periodo 2026-20 | NRC 15622
   --------------------------------------------------------------------------
   * Ejecutar después de 01_creacion_redvital.sql.
   * Datos de prueba ficticios con fecha de corte 27/11/2026.
   * Se insertan los id de forma explícita (IDENTITY_INSERT) para que coincidan
     con las referencias de la base de datos no relacional (MongoDB).
   * Toda la carga se ejecuta en una transacción: si un INSERT falla, se
     revierte todo y se muestra el error.
   ========================================================================== */

USE RedVital;
GO

SET NOCOUNT ON;
SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;   -- requerido para insertar en tablas con índices filtrados

BEGIN TRY
    BEGIN TRANSACTION;

    /* ---------- Rol: Roles del sistema (5 filas) ---------- */
    SET IDENTITY_INSERT Rol ON;
    INSERT INTO Rol (id_rol, nombre_rol, descripcion) VALUES
        (1, 'Administrador', 'Gestión total de la plataforma, usuarios e instituciones'),
        (2, 'BancoSangre', 'Registro de donantes, laboratorio, inventario y despacho de hemocomponentes'),
        (3, 'PersonalHospital', 'Consulta de disponibilidad, registro de solicitudes y recepción de despachos'),
        (4, 'Donante', 'Consulta de campañas, reserva de citas e historial de participación'),
        (5, 'Voluntario', 'Consulta de campañas y tareas asignadas; sin acceso a datos médicos');
    SET IDENTITY_INSERT Rol OFF;

    /* ---------- Institucion: 3 instituciones proveedoras (bancos de sangre) y 5 solicitantes (hospitales y clínicas) (8 filas) ---------- */
    SET IDENTITY_INSERT Institucion ON;
    INSERT INTO Institucion (id_institucion, nombre_institucion, tipo_institucion, ruc_codigo, telefono, email_contacto) VALUES
        (1, 'Banco de Sangre Metropolitano de Lima', 'Banco de Sangre', '20512345671', '014251010', 'contacto@bsmetropolitano.pe'),
        (2, 'Centro de Hemoterapia San Martín de Porres', 'Centro Hemoterápico', '20523456782', '014332020', 'contacto@hemosanmartin.pe'),
        (3, 'Banco de Sangre Regional del Sur', 'Banco de Sangre', '20534567893', '012843030', 'contacto@bsregionalsur.pe'),
        (4, 'Hospital Nacional Santa Rosa del Pacífico', 'Hospital', '20545678904', '013244040', 'mesadepartes@hnsantarosa.pe'),
        (5, 'Hospital Docente Los Olivos', 'Hospital', '20556789015', '015285050', 'informes@hdlosolivos.pe'),
        (6, 'Hospital de Emergencias Villa Salud', 'Hospital', '20567890126', '012766060', 'informes@hevillasalud.pe'),
        (7, 'Clínica San Gabriel', 'Clínica', '20578901237', '016187070', 'atencion@clinicasangabriel.pe'),
        (8, 'Clínica Miraflores Salud', 'Clínica', '20589012348', '014458080', 'atencion@clinicamiraflores.pe');
    SET IDENTITY_INSERT Institucion OFF;

    /* ---------- Usuario: 1 administrador, 8 de bancos de sangre, 7 de hospitales, 20 donantes y 8 voluntarios (44 filas) ---------- */
    SET IDENTITY_INSERT Usuario ON;
    INSERT INTO Usuario (id_usuario, email, password_hash, google_id, id_rol, id_institucion, estado_cuenta, fecha_registro) VALUES
        (1, 'admin@redvital.pe', '$2b$12$bD/qZ/Z3dpmcoSkcyYz7whLl.YowkuoDNmddLU4xMRuH0ukPXHMIK', NULL, 1, NULL, 'Activo', '2026-05-04 09:00:00'),
        (2, 'evaluacion@bsmetropolitano.pe', '$2b$12$RQ2cdACcZ09aVJZNhgUd6WZ/lb6jLVjlo9LcWQuIrTcO2ibDSNOmW', NULL, 2, 1, 'Activo', '2026-05-11 10:00:00'),
        (3, 'laboratorio@bsmetropolitano.pe', '$2b$12$fMHLN39cd3RU60MLN91DuuYcUuCWhO3iylPHM5iag6N6HzLCrnh09', NULL, 2, 1, 'Activo', '2026-05-13 10:07:00'),
        (4, 'despacho@bsmetropolitano.pe', '$2b$12$iro6VcUPVPujHmMaCwRHDd6P2/G2uc21bYGdGK2KWr1sssIFmG9Os', NULL, 2, 1, 'Activo', '2026-05-15 10:14:00'),
        (5, 'evaluacion@hemosanmartin.pe', '$2b$12$4SehsFW1Gae7Umbh4/lzTl3Y8vB99h50s8DFXCECnEiWLJLKzPHcg', NULL, 2, 2, 'Activo', '2026-05-17 10:21:00'),
        (6, 'laboratorio@hemosanmartin.pe', '$2b$12$9ROLgEMz/F422ojkUjvs7vqwIPBMrecTLN6ymWtcC9VtqBi2T35Sh', NULL, 2, 2, 'Activo', '2026-05-19 10:28:00'),
        (7, 'despacho@hemosanmartin.pe', '$2b$12$kVEY2/A6ygBre70fAIvgZVTxEIexHy9tecFn0ODG1T1VcRaUYJX6X', NULL, 2, 2, 'Activo', '2026-05-21 10:35:00'),
        (8, 'laboratorio@bsregionalsur.pe', '$2b$12$.Z0sS1pg8R5Nr9Q7anzUS.ZaKDl.U4ySejsA50ym4MQOVRD/GWJSY', NULL, 2, 3, 'Activo', '2026-05-23 10:42:00'),
        (9, 'despacho@bsregionalsur.pe', '$2b$12$1CWoehQb6QgS/VgV0u5TOs3j/9WUX8AQOBz5H7XGC7CJ043f1Kuoh', NULL, 2, 3, 'Activo', '2026-05-25 10:49:00'),
        (10, 'emergencia@hnsantarosa.pe', '$2b$12$h9pkIPQvXm9MYWiYClycJqsi4aj3a0GL0DT9cKGJ8V.WjwgqmUDu.', NULL, 3, 4, 'Activo', '2026-05-27 10:56:00'),
        (11, 'bancohemo@hnsantarosa.pe', '$2b$12$egnNQYPdHo877JXwfG/WgYetcEnGVKl3nFgcpmE8Rj70DW3KRtc.l', NULL, 3, 4, 'Activo', '2026-05-29 11:03:00'),
        (12, 'cirugia@hdlosolivos.pe', '$2b$12$Weyid6DgsKsBXi9Q03nqnRke1GIeiTTZDqSG2ESa9QPxcr6ZfpY0x', NULL, 3, 5, 'Activo', '2026-05-31 11:10:00'),
        (13, 'recepcion@hdlosolivos.pe', '$2b$12$o8L81Mk0QPhSN5MtWi0Dm/YPByEh6MCPU4xTkB21uJvd3Q0tLWDmw', NULL, 3, 5, 'Activo', '2026-06-02 11:17:00'),
        (14, 'emergencia@hevillasalud.pe', '$2b$12$GYWSGpMnQuID0UGhkSCNbgcNg4IBo1UygQeujRMy2XAQYBhIXZkSg', NULL, 3, 6, 'Activo', '2026-06-04 11:24:00'),
        (15, 'uci@clinicasangabriel.pe', '$2b$12$QyBEZ7/p/bhzMxIXu2OMErGkh8HVgWNmD.ZVrdQjC4300bKXA8DNf', NULL, 3, 7, 'Activo', '2026-06-06 11:31:00'),
        (16, 'hemoterapia@clinicamiraflores.pe', '$2b$12$URo.c25HCZI.4jlnnlMHGxxBKMZlVRS44bKHz23YoNAOAwJn.GGhc', NULL, 3, 8, 'Activo', '2026-06-08 11:38:00'),
        (17, 'carlos.quispe@gmail.com', '$2b$12$ydVwdnLzDAk5xKObux/Rc8KnUOd05nyYtLF9lzZBgQUkJGCkO/01t', NULL, 4, NULL, 'Activo', '2026-07-26 06:40:00'),
        (18, 'miguel.torres@gmail.com', '$2b$12$UI8MurNWedrmkqCraRLKF7xgK8CeMrmmtxj7BZtrP5nlPXOiyITjp', NULL, 4, NULL, 'Activo', '2026-09-21 23:45:00'),
        (19, 'ricardo.flores@gmail.com', '$2b$12$wNZYrYHk0sDOmLBgmP.ozwX45i7Q6W.k7yiu8IaSp7K/hKkJm5MTg', NULL, 4, NULL, 'Activo', '2026-06-01 01:55:00'),
        (20, 'jose.mendoza@gmail.com', NULL, '119044560354497316592', 4, NULL, 'Activo', '2026-06-18 01:40:00'),
        (21, 'jorge.salazar@gmail.com', '$2b$12$eF7VVdUe6Iol68eondIWOkG6ApvfjshwWN3MmI3uYDPLnIkz8B6Oh', NULL, 4, NULL, 'Activo', '2026-09-12 04:35:00'),
        (22, 'maria.rojas@gmail.com', '$2b$12$yfVTHNqvoHJJCsYqLDCatOl6Z3Im3ocJLtP67CUYsKBwWrHfPjoxg', NULL, 4, NULL, 'Activo', '2026-09-25 10:00:00'),
        (23, 'luis.castillo@gmail.com', '$2b$12$BYxoQ.CLehDgyPNFAGKIzrdPwEGtgM7YmPsipJPZ/ZeVSQwHZUJDG', NULL, 4, NULL, 'Activo', '2026-09-27 01:25:00'),
        (24, 'ana.gutierrez@gmail.com', NULL, '100359625148761584125', 4, NULL, 'Activo', '2026-09-27 07:55:00'),
        (25, 'pedro.chavez@gmail.com', '$2b$12$9eWFAvqD6RH/vqzQWS4W5GzkYTlbGCOCZCxIossxvFTi8mV31Rffl', NULL, 4, NULL, 'Activo', '2026-10-04 08:10:00'),
        (26, 'diana.herrera@gmail.com', '$2b$12$KrlK8SZ8bVhI3OB2LOqmT9WQHndfAwqmvaSeDpePIKqdpE54oq.DM', NULL, 4, NULL, 'Activo', '2026-10-29 00:30:00'),
        (27, 'renzo.vasquez@gmail.com', '$2b$12$4MNpepSa95P4KF8OdyHy0H4EBxY4c0ULML.zIN3VXOQ7wdyvvYEc3', NULL, 4, NULL, 'Activo', '2026-10-22 00:50:00'),
        (28, 'valeria.ramirez@gmail.com', '$2b$12$QlkMXiAcB1Cq5uhHQaj5xC2tnzZvdwkWAw4jJbkRtrPJVSob7dkvU', NULL, 4, NULL, 'Activo', '2026-11-16 02:15:00'),
        (29, 'fernando.huaman@gmail.com', '$2b$12$602SKfgrAYWpNocWuhRLPpKM3ayGmJZO93YDAwmBS5MghBk0SXKgQ', NULL, 4, NULL, 'Activo', '2026-11-05 06:20:00'),
        (30, 'gabriela.morales@gmail.com', NULL, '120680783330054930377', 4, NULL, 'Activo', '2026-10-24 04:55:00'),
        (31, 'christian.espinoza@gmail.com', '$2b$12$a9JmXjQxOTlZbCl8lOPoYMDDjLOVWijHbmB58AA5rCdL.8BdhILQu', NULL, 4, NULL, 'Activo', '2026-10-26 05:35:00'),
        (32, 'patricia.navarro@gmail.com', '$2b$12$Lj5IPLZa2socu5HmR7tBCS72XJ3yj.DKQxuhKHFmDJSi/w.qds3QU', NULL, 4, NULL, 'Activo', '2026-11-05 00:25:00'),
        (33, 'kevin.palomino@gmail.com', '$2b$12$27SXQT2uMFBlGK2/w.xZ09cMu5KxZ81kSFP/bM5t7qGdwf5pBPjRA', NULL, 4, NULL, 'Activo', '2026-11-18 01:40:00'),
        (34, 'rosa.cardenas@gmail.com', '$2b$12$hCnLvWsoBrILzMMGQMiZGNHSXN1YwmMsROLNwlOLx.xm3MCRYkWJe', NULL, 4, NULL, 'Activo', '2026-10-12 03:15:00'),
        (35, 'julio.ortiz@gmail.com', '$2b$12$7T1uZKGhAvSefQY52wfAm5DHEps/x.BGLQfXgBBUsKyMVnN/Ra8Nd', NULL, 4, NULL, 'Activo', '2026-09-29 07:30:00'),
        (36, 'andrea.silva@gmail.com', '$2b$12$zBLhKZe8uIPhwU6MWsiNSLJPFVFsschgOCHXm91XKGMH3O31seGx1', NULL, 4, NULL, 'Activo', '2026-11-20 03:25:00'),
        (37, 'lucia.mendoza@outlook.com', '$2b$12$JATsePgIhkPvDiHyREhnOgdn6Vv9b/kvH/rzWy/gtV86/xSt6dQcw', NULL, 5, NULL, 'Activo', '2026-09-13 18:00:00'),
        (38, 'sebastian.paredes@outlook.com', '$2b$12$RCf.YPidlsfzBDWDawo1KBEhKujBdqb.0RKk1ha65Y4FboK13zsRF', NULL, 5, NULL, 'Activo', '2026-09-23 18:00:00'),
        (39, 'camila.fuentes@outlook.com', '$2b$12$Bx84OIS1iuP6prQyqmnbrcopUKWdBu8Pme55.hJ3B.Znpc36f97El', NULL, 5, NULL, 'Activo', '2026-09-25 18:00:00'),
        (40, 'matias.rivera@outlook.com', '$2b$12$jHxKY/wHlPlkRNE/ncnb0pZiGl.U0JBh9y5s20Tf8FsfWTo4DJByT', NULL, 5, NULL, 'Activo', '2026-10-04 18:00:00'),
        (41, 'daniela.campos@outlook.com', '$2b$12$Rw8uIQq7i72Zwml5UD3xIFPgur4QIhMCM6ac/fhqZiOeTenD05mdq', NULL, 5, NULL, 'Activo', '2026-09-19 18:00:00'),
        (42, 'joaquin.aguilar@outlook.com', '$2b$12$NVvyiMEUpbSOVHsNSxbNzyvZT0oJayBiygrN5Rrvos.pRDNwF2UvP', NULL, 5, NULL, 'Activo', '2026-10-16 18:00:00'),
        (43, 'valentina.cruz@outlook.com', '$2b$12$/ZBL8CZ8jcE95yCAWTOk3AJzLLuul5mnIHR0VfdlKfsOzez4xDy6M', NULL, 5, NULL, 'Activo', '2026-10-20 18:00:00'),
        (44, 'adrian.salinas@outlook.com', '$2b$12$ABicFMzubiw7c2NRUNbMq7IL8BCo7I82XiHrNYyd3BL4gReXBSAuc', NULL, 5, NULL, 'Activo', '2026-11-10 18:00:00');
    SET IDENTITY_INSERT Usuario OFF;

    /* ---------- Sede: Sedes de cada institución (10 filas) ---------- */
    SET IDENTITY_INSERT Sede ON;
    INSERT INTO Sede (id_sede, id_institucion, nombre_sede, direccion, distrito, provincia, departamento, telefono_contacto) VALUES
        (1, 1, 'Sede Principal', 'Av. Arequipa 1450', 'Lince', 'Lima', 'Lima', '014251011'),
        (2, 1, 'Sede Jesús María', 'Av. Brasil 2100', 'Jesús María', 'Lima', 'Lima', '014251012'),
        (3, 2, 'Sede Central', 'Jr. Huallaga 890', 'Cercado de Lima', 'Lima', 'Lima', '014332021'),
        (4, 2, 'Sede Norte', 'Av. Túpac Amaru 3500', 'Comas', 'Lima', 'Lima', '014332022'),
        (5, 3, 'Sede Principal', 'Av. Pachacútec 1200', 'Villa María del Triunfo', 'Lima', 'Lima', '012843031'),
        (6, 4, 'Sede Principal', 'Av. Grau 800', 'La Victoria', 'Lima', 'Lima', '013244041'),
        (7, 5, 'Sede Principal', 'Av. Carlos Izaguirre 500', 'Los Olivos', 'Lima', 'Lima', '015285051'),
        (8, 6, 'Sede Principal', 'Av. Pedro Miotta 900', 'San Juan de Miraflores', 'Lima', 'Lima', '012766061'),
        (9, 7, 'Sede Principal', 'Av. Javier Prado Este 2500', 'San Borja', 'Lima', 'Lima', '016187071'),
        (10, 8, 'Sede Principal', 'Av. José Larco 600', 'Miraflores', 'Lima', 'Lima', '014458081');
    SET IDENTITY_INSERT Sede OFF;

    /* ---------- Donante: 20 donantes con distintos grupos sanguíneos y estados de elegibilidad (20 filas) ---------- */
    SET IDENTITY_INSERT Donante ON;
    INSERT INTO Donante (id_donante, id_usuario, nombres, apellidos, tipo_documento, numero_documento, fecha_nacimiento, sexo, grupo_sanguineo, factor_rh, telefono, estado_elegibilidad) VALUES
        (1, 17, 'Carlos Alberto', 'Quispe Mamani', 'DNI', '45872136', '1990-03-14', 'M', 'O', '+', '987654321', 'Elegible'),
        (2, 18, 'Miguel Ángel', 'Torres Huamán', 'DNI', '47125896', '1995-07-22', 'M', 'O', '+', '912345678', 'Temporalmente Diferido'),
        (3, 19, 'Ricardo', 'Flores Vargas', 'DNI', '43698521', '1987-11-05', 'M', 'A', '+', '956781234', 'Elegible'),
        (4, 20, 'José Luis', 'Mendoza Ccori', 'DNI', '46325874', '1992-01-30', 'M', 'O', '+', '934567812', 'Elegible'),
        (5, 21, 'Jorge', 'Salazar Ríos', 'DNI', '72145698', '1999-09-18', 'M', 'B', '+', '945612378', 'Temporalmente Diferido'),
        (6, 22, 'María Fernanda', 'Rojas Paredes', 'DNI', '74589632', '2001-04-11', 'F', 'O', '+', '978123456', 'Temporalmente Diferido'),
        (7, 23, 'Luis Enrique', 'Castillo Poma', 'DNI', '41256987', '1984-06-27', 'M', 'A', '+', '923456781', 'Elegible'),
        (8, 24, 'Ana Lucía', 'Gutiérrez Soto', 'DNI', '70325418', '1998-12-03', 'F', 'O', '-', '967812345', 'Elegible'),
        (9, 25, 'Pedro Pablo', 'Chávez Yupanqui', 'DNI', '44785123', '1989-02-15', 'M', 'O', '+', '981234567', 'Elegible'),
        (10, 26, 'Diana Carolina', 'Herrera León', 'DNI', '73698541', '2000-08-09', 'F', 'AB', '+', '998765432', 'Elegible'),
        (11, 27, 'Renzo', 'Vásquez Tello', 'DNI', '71452369', '1997-05-21', 'M', 'O', '+', '976543218', 'Elegible'),
        (12, 28, 'Valeria', 'Ramírez Cusi', 'DNI', '75896321', '2003-10-02', 'F', 'A', '+', '965432187', 'Temporalmente Diferido'),
        (13, 29, 'Fernando', 'Huamán Inga', 'DNI', '42587413', '1986-07-19', 'M', 'O', '+', '954321876', 'Elegible'),
        (14, 30, 'Gabriela', 'Morales Ñique', 'DNI', '76321458', '2002-03-25', 'F', 'B', '+', '943218765', 'Elegible'),
        (15, 31, 'Christian', 'Espinoza Lara', 'DNI', '45213698', '1991-11-30', 'M', 'O', '+', '932187654', 'Elegible'),
        (16, 32, 'Patricia', 'Navarro Medina', 'DNI', '40125874', '1982-01-08', 'F', 'A', '-', '921876543', 'Elegible'),
        (17, 33, 'Kevin', 'Palomino Ruiz', 'DNI', '77412589', '2005-06-14', 'M', 'O', '+', '910987654', 'Elegible'),
        (18, 34, 'Rosa Elena', 'Cárdenas Apaza', 'DNI', '41785236', '1985-09-27', 'F', 'O', '+', '909876543', 'Elegible'),
        (19, 35, 'Julio César', 'Ortiz Benites', 'DNI', '43021587', '1980-04-04', 'M', 'O', '+', '998877665', 'Definitivamente Diferido'),
        (20, 36, 'Andrea', 'Silva Contreras', 'DNI', '78523614', '2007-02-19', 'F', 'O', '+', '987766554', 'Elegible');
    SET IDENTITY_INSERT Donante OFF;

    /* ---------- Voluntario: Voluntarios de apoyo en campañas (8 filas) ---------- */
    SET IDENTITY_INSERT Voluntario ON;
    INSERT INTO Voluntario (id_voluntario, id_usuario, nombres, apellidos, telefono) VALUES
        (1, 37, 'Lucía', 'Mendoza Ramos', '951357852'),
        (2, 38, 'Sebastián', 'Paredes Quiroz', '962478135'),
        (3, 39, 'Camila', 'Fuentes Arce', '973581246'),
        (4, 40, 'Matías', 'Rivera Lozano', '984692357'),
        (5, 41, 'Daniela', 'Campos Ortega', '995713468'),
        (6, 42, 'Joaquín', 'Aguilar Saavedra', '906824579'),
        (7, 43, 'Valentina', 'Cruz Delgado', '917935681'),
        (8, 44, 'Adrián', 'Salinas Bravo', '928146792');
    SET IDENTITY_INSERT Voluntario OFF;

    /* ---------- UbicacionAlmacenamiento: Refrigeradores (2 a 6 °C), congeladores (-40 a -18 °C) y agitadores de plaquetas (20 a 24 °C) (13 filas) ---------- */
    SET IDENTITY_INSERT UbicacionAlmacenamiento ON;
    INSERT INTO UbicacionAlmacenamiento (id_ubicacion, id_sede, equipo, tipo_equipo, compartimiento, posicion, temperatura_min, temperatura_max) VALUES
        (1, 1, 'RF-01', 'Refrigerador', 'Estante A', 'Pos. 01', 2.0, 6.0),
        (2, 1, 'RF-01', 'Refrigerador', 'Estante B', 'Pos. 01', 2.0, 6.0),
        (3, 1, 'CG-01', 'Congelador', 'Bandeja 1', 'Pos. 01', -40.0, -18.0),
        (4, 1, 'AG-01', 'Agitador de Plaquetas', 'Nivel 1', 'Pos. 01', 20.0, 24.0),
        (5, 2, 'RF-02', 'Refrigerador', 'Estante A', 'Pos. 01', 2.0, 6.0),
        (6, 2, 'CG-02', 'Congelador', 'Bandeja 1', 'Pos. 01', -40.0, -18.0),
        (7, 3, 'RF-03', 'Refrigerador', 'Estante A', 'Pos. 01', 2.0, 6.0),
        (8, 3, 'CG-03', 'Congelador', 'Bandeja 1', 'Pos. 01', -40.0, -18.0),
        (9, 3, 'AG-03', 'Agitador de Plaquetas', 'Nivel 1', 'Pos. 01', 20.0, 24.0),
        (10, 4, 'RF-04', 'Refrigerador', 'Estante A', 'Pos. 01', 2.0, 6.0),
        (11, 5, 'RF-05', 'Refrigerador', 'Estante A', 'Pos. 01', 2.0, 6.0),
        (12, 5, 'CG-05', 'Congelador', 'Bandeja 1', 'Pos. 01', -40.0, -18.0),
        (13, 5, 'AG-05', 'Agitador de Plaquetas', 'Nivel 1', 'Pos. 01', 20.0, 24.0);
    SET IDENTITY_INSERT UbicacionAlmacenamiento OFF;

    /* ---------- Campana: 3 campañas pasadas, 1 en curso y 2 próximas (6 filas) ---------- */
    SET IDENTITY_INSERT Campana ON;
    INSERT INTO Campana (id_campana, nombre_campana, id_sede, fecha_inicio, fecha_fin, hora_inicio, hora_fin, meta_unidades, descripcion) VALUES
        (1, 'Dona Vida UPC 2026', 2, '2026-10-05', '2026-10-07', '08:00', '16:00', 60, 'Colecta universitaria. Requisitos: 18 a 60 años, peso mayor a 50 kg, DNI vigente y desayuno ligero sin grasas.'),
        (2, 'Sangre Solidaria Lima Norte', 4, '2026-10-19', '2026-10-20', '08:00', '15:00', 40, 'Campaña comunitaria en Comas. Traer DNI; no haber donado en los últimos 3 meses (hombres) o 4 meses (mujeres).'),
        (3, 'Héroes de Noviembre', 1, '2026-11-09', '2026-11-13', '08:00', '17:00', 80, 'Jornada de cinco días para reabastecer el stock de fin de año. Atención con cita previa y por orden de llegada.'),
        (4, 'Villa María Dona Vida', 5, '2026-11-23', '2026-11-28', '08:00', '14:00', 50, 'Campaña en Lima Sur. Se recomienda reservar cita para reducir el tiempo de espera.'),
        (5, 'Navidad con Vida', 3, '2026-12-14', '2026-12-18', '08:00', '16:00', 100, 'Campaña navideña para cubrir la alta demanda de diciembre. Incluye charla informativa para nuevos donantes.'),
        (6, 'Verano Solidario 2027', 1, '2027-01-11', '2027-01-15', '08:00', '16:00', 70, 'Primera campaña del año. Requisitos: 18 a 60 años, peso mayor a 50 kg y buen estado de salud.');
    SET IDENTITY_INSERT Campana OFF;

    /* ---------- Solicitud: Solicitudes en todos los estados y niveles de urgencia (13 filas) ---------- */
    SET IDENTITY_INSERT Solicitud ON;
    INSERT INTO Solicitud (id_solicitud, codigo_solicitud, id_institucion_solicitante, id_institucion_proveedora, id_usuario_solicitante, servicio_solicitante, nivel_urgencia, codigo_anonimizado_paciente, fecha_solicitud, estado_solicitud) VALUES
        (1, 'SOL-000001', 5, 1, 12, 'Centro Quirúrgico', 'Programada', 'PAC-V02W4GNY', '2026-07-02 07:45:00', 'Completada'),
        (2, 'SOL-000002', 6, 2, 14, 'Emergencia', 'Urgente', 'PAC-WYU25CEK', '2026-07-15 22:10:00', 'Completada'),
        (3, 'SOL-000003', 4, 1, 10, 'Emergencia', 'Emergencia', 'PAC-XY7PRG09', '2026-08-25 03:20:00', 'Completada'),
        (4, 'SOL-000004', 7, 1, 15, 'Hematología', 'Emergencia', 'PAC-87ZK0G06', '2026-10-08 18:05:00', 'Atendida Parcialmente'),
        (5, 'SOL-000005', 4, 1, 10, 'UCI', 'Urgente', 'PAC-V8MLKLXH', '2026-10-14 11:30:00', 'Completada'),
        (6, 'SOL-000006', 5, 2, 12, 'Centro Quirúrgico', 'Emergencia', 'PAC-ESDDCQSG', '2026-10-22 06:50:00', 'Completada'),
        (7, 'SOL-000007', 6, 1, 14, 'Emergencia', 'Emergencia', 'PAC-UEKS1HD3', '2026-11-14 01:15:00', 'Completada'),
        (8, 'SOL-000008', 8, 1, 16, 'Hematología', 'Urgente', 'PAC-FSVKDR15', '2026-11-16 14:40:00', 'Completada'),
        (9, 'SOL-000009', 8, 1, 16, 'Centro Quirúrgico', 'Programada', 'PAC-FSQZVQT7', '2026-11-20 09:00:00', 'Cancelada'),
        (10, 'SOL-000010', 4, 1, 10, 'UCI', 'Urgente', 'PAC-UPHZP0H7', '2026-11-25 16:20:00', 'Aceptada'),
        (11, 'SOL-000011', 5, 2, 12, 'Centro Quirúrgico', 'Programada', 'PAC-N2DKCCEY', '2026-11-26 08:30:00', 'Aceptada'),
        (12, 'SOL-000012', 7, 3, 15, 'UCI', 'Urgente', 'PAC-HZ2RBHT9', '2026-11-26 15:05:00', 'Rechazada'),
        (13, 'SOL-000013', 6, 2, 14, 'Emergencia', 'Emergencia', 'PAC-MQK5WCMW', '2026-11-27 07:10:00', 'Registrada');
    SET IDENTITY_INSERT Solicitud OFF;

    /* ---------- Notificacion: Alertas, cambios de estado y recordatorios (18 filas) ---------- */
    SET IDENTITY_INSERT Notificacion ON;
    INSERT INTO Notificacion (id_notificacion, id_usuario, titulo, mensaje, tipo_notificacion, leido, fecha_envio) VALUES
        (1, 4, 'Hemocomponente vencido', 'El paquete globular UNI-2026-000005-PG venció el 16/11/2026 y debe ser retirado del refrigerador RF-01.', 'Alerta Inventario', 1, '2026-11-17 07:00:00'),
        (2, 7, 'Unidades próximas a vencer', 'Hay 1 paquete globular A Rh(+) (UNI-2026-000008-PG) que vence el 30/11/2026. Priorice su uso.', 'Alerta Inventario', 0, '2026-11-26 07:00:00'),
        (3, 4, 'Temperatura fuera de rango en RF-02', 'El refrigerador RF-02 registró 7.5 °C (rango permitido: 2 a 6 °C).', 'Alerta Temperatura', 1, '2026-11-20 14:01:00'),
        (4, 9, 'Temperatura fuera de rango en AG-05', 'El agitador de plaquetas AG-05 registró 25.1 °C (rango permitido: 20 a 24 °C).', 'Alerta Temperatura', 0, '2026-11-27 07:41:00'),
        (5, 7, 'Excursión de temperatura en traslado', 'El despacho DES-000006 registró 11.2 °C durante el traslado.', 'Alerta Temperatura', 1, '2026-10-22 08:06:00'),
        (6, 13, 'Despacho entregado con observaciones', 'La solicitud SOL-000006 fue entregada con observaciones de temperatura. Revise el detalle del despacho.', 'Estado Solicitud', 1, '2026-10-22 08:50:00'),
        (7, 15, 'Solicitud atendida parcialmente', 'La solicitud SOL-000004 fue atendida parcialmente: se despacharon 2 de 3 unidades de plaquetas O Rh(+).', 'Estado Solicitud', 1, '2026-10-08 18:45:00'),
        (8, 10, 'Solicitud aceptada', 'La solicitud SOL-000010 fue aceptada. Se reservaron 2 paquetes globulares O Rh(+).', 'Estado Solicitud', 0, '2026-11-25 16:50:00'),
        (9, 12, 'Despacho en tránsito', 'El despacho DES-000009 de la solicitud SOL-000011 salió a las 09:30 y se encuentra en tránsito.', 'Estado Solicitud', 0, '2026-11-27 09:31:00'),
        (10, 15, 'Solicitud rechazada', 'La solicitud SOL-000012 fue rechazada: no hay stock de paquete globular AB Rh(-).', 'Estado Solicitud', 0, '2026-11-26 15:40:00'),
        (11, 7, 'Nueva solicitud de emergencia', 'El Hospital de Emergencias Villa Salud registró la solicitud SOL-000013 con nivel de urgencia Emergencia.', 'Estado Solicitud', 0, '2026-11-27 07:11:00'),
        (12, 36, 'Tu cita es mañana', 'Te esperamos el 26/11/2026 a las 10:45 en la campaña Villa María Dona Vida (Sede Principal, Villa María del Triunfo).', 'Recordatorio Cita', 1, '2026-11-25 18:00:00'),
        (13, 20, 'Cita confirmada', 'Tu cita para la campaña Verano Solidario 2027 quedó confirmada para el 12/01/2027 a las 08:30.', 'Recordatorio Cita', 0, '2026-11-20 12:00:00'),
        (14, 18, 'Confirma tu cita', 'Tienes una cita pendiente para el 12/01/2027 a las 09:30. Confírmala desde la aplicación.', 'Recordatorio Cita', 0, '2026-11-27 12:00:00'),
        (15, 25, 'Confirma tu cita', 'Tienes una cita pendiente para el 13/01/2027 a las 10:00. Confírmala desde la aplicación.', 'Recordatorio Cita', 0, '2026-11-27 12:00:00'),
        (16, 44, 'Nueva tarea asignada', 'Fuiste asignado a Refrigerio post-donación (turno tarde) en Villa María Dona Vida.', 'Asignación Voluntario', 1, '2026-11-18 10:00:00'),
        (17, 37, 'Nueva tarea asignada', 'Fuiste asignada a Difusión en redes sociales (turno completo) en Navidad con Vida.', 'Asignación Voluntario', 0, '2026-11-26 10:00:00'),
        (18, 42, 'Nueva tarea asignada', 'Fuiste asignado a Orientación a donantes (turno mañana) en Navidad con Vida.', 'Asignación Voluntario', 0, '2026-11-26 10:05:00');
    SET IDENTITY_INSERT Notificacion OFF;

    /* ---------- DisponibilidadVoluntario: Horarios disponibles de cada voluntario (14 filas) ---------- */
    SET IDENTITY_INSERT DisponibilidadVoluntario ON;
    INSERT INTO DisponibilidadVoluntario (id_disponibilidad, id_voluntario, dia_semana, hora_inicio, hora_fin) VALUES
        (1, 1, 'Sábado', '08:00', '14:00'),
        (2, 1, 'Domingo', '08:00', '13:00'),
        (3, 2, 'Viernes', '14:00', '18:00'),
        (4, 2, 'Sábado', '08:00', '16:00'),
        (5, 3, 'Lunes', '15:00', '19:00'),
        (6, 3, 'Sábado', '09:00', '13:00'),
        (7, 4, 'Martes', '08:00', '12:00'),
        (8, 4, 'Jueves', '08:00', '12:00'),
        (9, 5, 'Miércoles', '13:00', '17:00'),
        (10, 5, 'Sábado', '08:00', '12:00'),
        (11, 6, 'Domingo', '09:00', '15:00'),
        (12, 7, 'Viernes', '08:00', '13:00'),
        (13, 8, 'Sábado', '12:00', '18:00'),
        (14, 8, 'Domingo', '12:00', '18:00');
    SET IDENTITY_INSERT DisponibilidadVoluntario OFF;

    /* ---------- CuestionarioAptitud: 20 evaluaciones aptas y 5 diferidas (25 filas) ---------- */
    SET IDENTITY_INSERT CuestionarioAptitud ON;
    INSERT INTO CuestionarioAptitud (id_cuestionario, id_donante, id_usuario_evaluador, fecha_evaluacion, peso_kg, hemoglobina, presion_sistolica, presion_diastolica, resultado, motivo_diferimiento, fecha_fin_diferimiento) VALUES
        (1, 3, 2, '2026-06-15 08:55:00', 78.5, 15.1, 122, 78, 'Apto', NULL, NULL),
        (2, 4, 5, '2026-06-29 09:40:00', 82.0, 14.8, 118, 76, 'Apto', NULL, NULL),
        (3, 1, 2, '2026-08-10 08:40:00', 74.2, 15.4, 120, 80, 'Apto', NULL, NULL),
        (4, 2, 2, '2026-10-05 08:45:00', 70.8, 14.6, 116, 74, 'Apto', NULL, NULL),
        (5, 3, 2, '2026-10-05 10:05:00', 79.0, 15.0, 124, 80, 'Apto', NULL, NULL),
        (6, 4, 2, '2026-10-06 08:15:00', 81.6, 14.9, 119, 77, 'Apto', NULL, NULL),
        (7, 5, 2, '2026-10-07 10:35:00', 68.3, 14.2, 121, 79, 'Apto', NULL, NULL),
        (8, 7, 5, '2026-10-19 08:25:00', 85.4, 15.6, 126, 82, 'Apto', NULL, NULL),
        (9, 8, 5, '2026-10-19 09:55:00', 58.7, 13.4, 110, 70, 'Apto', NULL, NULL),
        (10, 19, 5, '2026-10-19 11:40:00', 90.1, 15.9, 130, 85, 'Diferido', 'Antecedente de hepatitis B (diferimiento definitivo)', NULL),
        (11, 18, 5, '2026-10-20 08:30:00', 65.0, 13.5, 165, 100, 'Diferido', 'Presión arterial elevada (165/100 mmHg)', '2026-10-27'),
        (12, 9, 5, '2026-10-20 09:10:00', 77.9, 15.2, 118, 76, 'Apto', NULL, NULL),
        (13, 1, 2, '2026-11-10 08:05:00', 74.0, 15.3, 121, 79, 'Apto', NULL, NULL),
        (14, 10, 2, '2026-11-10 09:30:00', 56.1, 13.1, 108, 68, 'Apto', NULL, NULL),
        (15, 11, 2, '2026-11-11 08:50:00', 72.5, 14.7, 117, 75, 'Apto', NULL, NULL),
        (16, 6, 2, '2026-11-11 10:15:00', 54.2, 11.8, 105, 68, 'Diferido', 'Hemoglobina por debajo del mínimo para mujeres (12.5 g/dL)', '2027-02-11'),
        (17, 13, 2, '2026-11-12 08:20:00', 88.2, 15.8, 128, 84, 'Apto', NULL, NULL),
        (18, 14, 2, '2026-11-12 10:55:00', 60.4, 13.2, 112, 72, 'Apto', NULL, NULL),
        (19, 15, 2, '2026-11-13 08:35:00', 76.8, 15.0, 120, 78, 'Apto', NULL, NULL),
        (20, 16, 5, '2026-11-16 09:25:00', 63.5, 13.6, 115, 74, 'Apto', NULL, NULL),
        (21, 17, 8, '2026-11-24 08:40:00', 71.3, 14.9, 119, 77, 'Apto', NULL, NULL),
        (22, 12, 8, '2026-11-24 10:30:00', 57.9, 13.4, 110, 72, 'Diferido', 'Tatuaje realizado hace menos de 12 meses', '2027-08-15'),
        (23, 18, 8, '2026-11-25 09:45:00', 65.2, 13.3, 124, 80, 'Apto', NULL, NULL),
        (24, 20, 8, '2026-11-26 10:25:00', 55.8, 12.9, 109, 70, 'Apto', NULL, NULL),
        (25, 2, 8, '2026-11-27 09:40:00', 71.0, 14.5, 118, 76, 'Diferido', 'No cumple el intervalo mínimo entre donaciones (última: 05/10/2026)', '2027-01-05');
    SET IDENTITY_INSERT CuestionarioAptitud OFF;

    /* ---------- ReservaCita: Citas atendidas, canceladas, confirmadas y pendientes (26 filas) ---------- */
    SET IDENTITY_INSERT ReservaCita ON;
    INSERT INTO ReservaCita (id_reserva, id_donante, id_campana, fecha_reserva, hora_reserva, estado_reserva) VALUES
        (1, 2, 1, '2026-10-05', '09:00', 'Atendida'),
        (2, 3, 1, '2026-10-05', '10:30', 'Atendida'),
        (3, 4, 1, '2026-10-06', '08:30', 'Atendida'),
        (4, 6, 1, '2026-10-06', '11:00', 'Cancelada'),
        (5, 5, 1, '2026-10-07', '11:00', 'Atendida'),
        (6, 7, 2, '2026-10-19', '08:45', 'Atendida'),
        (7, 8, 2, '2026-10-19', '10:15', 'Atendida'),
        (8, 19, 2, '2026-10-19', '11:30', 'Atendida'),
        (9, 9, 2, '2026-10-20', '09:30', 'Atendida'),
        (10, 18, 2, '2026-10-20', '08:15', 'Atendida'),
        (11, 1, 3, '2026-11-10', '08:30', 'Atendida'),
        (12, 10, 3, '2026-11-10', '10:00', 'Atendida'),
        (13, 11, 3, '2026-11-11', '09:15', 'Atendida'),
        (14, 6, 3, '2026-11-11', '10:00', 'Atendida'),
        (15, 13, 3, '2026-11-12', '08:45', 'Atendida'),
        (16, 14, 3, '2026-11-12', '11:15', 'Atendida'),
        (17, 15, 3, '2026-11-13', '09:00', 'Atendida'),
        (18, 17, 4, '2026-11-24', '09:00', 'Atendida'),
        (19, 12, 4, '2026-11-24', '10:15', 'Atendida'),
        (20, 18, 4, '2026-11-25', '10:00', 'Atendida'),
        (21, 20, 4, '2026-11-26', '10:45', 'Atendida'),
        (22, 2, 4, '2026-11-27', '09:30', 'Atendida'),
        (23, 16, 4, '2026-11-28', '09:00', 'Cancelada'),
        (24, 4, 6, '2027-01-12', '08:30', 'Confirmada'),
        (25, 2, 6, '2027-01-12', '09:30', 'Pendiente'),
        (26, 9, 6, '2027-01-13', '10:00', 'Pendiente');
    SET IDENTITY_INSERT ReservaCita OFF;

    /* ---------- AsignacionActividad: Tareas de voluntarios por campaña y turno (16 filas) ---------- */
    SET IDENTITY_INSERT AsignacionActividad ON;
    INSERT INTO AsignacionActividad (id_asignacion, id_voluntario, id_campana, tarea_asignada, turno, asistencia_confirmada) VALUES
        (1, 1, 1, 'Orientación a donantes', 'Mañana', 1),
        (2, 2, 1, 'Registro y ordenamiento de filas', 'Mañana', 1),
        (3, 3, 1, 'Refrigerio post-donación', 'Tarde', 1),
        (4, 2, 2, 'Difusión en redes sociales', 'Completo', 1),
        (5, 4, 2, 'Orientación a donantes', 'Mañana', 0),
        (6, 5, 2, 'Refrigerio post-donación', 'Tarde', 1),
        (7, 1, 3, 'Orientación a donantes', 'Mañana', 1),
        (8, 3, 3, 'Registro y ordenamiento de filas', 'Tarde', 1),
        (9, 6, 3, 'Refrigerio post-donación', 'Completo', 1),
        (10, 7, 3, 'Difusión en redes sociales', 'Mañana', 1),
        (11, 5, 4, 'Orientación a donantes', 'Mañana', 1),
        (12, 4, 4, 'Registro y ordenamiento de filas', 'Mañana', 1),
        (13, 8, 4, 'Refrigerio post-donación', 'Tarde', 0),
        (14, 1, 5, 'Difusión en redes sociales', 'Completo', 0),
        (15, 6, 5, 'Orientación a donantes', 'Mañana', 0),
        (16, 2, 6, 'Orientación a donantes', 'Mañana', 0);
    SET IDENTITY_INSERT AsignacionActividad OFF;

    /* ---------- DetalleSolicitud: Ítems solicitados (cantidad_atendida = unidades despachadas) (21 filas) ---------- */
    SET IDENTITY_INSERT DetalleSolicitud ON;
    INSERT INTO DetalleSolicitud (id_detalle_solicitud, id_solicitud, tipo_hemocomponente, grupo_sanguineo, factor_rh, cantidad_solicitada, cantidad_atendida) VALUES
        (1, 1, 'Paquete Globular', 'A', '+', 1, 1),
        (2, 2, 'Paquete Globular', 'O', '+', 1, 1),
        (3, 3, 'Paquete Globular', 'O', '+', 1, 1),
        (4, 3, 'Plasma Fresco Congelado', 'A', '+', 1, 1),
        (5, 4, 'Plaquetas', 'A', '+', 1, 1),
        (6, 4, 'Plaquetas', 'O', '+', 3, 2),
        (7, 5, 'Paquete Globular', 'O', '+', 2, 2),
        (8, 5, 'Plasma Fresco Congelado', 'O', '+', 1, 1),
        (9, 6, 'Paquete Globular', 'O', '-', 1, 1),
        (10, 6, 'Plaquetas', 'O', '+', 1, 1),
        (11, 7, 'Paquete Globular', 'O', '+', 2, 2),
        (12, 7, 'Plaquetas', 'O', '+', 2, 2),
        (13, 8, 'Paquete Globular', 'B', '+', 1, 1),
        (14, 8, 'Plaquetas', 'B', '+', 1, 1),
        (15, 9, 'Plasma Fresco Congelado', 'A', '+', 2, 0),
        (16, 10, 'Paquete Globular', 'O', '+', 2, 0),
        (17, 11, 'Paquete Globular', 'O', '+', 1, 1),
        (18, 11, 'Plasma Fresco Congelado', 'O', '+', 1, 1),
        (19, 12, 'Paquete Globular', 'AB', '-', 1, 0),
        (20, 13, 'Paquete Globular', 'O', '+', 2, 0),
        (21, 13, 'Plaquetas', 'O', '+', 1, 0);
    SET IDENTITY_INSERT DetalleSolicitud OFF;

    /* ---------- Despacho: 8 despachos entregados (1 con observaciones) y 1 en tránsito (9 filas) ---------- */
    SET IDENTITY_INSERT Despacho ON;
    INSERT INTO Despacho (id_despacho, codigo_despacho, id_solicitud, id_usuario_despachador, id_usuario_receptor, fecha_salida, fecha_recepcion, estado_despacho, observaciones) VALUES
        (1, 'DES-000001', 1, 4, 13, '2026-07-02 09:10:00', '2026-07-02 10:05:00', 'Entregado', NULL),
        (2, 'DES-000002', 2, 7, 14, '2026-07-15 22:55:00', '2026-07-15 23:40:00', 'Entregado', NULL),
        (3, 'DES-000003', 3, 4, 11, '2026-08-25 03:50:00', '2026-08-25 04:30:00', 'Entregado', NULL),
        (4, 'DES-000004', 4, 4, 15, '2026-10-08 18:40:00', '2026-10-08 19:35:00', 'Entregado', NULL),
        (5, 'DES-000005', 5, 4, 11, '2026-10-14 12:30:00', '2026-10-14 13:20:00', 'Entregado', NULL),
        (6, 'DES-000006', 6, 7, 13, '2026-10-22 07:25:00', '2026-10-22 08:45:00', 'Entregado con Observaciones', 'Se registró una lectura de 11.2 °C durante el traslado por falla del cooler; el paquete globular se recibió en observación.'),
        (7, 'DES-000007', 7, 4, 14, '2026-11-14 01:50:00', '2026-11-14 02:35:00', 'Entregado', NULL),
        (8, 'DES-000008', 8, 4, 16, '2026-11-16 15:30:00', '2026-11-16 16:25:00', 'Entregado', NULL),
        (9, 'DES-000009', 11, 7, NULL, '2026-11-27 09:30:00', NULL, 'En Tránsito', NULL);
    SET IDENTITY_INSERT Despacho OFF;

    /* ---------- UnidadSangre: Unidades procesadas, en análisis, extraídas y 1 descartada (20 filas) ---------- */
    SET IDENTITY_INSERT UnidadSangre ON;
    INSERT INTO UnidadSangre (id_unidad, codigo_unidad, id_donante, id_cuestionario, id_sede_colecta, id_campana, fecha_extraccion, volumen_ml, estado) VALUES
        (1, 'UNI-2026-000001', 3, 1, 1, NULL, '2026-06-15 09:30:00', 450, 'Procesada'),
        (2, 'UNI-2026-000002', 4, 2, 3, NULL, '2026-06-29 10:15:00', 460, 'Procesada'),
        (3, 'UNI-2026-000003', 1, 3, 1, NULL, '2026-08-10 09:15:00', 450, 'Procesada'),
        (4, 'UNI-2026-000004', 2, 4, 2, 1, '2026-10-05 09:20:00', 455, 'Procesada'),
        (5, 'UNI-2026-000005', 3, 5, 2, 1, '2026-10-05 10:40:00', 450, 'Procesada'),
        (6, 'UNI-2026-000006', 4, 6, 2, 1, '2026-10-06 08:50:00', 470, 'Procesada'),
        (7, 'UNI-2026-000007', 5, 7, 2, 1, '2026-10-07 11:10:00', 440, 'Descartada'),
        (8, 'UNI-2026-000008', 7, 8, 4, 2, '2026-10-19 09:00:00', 450, 'Procesada'),
        (9, 'UNI-2026-000009', 8, 9, 4, 2, '2026-10-19 10:30:00', 430, 'Procesada'),
        (10, 'UNI-2026-000010', 9, 12, 4, 2, '2026-10-20 09:45:00', 460, 'Procesada'),
        (11, 'UNI-2026-000011', 1, 13, 1, 3, '2026-11-10 08:40:00', 450, 'Procesada'),
        (12, 'UNI-2026-000012', 10, 14, 1, 3, '2026-11-10 10:05:00', 420, 'Procesada'),
        (13, 'UNI-2026-000013', 11, 15, 1, 3, '2026-11-11 09:25:00', 460, 'Procesada'),
        (14, 'UNI-2026-000014', 13, 17, 1, 3, '2026-11-12 08:55:00', 455, 'Procesada'),
        (15, 'UNI-2026-000015', 14, 18, 1, 3, '2026-11-12 11:30:00', 430, 'Procesada'),
        (16, 'UNI-2026-000016', 15, 19, 1, 3, '2026-11-13 09:10:00', 450, 'Procesada'),
        (17, 'UNI-2026-000017', 16, 20, 3, NULL, '2026-11-16 10:00:00', 440, 'Procesada'),
        (18, 'UNI-2026-000018', 17, 21, 5, 4, '2026-11-24 09:15:00', 450, 'En Análisis'),
        (19, 'UNI-2026-000019', 18, 23, 5, 4, '2026-11-25 10:20:00', 440, 'En Análisis'),
        (20, 'UNI-2026-000020', 20, 24, 5, 4, '2026-11-26 11:00:00', 430, 'Extraída');
    SET IDENTITY_INSERT UnidadSangre OFF;

    /* ---------- PruebaLaboratorio: Tamizaje de 7 pruebas por unidad (1 resultado reactivo) (125 filas) ---------- */
    SET IDENTITY_INSERT PruebaLaboratorio ON;
    INSERT INTO PruebaLaboratorio (id_prueba, id_unidad, id_usuario_analista, tipo_prueba, resultado, fecha_resultado, observaciones) VALUES
        (1, 1, 3, 'Grupo/Rh', 'No Reactivo', '2026-06-16 09:00:00', 'Grupo A Rh(+) confirmado'),
        (2, 1, 3, 'VIH', 'No Reactivo', '2026-06-16 09:25:00', NULL),
        (3, 1, 3, 'Hepatitis B', 'No Reactivo', '2026-06-16 09:50:00', NULL),
        (4, 1, 3, 'Hepatitis C', 'No Reactivo', '2026-06-16 10:15:00', NULL),
        (5, 1, 3, 'Sífilis', 'No Reactivo', '2026-06-16 10:40:00', NULL),
        (6, 1, 3, 'Chagas', 'No Reactivo', '2026-06-16 11:05:00', NULL),
        (7, 1, 3, 'HTLV', 'No Reactivo', '2026-06-16 11:30:00', NULL),
        (8, 2, 6, 'Grupo/Rh', 'No Reactivo', '2026-06-30 09:00:00', 'Grupo O Rh(+) confirmado'),
        (9, 2, 6, 'VIH', 'No Reactivo', '2026-06-30 09:25:00', NULL),
        (10, 2, 6, 'Hepatitis B', 'No Reactivo', '2026-06-30 09:50:00', NULL),
        (11, 2, 6, 'Hepatitis C', 'No Reactivo', '2026-06-30 10:15:00', NULL),
        (12, 2, 6, 'Sífilis', 'No Reactivo', '2026-06-30 10:40:00', NULL),
        (13, 2, 6, 'Chagas', 'No Reactivo', '2026-06-30 11:05:00', NULL),
        (14, 2, 6, 'HTLV', 'No Reactivo', '2026-06-30 11:30:00', NULL),
        (15, 3, 3, 'Grupo/Rh', 'No Reactivo', '2026-08-11 09:00:00', 'Grupo O Rh(+) confirmado'),
        (16, 3, 3, 'VIH', 'No Reactivo', '2026-08-11 09:25:00', NULL),
        (17, 3, 3, 'Hepatitis B', 'No Reactivo', '2026-08-11 09:50:00', NULL),
        (18, 3, 3, 'Hepatitis C', 'No Reactivo', '2026-08-11 10:15:00', NULL),
        (19, 3, 3, 'Sífilis', 'No Reactivo', '2026-08-11 10:40:00', NULL),
        (20, 3, 3, 'Chagas', 'No Reactivo', '2026-08-11 11:05:00', NULL),
        (21, 3, 3, 'HTLV', 'No Reactivo', '2026-08-11 11:30:00', NULL),
        (22, 4, 3, 'Grupo/Rh', 'No Reactivo', '2026-10-06 09:00:00', 'Grupo O Rh(+) confirmado'),
        (23, 4, 3, 'VIH', 'No Reactivo', '2026-10-06 09:25:00', NULL),
        (24, 4, 3, 'Hepatitis B', 'No Reactivo', '2026-10-06 09:50:00', NULL),
        (25, 4, 3, 'Hepatitis C', 'No Reactivo', '2026-10-06 10:15:00', NULL),
        (26, 4, 3, 'Sífilis', 'No Reactivo', '2026-10-06 10:40:00', NULL),
        (27, 4, 3, 'Chagas', 'No Reactivo', '2026-10-06 11:05:00', NULL),
        (28, 4, 3, 'HTLV', 'No Reactivo', '2026-10-06 11:30:00', NULL),
        (29, 5, 3, 'Grupo/Rh', 'No Reactivo', '2026-10-06 09:00:00', 'Grupo A Rh(+) confirmado'),
        (30, 5, 3, 'VIH', 'No Reactivo', '2026-10-06 09:25:00', NULL),
        (31, 5, 3, 'Hepatitis B', 'No Reactivo', '2026-10-06 09:50:00', NULL),
        (32, 5, 3, 'Hepatitis C', 'No Reactivo', '2026-10-06 10:15:00', NULL),
        (33, 5, 3, 'Sífilis', 'No Reactivo', '2026-10-06 10:40:00', NULL),
        (34, 5, 3, 'Chagas', 'No Reactivo', '2026-10-06 11:05:00', NULL),
        (35, 5, 3, 'HTLV', 'No Reactivo', '2026-10-06 11:30:00', NULL),
        (36, 6, 3, 'Grupo/Rh', 'No Reactivo', '2026-10-07 09:00:00', 'Grupo O Rh(+) confirmado'),
        (37, 6, 3, 'VIH', 'No Reactivo', '2026-10-07 09:25:00', NULL),
        (38, 6, 3, 'Hepatitis B', 'No Reactivo', '2026-10-07 09:50:00', NULL),
        (39, 6, 3, 'Hepatitis C', 'No Reactivo', '2026-10-07 10:15:00', NULL),
        (40, 6, 3, 'Sífilis', 'No Reactivo', '2026-10-07 10:40:00', NULL),
        (41, 6, 3, 'Chagas', 'No Reactivo', '2026-10-07 11:05:00', NULL),
        (42, 6, 3, 'HTLV', 'No Reactivo', '2026-10-07 11:30:00', NULL),
        (43, 7, 3, 'Grupo/Rh', 'No Reactivo', '2026-10-08 09:00:00', 'Grupo B Rh(+) confirmado'),
        (44, 7, 3, 'VIH', 'No Reactivo', '2026-10-08 09:25:00', NULL),
        (45, 7, 3, 'Hepatitis B', 'No Reactivo', '2026-10-08 09:50:00', NULL),
        (46, 7, 3, 'Hepatitis C', 'No Reactivo', '2026-10-08 10:15:00', NULL),
        (47, 7, 3, 'Sífilis', 'Reactivo', '2026-10-08 10:40:00', 'Resultado reactivo confirmado con segunda prueba; unidad y componentes descartados'),
        (48, 7, 3, 'Chagas', 'No Reactivo', '2026-10-08 11:05:00', NULL),
        (49, 7, 3, 'HTLV', 'No Reactivo', '2026-10-08 11:30:00', NULL),
        (50, 8, 6, 'Grupo/Rh', 'No Reactivo', '2026-10-20 09:00:00', 'Grupo A Rh(+) confirmado'),
        (51, 8, 6, 'VIH', 'No Reactivo', '2026-10-20 09:25:00', NULL),
        (52, 8, 6, 'Hepatitis B', 'No Reactivo', '2026-10-20 09:50:00', NULL),
        (53, 8, 6, 'Hepatitis C', 'No Reactivo', '2026-10-20 10:15:00', NULL),
        (54, 8, 6, 'Sífilis', 'No Reactivo', '2026-10-20 10:40:00', NULL),
        (55, 8, 6, 'Chagas', 'No Reactivo', '2026-10-20 11:05:00', NULL),
        (56, 8, 6, 'HTLV', 'No Reactivo', '2026-10-20 11:30:00', NULL),
        (57, 9, 6, 'Grupo/Rh', 'No Reactivo', '2026-10-20 09:00:00', 'Grupo O Rh(-) confirmado'),
        (58, 9, 6, 'VIH', 'No Reactivo', '2026-10-20 09:25:00', NULL),
        (59, 9, 6, 'Hepatitis B', 'No Reactivo', '2026-10-20 09:50:00', NULL),
        (60, 9, 6, 'Hepatitis C', 'No Reactivo', '2026-10-20 10:15:00', NULL),
        (61, 9, 6, 'Sífilis', 'No Reactivo', '2026-10-20 10:40:00', NULL),
        (62, 9, 6, 'Chagas', 'No Reactivo', '2026-10-20 11:05:00', NULL),
        (63, 9, 6, 'HTLV', 'No Reactivo', '2026-10-20 11:30:00', NULL),
        (64, 10, 6, 'Grupo/Rh', 'No Reactivo', '2026-10-21 09:00:00', 'Grupo O Rh(+) confirmado'),
        (65, 10, 6, 'VIH', 'No Reactivo', '2026-10-21 09:25:00', NULL),
        (66, 10, 6, 'Hepatitis B', 'No Reactivo', '2026-10-21 09:50:00', NULL),
        (67, 10, 6, 'Hepatitis C', 'No Reactivo', '2026-10-21 10:15:00', NULL),
        (68, 10, 6, 'Sífilis', 'No Reactivo', '2026-10-21 10:40:00', NULL),
        (69, 10, 6, 'Chagas', 'No Reactivo', '2026-10-21 11:05:00', NULL),
        (70, 10, 6, 'HTLV', 'No Reactivo', '2026-10-21 11:30:00', NULL),
        (71, 11, 3, 'Grupo/Rh', 'No Reactivo', '2026-11-11 09:00:00', 'Grupo O Rh(+) confirmado'),
        (72, 11, 3, 'VIH', 'No Reactivo', '2026-11-11 09:25:00', NULL),
        (73, 11, 3, 'Hepatitis B', 'No Reactivo', '2026-11-11 09:50:00', NULL),
        (74, 11, 3, 'Hepatitis C', 'No Reactivo', '2026-11-11 10:15:00', NULL),
        (75, 11, 3, 'Sífilis', 'No Reactivo', '2026-11-11 10:40:00', NULL),
        (76, 11, 3, 'Chagas', 'No Reactivo', '2026-11-11 11:05:00', NULL),
        (77, 11, 3, 'HTLV', 'No Reactivo', '2026-11-11 11:30:00', NULL),
        (78, 12, 3, 'Grupo/Rh', 'No Reactivo', '2026-11-11 09:00:00', 'Grupo AB Rh(+) confirmado'),
        (79, 12, 3, 'VIH', 'No Reactivo', '2026-11-11 09:25:00', NULL),
        (80, 12, 3, 'Hepatitis B', 'No Reactivo', '2026-11-11 09:50:00', NULL),
        (81, 12, 3, 'Hepatitis C', 'No Reactivo', '2026-11-11 10:15:00', NULL),
        (82, 12, 3, 'Sífilis', 'No Reactivo', '2026-11-11 10:40:00', NULL),
        (83, 12, 3, 'Chagas', 'No Reactivo', '2026-11-11 11:05:00', NULL),
        (84, 12, 3, 'HTLV', 'No Reactivo', '2026-11-11 11:30:00', NULL),
        (85, 13, 3, 'Grupo/Rh', 'No Reactivo', '2026-11-12 09:00:00', 'Grupo O Rh(+) confirmado'),
        (86, 13, 3, 'VIH', 'No Reactivo', '2026-11-12 09:25:00', NULL),
        (87, 13, 3, 'Hepatitis B', 'No Reactivo', '2026-11-12 09:50:00', NULL),
        (88, 13, 3, 'Hepatitis C', 'No Reactivo', '2026-11-12 10:15:00', NULL),
        (89, 13, 3, 'Sífilis', 'No Reactivo', '2026-11-12 10:40:00', NULL),
        (90, 13, 3, 'Chagas', 'No Reactivo', '2026-11-12 11:05:00', NULL),
        (91, 13, 3, 'HTLV', 'No Reactivo', '2026-11-12 11:30:00', NULL),
        (92, 14, 3, 'Grupo/Rh', 'No Reactivo', '2026-11-13 09:00:00', 'Grupo O Rh(+) confirmado'),
        (93, 14, 3, 'VIH', 'No Reactivo', '2026-11-13 09:25:00', NULL),
        (94, 14, 3, 'Hepatitis B', 'No Reactivo', '2026-11-13 09:50:00', NULL),
        (95, 14, 3, 'Hepatitis C', 'No Reactivo', '2026-11-13 10:15:00', NULL),
        (96, 14, 3, 'Sífilis', 'No Reactivo', '2026-11-13 10:40:00', NULL),
        (97, 14, 3, 'Chagas', 'No Reactivo', '2026-11-13 11:05:00', NULL),
        (98, 14, 3, 'HTLV', 'No Reactivo', '2026-11-13 11:30:00', NULL),
        (99, 15, 3, 'Grupo/Rh', 'No Reactivo', '2026-11-13 09:00:00', 'Grupo B Rh(+) confirmado'),
        (100, 15, 3, 'VIH', 'No Reactivo', '2026-11-13 09:25:00', NULL),
        (101, 15, 3, 'Hepatitis B', 'No Reactivo', '2026-11-13 09:50:00', NULL),
        (102, 15, 3, 'Hepatitis C', 'No Reactivo', '2026-11-13 10:15:00', NULL),
        (103, 15, 3, 'Sífilis', 'No Reactivo', '2026-11-13 10:40:00', NULL),
        (104, 15, 3, 'Chagas', 'No Reactivo', '2026-11-13 11:05:00', NULL),
        (105, 15, 3, 'HTLV', 'No Reactivo', '2026-11-13 11:30:00', NULL),
        (106, 16, 3, 'Grupo/Rh', 'No Reactivo', '2026-11-14 09:00:00', 'Grupo O Rh(+) confirmado'),
        (107, 16, 3, 'VIH', 'No Reactivo', '2026-11-14 09:25:00', NULL),
        (108, 16, 3, 'Hepatitis B', 'No Reactivo', '2026-11-14 09:50:00', NULL),
        (109, 16, 3, 'Hepatitis C', 'No Reactivo', '2026-11-14 10:15:00', NULL),
        (110, 16, 3, 'Sífilis', 'No Reactivo', '2026-11-14 10:40:00', NULL),
        (111, 16, 3, 'Chagas', 'No Reactivo', '2026-11-14 11:05:00', NULL),
        (112, 16, 3, 'HTLV', 'No Reactivo', '2026-11-14 11:30:00', NULL),
        (113, 17, 6, 'Grupo/Rh', 'No Reactivo', '2026-11-17 09:00:00', 'Grupo A Rh(-) confirmado'),
        (114, 17, 6, 'VIH', 'No Reactivo', '2026-11-17 09:25:00', NULL),
        (115, 17, 6, 'Hepatitis B', 'No Reactivo', '2026-11-17 09:50:00', NULL),
        (116, 17, 6, 'Hepatitis C', 'No Reactivo', '2026-11-17 10:15:00', NULL),
        (117, 17, 6, 'Sífilis', 'No Reactivo', '2026-11-17 10:40:00', NULL),
        (118, 17, 6, 'Chagas', 'No Reactivo', '2026-11-17 11:05:00', NULL),
        (119, 17, 6, 'HTLV', 'No Reactivo', '2026-11-17 11:30:00', NULL),
        (120, 18, 8, 'Grupo/Rh', 'No Reactivo', '2026-11-25 09:00:00', 'Grupo O Rh(+) confirmado'),
        (121, 18, 8, 'VIH', 'No Reactivo', '2026-11-25 09:25:00', NULL),
        (122, 18, 8, 'Hepatitis B', 'No Reactivo', '2026-11-25 09:50:00', NULL),
        (123, 18, 8, 'Hepatitis C', 'No Reactivo', '2026-11-25 10:15:00', NULL),
        (124, 19, 8, 'Grupo/Rh', 'No Reactivo', '2026-11-26 09:00:00', 'Grupo O Rh(+) confirmado'),
        (125, 19, 8, 'VIH', 'No Reactivo', '2026-11-26 09:25:00', NULL);
    SET IDENTITY_INSERT PruebaLaboratorio OFF;

    /* ---------- Hemocomponente: Hemocomponentes en los 6 estados posibles (59 filas) ---------- */
    SET IDENTITY_INSERT Hemocomponente ON;
    INSERT INTO Hemocomponente (id_hemocomponente, codigo_hemocomponente, id_unidad, tipo_hemocomponente, grupo_sanguineo, factor_rh, volumen_ml, fecha_procesamiento, fecha_vencimiento, id_ubicacion, id_solicitud_reserva, estado) VALUES
        (1, 'UNI-2026-000001-PG', 1, 'Paquete Globular', 'A', '+', 286, '2026-06-15 14:30:00', '2026-07-27', NULL, NULL, 'Despachado'),
        (2, 'UNI-2026-000001-PF', 1, 'Plasma Fresco Congelado', 'A', '+', 200, '2026-06-15 14:30:00', '2027-06-15', NULL, NULL, 'Despachado'),
        (3, 'UNI-2026-000001-PQ', 1, 'Plaquetas', 'A', '+', 65, '2026-06-15 14:30:00', '2026-06-20', NULL, NULL, 'Vencido'),
        (4, 'UNI-2026-000002-PG', 2, 'Paquete Globular', 'O', '+', 274, '2026-06-29 15:15:00', '2026-08-10', NULL, NULL, 'Despachado'),
        (5, 'UNI-2026-000002-PF', 2, 'Plasma Fresco Congelado', 'O', '+', 232, '2026-06-29 15:15:00', '2027-06-29', 8, NULL, 'Disponible'),
        (6, 'UNI-2026-000002-PQ', 2, 'Plaquetas', 'O', '+', 57, '2026-06-29 15:15:00', '2026-07-04', NULL, NULL, 'Vencido'),
        (7, 'UNI-2026-000003-PG', 3, 'Paquete Globular', 'O', '+', 272, '2026-08-10 14:15:00', '2026-09-21', NULL, NULL, 'Despachado'),
        (8, 'UNI-2026-000003-PF', 3, 'Plasma Fresco Congelado', 'O', '+', 208, '2026-08-10 14:15:00', '2027-08-10', 3, NULL, 'Disponible'),
        (9, 'UNI-2026-000003-PQ', 3, 'Plaquetas', 'O', '+', 55, '2026-08-10 14:15:00', '2026-08-15', NULL, NULL, 'Vencido'),
        (10, 'UNI-2026-000004-PG', 4, 'Paquete Globular', 'O', '+', 275, '2026-10-05 14:20:00', '2026-11-16', NULL, NULL, 'Despachado'),
        (11, 'UNI-2026-000004-PF', 4, 'Plasma Fresco Congelado', 'O', '+', 232, '2026-10-05 14:20:00', '2027-10-05', NULL, NULL, 'Despachado'),
        (12, 'UNI-2026-000004-PQ', 4, 'Plaquetas', 'O', '+', 61, '2026-10-05 14:20:00', '2026-10-10', NULL, NULL, 'Despachado'),
        (13, 'UNI-2026-000005-PG', 5, 'Paquete Globular', 'A', '+', 299, '2026-10-05 15:40:00', '2026-11-16', NULL, NULL, 'Vencido'),
        (14, 'UNI-2026-000005-PF', 5, 'Plasma Fresco Congelado', 'A', '+', 227, '2026-10-05 15:40:00', '2027-10-05', 3, NULL, 'Disponible'),
        (15, 'UNI-2026-000005-PQ', 5, 'Plaquetas', 'A', '+', 52, '2026-10-05 15:40:00', '2026-10-10', NULL, NULL, 'Despachado'),
        (16, 'UNI-2026-000005-CR', 5, 'Crioprecipitado', 'A', '+', 16, '2026-10-05 15:40:00', '2027-10-05', 6, NULL, 'Disponible'),
        (17, 'UNI-2026-000006-PG', 6, 'Paquete Globular', 'O', '+', 299, '2026-10-06 13:50:00', '2026-11-17', NULL, NULL, 'Despachado'),
        (18, 'UNI-2026-000006-PF', 6, 'Plasma Fresco Congelado', 'O', '+', 223, '2026-10-06 13:50:00', '2027-10-06', 6, NULL, 'Disponible'),
        (19, 'UNI-2026-000006-PQ', 6, 'Plaquetas', 'O', '+', 55, '2026-10-06 13:50:00', '2026-10-11', NULL, NULL, 'Despachado'),
        (20, 'UNI-2026-000007-PG', 7, 'Paquete Globular', 'B', '+', 295, '2026-10-07 16:10:00', '2026-11-18', NULL, NULL, 'Descartado'),
        (21, 'UNI-2026-000007-PF', 7, 'Plasma Fresco Congelado', 'B', '+', 220, '2026-10-07 16:10:00', '2027-10-07', NULL, NULL, 'Descartado'),
        (22, 'UNI-2026-000007-PQ', 7, 'Plaquetas', 'B', '+', 64, '2026-10-07 16:10:00', '2026-10-12', NULL, NULL, 'Descartado'),
        (23, 'UNI-2026-000008-PG', 8, 'Paquete Globular', 'A', '+', 281, '2026-10-19 14:00:00', '2026-11-30', 10, NULL, 'Disponible'),
        (24, 'UNI-2026-000008-PF', 8, 'Plasma Fresco Congelado', 'A', '+', 227, '2026-10-19 14:00:00', '2027-10-19', 8, NULL, 'Disponible'),
        (25, 'UNI-2026-000008-PQ', 8, 'Plaquetas', 'A', '+', 53, '2026-10-19 14:00:00', '2026-10-24', NULL, NULL, 'Vencido'),
        (26, 'UNI-2026-000009-PG', 9, 'Paquete Globular', 'O', '-', 300, '2026-10-19 15:30:00', '2026-11-30', NULL, NULL, 'Despachado'),
        (27, 'UNI-2026-000009-PF', 9, 'Plasma Fresco Congelado', 'O', '-', 210, '2026-10-19 15:30:00', '2027-10-19', 8, NULL, 'Disponible'),
        (28, 'UNI-2026-000009-PQ', 9, 'Plaquetas', 'O', '-', 61, '2026-10-19 15:30:00', '2026-10-24', NULL, NULL, 'Vencido'),
        (29, 'UNI-2026-000010-PG', 10, 'Paquete Globular', 'O', '+', 284, '2026-10-20 14:45:00', '2026-12-01', NULL, NULL, 'Despachado'),
        (30, 'UNI-2026-000010-PF', 10, 'Plasma Fresco Congelado', 'O', '+', 208, '2026-10-20 14:45:00', '2027-10-20', NULL, NULL, 'Despachado'),
        (31, 'UNI-2026-000010-PQ', 10, 'Plaquetas', 'O', '+', 58, '2026-10-20 14:45:00', '2026-10-25', NULL, NULL, 'Despachado'),
        (32, 'UNI-2026-000011-PG', 11, 'Paquete Globular', 'O', '+', 271, '2026-11-10 13:40:00', '2026-12-22', NULL, NULL, 'Despachado'),
        (33, 'UNI-2026-000011-PF', 11, 'Plasma Fresco Congelado', 'O', '+', 213, '2026-11-10 13:40:00', '2027-11-10', 3, NULL, 'Disponible'),
        (34, 'UNI-2026-000011-PQ', 11, 'Plaquetas', 'O', '+', 52, '2026-11-10 13:40:00', '2026-11-15', NULL, NULL, 'Vencido'),
        (35, 'UNI-2026-000012-PG', 12, 'Paquete Globular', 'AB', '+', 293, '2026-11-10 15:05:00', '2026-12-22', 1, NULL, 'Disponible'),
        (36, 'UNI-2026-000012-PF', 12, 'Plasma Fresco Congelado', 'AB', '+', 230, '2026-11-10 15:05:00', '2027-11-10', 3, NULL, 'Disponible'),
        (37, 'UNI-2026-000012-PQ', 12, 'Plaquetas', 'AB', '+', 55, '2026-11-10 15:05:00', '2026-11-15', NULL, NULL, 'Vencido'),
        (38, 'UNI-2026-000013-PG', 13, 'Paquete Globular', 'O', '+', 278, '2026-11-11 14:25:00', '2026-12-23', NULL, NULL, 'Despachado'),
        (39, 'UNI-2026-000013-PF', 13, 'Plasma Fresco Congelado', 'O', '+', 214, '2026-11-11 14:25:00', '2027-11-11', 3, NULL, 'Disponible'),
        (40, 'UNI-2026-000013-PQ', 13, 'Plaquetas', 'O', '+', 53, '2026-11-11 14:25:00', '2026-11-16', NULL, NULL, 'Despachado'),
        (41, 'UNI-2026-000013-CR', 13, 'Crioprecipitado', 'O', '+', 20, '2026-11-11 14:25:00', '2027-11-11', 3, NULL, 'Disponible'),
        (42, 'UNI-2026-000014-PG', 14, 'Paquete Globular', 'O', '+', 293, '2026-11-12 13:55:00', '2026-12-24', 2, 10, 'Reservado'),
        (43, 'UNI-2026-000014-PF', 14, 'Plasma Fresco Congelado', 'O', '+', 215, '2026-11-12 13:55:00', '2027-11-12', 3, NULL, 'Disponible'),
        (44, 'UNI-2026-000014-PQ', 14, 'Plaquetas', 'O', '+', 57, '2026-11-12 13:55:00', '2026-11-17', NULL, NULL, 'Despachado'),
        (45, 'UNI-2026-000015-PG', 15, 'Paquete Globular', 'B', '+', 285, '2026-11-12 16:30:00', '2026-12-24', NULL, NULL, 'Despachado'),
        (46, 'UNI-2026-000015-PF', 15, 'Plasma Fresco Congelado', 'B', '+', 203, '2026-11-12 16:30:00', '2027-11-12', 3, NULL, 'Disponible'),
        (47, 'UNI-2026-000015-PQ', 15, 'Plaquetas', 'B', '+', 55, '2026-11-12 16:30:00', '2026-11-17', NULL, NULL, 'Despachado'),
        (48, 'UNI-2026-000016-PG', 16, 'Paquete Globular', 'O', '+', 291, '2026-11-13 14:10:00', '2026-12-25', 2, 10, 'Reservado'),
        (49, 'UNI-2026-000016-PF', 16, 'Plasma Fresco Congelado', 'O', '+', 216, '2026-11-13 14:10:00', '2027-11-13', 3, NULL, 'Disponible'),
        (50, 'UNI-2026-000016-PQ', 16, 'Plaquetas', 'O', '+', 53, '2026-11-13 14:10:00', '2026-11-18', NULL, NULL, 'Vencido'),
        (51, 'UNI-2026-000017-PG', 17, 'Paquete Globular', 'A', '-', 282, '2026-11-16 15:00:00', '2026-12-28', 7, NULL, 'Disponible'),
        (52, 'UNI-2026-000017-PF', 17, 'Plasma Fresco Congelado', 'A', '-', 202, '2026-11-16 15:00:00', '2027-11-16', 8, NULL, 'Disponible'),
        (53, 'UNI-2026-000017-PQ', 17, 'Plaquetas', 'A', '-', 61, '2026-11-16 15:00:00', '2026-11-21', NULL, NULL, 'Vencido'),
        (54, 'UNI-2026-000018-PG', 18, 'Paquete Globular', 'O', '+', 286, '2026-11-24 14:15:00', '2027-01-05', 11, NULL, 'En Evaluación'),
        (55, 'UNI-2026-000018-PF', 18, 'Plasma Fresco Congelado', 'O', '+', 233, '2026-11-24 14:15:00', '2027-11-24', 12, NULL, 'En Evaluación'),
        (56, 'UNI-2026-000018-PQ', 18, 'Plaquetas', 'O', '+', 60, '2026-11-24 14:15:00', '2026-11-29', 13, NULL, 'En Evaluación'),
        (57, 'UNI-2026-000019-PG', 19, 'Paquete Globular', 'O', '+', 280, '2026-11-25 15:20:00', '2027-01-06', 11, NULL, 'En Evaluación'),
        (58, 'UNI-2026-000019-PF', 19, 'Plasma Fresco Congelado', 'O', '+', 230, '2026-11-25 15:20:00', '2027-11-25', 12, NULL, 'En Evaluación'),
        (59, 'UNI-2026-000019-PQ', 19, 'Plaquetas', 'O', '+', 52, '2026-11-25 15:20:00', '2026-11-30', 13, NULL, 'En Evaluación');
    SET IDENTITY_INSERT Hemocomponente OFF;

    /* ---------- DetalleDespacho: Hemocomponentes enviados en cada despacho (20 filas) ---------- */
    SET IDENTITY_INSERT DetalleDespacho ON;
    INSERT INTO DetalleDespacho (id_detalle_despacho, id_despacho, id_hemocomponente, id_detalle_solicitud, estado_recepcion, observacion) VALUES
        (1, 1, 1, 1, 'Conforme', NULL),
        (2, 2, 4, 2, 'Conforme', NULL),
        (3, 3, 2, 4, 'Conforme', NULL),
        (4, 3, 7, 3, 'Conforme', NULL),
        (5, 4, 12, 6, 'Conforme', NULL),
        (6, 4, 15, 5, 'Conforme', NULL),
        (7, 4, 19, 6, 'Conforme', NULL),
        (8, 5, 10, 7, 'Conforme', NULL),
        (9, 5, 11, 8, 'Conforme', NULL),
        (10, 5, 17, 7, 'Conforme', NULL),
        (11, 6, 26, 9, 'Observado', 'Bolsa íntegra; expuesta a 11.2 °C durante el traslado. Se notificó al banco de sangre.'),
        (12, 6, 31, 10, 'Conforme', NULL),
        (13, 7, 32, 11, 'Conforme', NULL),
        (14, 7, 38, 11, 'Conforme', NULL),
        (15, 7, 40, 12, 'Conforme', NULL),
        (16, 7, 44, 12, 'Conforme', NULL),
        (17, 8, 45, 13, 'Conforme', NULL),
        (18, 8, 47, 14, 'Conforme', NULL),
        (19, 9, 29, 17, NULL, NULL),
        (20, 9, 30, 18, NULL, NULL);
    SET IDENTITY_INSERT DetalleDespacho OFF;

    /* ---------- RegistroTemperatura: Lecturas de traslado y de almacén (incluye lecturas fuera de rango) (35 filas) ---------- */
    SET IDENTITY_INSERT RegistroTemperatura ON;
    INSERT INTO RegistroTemperatura (id_registro_temp, id_despacho, id_ubicacion, temperatura_registrada, fecha_hora, alerta_generada) VALUES
        (1, 1, NULL, 4.3, '2026-07-02 09:10:00', 0),
        (2, 1, NULL, 5.8, '2026-07-02 10:05:00', 0),
        (3, 2, NULL, 4.3, '2026-07-15 22:55:00', 0),
        (4, 2, NULL, 6.0, '2026-07-15 23:40:00', 0),
        (5, 3, NULL, 3.8, '2026-08-25 03:50:00', 0),
        (6, 3, NULL, 5.4, '2026-08-25 04:30:00', 0),
        (7, 4, NULL, 4.2, '2026-10-08 18:40:00', 0),
        (8, 4, NULL, 5.6, '2026-10-08 19:35:00', 0),
        (9, 5, NULL, 4.8, '2026-10-14 12:30:00', 0),
        (10, 5, NULL, 5.1, '2026-10-14 13:20:00', 0),
        (11, 6, NULL, 3.6, '2026-10-22 07:25:00', 0),
        (12, 6, NULL, 11.2, '2026-10-22 08:05:00', 1),
        (13, 6, NULL, 8.9, '2026-10-22 08:45:00', 0),
        (14, 7, NULL, 3.8, '2026-11-14 01:50:00', 0),
        (15, 7, NULL, 5.2, '2026-11-14 02:35:00', 0),
        (16, 8, NULL, 4.5, '2026-11-16 15:30:00', 0),
        (17, 8, NULL, 5.9, '2026-11-16 16:25:00', 0),
        (18, 9, NULL, 3.9, '2026-11-27 09:30:00', 0),
        (19, 9, NULL, 4.9, '2026-11-27 10:00:00', 0),
        (20, NULL, 1, 4.1, '2026-11-26 08:00:00', 0),
        (21, NULL, 2, 4.6, '2026-11-26 08:05:00', 0),
        (22, NULL, 3, -28.0, '2026-11-26 08:10:00', 0),
        (23, NULL, 4, 22.3, '2026-11-26 08:15:00', 0),
        (24, NULL, 5, 4.3, '2026-11-20 08:00:00', 0),
        (25, NULL, 5, 7.5, '2026-11-20 14:00:00', 1),
        (26, NULL, 5, 5.2, '2026-11-20 16:00:00', 0),
        (27, NULL, 6, -26.0, '2026-11-26 08:20:00', 0),
        (28, NULL, 7, 3.9, '2026-11-26 07:50:00', 0),
        (29, NULL, 8, -30.5, '2026-11-26 07:55:00', 0),
        (30, NULL, 9, 21.8, '2026-11-26 08:00:00', 0),
        (31, NULL, 10, 4.4, '2026-11-26 08:30:00', 0),
        (32, NULL, 11, 4.0, '2026-11-27 07:30:00', 0),
        (33, NULL, 12, -27.6, '2026-11-27 07:35:00', 0),
        (34, NULL, 13, 25.1, '2026-11-27 07:40:00', 1),
        (35, NULL, 13, 22.6, '2026-11-27 09:00:00', 0);
    SET IDENTITY_INSERT RegistroTemperatura OFF;

    COMMIT TRANSACTION;
    PRINT 'Carga de datos completada correctamente.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;
    PRINT 'Error en la carga de datos. Se revirtieron todos los cambios.';
    PRINT 'Mensaje: ' + ERROR_MESSAGE();
    PRINT 'Línea: ' + CAST(ERROR_LINE() AS VARCHAR(10));
    THROW;
END CATCH;
GO

/* ---------- Verificación: cantidad de filas por tabla ---------- */

SELECT 'Rol' AS tabla, COUNT(*) AS filas FROM Rol
UNION ALL SELECT 'Institucion' AS tabla, COUNT(*) AS filas FROM Institucion
UNION ALL SELECT 'Usuario' AS tabla, COUNT(*) AS filas FROM Usuario
UNION ALL SELECT 'Sede' AS tabla, COUNT(*) AS filas FROM Sede
UNION ALL SELECT 'Donante' AS tabla, COUNT(*) AS filas FROM Donante
UNION ALL SELECT 'Voluntario' AS tabla, COUNT(*) AS filas FROM Voluntario
UNION ALL SELECT 'UbicacionAlmacenamiento' AS tabla, COUNT(*) AS filas FROM UbicacionAlmacenamiento
UNION ALL SELECT 'Campana' AS tabla, COUNT(*) AS filas FROM Campana
UNION ALL SELECT 'Solicitud' AS tabla, COUNT(*) AS filas FROM Solicitud
UNION ALL SELECT 'Notificacion' AS tabla, COUNT(*) AS filas FROM Notificacion
UNION ALL SELECT 'DisponibilidadVoluntario' AS tabla, COUNT(*) AS filas FROM DisponibilidadVoluntario
UNION ALL SELECT 'CuestionarioAptitud' AS tabla, COUNT(*) AS filas FROM CuestionarioAptitud
UNION ALL SELECT 'ReservaCita' AS tabla, COUNT(*) AS filas FROM ReservaCita
UNION ALL SELECT 'AsignacionActividad' AS tabla, COUNT(*) AS filas FROM AsignacionActividad
UNION ALL SELECT 'DetalleSolicitud' AS tabla, COUNT(*) AS filas FROM DetalleSolicitud
UNION ALL SELECT 'Despacho' AS tabla, COUNT(*) AS filas FROM Despacho
UNION ALL SELECT 'UnidadSangre' AS tabla, COUNT(*) AS filas FROM UnidadSangre
UNION ALL SELECT 'PruebaLaboratorio' AS tabla, COUNT(*) AS filas FROM PruebaLaboratorio
UNION ALL SELECT 'Hemocomponente' AS tabla, COUNT(*) AS filas FROM Hemocomponente
UNION ALL SELECT 'DetalleDespacho' AS tabla, COUNT(*) AS filas FROM DetalleDespacho
UNION ALL SELECT 'RegistroTemperatura' AS tabla, COUNT(*) AS filas FROM RegistroTemperatura
UNION ALL SELECT 'HistorialEstadoHemocomponente' AS tabla, COUNT(*) AS filas FROM HistorialEstadoHemocomponente
ORDER BY tabla;
GO
