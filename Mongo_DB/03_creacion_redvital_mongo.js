/* ==========================================================================
   RedVital - HomoRed
   4.3.2 Script de creación de la base de datos no relacional (MongoDB)
   Curso: 1ASI0787 Base de Datos | Periodo 2026-20 | NRC 15622
   --------------------------------------------------------------------------
   * Ejecutar en mongosh:  mongosh 03_creacion_redvital_mongo.js
     o pegar el contenido en la pestaña "Mongosh" de MongoDB Compass.
   * Crea la base redvital con 3 colecciones validadas con $jsonSchema
     (validationLevel "strict" y validationAction "error") y sus índices.
   ========================================================================== */

db = db.getSiblingDB("redvital");

// Elimina las colecciones si ya existen (permite volver a ejecutar el script)
["solicitudes", "donantes", "unidades_sangre"].forEach(function (c) {
  if (db.getCollectionNames().includes(c)) {
    db.getCollection(c).drop();
  }
});

// ---------------------------------------------------------------------------
// Colección solicitudes (patrón de documentos incrustados: detalles_solicitud)
// ---------------------------------------------------------------------------
db.createCollection("solicitudes", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Validación de la colección solicitudes",
      required: [
        "codigo_solicitud",
        "id_institucion_solicitante",
        "id_institucion_proveedora",
        "id_usuario_solicitante",
        "servicio_solicitante",
        "nivel_urgencia",
        "codigo_anonimizado_paciente",
        "fecha_solicitud",
        "estado_solicitud",
        "detalles_solicitud"
      ],
      additionalProperties: false,
      properties: {
        _id: { bsonType: "objectId" },
        codigo_solicitud: { bsonType: "string", pattern: "^SOL-[0-9]{6}$", description: "Código legible de seguimiento. Formato: SOL-000001" },
        id_institucion_solicitante: { bsonType: "int", minimum: 1, description: "Hospital o clínica que solicita" },
        id_institucion_proveedora: { bsonType: "int", minimum: 1, description: "Banco de sangre al que se le solicita" },
        id_usuario_solicitante: { bsonType: "int", minimum: 1, description: "Personal que registra el pedido" },
        servicio_solicitante: { bsonType: "string", minLength: 3, maxLength: 60, description: "Área del hospital (Emergencia, UCI, Centro Quirúrgico, etc.)" },
        nivel_urgencia: { enum: ["Programada", "Urgente", "Emergencia"], description: "Prioridad de atención" },
        codigo_anonimizado_paciente: { bsonType: "string", pattern: "^PAC-[A-Z0-9]{8}$", description: "Código anonimizado; no se guardan datos clínicos del paciente" },
        fecha_solicitud: { bsonType: "date", description: "Fecha y hora de creación de la solicitud" },
        estado_solicitud: {
          enum: [
            "Registrada",
            "Aceptada",
            "Rechazada",
            "Atendida Parcialmente",
            "Completada",
            "Cancelada"
          ],
          description: "Estado actual de la solicitud"
        },
        detalles_solicitud: {
          bsonType: "array",
          minItems: 1,
          maxItems: 10,
          description: "Hemocomponentes solicitados (documentos incrustados)",
          items: {
            bsonType: "object",
            required: [
              "tipo_hemocomponente",
              "grupo_sanguineo",
              "factor_rh",
              "cantidad_solicitada",
              "cantidad_atendida"
            ],
            additionalProperties: false,
            properties: {
              tipo_hemocomponente: { enum: ["Paquete Globular", "Plasma Fresco Congelado", "Plaquetas", "Crioprecipitado"] },
              grupo_sanguineo: { enum: ["A", "B", "AB", "O"] },
              factor_rh: { enum: ["+", "-"] },
              cantidad_solicitada: { bsonType: "int", minimum: 1, maximum: 20 },
              cantidad_atendida: { bsonType: "int", minimum: 0, maximum: 20 }
            }
          }
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

// ---------------------------------------------------------------------------
// Colección donantes (patrón de subconjunto: últimas participaciones, citas recientes y último cuestionario)
// ---------------------------------------------------------------------------
db.createCollection("donantes", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Validación de la colección donantes",
      required: [
        "id_donante",
        "id_usuario",
        "nombres",
        "apellidos",
        "tipo_documento",
        "numero_documento",
        "fecha_nacimiento",
        "sexo",
        "grupo_sanguineo",
        "factor_rh",
        "telefono",
        "estado_elegibilidad",
        "total_donaciones",
        "ultimas_participaciones",
        "citas_recientes",
        "fecha_registro"
      ],
      additionalProperties: false,
      properties: {
        _id: { bsonType: "objectId" },
        id_donante: { bsonType: "int", minimum: 1, description: "Mismo id que en la tabla Donante de SQL Server" },
        id_usuario: { bsonType: "int", minimum: 1, description: "Cuenta de usuario asociada" },
        nombres: { bsonType: "string", minLength: 2, maxLength: 60 },
        apellidos: { bsonType: "string", minLength: 2, maxLength: 60 },
        tipo_documento: { enum: ["DNI", "CE", "Pasaporte"] },
        numero_documento: { bsonType: "string", pattern: "^[A-Z0-9]{8,12}$", description: "8 a 12 caracteres alfanuméricos (DNI: 8 dígitos)" },
        fecha_nacimiento: { bsonType: "date" },
        sexo: { enum: ["M", "F"] },
        grupo_sanguineo: { enum: ["A", "B", "AB", "O"] },
        factor_rh: { enum: ["+", "-"] },
        telefono: { bsonType: "string", pattern: "^9[0-9]{8}$", description: "Celular peruano de 9 dígitos que empieza en 9" },
        estado_elegibilidad: { enum: ["Elegible", "Temporalmente Diferido", "Definitivamente Diferido"] },
        preferencias_notificacion: {
          bsonType: "object",
          description: "Canal y frecuencia de recordatorios elegidos por el donante",
          required: ["canal", "frecuencia", "activo"],
          additionalProperties: false,
          properties: {
            canal: { enum: ["WhatsApp", "SMS", "Correo"] },
            frecuencia: { enum: ["Semanal", "Mensual", "Solo campañas"] },
            activo: { bsonType: "bool" }
          }
        },
        total_donaciones: { bsonType: "int", minimum: 0, description: "Contador del historial completo de donaciones" },
        ultimas_participaciones: {
          bsonType: "array",
          maxItems: 5,
          description: "Subconjunto: solo las 5 participaciones más recientes (sin resultados médicos)",
          items: {
            bsonType: "object",
            required: ["fecha", "nombre_sede", "estado"],
            additionalProperties: false,
            properties: {
              fecha: { bsonType: "date" },
              id_campana: { bsonType: ["int", "null"] },
              nombre_campana: { bsonType: ["string", "null"] },
              nombre_sede: { bsonType: "string", minLength: 3 },
              estado: { enum: ["Donó", "Diferido", "Cita cancelada"] }
            }
          }
        },
        citas_recientes: {
          bsonType: "array",
          maxItems: 3,
          description: "Subconjunto: solo las 3 reservas de cita más recientes",
          items: {
            bsonType: "object",
            required: ["fecha_reserva", "hora_reserva", "estado_reserva", "nombre_campana"],
            additionalProperties: false,
            properties: {
              fecha_reserva: { bsonType: "date" },
              hora_reserva: { bsonType: "string", pattern: "^([01][0-9]|2[0-3]):[0-5][0-9]$" },
              estado_reserva: { enum: ["Pendiente", "Confirmada", "Atendida", "Cancelada"] },
              nombre_campana: { bsonType: "string", minLength: 3 }
            }
          }
        },
        ultimo_cuestionario: {
          bsonType: "object",
          description: "Copia del último cuestionario de aptitud para consulta rápida",
          required: ["fecha_evaluacion", "hemoglobina", "presion_arterial", "resultado"],
          additionalProperties: false,
          properties: {
            fecha_evaluacion: { bsonType: "date" },
            hemoglobina: { bsonType: "number", minimum: 5, maximum: 25 },
            presion_arterial: { bsonType: "string", pattern: "^[0-9]{2,3}/[0-9]{2,3}$" },
            resultado: { enum: ["Apto", "Diferido"] },
            motivo_diferimiento: { bsonType: ["string", "null"], maxLength: 200 }
          }
        },
        fecha_registro: { bsonType: "date" }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

// ---------------------------------------------------------------------------
// Colección unidades_sangre (referencia extendida: sede_colecta; incrustados: pruebas y hemocomponentes)
// ---------------------------------------------------------------------------
db.createCollection("unidades_sangre", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      title: "Validación de la colección unidades_sangre",
      required: [
        "id_unidad",
        "codigo_unidad",
        "id_donante",
        "sede_colecta",
        "fecha_extraccion",
        "volumen_ml",
        "estado",
        "pruebas_laboratorio",
        "hemocomponentes"
      ],
      additionalProperties: false,
      properties: {
        _id: { bsonType: "objectId" },
        id_unidad: { bsonType: "int", minimum: 1, description: "Mismo id que en la tabla UnidadSangre de SQL Server" },
        codigo_unidad: { bsonType: "string", pattern: "^UNI-[0-9]{4}-[0-9]{6}$", description: "Código único impreso en la bolsa. Formato: UNI-2026-000001" },
        id_donante: { bsonType: "int", minimum: 1 },
        id_campana: { bsonType: ["int", "null"], description: "Campaña de origen; null si se donó fuera de campaña" },
        sede_colecta: {
          bsonType: "object",
          description: "Referencia extendida: copia de los datos estables de la sede",
          required: ["id_sede", "nombre_sede", "distrito"],
          additionalProperties: false,
          properties: {
            id_sede: { bsonType: "int", minimum: 1 },
            nombre_sede: { bsonType: "string", minLength: 3, maxLength: 80 },
            distrito: { bsonType: "string", minLength: 3, maxLength: 60 }
          }
        },
        fecha_extraccion: { bsonType: "date" },
        volumen_ml: { bsonType: "int", minimum: 300, maximum: 500, description: "Volumen recolectado en mililitros" },
        estado: { enum: ["Extraída", "En Análisis", "Procesada", "Descartada"] },
        pruebas_laboratorio: {
          bsonType: "array",
          maxItems: 7,
          description: "Resultados de tamizaje de la unidad (documentos incrustados)",
          items: {
            bsonType: "object",
            required: ["tipo_prueba", "resultado", "fecha_resultado", "id_usuario_analista"],
            additionalProperties: false,
            properties: {
              tipo_prueba: { enum: ["VIH", "Hepatitis B", "Hepatitis C", "Sífilis", "Chagas", "HTLV", "Grupo/Rh"] },
              resultado: { enum: ["No Reactivo", "Reactivo"] },
              fecha_resultado: { bsonType: "date" },
              id_usuario_analista: { bsonType: "int", minimum: 1 },
              observaciones: { bsonType: "string", maxLength: 300 }
            }
          }
        },
        hemocomponentes: {
          bsonType: "array",
          maxItems: 4,
          description: "Productos derivados de la unidad, uno por tipo (documentos incrustados)",
          items: {
            bsonType: "object",
            required: [
              "codigo_hemocomponente",
              "tipo_hemocomponente",
              "grupo_sanguineo",
              "factor_rh",
              "volumen_ml",
              "fecha_vencimiento",
              "estado",
              "ubicacion"
            ],
            additionalProperties: false,
            properties: {
              codigo_hemocomponente: { bsonType: "string", pattern: "^UNI-[0-9]{4}-[0-9]{6}-(PG|PF|PQ|CR)$" },
              tipo_hemocomponente: { enum: ["Paquete Globular", "Plasma Fresco Congelado", "Plaquetas", "Crioprecipitado"] },
              grupo_sanguineo: { enum: ["A", "B", "AB", "O"] },
              factor_rh: { enum: ["+", "-"] },
              volumen_ml: { bsonType: "int", minimum: 10, maximum: 400 },
              fecha_vencimiento: { bsonType: "date" },
              estado: { enum: ["En Evaluación", "Disponible", "Reservado", "Despachado", "Vencido", "Descartado"] },
              ubicacion: { bsonType: ["string", "null"], description: "Equipo / compartimiento / posición; null si ya salió del almacén" }
            }
          }
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

// ---------------------------------------------------------------------------
// Índices
// ---------------------------------------------------------------------------
// solicitudes: búsqueda por código y bandeja de pendientes por urgencia
db.solicitudes.createIndex({ codigo_solicitud: 1 }, { unique: true, name: "ux_codigo_solicitud" });
db.solicitudes.createIndex({ estado_solicitud: 1, nivel_urgencia: 1, fecha_solicitud: -1 }, { name: "ix_estado_urgencia" });

// donantes: un documento por persona y búsqueda por grupo sanguíneo para convocatorias
db.donantes.createIndex({ id_donante: 1 }, { unique: true, name: "ux_id_donante" });
db.donantes.createIndex({ tipo_documento: 1, numero_documento: 1 }, { unique: true, name: "ux_documento" });
db.donantes.createIndex({ grupo_sanguineo: 1, factor_rh: 1, estado_elegibilidad: 1 }, { name: "ix_grupo_elegibilidad" });

// unidades_sangre: código de barras único e inventario por estado y tipo de hemocomponente
db.unidades_sangre.createIndex({ codigo_unidad: 1 }, { unique: true, name: "ux_codigo_unidad" });
db.unidades_sangre.createIndex({ "hemocomponentes.codigo_hemocomponente": 1 }, { unique: true, name: "ux_codigo_hemocomponente" });
db.unidades_sangre.createIndex({ "hemocomponentes.estado": 1, "hemocomponentes.tipo_hemocomponente": 1 }, { name: "ix_inventario" });
db.unidades_sangre.createIndex({ id_donante: 1, fecha_extraccion: -1 }, { name: "ix_donante_fecha" });

// ---------------------------------------------------------------------------
// Verificación
// ---------------------------------------------------------------------------
print("Colecciones creadas en la base " + db.getName() + ":");
db.getCollectionInfos({}, { nameOnly: false }).forEach(function (c) {
  print("  - " + c.name + " | validationLevel: " + c.options.validationLevel + " | validationAction: " + c.options.validationAction);
});
