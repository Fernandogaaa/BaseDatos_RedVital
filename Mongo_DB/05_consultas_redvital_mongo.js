/* ==========================================================================
   RedVital - HomoRed
   4.4.2 Consultas para la base de datos no relacional (MongoDB)
   Curso: 1ASI0787 Base de Datos | Periodo 2026-20 | NRC 15622
   --------------------------------------------------------------------------
   * Ejecutar después de 03_creacion_redvital_mongo.js y
     04_carga_datos_redvital_mongo.js:
       mongosh 05_consultas_redvital_mongo.js
   * Total: 10 consultas (2 por cada uno de los 5 integrantes).
   ========================================================================== */

db = db.getSiblingDB("redvital");

// ----------------------------------------------------------------------------
// INTEGRANTE 1: Canales Rupay, Jose David
// ----------------------------------------------------------------------------

// Consulta 1: Solicitudes de nivel "Emergencia" que siguen pendientes de
// atención o despacho completo ("Registrada" o "Aceptada"), ordenadas por fecha.
db.solicitudes.find(
  {
    nivel_urgencia: "Emergencia",
    estado_solicitud: { $in: ["Registrada", "Aceptada"] }
  },
  {
    _id: 0,
    codigo_solicitud: 1,
    id_institucion_solicitante: 1,
    servicio_solicitante: 1,
    codigo_anonimizado_paciente: 1,
    fecha_solicitud: 1,
    estado_solicitud: 1,
    detalles_solicitud: 1
  }
).sort({ fecha_solicitud: 1 });

// Consulta 2: Total solicitado vs. atendido y unidades pendientes por tipo de
// hemocomponente y grupo sanguíneo en solicitudes no canceladas ni rechazadas.
db.solicitudes.aggregate([
  {
    $match: {
      estado_solicitud: { $nin: ["Rechazada", "Cancelada"] }
    }
  },
  { $unwind: "$detalles_solicitud" },
  {
    $group: {
      _id: {
        tipo_hemocomponente: "$detalles_solicitud.tipo_hemocomponente",
        grupo_sanguineo: "$detalles_solicitud.grupo_sanguineo",
        factor_rh: "$detalles_solicitud.factor_rh"
      },
      total_solicitado: { $sum: "$detalles_solicitud.cantidad_solicitada" },
      total_atendido: { $sum: "$detalles_solicitud.cantidad_atendida" }
    }
  },
  {
    $project: {
      _id: 0,
      tipo_hemocomponente: "$_id.tipo_hemocomponente",
      tipo_sangre: { $concat: ["$_id.grupo_sanguineo", "$_id.factor_rh"] },
      total_solicitado: 1,
      total_atendido: 1,
      unidades_pendientes: { $subtract: ["$total_solicitado", "$total_atendido"] }
    }
  },
  { $sort: { unidades_pendientes: -1 } }
]);

// ----------------------------------------------------------------------------
// INTEGRANTE 2: Herrera Ambrosio, Lenin Mark
// ----------------------------------------------------------------------------

// Consulta 3: Donantes "Elegibles" con grupo "O-" y notificaciones activas
// por WhatsApp para convocatorias rápidas.
db.donantes.find(
  {
    grupo_sanguineo: "O",
    factor_rh: "-",
    estado_elegibilidad: "Elegible",
    "preferencias_notificacion.activo": true,
    "preferencias_notificacion.canal": "WhatsApp"
  },
  {
    _id: 0,
    nombres: 1,
    apellidos: 1,
    telefono: 1,
    total_donaciones: 1,
    "preferencias_notificacion.frecuencia": 1
  }
).sort({ total_donaciones: -1 });

// Consulta 4: Conteo de donantes y promedio de donaciones por grupo sanguíneo,
// factor Rh y estado de elegibilidad.
db.donantes.aggregate([
  {
    $group: {
      _id: {
        grupo_sanguineo: "$grupo_sanguineo",
        factor_rh: "$factor_rh",
        estado_elegibilidad: "$estado_elegibilidad"
      },
      cantidad_donantes: { $sum: 1 },
      promedio_donaciones: { $avg: "$total_donaciones" }
    }
  },
  {
    $project: {
      _id: 0,
      tipo_sangre: { $concat: ["$_id.grupo_sanguineo", "$_id.factor_rh"] },
      estado_elegibilidad: "$_id.estado_elegibilidad",
      cantidad_donantes: 1,
      promedio_donaciones: { $round: ["$promedio_donaciones", 2] }
    }
  },
  { $sort: { tipo_sangre: 1, estado_elegibilidad: 1 } }
]);

// ----------------------------------------------------------------------------
// INTEGRANTE 3: Muñoz Zenizario, Yobi Eibi
// ----------------------------------------------------------------------------

