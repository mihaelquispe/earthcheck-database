use Eartcheck

// Lopez Diaz, Gael Dario | Consulta 1. Evaluaciones con puntaje de riesgo alto
db.Evaluacion_Riesgo.find(
  { puntaje_riesgo: { $gte: 50 } },
  { _id: 0, id_evaluacion: 1, id_vivienda: 1,
    puntaje_riesgo: 1, nivel_riesgo: 1, fecha_evaluacion: 1 }
).sort({ puntaje_riesgo: -1 })

// Lopez Diaz, Gael Dario | Consulta 2. Defectos agrupados por severidad
db.Defecto.aggregate([
  { $group: { _id: "$severidad",
              total: { $sum: 1 },
              viviendas: { $addToSet: "$id_vivienda" } } },
  { $sort: { total: -1 } }
])

// Quispe Flores, Mihael Rosmel | Consulta 3. Viviendas con su evaluación de riesgo ($lookup)
db.Vivienda.aggregate([
  { $lookup: { from: "Evaluacion_Riesgo",
               localField: "id_vivienda",
               foreignField: "id_vivienda",
               as: "evaluacion" } },
  { $unwind: "$evaluacion" },
  { $project: { _id: 0, id_vivienda: 1, direccion: 1, tipo_inmueble: 1,
                puntaje: "$evaluacion.puntaje_riesgo",
                nivel: "$evaluacion.nivel_riesgo" } }
])

// Quispe Flores, Mihael Rosmel | Consulta 4. Recomendaciones pendientes con su título
db.Evaluacion_Recomendacion.aggregate([
  { $match: { estado: "Pendiente" } },
  { $lookup: { from: "Catalogo_Recomendacion",
               localField: "id_cat_recomendacion",
               foreignField: "id_cat_recomendacion",
               as: "recomendacion" } },
  { $unwind: "$recomendacion" },
  { $project: { _id: 0, id_evaluacion: 1, estado: 1,
                titulo: "$recomendacion.titulo",
                prioridad: "$recomendacion.prioridad" } }
])

// Valdivia Barrantes, Maria Luisa | Consulta 5. Viviendas con más de 20 años de antigüedad
db.Caracteristica_Vivienda.find(
  { antiguedad_anios: { $gt: 20 } },
  { _id: 0, id_vivienda: 1, material_construccion: 1,
    antiguedad_anios: 1, numero_pisos: 1 }
).sort({ antiguedad_anios: -1 })

// Valdivia Barrantes, Maria Luisa | Consulta 6. Plan de emergencia por evaluación
db.Evaluacion_Riesgo.aggregate([
  { $lookup: { from: "Medida_Prevencion", localField: "id_evaluacion",
               foreignField: "id_evaluacion", as: "medidas" } },
  { $lookup: { from: "Zona_Segura", localField: "id_evaluacion",
               foreignField: "id_evaluacion", as: "zonas_seguras" } },
  { $project: { _id: 0, id_evaluacion: 1, nivel_riesgo: 1,
                "medidas.etapa": 1, "medidas.titulo": 1,
                "zonas_seguras.nombre_zona": 1 } }
])