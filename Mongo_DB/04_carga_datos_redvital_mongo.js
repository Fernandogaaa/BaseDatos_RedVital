/* ==========================================================================
   RedVital - HomoRed
   4.3.2 Script de carga de datos de la base de datos no relacional (MongoDB)
   Curso: 1ASI0787 Base de Datos | Periodo 2026-20 | NRC 15622
   --------------------------------------------------------------------------
   * Ejecutar después de 03_creacion_redvital_mongo.js:
       mongosh 04_carga_datos_redvital_mongo.js
   * Datos de prueba ficticios con fecha de corte 27/11/2026, coherentes con la
     base relacional: id_donante, id_unidad, id_institucion, id_usuario y los
     códigos (SOL-, UNI-) son los mismos que en SQL Server.
   * Fechas con hora en horario de Lima (-05:00); MongoDB las guarda en UTC.
   ========================================================================== */

db = db.getSiblingDB("redvital");

// ---------------------------------------------------------------------------
// solicitudes: 13 documentos
// ---------------------------------------------------------------------------
db.solicitudes.insertMany([
  {
    codigo_solicitud: "SOL-000001",
    id_institucion_solicitante: 5,
    id_institucion_proveedora: 1,
    id_usuario_solicitante: 12,
    servicio_solicitante: "Centro Quirúrgico",
    nivel_urgencia: "Programada",
    codigo_anonimizado_paciente: "PAC-V02W4GNY",
    fecha_solicitud: ISODate("2026-07-02T07:45:00-05:00"),
    estado_solicitud: "Completada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Paquete Globular", grupo_sanguineo: "A", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 1 }
    ]
  },
  {
    codigo_solicitud: "SOL-000002",
    id_institucion_solicitante: 6,
    id_institucion_proveedora: 2,
    id_usuario_solicitante: 14,
    servicio_solicitante: "Emergencia",
    nivel_urgencia: "Urgente",
    codigo_anonimizado_paciente: "PAC-WYU25CEK",
    fecha_solicitud: ISODate("2026-07-15T22:10:00-05:00"),
    estado_solicitud: "Completada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Paquete Globular", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 1 }
    ]
  },
  {
    codigo_solicitud: "SOL-000003",
    id_institucion_solicitante: 4,
    id_institucion_proveedora: 1,
    id_usuario_solicitante: 10,
    servicio_solicitante: "Emergencia",
    nivel_urgencia: "Emergencia",
    codigo_anonimizado_paciente: "PAC-XY7PRG09",
    fecha_solicitud: ISODate("2026-08-25T03:20:00-05:00"),
    estado_solicitud: "Completada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Paquete Globular", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 1 },
      { tipo_hemocomponente: "Plasma Fresco Congelado", grupo_sanguineo: "A", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 1 }
    ]
  },
  {
    codigo_solicitud: "SOL-000004",
    id_institucion_solicitante: 7,
    id_institucion_proveedora: 1,
    id_usuario_solicitante: 15,
    servicio_solicitante: "Hematología",
    nivel_urgencia: "Emergencia",
    codigo_anonimizado_paciente: "PAC-87ZK0G06",
    fecha_solicitud: ISODate("2026-10-08T18:05:00-05:00"),
    estado_solicitud: "Atendida Parcialmente",
    detalles_solicitud: [
      { tipo_hemocomponente: "Plaquetas", grupo_sanguineo: "A", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 1 },
      { tipo_hemocomponente: "Plaquetas", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 3, cantidad_atendida: 2 }
    ]
  },
  {
    codigo_solicitud: "SOL-000005",
    id_institucion_solicitante: 4,
    id_institucion_proveedora: 1,
    id_usuario_solicitante: 10,
    servicio_solicitante: "UCI",
    nivel_urgencia: "Urgente",
    codigo_anonimizado_paciente: "PAC-V8MLKLXH",
    fecha_solicitud: ISODate("2026-10-14T11:30:00-05:00"),
    estado_solicitud: "Completada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Paquete Globular", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 2, cantidad_atendida: 2 },
      { tipo_hemocomponente: "Plasma Fresco Congelado", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 1 }
    ]
  },
  {
    codigo_solicitud: "SOL-000006",
    id_institucion_solicitante: 5,
    id_institucion_proveedora: 2,
    id_usuario_solicitante: 12,
    servicio_solicitante: "Centro Quirúrgico",
    nivel_urgencia: "Emergencia",
    codigo_anonimizado_paciente: "PAC-ESDDCQSG",
    fecha_solicitud: ISODate("2026-10-22T06:50:00-05:00"),
    estado_solicitud: "Completada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Paquete Globular", grupo_sanguineo: "O", factor_rh: "-", cantidad_solicitada: 1, cantidad_atendida: 1 },
      { tipo_hemocomponente: "Plaquetas", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 1 }
    ]
  },
  {
    codigo_solicitud: "SOL-000007",
    id_institucion_solicitante: 6,
    id_institucion_proveedora: 1,
    id_usuario_solicitante: 14,
    servicio_solicitante: "Emergencia",
    nivel_urgencia: "Emergencia",
    codigo_anonimizado_paciente: "PAC-UEKS1HD3",
    fecha_solicitud: ISODate("2026-11-14T01:15:00-05:00"),
    estado_solicitud: "Completada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Paquete Globular", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 2, cantidad_atendida: 2 },
      { tipo_hemocomponente: "Plaquetas", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 2, cantidad_atendida: 2 }
    ]
  },
  {
    codigo_solicitud: "SOL-000008",
    id_institucion_solicitante: 8,
    id_institucion_proveedora: 1,
    id_usuario_solicitante: 16,
    servicio_solicitante: "Hematología",
    nivel_urgencia: "Urgente",
    codigo_anonimizado_paciente: "PAC-FSVKDR15",
    fecha_solicitud: ISODate("2026-11-16T14:40:00-05:00"),
    estado_solicitud: "Completada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Paquete Globular", grupo_sanguineo: "B", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 1 },
      { tipo_hemocomponente: "Plaquetas", grupo_sanguineo: "B", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 1 }
    ]
  },
  {
    codigo_solicitud: "SOL-000009",
    id_institucion_solicitante: 8,
    id_institucion_proveedora: 1,
    id_usuario_solicitante: 16,
    servicio_solicitante: "Centro Quirúrgico",
    nivel_urgencia: "Programada",
    codigo_anonimizado_paciente: "PAC-FSQZVQT7",
    fecha_solicitud: ISODate("2026-11-20T09:00:00-05:00"),
    estado_solicitud: "Cancelada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Plasma Fresco Congelado", grupo_sanguineo: "A", factor_rh: "+", cantidad_solicitada: 2, cantidad_atendida: 0 }
    ]
  },
  {
    codigo_solicitud: "SOL-000010",
    id_institucion_solicitante: 4,
    id_institucion_proveedora: 1,
    id_usuario_solicitante: 10,
    servicio_solicitante: "UCI",
    nivel_urgencia: "Urgente",
    codigo_anonimizado_paciente: "PAC-UPHZP0H7",
    fecha_solicitud: ISODate("2026-11-25T16:20:00-05:00"),
    estado_solicitud: "Aceptada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Paquete Globular", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 2, cantidad_atendida: 0 }
    ]
  },
  {
    codigo_solicitud: "SOL-000011",
    id_institucion_solicitante: 5,
    id_institucion_proveedora: 2,
    id_usuario_solicitante: 12,
    servicio_solicitante: "Centro Quirúrgico",
    nivel_urgencia: "Programada",
    codigo_anonimizado_paciente: "PAC-N2DKCCEY",
    fecha_solicitud: ISODate("2026-11-26T08:30:00-05:00"),
    estado_solicitud: "Aceptada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Paquete Globular", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 1 },
      { tipo_hemocomponente: "Plasma Fresco Congelado", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 1 }
    ]
  },
  {
    codigo_solicitud: "SOL-000012",
    id_institucion_solicitante: 7,
    id_institucion_proveedora: 3,
    id_usuario_solicitante: 15,
    servicio_solicitante: "UCI",
    nivel_urgencia: "Urgente",
    codigo_anonimizado_paciente: "PAC-HZ2RBHT9",
    fecha_solicitud: ISODate("2026-11-26T15:05:00-05:00"),
    estado_solicitud: "Rechazada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Paquete Globular", grupo_sanguineo: "AB", factor_rh: "-", cantidad_solicitada: 1, cantidad_atendida: 0 }
    ]
  },
  {
    codigo_solicitud: "SOL-000013",
    id_institucion_solicitante: 6,
    id_institucion_proveedora: 2,
    id_usuario_solicitante: 14,
    servicio_solicitante: "Emergencia",
    nivel_urgencia: "Emergencia",
    codigo_anonimizado_paciente: "PAC-MQK5WCMW",
    fecha_solicitud: ISODate("2026-11-27T07:10:00-05:00"),
    estado_solicitud: "Registrada",
    detalles_solicitud: [
      { tipo_hemocomponente: "Paquete Globular", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 2, cantidad_atendida: 0 },
      { tipo_hemocomponente: "Plaquetas", grupo_sanguineo: "O", factor_rh: "+", cantidad_solicitada: 1, cantidad_atendida: 0 }
    ]
  }
]);

