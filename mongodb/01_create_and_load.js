// Earthcheck: base de datos no relacional (MongoDB)
// Crea las 17 colecciones con validación $jsonSchema, carga los mismos datos de prueba
// que la versión en SQL Server y crea los índices. Ejecutar en mongosh.

use Earthcheck;

// 1) Colecciones con validación $jsonSchema
db.createCollection("Tipo_Estructura", { validator: { $jsonSchema: {bsonType: "object", required: ["id_tipo_estructura", "nombre", "descripcion"], properties: {id_tipo_estructura: {bsonType: "number", minimum: 1}, nombre: {bsonType: "string"}, descripcion: {bsonType: "string"}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Tipo_Suelo", { validator: { $jsonSchema: {bsonType: "object", required: ["id_tipo_suelo", "nombre", "descripcion"], properties: {id_tipo_suelo: {bsonType: "number", minimum: 1}, nombre: {bsonType: "string"}, descripcion: {bsonType: "string"}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Tipo_Defecto", { validator: { $jsonSchema: {bsonType: "object", required: ["id_tipo_defecto", "nombre", "descripcion"], properties: {id_tipo_defecto: {bsonType: "number", minimum: 1}, nombre: {bsonType: "string"}, descripcion: {bsonType: "string"}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Tipo_Usuario", { validator: { $jsonSchema: {bsonType: "object", required: ["id_tipousuario", "nombre_rol", "descripcion"], properties: {id_tipousuario: {bsonType: "number", minimum: 1}, nombre_rol: {enum: ["Propietario", "Inquilino", "Administrador"]}, descripcion: {bsonType: "string"}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Ubigeo", { validator: { $jsonSchema: {bsonType: "object", required: ["id_ubigeo", "departamento", "provincia", "distrito"], properties: {id_ubigeo: {bsonType: "number", minimum: 1}, departamento: {bsonType: "string"}, provincia: {bsonType: "string"}, distrito: {bsonType: "string"}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Catalogo_Recomendacion", { validator: { $jsonSchema: {bsonType: "object", required: ["id_cat_recomendacion", "titulo", "descripcion", "prioridad"], properties: {id_cat_recomendacion: {bsonType: "number", minimum: 1}, titulo: {bsonType: "string"}, descripcion: {bsonType: "string"}, prioridad: {enum: ["Alta", "Media", "Baja"]}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Usuario", { validator: { $jsonSchema: {bsonType: "object", required: ["id_usuario", "nombres", "apellidos", "correo", "contrasena", "fecha_registro", "estado", "id_tipousuario"], properties: {id_usuario: {bsonType: "number", minimum: 1}, nombres: {bsonType: "string"}, apellidos: {bsonType: "string"}, correo: {bsonType: "string", pattern: "^[^@\\s]+@[^@\\s]+$"}, contrasena: {bsonType: "string"}, fecha_registro: {bsonType: "date"}, estado: {enum: ["Activo", "Inactivo"]}, id_tipousuario: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Ubicacion", { validator: { $jsonSchema: {bsonType: "object", required: ["id_ubicacion", "latitud", "longitud", "id_ubigeo", "id_tipo_suelo"], properties: {id_ubicacion: {bsonType: "number", minimum: 1}, latitud: {bsonType: "number", minimum: -90, maximum: 90}, longitud: {bsonType: "number", minimum: -180, maximum: 180}, id_ubigeo: {bsonType: "number", minimum: 1}, id_tipo_suelo: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Vivienda", { validator: { $jsonSchema: {bsonType: "object", required: ["id_vivienda", "tipo_inmueble", "direccion", "fecha_registro", "estado", "id_usuario", "id_ubicacion"], properties: {id_vivienda: {bsonType: "number", minimum: 1}, tipo_inmueble: {enum: ["Casa", "Departamento"]}, direccion: {bsonType: "string"}, fecha_registro: {bsonType: "date"}, estado: {enum: ["Activa", "Inactiva"]}, id_usuario: {bsonType: "number", minimum: 1}, id_ubicacion: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Caracteristica_Vivienda", { validator: { $jsonSchema: {bsonType: "object", required: ["id_caracteristica", "material_construccion", "antiguedad_anios", "numero_pisos", "fecha_registro", "id_vivienda", "id_tipo_estructura"], properties: {id_caracteristica: {bsonType: "number", minimum: 1}, material_construccion: {bsonType: "string"}, antiguedad_anios: {bsonType: "number", minimum: 0, maximum: 300}, numero_pisos: {bsonType: "number", minimum: 1, maximum: 50}, fecha_registro: {bsonType: "date"}, id_vivienda: {bsonType: "number", minimum: 1}, id_tipo_estructura: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Evaluacion_Riesgo", { validator: { $jsonSchema: {bsonType: "object", required: ["id_evaluacion", "puntaje_riesgo", "nivel_riesgo", "puntaje_estructura", "puntaje_suelo", "puntaje_defectos", "puntaje_material", "puntaje_antiguedad", "puntaje_configuracion", "fecha_evaluacion", "observaciones", "id_vivienda"], properties: {id_evaluacion: {bsonType: "number", minimum: 1}, puntaje_riesgo: {bsonType: "number", minimum: 0, maximum: 100}, nivel_riesgo: {enum: ["Bajo", "Moderado", "Alto", "Muy alto"]}, puntaje_estructura: {bsonType: "number", minimum: 0, maximum: 100}, puntaje_suelo: {bsonType: "number", minimum: 0, maximum: 100}, puntaje_defectos: {bsonType: "number", minimum: 0, maximum: 100}, puntaje_material: {bsonType: "number", minimum: 0, maximum: 100}, puntaje_antiguedad: {bsonType: "number", minimum: 0, maximum: 100}, puntaje_configuracion: {bsonType: "number", minimum: 0, maximum: 100}, fecha_evaluacion: {bsonType: "date"}, observaciones: {bsonType: "string"}, id_vivienda: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Defecto", { validator: { $jsonSchema: {bsonType: "object", required: ["id_defecto", "descripcion", "severidad", "ubicacion_defecto", "fecha_reporte", "id_vivienda", "id_tipo_defecto"], properties: {id_defecto: {bsonType: "number", minimum: 1}, descripcion: {bsonType: "string"}, severidad: {enum: ["Leve", "Moderada", "Grave"]}, ubicacion_defecto: {bsonType: "string"}, fecha_reporte: {bsonType: "date"}, id_vivienda: {bsonType: "number", minimum: 1}, id_tipo_defecto: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Reporte_Danio", { validator: { $jsonSchema: {bsonType: "object", required: ["id_reporte_danio", "tipo_danio", "descripcion", "severidad", "fecha_reporte", "evidencia_url", "id_vivienda", "id_evaluacion"], properties: {id_reporte_danio: {bsonType: "number", minimum: 1}, tipo_danio: {bsonType: "string"}, descripcion: {bsonType: "string"}, severidad: {enum: ["Leve", "Moderada", "Grave"]}, fecha_reporte: {bsonType: "date"}, evidencia_url: {bsonType: "string", pattern: "^https?://"}, id_vivienda: {bsonType: "number", minimum: 1}, id_evaluacion: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Evaluacion_Recomendacion", { validator: { $jsonSchema: {bsonType: "object", required: ["id_evaluacion_rec", "estado", "id_evaluacion", "id_cat_recomendacion"], properties: {id_evaluacion_rec: {bsonType: "number", minimum: 1}, estado: {enum: ["Pendiente", "Aplicado"]}, id_evaluacion: {bsonType: "number", minimum: 1}, id_cat_recomendacion: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Medida_Prevencion", { validator: { $jsonSchema: {bsonType: "object", required: ["id_medida", "etapa", "titulo", "descripcion", "prioridad", "id_evaluacion"], properties: {id_medida: {bsonType: "number", minimum: 1}, etapa: {enum: ["Antes", "Durante", "Después"]}, titulo: {bsonType: "string"}, descripcion: {bsonType: "string"}, prioridad: {enum: ["Alta", "Media", "Baja"]}, id_evaluacion: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Ruta_Evacuacion", { validator: { $jsonSchema: {bsonType: "object", required: ["id_ruta", "punto_inicio", "punto_final", "descripcion", "prioridad", "id_evaluacion"], properties: {id_ruta: {bsonType: "number", minimum: 1}, punto_inicio: {bsonType: "string"}, punto_final: {bsonType: "string"}, descripcion: {bsonType: "string"}, prioridad: {enum: ["Principal", "Alterna"]}, id_evaluacion: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Zona_Segura", { validator: { $jsonSchema: {bsonType: "object", required: ["id_zona_segura", "nombre_zona", "descripcion", "nivel_seguridad", "id_evaluacion"], properties: {id_zona_segura: {bsonType: "number", minimum: 1}, nombre_zona: {bsonType: "string"}, descripcion: {bsonType: "string"}, nivel_seguridad: {enum: ["Alto", "Medio", "Bajo"]}, id_evaluacion: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });

// 2) Datos de prueba
db.Tipo_Usuario.insertMany([
  { id_tipousuario: 1, nombre_rol: "Propietario", descripcion: "Usuario propietario de una vivienda registrada en la aplicación." },
  { id_tipousuario: 2, nombre_rol: "Inquilino", descripcion: "Usuario que alquila y reside en una vivienda." },
  { id_tipousuario: 3, nombre_rol: "Administrador", descripcion: "Usuario encargado de gestionar y supervisar la plataforma." }
]);
db.Tipo_Suelo.insertMany([
  { id_tipo_suelo: 1, nombre: "Rocoso", descripcion: "Suelo compuesto principalmente por roca, generalmente presenta buena capacidad de soporte." },
  { id_tipo_suelo: 2, nombre: "Gravoso", descripcion: "Suelo compuesto por gravas y partículas gruesas." },
  { id_tipo_suelo: 3, nombre: "Arenoso", descripcion: "Suelo compuesto principalmente por arena, puede presentar riesgo de licuefacción dependiendo de sus condiciones." },
  { id_tipo_suelo: 4, nombre: "Arcilloso", descripcion: "Suelo compuesto por partículas finas de arcilla." },
  { id_tipo_suelo: 5, nombre: "Relleno artificial", descripcion: "Terreno formado por materiales de relleno que pueden presentar asentamientos y baja estabilidad." }
]);
db.Tipo_Estructura.insertMany([
  { id_tipo_estructura: 1, nombre: "Albañilería confinada", descripcion: "Construcción con muros de ladrillo reforzados con columnas y vigas de concreto." },
  { id_tipo_estructura: 2, nombre: "Concreto armado", descripcion: "Estructura construida con columnas, vigas y losas de concreto reforzado con acero." },
  { id_tipo_estructura: 3, nombre: "Adobe", descripcion: "Construcción tradicional con bloques de tierra compactada." },
  { id_tipo_estructura: 4, nombre: "Albañilería no confinada", descripcion: "Construcción de muros de ladrillo sin confinamiento estructural adecuado." }
]);
db.Tipo_Defecto.insertMany([
  { id_tipo_defecto: 1, nombre: "Grietas en muros", descripcion: "Fisuras o grietas presentes en paredes de la vivienda." },
  { id_tipo_defecto: 2, nombre: "Humedad", descripcion: "Presencia de humedad que puede deteriorar los materiales de construcción." },
  { id_tipo_defecto: 3, nombre: "Columnas debilitadas", descripcion: "Columnas con deterioro, fisuras o daños que pueden comprometer su resistencia." },
  { id_tipo_defecto: 4, nombre: "Asentamiento", descripcion: "Hundimiento o desplazamiento de partes de la cimentación." },
  { id_tipo_defecto: 5, nombre: "Techo deteriorado", descripcion: "Deterioro o debilitamiento de los elementos que conforman el techo." }
]);
db.Ubigeo.insertMany([
  { id_ubigeo: 1, departamento: "Lima", provincia: "Lima", distrito: "Magdalena del Mar" },
  { id_ubigeo: 2, departamento: "Lima", provincia: "Lima", distrito: "San Miguel" },
  { id_ubigeo: 3, departamento: "Lima", provincia: "Lima", distrito: "Miraflores" }
]);
db.Catalogo_Recomendacion.insertMany([
  { id_cat_recomendacion: 1, titulo: "Reforzar muros estructurales", descripcion: "Solicitar una evaluación profesional para determinar la necesidad de reforzar los muros de la vivienda.", prioridad: "Alta" },
  { id_cat_recomendacion: 2, titulo: "Evaluar columnas y vigas", descripcion: "Contratar un especialista para verificar la resistencia y el estado de las columnas y vigas.", prioridad: "Alta" },
  { id_cat_recomendacion: 3, titulo: "Asegurar muebles", descripcion: "Fijar estantes, armarios y muebles altos a las paredes para evitar que se desplomen durante un sismo.", prioridad: "Media" },
  { id_cat_recomendacion: 4, titulo: "Preparar mochila de emergencia", descripcion: "Contar con agua, alimentos no perecibles, linterna, radio, botiquín y documentos importantes.", prioridad: "Alta" },
  { id_cat_recomendacion: 5, titulo: "Identificar zonas seguras", descripcion: "Reconocer las zonas estructuralmente seguras y las rutas de evacuación de la vivienda.", prioridad: "Alta" },
  { id_cat_recomendacion: 6, titulo: "Revisar instalaciones eléctricas", descripcion: "Verificar las conexiones eléctricas y corregir instalaciones deterioradas para reducir riesgos.", prioridad: "Media" }
]);
db.Usuario.insertMany([
  { id_usuario: 1, nombres: "Carlos", apellidos: "Ramírez Torres", correo: "carlos@gmail.com", contrasena: "hash_ejemplo_001", fecha_registro: ISODate("2026-01-10T00:00:00Z"), estado: "Activo", id_tipousuario: 1 },
  { id_usuario: 2, nombres: "Lucía", apellidos: "Fernández Soto", correo: "lucia@gmail.com", contrasena: "hash_ejemplo_002", fecha_registro: ISODate("2026-02-15T00:00:00Z"), estado: "Activo", id_tipousuario: 2 },
  { id_usuario: 3, nombres: "Andrés", apellidos: "Gutiérrez Pérez", correo: "andres@gmail.com", contrasena: "hash_ejemplo_003", fecha_registro: ISODate("2026-03-20T00:00:00Z"), estado: "Activo", id_tipousuario: 1 }
]);
db.Ubicacion.insertMany([
  { id_ubicacion: 1, latitud: -12.091, longitud: -77.0716, id_ubigeo: 1, id_tipo_suelo: 3 },
  { id_ubicacion: 2, latitud: -12.0776, longitud: -77.0868, id_ubigeo: 2, id_tipo_suelo: 4 },
  { id_ubicacion: 3, latitud: -12.1219, longitud: -77.0296, id_ubigeo: 3, id_tipo_suelo: 1 }
]);
db.Vivienda.insertMany([
  { id_vivienda: 1, tipo_inmueble: "Casa", direccion: "Av. Brasil 3500, Magdalena del Mar", fecha_registro: ISODate("2026-01-12T00:00:00Z"), estado: "Activa", id_usuario: 1, id_ubicacion: 1 },
  { id_vivienda: 2, tipo_inmueble: "Departamento", direccion: "Av. La Marina 2200, San Miguel", fecha_registro: ISODate("2026-02-18T00:00:00Z"), estado: "Activa", id_usuario: 2, id_ubicacion: 2 },
  { id_vivienda: 3, tipo_inmueble: "Casa", direccion: "Calle Schell 450, Miraflores", fecha_registro: ISODate("2026-03-22T00:00:00Z"), estado: "Activa", id_usuario: 3, id_ubicacion: 3 }
]);
db.Caracteristica_Vivienda.insertMany([
  { id_caracteristica: 1, material_construccion: "Ladrillo y concreto", antiguedad_anios: 25, numero_pisos: 3, fecha_registro: ISODate("2026-01-15T00:00:00Z"), id_vivienda: 1, id_tipo_estructura: 1 },
  { id_caracteristica: 2, material_construccion: "Concreto armado", antiguedad_anios: 12, numero_pisos: 5, fecha_registro: ISODate("2026-02-20T00:00:00Z"), id_vivienda: 2, id_tipo_estructura: 2 },
  { id_caracteristica: 3, material_construccion: "Ladrillo y concreto", antiguedad_anios: 8, numero_pisos: 2, fecha_registro: ISODate("2026-03-25T00:00:00Z"), id_vivienda: 3, id_tipo_estructura: 1 }
]);
db.Evaluacion_Riesgo.insertMany([
  { id_evaluacion: 1, puntaje_riesgo: 75, nivel_riesgo: "Alto", puntaje_estructura: 80, puntaje_suelo: 70, puntaje_defectos: 75, puntaje_material: 80, puntaje_antiguedad: 65, puntaje_configuracion: 75, fecha_evaluacion: ISODate("2026-04-01T00:00:00Z"), observaciones: "La vivienda presenta condiciones que requieren atención estructural.", id_vivienda: 1 },
  { id_evaluacion: 2, puntaje_riesgo: 45, nivel_riesgo: "Moderado", puntaje_estructura: 50, puntaje_suelo: 40, puntaje_defectos: 45, puntaje_material: 50, puntaje_antiguedad: 35, puntaje_configuracion: 50, fecha_evaluacion: ISODate("2026-04-05T00:00:00Z"), observaciones: "Se recomienda realizar mantenimiento preventivo.", id_vivienda: 2 },
  { id_evaluacion: 3, puntaje_riesgo: 25, nivel_riesgo: "Bajo", puntaje_estructura: 25, puntaje_suelo: 20, puntaje_defectos: 30, puntaje_material: 25, puntaje_antiguedad: 20, puntaje_configuracion: 30, fecha_evaluacion: ISODate("2026-04-10T00:00:00Z"), observaciones: "La vivienda presenta condiciones generales favorables.", id_vivienda: 3 }
]);
db.Defecto.insertMany([
  { id_defecto: 1, descripcion: "Grietas visibles en una pared principal.", severidad: "Grave", ubicacion_defecto: "Sala principal", fecha_reporte: ISODate("2026-04-02T00:00:00Z"), id_vivienda: 1, id_tipo_defecto: 1 },
  { id_defecto: 2, descripcion: "Presencia de humedad en una pared interior.", severidad: "Moderada", ubicacion_defecto: "Dormitorio", fecha_reporte: ISODate("2026-04-06T00:00:00Z"), id_vivienda: 2, id_tipo_defecto: 2 },
  { id_defecto: 3, descripcion: "Fisuras en una columna de soporte.", severidad: "Grave", ubicacion_defecto: "Primer piso", fecha_reporte: ISODate("2026-04-11T00:00:00Z"), id_vivienda: 3, id_tipo_defecto: 3 }
]);
db.Reporte_Danio.insertMany([
  { id_reporte_danio: 1, tipo_danio: "Grietas", descripcion: "Se reportan grietas en paredes después de una inspección.", severidad: "Grave", fecha_reporte: ISODate("2026-04-12T00:00:00Z"), evidencia_url: "https://ejemplo.com/evidencia1", id_vivienda: 1, id_evaluacion: 1 },
  { id_reporte_danio: 2, tipo_danio: "Humedad", descripcion: "Se observa humedad en una pared del dormitorio.", severidad: "Moderada", fecha_reporte: ISODate("2026-04-13T00:00:00Z"), evidencia_url: "https://ejemplo.com/evidencia2", id_vivienda: 2, id_evaluacion: 2 },
  { id_reporte_danio: 3, tipo_danio: "Fisuras", descripcion: "Se identifican fisuras pequeñas en una columna.", severidad: "Leve", fecha_reporte: ISODate("2026-04-14T00:00:00Z"), evidencia_url: "https://ejemplo.com/evidencia3", id_vivienda: 3, id_evaluacion: 3 }
]);
db.Evaluacion_Recomendacion.insertMany([
  { id_evaluacion_rec: 1, estado: "Pendiente", id_evaluacion: 1, id_cat_recomendacion: 1 },
  { id_evaluacion_rec: 2, estado: "Pendiente", id_evaluacion: 2, id_cat_recomendacion: 3 },
  { id_evaluacion_rec: 3, estado: "Aplicado", id_evaluacion: 3, id_cat_recomendacion: 5 }
]);
db.Medida_Prevencion.insertMany([
  { id_medida: 1, etapa: "Antes", titulo: "Preparar mochila de emergencia", descripcion: "Organizar agua, alimentos, linterna, radio y botiquín.", prioridad: "Alta", id_evaluacion: 1 },
  { id_medida: 2, etapa: "Durante", titulo: "Identificar zonas seguras", descripcion: "Ubicarse en zonas seguras y protegerse durante el sismo.", prioridad: "Alta", id_evaluacion: 2 },
  { id_medida: 3, etapa: "Después", titulo: "Verificar daños estructurales", descripcion: "Revisar posibles daños antes de volver a utilizar la vivienda.", prioridad: "Media", id_evaluacion: 3 }
]);
db.Ruta_Evacuacion.insertMany([
  { id_ruta: 1, punto_inicio: "Sala principal", punto_final: "Puerta de salida", descripcion: "Desplazarse por el pasillo evitando ventanas y objetos que puedan caer.", prioridad: "Principal", id_evaluacion: 1 },
  { id_ruta: 2, punto_inicio: "Dormitorio", punto_final: "Patio exterior", descripcion: "Utilizar el pasillo principal para llegar al patio.", prioridad: "Alterna", id_evaluacion: 2 },
  { id_ruta: 3, punto_inicio: "Segundo piso", punto_final: "Escalera de evacuacion", descripcion: "Dirigirse hacia la escalera una vez que sea seguro evacuar.", prioridad: "Principal", id_evaluacion: 3 }
]);
db.Zona_Segura.insertMany([
  { id_zona_segura: 1, nombre_zona: "Zona segura interior", descripcion: "Area identificada lejos de ventanas y objetos que puedan caer.", nivel_seguridad: "Alto", id_evaluacion: 1 },
  { id_zona_segura: 2, nombre_zona: "Patio central", descripcion: "Espacio abierto dentro de la propiedad.", nivel_seguridad: "Alto", id_evaluacion: 2 },
  { id_zona_segura: 3, nombre_zona: "Area libre exterior", descripcion: "Espacio despejado alejado de estructuras y postes.", nivel_seguridad: "Alto", id_evaluacion: 3 }
]);

// 3) Índices: identificadores únicos (equivalen a las PK) y campos de referencia (equivalen a las FK)
db.Tipo_Estructura.createIndex({ id_tipo_estructura: 1 }, { unique: true });
db.Tipo_Suelo.createIndex({ id_tipo_suelo: 1 }, { unique: true });
db.Tipo_Defecto.createIndex({ id_tipo_defecto: 1 }, { unique: true });
db.Tipo_Usuario.createIndex({ id_tipousuario: 1 }, { unique: true });
db.Ubigeo.createIndex({ id_ubigeo: 1 }, { unique: true });
db.Catalogo_Recomendacion.createIndex({ id_cat_recomendacion: 1 }, { unique: true });
db.Usuario.createIndex({ id_usuario: 1 }, { unique: true });
db.Usuario.createIndex({ correo: 1 }, { unique: true });
db.Usuario.createIndex({ id_tipousuario: 1 });
db.Ubicacion.createIndex({ id_ubicacion: 1 }, { unique: true });
db.Ubicacion.createIndex({ id_ubigeo: 1 });
db.Ubicacion.createIndex({ id_tipo_suelo: 1 });
db.Vivienda.createIndex({ id_vivienda: 1 }, { unique: true });
db.Vivienda.createIndex({ id_ubicacion: 1 }, { unique: true });
db.Vivienda.createIndex({ id_usuario: 1 });
db.Caracteristica_Vivienda.createIndex({ id_caracteristica: 1 }, { unique: true });
db.Caracteristica_Vivienda.createIndex({ id_vivienda: 1 }, { unique: true });
db.Caracteristica_Vivienda.createIndex({ id_tipo_estructura: 1 });
db.Evaluacion_Riesgo.createIndex({ id_evaluacion: 1 }, { unique: true });
db.Evaluacion_Riesgo.createIndex({ id_vivienda: 1 });
db.Defecto.createIndex({ id_defecto: 1 }, { unique: true });
db.Defecto.createIndex({ id_vivienda: 1 });
db.Defecto.createIndex({ id_tipo_defecto: 1 });
db.Reporte_Danio.createIndex({ id_reporte_danio: 1 }, { unique: true });
db.Reporte_Danio.createIndex({ id_vivienda: 1 });
db.Evaluacion_Recomendacion.createIndex({ id_evaluacion_rec: 1 }, { unique: true });
db.Evaluacion_Recomendacion.createIndex({ id_evaluacion: 1 });
db.Medida_Prevencion.createIndex({ id_medida: 1 }, { unique: true });
db.Medida_Prevencion.createIndex({ id_evaluacion: 1 });
db.Ruta_Evacuacion.createIndex({ id_ruta: 1 }, { unique: true });
db.Ruta_Evacuacion.createIndex({ id_evaluacion: 1 });
db.Zona_Segura.createIndex({ id_zona_segura: 1 }, { unique: true });
db.Zona_Segura.createIndex({ id_evaluacion: 1 });