// Consulta 5: Unidades de sangre con al menos una prueba "Reactivo" que aún
// no figuren como "Descartada" para bloqueo y bioseguridad.
db.unidades_sangre.find(
  {
    estado: { $ne: "Descartada" },
    pruebas_laboratorio: {
      $elemMatch: { resultado: "Reactivo" }
    }
  },
  {
    _id: 0,
    codigo_unidad: 1,
    id_donante: 1,
    "sede_colecta.nombre_sede": 1,
    "sede_colecta.distrito": 1,
    fecha_extraccion: 1,
    estado: 1,
    "pruebas_laboratorio.$": 1
  }
);

// Consulta 6: Volumen total recolectado (en litros) y número de unidades por
// sede y distrito usando la referencia extendida sede_colecta.
db.unidades_sangre.aggregate([
  {
    $match: {
      estado: { $in: ["Extraída", "En Análisis", "Procesada"] }
    }
  },
  {
    $group: {
      _id: {
        id_sede: "$sede_colecta.id_sede",
        nombre_sede: "$sede_colecta.nombre_sede",
        distrito: "$sede_colecta.distrito"
      },
      total_unidades: { $sum: 1 },
      volumen_total_ml: { $sum: "$volumen_ml" }
    }
  },
  {
    $project: {
      _id: 0,
      id_sede: "$_id.id_sede",
      nombre_sede: "$_id.nombre_sede",
      distrito: "$_id.distrito",
      total_unidades: 1,
      volumen_total_litros: { $round: [{ $divide: ["$volumen_total_ml", 1000] }, 2] }
    }
  },
  { $sort: { volumen_total_litros: -1 } }
]);

// ----------------------------------------------------------------------------
// INTEGRANTE 4: Ruiz Huaman, Joel David
// ----------------------------------------------------------------------------

// Consulta 7: Donantes que participaron en una campaña (id_campana distinto de
// null) y concretaron la donación ("Donó") en sus participaciones recientes.
db.donantes.find(
  {
    ultimas_participaciones: {
      $elemMatch: {
        id_campana: { $ne: null },
        estado: "Donó"
      }
    }
  },
  {
    _id: 0,
    numero_documento: 1,
    nombres: 1,
    apellidos: 1,
    grupo_sanguineo: 1,
    factor_rh: 1,
    ultimas_participaciones: 1
  }
);

// Consulta 8: Conteo de participaciones recientes por sede y estado ("Donó",
// "Diferido", "Cita cancelada") a partir del subconjunto del donante.
db.donantes.aggregate([
  { $unwind: "$ultimas_participaciones" },
  {
    $group: {
      _id: {
        nombre_sede: "$ultimas_participaciones.nombre_sede",
        estado_participacion: "$ultimas_participaciones.estado"
      },
      total_registros: { $sum: 1 }
    }
  },
  {
    $project: {
      _id: 0,
      nombre_sede: "$_id.nombre_sede",
      estado_participacion: "$_id.estado_participacion",
      total_registros: 1
    }
  },
  { $sort: { nombre_sede: 1, total_registros: -1 } }
]);

// ----------------------------------------------------------------------------
// INTEGRANTE 5: Cardenas Blanco, Luis Fernando
// ----------------------------------------------------------------------------

// Consulta 9: Unidades "En Análisis" que aún no completan las 7 pruebas de
// laboratorio registradas.
db.unidades_sangre.find(
  {
    estado: "En Análisis",
    $expr: { $lt: [{ $size: "$pruebas_laboratorio" }, 7] }
  },
  {
    _id: 0,
    codigo_unidad: 1,
    "sede_colecta.nombre_sede": 1,
    fecha_extraccion: 1,
    pruebas_registradas: { $size: "$pruebas_laboratorio" },
    "pruebas_laboratorio.tipo_prueba": 1
  }
).sort({ fecha_extraccion: 1 });

// Consulta 10: Hemocomponentes incrustados en estado "Disponible" por tipo,
// grupo sanguíneo y factor Rh, listando su código y ubicación física.
db.unidades_sangre.aggregate([
  { $unwind: "$hemocomponentes" },
  {
    $match: {
      "hemocomponentes.estado": "Disponible"
    }
  },
  {
    $group: {
      _id: {
        tipo_hemocomponente: "$hemocomponentes.tipo_hemocomponente",
        grupo_sanguineo: "$hemocomponentes.grupo_sanguineo",
        factor_rh: "$hemocomponentes.factor_rh"
      },
      unidades_disponibles: { $sum: 1 },
      codigos_y_ubicaciones: {
        $push: {
          codigo: "$hemocomponentes.codigo_hemocomponente",
          ubicacion: "$hemocomponentes.ubicacion",
          vencimiento: "$hemocomponentes.fecha_vencimiento"
        }
      }
    }
  },
  {
    $project: {
      _id: 0,
      tipo_hemocomponente: "$_id.tipo_hemocomponente",
      tipo_sangre: { $concat: ["$_id.grupo_sanguineo", "$_id.factor_rh"] },
      unidades_disponibles: 1,
      codigos_y_ubicaciones: 1
    }
  },
  { $sort: { unidades_disponibles: -1 } }
]);