// ---------------------------------------------------------------------------
// donantes: 20 documentos
// ---------------------------------------------------------------------------
db.donantes.insertMany([
  {
    id_donante: 1,
    id_usuario: 17,
    nombres: "Carlos Alberto",
    apellidos: "Quispe Mamani",
    tipo_documento: "DNI",
    numero_documento: "45872136",
    fecha_nacimiento: ISODate("1990-03-14"),
    sexo: "M",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "987654321",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "WhatsApp", frecuencia: "Solo campañas", activo: true },
    total_donaciones: 2,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-10T08:40:00-05:00"),
        id_campana: 3,
        nombre_campana: "Héroes de Noviembre",
        nombre_sede: "Sede Principal",
        estado: "Donó"
      },
      { fecha: ISODate("2026-08-10T09:15:00-05:00"), id_campana: null, nombre_campana: null, nombre_sede: "Sede Principal", estado: "Donó" }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-10"), hora_reserva: "08:30", estado_reserva: "Atendida", nombre_campana: "Héroes de Noviembre" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-10T08:05:00-05:00"),
      hemoglobina: 15.3,
      presion_arterial: "121/79",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-07-26T06:40:00-05:00")
  },
  {
    id_donante: 2,
    id_usuario: 18,
    nombres: "Miguel Ángel",
    apellidos: "Torres Huamán",
    tipo_documento: "DNI",
    numero_documento: "47125896",
    fecha_nacimiento: ISODate("1995-07-22"),
    sexo: "M",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "912345678",
    estado_elegibilidad: "Temporalmente Diferido",
    preferencias_notificacion: { canal: "WhatsApp", frecuencia: "Mensual", activo: true },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-27T09:40:00-05:00"),
        id_campana: 4,
        nombre_campana: "Villa María Dona Vida",
        nombre_sede: "Sede Principal",
        estado: "Diferido"
      },
      {
        fecha: ISODate("2026-10-05T09:20:00-05:00"),
        id_campana: 1,
        nombre_campana: "Dona Vida UPC 2026",
        nombre_sede: "Sede Jesús María",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2027-01-12"), hora_reserva: "09:30", estado_reserva: "Pendiente", nombre_campana: "Verano Solidario 2027" },
      { fecha_reserva: ISODate("2026-11-27"), hora_reserva: "09:30", estado_reserva: "Atendida", nombre_campana: "Villa María Dona Vida" },
      { fecha_reserva: ISODate("2026-10-05"), hora_reserva: "09:00", estado_reserva: "Atendida", nombre_campana: "Dona Vida UPC 2026" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-27T09:40:00-05:00"),
      hemoglobina: 14.5,
      presion_arterial: "118/76",
      resultado: "Diferido",
      motivo_diferimiento: "No cumple el intervalo mínimo entre donaciones (última: 05/10/2026)"
    },
    fecha_registro: ISODate("2026-09-21T23:45:00-05:00")
  },
  {
    id_donante: 3,
    id_usuario: 19,
    nombres: "Ricardo",
    apellidos: "Flores Vargas",
    tipo_documento: "DNI",
    numero_documento: "43698521",
    fecha_nacimiento: ISODate("1987-11-05"),
    sexo: "M",
    grupo_sanguineo: "A",
    factor_rh: "+",
    telefono: "956781234",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "Correo", frecuencia: "Mensual", activo: true },
    total_donaciones: 2,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-10-05T10:40:00-05:00"),
        id_campana: 1,
        nombre_campana: "Dona Vida UPC 2026",
        nombre_sede: "Sede Jesús María",
        estado: "Donó"
      },
      { fecha: ISODate("2026-06-15T09:30:00-05:00"), id_campana: null, nombre_campana: null, nombre_sede: "Sede Principal", estado: "Donó" }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-10-05"), hora_reserva: "10:30", estado_reserva: "Atendida", nombre_campana: "Dona Vida UPC 2026" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-10-05T10:05:00-05:00"),
      hemoglobina: 15.0,
      presion_arterial: "124/80",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-06-01T01:55:00-05:00")
  },
  {
    id_donante: 4,
    id_usuario: 20,
    nombres: "José Luis",
    apellidos: "Mendoza Ccori",
    tipo_documento: "DNI",
    numero_documento: "46325874",
    fecha_nacimiento: ISODate("1992-01-30"),
    sexo: "M",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "934567812",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "WhatsApp", frecuencia: "Solo campañas", activo: true },
    total_donaciones: 2,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-10-06T08:50:00-05:00"),
        id_campana: 1,
        nombre_campana: "Dona Vida UPC 2026",
        nombre_sede: "Sede Jesús María",
        estado: "Donó"
      },
      { fecha: ISODate("2026-06-29T10:15:00-05:00"), id_campana: null, nombre_campana: null, nombre_sede: "Sede Central", estado: "Donó" }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2027-01-12"), hora_reserva: "08:30", estado_reserva: "Confirmada", nombre_campana: "Verano Solidario 2027" },
      { fecha_reserva: ISODate("2026-10-06"), hora_reserva: "08:30", estado_reserva: "Atendida", nombre_campana: "Dona Vida UPC 2026" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-10-06T08:15:00-05:00"),
      hemoglobina: 14.9,
      presion_arterial: "119/77",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-06-18T01:40:00-05:00")
  },
  {
    id_donante: 5,
    id_usuario: 21,
    nombres: "Jorge",
    apellidos: "Salazar Ríos",
    tipo_documento: "DNI",
    numero_documento: "72145698",
    fecha_nacimiento: ISODate("1999-09-18"),
    sexo: "M",
    grupo_sanguineo: "B",
    factor_rh: "+",
    telefono: "945612378",
    estado_elegibilidad: "Temporalmente Diferido",
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-10-07T11:10:00-05:00"),
        id_campana: 1,
        nombre_campana: "Dona Vida UPC 2026",
        nombre_sede: "Sede Jesús María",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-10-07"), hora_reserva: "11:00", estado_reserva: "Atendida", nombre_campana: "Dona Vida UPC 2026" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-10-07T10:35:00-05:00"),
      hemoglobina: 14.2,
      presion_arterial: "121/79",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-09-12T04:35:00-05:00")
  },
  {
    id_donante: 6,
    id_usuario: 22,
    nombres: "María Fernanda",
    apellidos: "Rojas Paredes",
    tipo_documento: "DNI",
    numero_documento: "74589632",
    fecha_nacimiento: ISODate("2001-04-11"),
    sexo: "F",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "978123456",
    estado_elegibilidad: "Temporalmente Diferido",
    total_donaciones: 0,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-11T10:15:00-05:00"),
        id_campana: 3,
        nombre_campana: "Héroes de Noviembre",
        nombre_sede: "Sede Principal",
        estado: "Diferido"
      },
      {
        fecha: ISODate("2026-10-06T11:00:00-05:00"),
        id_campana: 1,
        nombre_campana: "Dona Vida UPC 2026",
        nombre_sede: "Sede Jesús María",
        estado: "Cita cancelada"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-11"), hora_reserva: "10:00", estado_reserva: "Atendida", nombre_campana: "Héroes de Noviembre" },
      { fecha_reserva: ISODate("2026-10-06"), hora_reserva: "11:00", estado_reserva: "Cancelada", nombre_campana: "Dona Vida UPC 2026" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-11T10:15:00-05:00"),
      hemoglobina: 11.8,
      presion_arterial: "105/68",
      resultado: "Diferido",
      motivo_diferimiento: "Hemoglobina por debajo del mínimo para mujeres (12.5 g/dL)"
    },
    fecha_registro: ISODate("2026-09-25T10:00:00-05:00")
  },
  {
    id_donante: 7,
    id_usuario: 23,
    nombres: "Luis Enrique",
    apellidos: "Castillo Poma",
    tipo_documento: "DNI",
    numero_documento: "41256987",
    fecha_nacimiento: ISODate("1984-06-27"),
    sexo: "M",
    grupo_sanguineo: "A",
    factor_rh: "+",
    telefono: "923456781",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "SMS", frecuencia: "Solo campañas", activo: true },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-10-19T09:00:00-05:00"),
        id_campana: 2,
        nombre_campana: "Sangre Solidaria Lima Norte",
        nombre_sede: "Sede Norte",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-10-19"), hora_reserva: "08:45", estado_reserva: "Atendida", nombre_campana: "Sangre Solidaria Lima Norte" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-10-19T08:25:00-05:00"),
      hemoglobina: 15.6,
      presion_arterial: "126/82",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-09-27T01:25:00-05:00")
  },
  {
    id_donante: 8,
    id_usuario: 24,
    nombres: "Ana Lucía",
    apellidos: "Gutiérrez Soto",
    tipo_documento: "DNI",
    numero_documento: "70325418",
    fecha_nacimiento: ISODate("1998-12-03"),
    sexo: "F",
    grupo_sanguineo: "O",
    factor_rh: "-",
    telefono: "967812345",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "WhatsApp", frecuencia: "Mensual", activo: true },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-10-19T10:30:00-05:00"),
        id_campana: 2,
        nombre_campana: "Sangre Solidaria Lima Norte",
        nombre_sede: "Sede Norte",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-10-19"), hora_reserva: "10:15", estado_reserva: "Atendida", nombre_campana: "Sangre Solidaria Lima Norte" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-10-19T09:55:00-05:00"),
      hemoglobina: 13.4,
      presion_arterial: "110/70",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-09-27T07:55:00-05:00")
  },
  {
    id_donante: 9,
    id_usuario: 25,
    nombres: "Pedro Pablo",
    apellidos: "Chávez Yupanqui",
    tipo_documento: "DNI",
    numero_documento: "44785123",
    fecha_nacimiento: ISODate("1989-02-15"),
    sexo: "M",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "981234567",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "WhatsApp", frecuencia: "Solo campañas", activo: true },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-10-20T09:45:00-05:00"),
        id_campana: 2,
        nombre_campana: "Sangre Solidaria Lima Norte",
        nombre_sede: "Sede Norte",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2027-01-13"), hora_reserva: "10:00", estado_reserva: "Pendiente", nombre_campana: "Verano Solidario 2027" },
      { fecha_reserva: ISODate("2026-10-20"), hora_reserva: "09:30", estado_reserva: "Atendida", nombre_campana: "Sangre Solidaria Lima Norte" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-10-20T09:10:00-05:00"),
      hemoglobina: 15.2,
      presion_arterial: "118/76",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-10-04T08:10:00-05:00")
  },
  {
    id_donante: 10,
    id_usuario: 26,
    nombres: "Diana Carolina",
    apellidos: "Herrera León",
    tipo_documento: "DNI",
    numero_documento: "73698541",
    fecha_nacimiento: ISODate("2000-08-09"),
    sexo: "F",
    grupo_sanguineo: "AB",
    factor_rh: "+",
    telefono: "998765432",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "Correo", frecuencia: "Solo campañas", activo: true },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-10T10:05:00-05:00"),
        id_campana: 3,
        nombre_campana: "Héroes de Noviembre",
        nombre_sede: "Sede Principal",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-10"), hora_reserva: "10:00", estado_reserva: "Atendida", nombre_campana: "Héroes de Noviembre" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-10T09:30:00-05:00"),
      hemoglobina: 13.1,
      presion_arterial: "108/68",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-10-29T00:30:00-05:00")
  },
  {
    id_donante: 11,
    id_usuario: 27,
    nombres: "Renzo",
    apellidos: "Vásquez Tello",
    tipo_documento: "DNI",
    numero_documento: "71452369",
    fecha_nacimiento: ISODate("1997-05-21"),
    sexo: "M",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "976543218",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "WhatsApp", frecuencia: "Semanal", activo: false },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-11T09:25:00-05:00"),
        id_campana: 3,
        nombre_campana: "Héroes de Noviembre",
        nombre_sede: "Sede Principal",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-11"), hora_reserva: "09:15", estado_reserva: "Atendida", nombre_campana: "Héroes de Noviembre" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-11T08:50:00-05:00"),
      hemoglobina: 14.7,
      presion_arterial: "117/75",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-10-22T00:50:00-05:00")
  },
  {
    id_donante: 12,
    id_usuario: 28,
    nombres: "Valeria",
    apellidos: "Ramírez Cusi",
    tipo_documento: "DNI",
    numero_documento: "75896321",
    fecha_nacimiento: ISODate("2003-10-02"),
    sexo: "F",
    grupo_sanguineo: "A",
    factor_rh: "+",
    telefono: "965432187",
    estado_elegibilidad: "Temporalmente Diferido",
    total_donaciones: 0,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-24T10:30:00-05:00"),
        id_campana: 4,
        nombre_campana: "Villa María Dona Vida",
        nombre_sede: "Sede Principal",
        estado: "Diferido"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-24"), hora_reserva: "10:15", estado_reserva: "Atendida", nombre_campana: "Villa María Dona Vida" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-24T10:30:00-05:00"),
      hemoglobina: 13.4,
      presion_arterial: "110/72",
      resultado: "Diferido",
      motivo_diferimiento: "Tatuaje realizado hace menos de 12 meses"
    },
    fecha_registro: ISODate("2026-11-16T02:15:00-05:00")
  },
  {
    id_donante: 13,
    id_usuario: 29,
    nombres: "Fernando",
    apellidos: "Huamán Inga",
    tipo_documento: "DNI",
    numero_documento: "42587413",
    fecha_nacimiento: ISODate("1986-07-19"),
    sexo: "M",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "954321876",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "WhatsApp", frecuencia: "Solo campañas", activo: true },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-12T08:55:00-05:00"),
        id_campana: 3,
        nombre_campana: "Héroes de Noviembre",
        nombre_sede: "Sede Principal",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-12"), hora_reserva: "08:45", estado_reserva: "Atendida", nombre_campana: "Héroes de Noviembre" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-12T08:20:00-05:00"),
      hemoglobina: 15.8,
      presion_arterial: "128/84",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-11-05T06:20:00-05:00")
  },
  {
    id_donante: 14,
    id_usuario: 30,
    nombres: "Gabriela",
    apellidos: "Morales Ñique",
    tipo_documento: "DNI",
    numero_documento: "76321458",
    fecha_nacimiento: ISODate("2002-03-25"),
    sexo: "F",
    grupo_sanguineo: "B",
    factor_rh: "+",
    telefono: "943218765",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "SMS", frecuencia: "Mensual", activo: true },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-12T11:30:00-05:00"),
        id_campana: 3,
        nombre_campana: "Héroes de Noviembre",
        nombre_sede: "Sede Principal",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-12"), hora_reserva: "11:15", estado_reserva: "Atendida", nombre_campana: "Héroes de Noviembre" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-12T10:55:00-05:00"),
      hemoglobina: 13.2,
      presion_arterial: "112/72",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-10-24T04:55:00-05:00")
  },
  {
    id_donante: 15,
    id_usuario: 31,
    nombres: "Christian",
    apellidos: "Espinoza Lara",
    tipo_documento: "DNI",
    numero_documento: "45213698",
    fecha_nacimiento: ISODate("1991-11-30"),
    sexo: "M",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "932187654",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "WhatsApp", frecuencia: "Solo campañas", activo: true },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-13T09:10:00-05:00"),
        id_campana: 3,
        nombre_campana: "Héroes de Noviembre",
        nombre_sede: "Sede Principal",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-13"), hora_reserva: "09:00", estado_reserva: "Atendida", nombre_campana: "Héroes de Noviembre" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-13T08:35:00-05:00"),
      hemoglobina: 15.0,
      presion_arterial: "120/78",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-10-26T05:35:00-05:00")
  },
  {
    id_donante: 16,
    id_usuario: 32,
    nombres: "Patricia",
    apellidos: "Navarro Medina",
    tipo_documento: "DNI",
    numero_documento: "40125874",
    fecha_nacimiento: ISODate("1982-01-08"),
    sexo: "F",
    grupo_sanguineo: "A",
    factor_rh: "-",
    telefono: "921876543",
    estado_elegibilidad: "Elegible",
    total_donaciones: 1,
    ultimas_participaciones: [
      { fecha: ISODate("2026-11-16T10:00:00-05:00"), id_campana: null, nombre_campana: null, nombre_sede: "Sede Central", estado: "Donó" }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-28"), hora_reserva: "09:00", estado_reserva: "Cancelada", nombre_campana: "Villa María Dona Vida" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-16T09:25:00-05:00"),
      hemoglobina: 13.6,
      presion_arterial: "115/74",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-11-05T00:25:00-05:00")
  },
  {
    id_donante: 17,
    id_usuario: 33,
    nombres: "Kevin",
    apellidos: "Palomino Ruiz",
    tipo_documento: "DNI",
    numero_documento: "77412589",
    fecha_nacimiento: ISODate("2005-06-14"),
    sexo: "M",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "910987654",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "WhatsApp", frecuencia: "Semanal", activo: true },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-24T09:15:00-05:00"),
        id_campana: 4,
        nombre_campana: "Villa María Dona Vida",
        nombre_sede: "Sede Principal",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-24"), hora_reserva: "09:00", estado_reserva: "Atendida", nombre_campana: "Villa María Dona Vida" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-24T08:40:00-05:00"),
      hemoglobina: 14.9,
      presion_arterial: "119/77",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-11-18T01:40:00-05:00")
  },
  {
    id_donante: 18,
    id_usuario: 34,
    nombres: "Rosa Elena",
    apellidos: "Cárdenas Apaza",
    tipo_documento: "DNI",
    numero_documento: "41785236",
    fecha_nacimiento: ISODate("1985-09-27"),
    sexo: "F",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "909876543",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "Correo", frecuencia: "Mensual", activo: true },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-25T10:20:00-05:00"),
        id_campana: 4,
        nombre_campana: "Villa María Dona Vida",
        nombre_sede: "Sede Principal",
        estado: "Donó"
      },
      {
        fecha: ISODate("2026-10-20T08:30:00-05:00"),
        id_campana: 2,
        nombre_campana: "Sangre Solidaria Lima Norte",
        nombre_sede: "Sede Norte",
        estado: "Diferido"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-25"), hora_reserva: "10:00", estado_reserva: "Atendida", nombre_campana: "Villa María Dona Vida" },
      { fecha_reserva: ISODate("2026-10-20"), hora_reserva: "08:15", estado_reserva: "Atendida", nombre_campana: "Sangre Solidaria Lima Norte" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-25T09:45:00-05:00"),
      hemoglobina: 13.3,
      presion_arterial: "124/80",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-10-12T03:15:00-05:00")
  },
  {
    id_donante: 19,
    id_usuario: 35,
    nombres: "Julio César",
    apellidos: "Ortiz Benites",
    tipo_documento: "DNI",
    numero_documento: "43021587",
    fecha_nacimiento: ISODate("1980-04-04"),
    sexo: "M",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "998877665",
    estado_elegibilidad: "Definitivamente Diferido",
    total_donaciones: 0,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-10-19T11:40:00-05:00"),
        id_campana: 2,
        nombre_campana: "Sangre Solidaria Lima Norte",
        nombre_sede: "Sede Norte",
        estado: "Diferido"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-10-19"), hora_reserva: "11:30", estado_reserva: "Atendida", nombre_campana: "Sangre Solidaria Lima Norte" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-10-19T11:40:00-05:00"),
      hemoglobina: 15.9,
      presion_arterial: "130/85",
      resultado: "Diferido",
      motivo_diferimiento: "Antecedente de hepatitis B (diferimiento definitivo)"
    },
    fecha_registro: ISODate("2026-09-29T07:30:00-05:00")
  },
  {
    id_donante: 20,
    id_usuario: 36,
    nombres: "Andrea",
    apellidos: "Silva Contreras",
    tipo_documento: "DNI",
    numero_documento: "78523614",
    fecha_nacimiento: ISODate("2007-02-19"),
    sexo: "F",
    grupo_sanguineo: "O",
    factor_rh: "+",
    telefono: "987766554",
    estado_elegibilidad: "Elegible",
    preferencias_notificacion: { canal: "WhatsApp", frecuencia: "Solo campañas", activo: true },
    total_donaciones: 1,
    ultimas_participaciones: [
      {
        fecha: ISODate("2026-11-26T11:00:00-05:00"),
        id_campana: 4,
        nombre_campana: "Villa María Dona Vida",
        nombre_sede: "Sede Principal",
        estado: "Donó"
      }
    ],
    citas_recientes: [
      { fecha_reserva: ISODate("2026-11-26"), hora_reserva: "10:45", estado_reserva: "Atendida", nombre_campana: "Villa María Dona Vida" }
    ],
    ultimo_cuestionario: {
      fecha_evaluacion: ISODate("2026-11-26T10:25:00-05:00"),
      hemoglobina: 12.9,
      presion_arterial: "109/70",
      resultado: "Apto",
      motivo_diferimiento: null
    },
    fecha_registro: ISODate("2026-11-20T03:25:00-05:00")
  }
]);

// ---------------------------------------------------------------------------
// unidades_sangre: 20 documentos
// ---------------------------------------------------------------------------
db.unidades_sangre.insertMany([
  {
    id_unidad: 1,
    codigo_unidad: "UNI-2026-000001",
    id_donante: 3,
    id_campana: null,
    sede_colecta: { id_sede: 1, nombre_sede: "Sede Principal", distrito: "Lince" },
    fecha_extraccion: ISODate("2026-06-15T09:30:00-05:00"),
    volumen_ml: 450,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-06-16T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo A Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-16T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-16T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-16T10:15:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-16T10:40:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-16T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-16T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000001-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "A",
        factor_rh: "+",
        volumen_ml: 286,
        fecha_vencimiento: ISODate("2026-07-27"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000001-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "A",
        factor_rh: "+",
        volumen_ml: 200,
        fecha_vencimiento: ISODate("2027-06-15"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000001-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "A",
        factor_rh: "+",
        volumen_ml: 65,
        fecha_vencimiento: ISODate("2026-06-20"),
        estado: "Vencido",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 2,
    codigo_unidad: "UNI-2026-000002",
    id_donante: 4,
    id_campana: null,
    sede_colecta: { id_sede: 3, nombre_sede: "Sede Central", distrito: "Cercado de Lima" },
    fecha_extraccion: ISODate("2026-06-29T10:15:00-05:00"),
    volumen_ml: 460,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-06-30T09:00:00-05:00"),
        id_usuario_analista: 6,
        observaciones: "Grupo O Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-30T09:25:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-30T09:50:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-30T10:15:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-30T10:40:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-30T11:05:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-06-30T11:30:00-05:00"), id_usuario_analista: 6 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000002-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 274,
        fecha_vencimiento: ISODate("2026-08-10"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000002-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 232,
        fecha_vencimiento: ISODate("2027-06-29"),
        estado: "Disponible",
        ubicacion: "CG-03 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000002-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 57,
        fecha_vencimiento: ISODate("2026-07-04"),
        estado: "Vencido",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 3,
    codigo_unidad: "UNI-2026-000003",
    id_donante: 1,
    id_campana: null,
    sede_colecta: { id_sede: 1, nombre_sede: "Sede Principal", distrito: "Lince" },
    fecha_extraccion: ISODate("2026-08-10T09:15:00-05:00"),
    volumen_ml: 450,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-08-11T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo O Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-08-11T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-08-11T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-08-11T10:15:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-08-11T10:40:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-08-11T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-08-11T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000003-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 272,
        fecha_vencimiento: ISODate("2026-09-21"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000003-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 208,
        fecha_vencimiento: ISODate("2027-08-10"),
        estado: "Disponible",
        ubicacion: "CG-01 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000003-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 55,
        fecha_vencimiento: ISODate("2026-08-15"),
        estado: "Vencido",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 4,
    codigo_unidad: "UNI-2026-000004",
    id_donante: 2,
    id_campana: 1,
    sede_colecta: { id_sede: 2, nombre_sede: "Sede Jesús María", distrito: "Jesús María" },
    fecha_extraccion: ISODate("2026-10-05T09:20:00-05:00"),
    volumen_ml: 455,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-10-06T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo O Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T10:15:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T10:40:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000004-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 275,
        fecha_vencimiento: ISODate("2026-11-16"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000004-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 232,
        fecha_vencimiento: ISODate("2027-10-05"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000004-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 61,
        fecha_vencimiento: ISODate("2026-10-10"),
        estado: "Despachado",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 5,
    codigo_unidad: "UNI-2026-000005",
    id_donante: 3,
    id_campana: 1,
    sede_colecta: { id_sede: 2, nombre_sede: "Sede Jesús María", distrito: "Jesús María" },
    fecha_extraccion: ISODate("2026-10-05T10:40:00-05:00"),
    volumen_ml: 450,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-10-06T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo A Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T10:15:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T10:40:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-06T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000005-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "A",
        factor_rh: "+",
        volumen_ml: 299,
        fecha_vencimiento: ISODate("2026-11-16"),
        estado: "Vencido",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000005-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "A",
        factor_rh: "+",
        volumen_ml: 227,
        fecha_vencimiento: ISODate("2027-10-05"),
        estado: "Disponible",
        ubicacion: "CG-01 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000005-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "A",
        factor_rh: "+",
        volumen_ml: 52,
        fecha_vencimiento: ISODate("2026-10-10"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000005-CR",
        tipo_hemocomponente: "Crioprecipitado",
        grupo_sanguineo: "A",
        factor_rh: "+",
        volumen_ml: 16,
        fecha_vencimiento: ISODate("2027-10-05"),
        estado: "Disponible",
        ubicacion: "CG-02 / Bandeja 1 / Pos. 01"
      }
    ]
  },
  {
    id_unidad: 6,
    codigo_unidad: "UNI-2026-000006",
    id_donante: 4,
    id_campana: 1,
    sede_colecta: { id_sede: 2, nombre_sede: "Sede Jesús María", distrito: "Jesús María" },
    fecha_extraccion: ISODate("2026-10-06T08:50:00-05:00"),
    volumen_ml: 470,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-10-07T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo O Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-07T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-07T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-07T10:15:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-07T10:40:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-07T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-07T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000006-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 299,
        fecha_vencimiento: ISODate("2026-11-17"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000006-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 223,
        fecha_vencimiento: ISODate("2027-10-06"),
        estado: "Disponible",
        ubicacion: "CG-02 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000006-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 55,
        fecha_vencimiento: ISODate("2026-10-11"),
        estado: "Despachado",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 7,
    codigo_unidad: "UNI-2026-000007",
    id_donante: 5,
    id_campana: 1,
    sede_colecta: { id_sede: 2, nombre_sede: "Sede Jesús María", distrito: "Jesús María" },
    fecha_extraccion: ISODate("2026-10-07T11:10:00-05:00"),
    volumen_ml: 440,
    estado: "Descartada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-10-08T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo B Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-08T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-08T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-08T10:15:00-05:00"), id_usuario_analista: 3 },
      {
        tipo_prueba: "Sífilis",
        resultado: "Reactivo",
        fecha_resultado: ISODate("2026-10-08T10:40:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Resultado reactivo confirmado con segunda prueba; unidad y componentes descartados"
      },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-08T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-08T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000007-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "B",
        factor_rh: "+",
        volumen_ml: 295,
        fecha_vencimiento: ISODate("2026-11-18"),
        estado: "Descartado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000007-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "B",
        factor_rh: "+",
        volumen_ml: 220,
        fecha_vencimiento: ISODate("2027-10-07"),
        estado: "Descartado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000007-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "B",
        factor_rh: "+",
        volumen_ml: 64,
        fecha_vencimiento: ISODate("2026-10-12"),
        estado: "Descartado",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 8,
    codigo_unidad: "UNI-2026-000008",
    id_donante: 7,
    id_campana: 2,
    sede_colecta: { id_sede: 4, nombre_sede: "Sede Norte", distrito: "Comas" },
    fecha_extraccion: ISODate("2026-10-19T09:00:00-05:00"),
    volumen_ml: 450,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-10-20T09:00:00-05:00"),
        id_usuario_analista: 6,
        observaciones: "Grupo A Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T09:25:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T09:50:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T10:15:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T10:40:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T11:05:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T11:30:00-05:00"), id_usuario_analista: 6 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000008-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "A",
        factor_rh: "+",
        volumen_ml: 281,
        fecha_vencimiento: ISODate("2026-11-30"),
        estado: "Disponible",
        ubicacion: "RF-04 / Estante A / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000008-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "A",
        factor_rh: "+",
        volumen_ml: 227,
        fecha_vencimiento: ISODate("2027-10-19"),
        estado: "Disponible",
        ubicacion: "CG-03 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000008-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "A",
        factor_rh: "+",
        volumen_ml: 53,
        fecha_vencimiento: ISODate("2026-10-24"),
        estado: "Vencido",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 9,
    codigo_unidad: "UNI-2026-000009",
    id_donante: 8,
    id_campana: 2,
    sede_colecta: { id_sede: 4, nombre_sede: "Sede Norte", distrito: "Comas" },
    fecha_extraccion: ISODate("2026-10-19T10:30:00-05:00"),
    volumen_ml: 430,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-10-20T09:00:00-05:00"),
        id_usuario_analista: 6,
        observaciones: "Grupo O Rh(-) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T09:25:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T09:50:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T10:15:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T10:40:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T11:05:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-20T11:30:00-05:00"), id_usuario_analista: 6 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000009-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "-",
        volumen_ml: 300,
        fecha_vencimiento: ISODate("2026-11-30"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000009-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "-",
        volumen_ml: 210,
        fecha_vencimiento: ISODate("2027-10-19"),
        estado: "Disponible",
        ubicacion: "CG-03 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000009-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "-",
        volumen_ml: 61,
        fecha_vencimiento: ISODate("2026-10-24"),
        estado: "Vencido",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 10,
    codigo_unidad: "UNI-2026-000010",
    id_donante: 9,
    id_campana: 2,
    sede_colecta: { id_sede: 4, nombre_sede: "Sede Norte", distrito: "Comas" },
    fecha_extraccion: ISODate("2026-10-20T09:45:00-05:00"),
    volumen_ml: 460,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-10-21T09:00:00-05:00"),
        id_usuario_analista: 6,
        observaciones: "Grupo O Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-21T09:25:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-21T09:50:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-21T10:15:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-21T10:40:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-21T11:05:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-10-21T11:30:00-05:00"), id_usuario_analista: 6 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000010-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 284,
        fecha_vencimiento: ISODate("2026-12-01"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000010-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 208,
        fecha_vencimiento: ISODate("2027-10-20"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000010-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 58,
        fecha_vencimiento: ISODate("2026-10-25"),
        estado: "Despachado",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 11,
    codigo_unidad: "UNI-2026-000011",
    id_donante: 1,
    id_campana: 3,
    sede_colecta: { id_sede: 1, nombre_sede: "Sede Principal", distrito: "Lince" },
    fecha_extraccion: ISODate("2026-11-10T08:40:00-05:00"),
    volumen_ml: 450,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-11-11T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo O Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T10:15:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T10:40:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000011-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 271,
        fecha_vencimiento: ISODate("2026-12-22"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000011-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 213,
        fecha_vencimiento: ISODate("2027-11-10"),
        estado: "Disponible",
        ubicacion: "CG-01 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000011-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 52,
        fecha_vencimiento: ISODate("2026-11-15"),
        estado: "Vencido",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 12,
    codigo_unidad: "UNI-2026-000012",
    id_donante: 10,
    id_campana: 3,
    sede_colecta: { id_sede: 1, nombre_sede: "Sede Principal", distrito: "Lince" },
    fecha_extraccion: ISODate("2026-11-10T10:05:00-05:00"),
    volumen_ml: 420,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-11-11T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo AB Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T10:15:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T10:40:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-11T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000012-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "AB",
        factor_rh: "+",
        volumen_ml: 293,
        fecha_vencimiento: ISODate("2026-12-22"),
        estado: "Disponible",
        ubicacion: "RF-01 / Estante A / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000012-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "AB",
        factor_rh: "+",
        volumen_ml: 230,
        fecha_vencimiento: ISODate("2027-11-10"),
        estado: "Disponible",
        ubicacion: "CG-01 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000012-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "AB",
        factor_rh: "+",
        volumen_ml: 55,
        fecha_vencimiento: ISODate("2026-11-15"),
        estado: "Vencido",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 13,
    codigo_unidad: "UNI-2026-000013",
    id_donante: 11,
    id_campana: 3,
    sede_colecta: { id_sede: 1, nombre_sede: "Sede Principal", distrito: "Lince" },
    fecha_extraccion: ISODate("2026-11-11T09:25:00-05:00"),
    volumen_ml: 460,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-11-12T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo O Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-12T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-12T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-12T10:15:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-12T10:40:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-12T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-12T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000013-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 278,
        fecha_vencimiento: ISODate("2026-12-23"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000013-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 214,
        fecha_vencimiento: ISODate("2027-11-11"),
        estado: "Disponible",
        ubicacion: "CG-01 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000013-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 53,
        fecha_vencimiento: ISODate("2026-11-16"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000013-CR",
        tipo_hemocomponente: "Crioprecipitado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 20,
        fecha_vencimiento: ISODate("2027-11-11"),
        estado: "Disponible",
        ubicacion: "CG-01 / Bandeja 1 / Pos. 01"
      }
    ]
  },
  {
    id_unidad: 14,
    codigo_unidad: "UNI-2026-000014",
    id_donante: 13,
    id_campana: 3,
    sede_colecta: { id_sede: 1, nombre_sede: "Sede Principal", distrito: "Lince" },
    fecha_extraccion: ISODate("2026-11-12T08:55:00-05:00"),
    volumen_ml: 455,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-11-13T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo O Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T10:15:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T10:40:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000014-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 293,
        fecha_vencimiento: ISODate("2026-12-24"),
        estado: "Reservado",
        ubicacion: "RF-01 / Estante B / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000014-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 215,
        fecha_vencimiento: ISODate("2027-11-12"),
        estado: "Disponible",
        ubicacion: "CG-01 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000014-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 57,
        fecha_vencimiento: ISODate("2026-11-17"),
        estado: "Despachado",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 15,
    codigo_unidad: "UNI-2026-000015",
    id_donante: 14,
    id_campana: 3,
    sede_colecta: { id_sede: 1, nombre_sede: "Sede Principal", distrito: "Lince" },
    fecha_extraccion: ISODate("2026-11-12T11:30:00-05:00"),
    volumen_ml: 430,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-11-13T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo B Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T10:15:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T10:40:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-13T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000015-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "B",
        factor_rh: "+",
        volumen_ml: 285,
        fecha_vencimiento: ISODate("2026-12-24"),
        estado: "Despachado",
        ubicacion: null
      },
      {
        codigo_hemocomponente: "UNI-2026-000015-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "B",
        factor_rh: "+",
        volumen_ml: 203,
        fecha_vencimiento: ISODate("2027-11-12"),
        estado: "Disponible",
        ubicacion: "CG-01 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000015-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "B",
        factor_rh: "+",
        volumen_ml: 55,
        fecha_vencimiento: ISODate("2026-11-17"),
        estado: "Despachado",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 16,
    codigo_unidad: "UNI-2026-000016",
    id_donante: 15,
    id_campana: 3,
    sede_colecta: { id_sede: 1, nombre_sede: "Sede Principal", distrito: "Lince" },
    fecha_extraccion: ISODate("2026-11-13T09:10:00-05:00"),
    volumen_ml: 450,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-11-14T09:00:00-05:00"),
        id_usuario_analista: 3,
        observaciones: "Grupo O Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-14T09:25:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-14T09:50:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-14T10:15:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-14T10:40:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-14T11:05:00-05:00"), id_usuario_analista: 3 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-14T11:30:00-05:00"), id_usuario_analista: 3 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000016-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 291,
        fecha_vencimiento: ISODate("2026-12-25"),
        estado: "Reservado",
        ubicacion: "RF-01 / Estante B / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000016-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 216,
        fecha_vencimiento: ISODate("2027-11-13"),
        estado: "Disponible",
        ubicacion: "CG-01 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000016-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 53,
        fecha_vencimiento: ISODate("2026-11-18"),
        estado: "Vencido",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 17,
    codigo_unidad: "UNI-2026-000017",
    id_donante: 16,
    id_campana: null,
    sede_colecta: { id_sede: 3, nombre_sede: "Sede Central", distrito: "Cercado de Lima" },
    fecha_extraccion: ISODate("2026-11-16T10:00:00-05:00"),
    volumen_ml: 440,
    estado: "Procesada",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-11-17T09:00:00-05:00"),
        id_usuario_analista: 6,
        observaciones: "Grupo A Rh(-) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-17T09:25:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-17T09:50:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-17T10:15:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Sífilis", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-17T10:40:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "Chagas", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-17T11:05:00-05:00"), id_usuario_analista: 6 },
      { tipo_prueba: "HTLV", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-17T11:30:00-05:00"), id_usuario_analista: 6 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000017-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "A",
        factor_rh: "-",
        volumen_ml: 282,
        fecha_vencimiento: ISODate("2026-12-28"),
        estado: "Disponible",
        ubicacion: "RF-03 / Estante A / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000017-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "A",
        factor_rh: "-",
        volumen_ml: 202,
        fecha_vencimiento: ISODate("2027-11-16"),
        estado: "Disponible",
        ubicacion: "CG-03 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000017-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "A",
        factor_rh: "-",
        volumen_ml: 61,
        fecha_vencimiento: ISODate("2026-11-21"),
        estado: "Vencido",
        ubicacion: null
      }
    ]
  },
  {
    id_unidad: 18,
    codigo_unidad: "UNI-2026-000018",
    id_donante: 17,
    id_campana: 4,
    sede_colecta: { id_sede: 5, nombre_sede: "Sede Principal", distrito: "Villa María del Triunfo" },
    fecha_extraccion: ISODate("2026-11-24T09:15:00-05:00"),
    volumen_ml: 450,
    estado: "En Análisis",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-11-25T09:00:00-05:00"),
        id_usuario_analista: 8,
        observaciones: "Grupo O Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-25T09:25:00-05:00"), id_usuario_analista: 8 },
      { tipo_prueba: "Hepatitis B", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-25T09:50:00-05:00"), id_usuario_analista: 8 },
      { tipo_prueba: "Hepatitis C", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-25T10:15:00-05:00"), id_usuario_analista: 8 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000018-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 286,
        fecha_vencimiento: ISODate("2027-01-05"),
        estado: "En Evaluación",
        ubicacion: "RF-05 / Estante A / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000018-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 233,
        fecha_vencimiento: ISODate("2027-11-24"),
        estado: "En Evaluación",
        ubicacion: "CG-05 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000018-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 60,
        fecha_vencimiento: ISODate("2026-11-29"),
        estado: "En Evaluación",
        ubicacion: "AG-05 / Nivel 1 / Pos. 01"
      }
    ]
  },
  {
    id_unidad: 19,
    codigo_unidad: "UNI-2026-000019",
    id_donante: 18,
    id_campana: 4,
    sede_colecta: { id_sede: 5, nombre_sede: "Sede Principal", distrito: "Villa María del Triunfo" },
    fecha_extraccion: ISODate("2026-11-25T10:20:00-05:00"),
    volumen_ml: 440,
    estado: "En Análisis",
    pruebas_laboratorio: [
      {
        tipo_prueba: "Grupo/Rh",
        resultado: "No Reactivo",
        fecha_resultado: ISODate("2026-11-26T09:00:00-05:00"),
        id_usuario_analista: 8,
        observaciones: "Grupo O Rh(+) confirmado"
      },
      { tipo_prueba: "VIH", resultado: "No Reactivo", fecha_resultado: ISODate("2026-11-26T09:25:00-05:00"), id_usuario_analista: 8 }
    ],
    hemocomponentes: [
      {
        codigo_hemocomponente: "UNI-2026-000019-PG",
        tipo_hemocomponente: "Paquete Globular",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 280,
        fecha_vencimiento: ISODate("2027-01-06"),
        estado: "En Evaluación",
        ubicacion: "RF-05 / Estante A / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000019-PF",
        tipo_hemocomponente: "Plasma Fresco Congelado",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 230,
        fecha_vencimiento: ISODate("2027-11-25"),
        estado: "En Evaluación",
        ubicacion: "CG-05 / Bandeja 1 / Pos. 01"
      },
      {
        codigo_hemocomponente: "UNI-2026-000019-PQ",
        tipo_hemocomponente: "Plaquetas",
        grupo_sanguineo: "O",
        factor_rh: "+",
        volumen_ml: 52,
        fecha_vencimiento: ISODate("2026-11-30"),
        estado: "En Evaluación",
        ubicacion: "AG-05 / Nivel 1 / Pos. 01"
      }
    ]
  },
  {
    id_unidad: 20,
    codigo_unidad: "UNI-2026-000020",
    id_donante: 20,
    id_campana: 4,
    sede_colecta: { id_sede: 5, nombre_sede: "Sede Principal", distrito: "Villa María del Triunfo" },
    fecha_extraccion: ISODate("2026-11-26T11:00:00-05:00"),
    volumen_ml: 430,
    estado: "Extraída",
    pruebas_laboratorio: [],
    hemocomponentes: []
  }
]);

// ---------------------------------------------------------------------------
// Verificación de la carga
// ---------------------------------------------------------------------------
print("solicitudes:     " + db.solicitudes.countDocuments() + " documentos");
print("donantes:        " + db.donantes.countDocuments() + " documentos");
print("unidades_sangre: " + db.unidades_sangre.countDocuments() + " documentos");

// ---------------------------------------------------------------------------
// Prueba del validador: este documento debe ser RECHAZADO
// (grupo sanguíneo inválido, teléfono que no empieza en 9 y campo no permitido)
// ---------------------------------------------------------------------------
try {
  db.donantes.insertOne({
    id_donante: 99, id_usuario: 99, nombres: "Prueba", apellidos: "Validación",
    tipo_documento: "DNI", numero_documento: "12345678", fecha_nacimiento: ISODate("2000-01-01"),
    sexo: "M", grupo_sanguineo: "C", factor_rh: "+", telefono: "812345678",
    estado_elegibilidad: "Elegible", total_donaciones: 0, ultimas_participaciones: [],
    citas_recientes: [], fecha_registro: new Date(),
    historia_clinica: "No debe guardarse"
  });
  print("ERROR: el documento inválido fue aceptado");
} catch (e) {
  print("OK: el validador rechazó el documento inválido (" + e.codeName + ")");
}
