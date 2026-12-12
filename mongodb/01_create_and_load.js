/* Earthcheck - MongoDB (base Eartcheck). Script completo: colecciones con validación, índices, carga y consultas.
   Para corregir solo la base actual, usar earthcheck_mongodb_correccion.js */
use Eartcheck;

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
db.createCollection("Reporte_Danio", { validator: { $jsonSchema: {bsonType: "object", required: ["id_reporte_danio", "tipo_danio", "descripcion", "severidad", "fecha_reporte", "evidencia_url", "id_vivienda"], properties: {id_reporte_danio: {bsonType: "number", minimum: 1}, tipo_danio: {bsonType: "string"}, descripcion: {bsonType: "string"}, severidad: {enum: ["Leve", "Moderada", "Grave"]}, fecha_reporte: {bsonType: "date"}, evidencia_url: {bsonType: "string", pattern: "^https?://"}, id_vivienda: {bsonType: "number", minimum: 1}, id_evaluacion: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Evaluacion_Recomendacion", { validator: { $jsonSchema: {bsonType: "object", required: ["id_evaluacion_rec", "estado", "id_evaluacion", "id_cat_recomendacion"], properties: {id_evaluacion_rec: {bsonType: "number", minimum: 1}, estado: {enum: ["Pendiente", "Aplicado"]}, id_evaluacion: {bsonType: "number", minimum: 1}, id_cat_recomendacion: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Medida_Prevencion", { validator: { $jsonSchema: {bsonType: "object", required: ["id_medida", "etapa", "titulo", "descripcion", "prioridad", "id_evaluacion"], properties: {id_medida: {bsonType: "number", minimum: 1}, etapa: {enum: ["Antes", "Durante", "Después"]}, titulo: {bsonType: "string"}, descripcion: {bsonType: "string"}, prioridad: {enum: ["Alta", "Media", "Baja"]}, id_evaluacion: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Ruta_Evacuacion", { validator: { $jsonSchema: {bsonType: "object", required: ["id_ruta", "punto_inicio", "punto_final", "descripcion", "prioridad", "id_evaluacion"], properties: {id_ruta: {bsonType: "number", minimum: 1}, punto_inicio: {bsonType: "string"}, punto_final: {bsonType: "string"}, descripcion: {bsonType: "string"}, prioridad: {enum: ["Principal", "Alterna"]}, id_evaluacion: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });
db.createCollection("Zona_Segura", { validator: { $jsonSchema: {bsonType: "object", required: ["id_zona_segura", "nombre_zona", "descripcion", "nivel_seguridad", "id_evaluacion"], properties: {id_zona_segura: {bsonType: "number", minimum: 1}, nombre_zona: {bsonType: "string"}, descripcion: {bsonType: "string"}, nivel_seguridad: {enum: ["Alto", "Medio", "Bajo"]}, id_evaluacion: {bsonType: "number", minimum: 1}}} }, validationLevel: "strict", validationAction: "error" });

// Índices: identificadores únicos (equivalentes a las PK) y campos de referencia (equivalentes a las FK)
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

// 3) Carga de datos
db.Tipo_Estructura.insertMany([
  { id_tipo_estructura: 1, nombre: "Albañilería confinada", descripcion: "Muros de ladrillo confinados por columnas y vigas de concreto armado" },
  { id_tipo_estructura: 2, nombre: "Autoconstrucción mixta", descripcion: "Edificación progresiva sin supervisión técnica integral" },
  { id_tipo_estructura: 3, nombre: "Adobe", descripcion: "Construcción tradicional con bloques de tierra compactada." },
  { id_tipo_estructura: 4, nombre: "Albañilería no confinada", descripcion: "Construcción de muros de ladrillo sin confinamiento estructural adecuado." }
]);
db.Tipo_Suelo.insertMany([
  { id_tipo_suelo: 1, nombre: "Suelo rígido", descripcion: "Buena capacidad portante y menor amplificación sísmica" },
  { id_tipo_suelo: 2, nombre: "Gravoso", descripcion: "Suelo compuesto por gravas y partículas gruesas." },
  { id_tipo_suelo: 3, nombre: "Suelo blando", descripcion: "Mayor amplificación de ondas sísmicas ante sismos de gran magnitud" },
  { id_tipo_suelo: 4, nombre: "Arcilloso", descripcion: "Suelo compuesto por partículas finas de arcilla." },
  { id_tipo_suelo: 5, nombre: "Relleno artificial", descripcion: "Terreno formado por materiales de relleno que pueden presentar asentamientos y baja estabilidad." }
]);
db.Tipo_Defecto.insertMany([
  { id_tipo_defecto: 1, nombre: "Grieta", descripcion: "Fisura o abertura visible en muros, columnas o losas" },
  { id_tipo_defecto: 2, nombre: "Humedad", descripcion: "Presencia de humedad o filtración en muros y bases" },
  { id_tipo_defecto: 3, nombre: "Columnas debilitadas", descripcion: "Columnas con deterioro, fisuras o daños que pueden comprometer su resistencia." },
  { id_tipo_defecto: 4, nombre: "Asentamiento", descripcion: "Hundimiento o desplazamiento de partes de la cimentación." },
  { id_tipo_defecto: 5, nombre: "Techo deteriorado", descripcion: "Deterioro o debilitamiento de los elementos que conforman el techo." }
]);
db.Tipo_Usuario.insertMany([
  { id_tipousuario: 1, nombre_rol: "Propietario", descripcion: "Dueño de vivienda con capacidad de decidir y priorizar mejoras" },
  { id_tipousuario: 2, nombre_rol: "Inquilino", descripcion: "Residente en vivienda alquilada enfocado en prevención y evacuación" },
  { id_tipousuario: 3, nombre_rol: "Administrador", descripcion: "Usuario encargado de gestionar y supervisar la plataforma." }
]);
db.Ubigeo.insertMany([
  { id_ubigeo: 1, departamento: "Lima", provincia: "Lima", distrito: "Magdalena del Mar" },
  { id_ubigeo: 2, departamento: "Lima", provincia: "Lima", distrito: "San Miguel" },
  { id_ubigeo: 3, departamento: "Lima", provincia: "Lima", distrito: "Miraflores" },
  { id_ubigeo: 70101, departamento: "Callao", provincia: "Callao", distrito: "Callao" },
  { id_ubigeo: 150112, departamento: "Lima", provincia: "Lima", distrito: "Independencia" }
]);
db.Catalogo_Recomendacion.insertMany([
  { id_cat_recomendacion: 1, titulo: "Evaluar grietas con especialista", descripcion: "Solicitar revisión técnica de grietas diagonales o estructurales", prioridad: "Alta" },
  { id_cat_recomendacion: 2, titulo: "Asegurar muebles y objetos altos", descripcion: "Anclar estantes, repisas y objetos pesados para evitar caídas", prioridad: "Media" },
  { id_cat_recomendacion: 3, titulo: "Preparar mochila de emergencia", descripcion: "Contar con agua, linterna, botiquín y documentos esenciales", prioridad: "Alta" },
  { id_cat_recomendacion: 4, titulo: "Preparar mochila de emergencia", descripcion: "Contar con agua, alimentos no perecibles, linterna, radio, botiquín y documentos importantes.", prioridad: "Alta" },
  { id_cat_recomendacion: 5, titulo: "Identificar zonas seguras", descripcion: "Reconocer las zonas estructuralmente seguras y las rutas de evacuación de la vivienda.", prioridad: "Alta" },
  { id_cat_recomendacion: 6, titulo: "Revisar instalaciones eléctricas", descripcion: "Verificar las conexiones eléctricas y corregir instalaciones deterioradas para reducir riesgos.", prioridad: "Media" }
]);
db.Usuario.insertMany([
  { id_usuario: 1, nombres: "Carlos", apellidos: "Ramírez Torres", correo: "carlos@gmail.com", contrasena: "hash_ejemplo_001", fecha_registro: ISODate("2026-01-10T00:00:00Z"), estado: "Activo", id_tipousuario: 1 },
  { id_usuario: 2, nombres: "Lucía", apellidos: "Fernández Soto", correo: "lucia@gmail.com", contrasena: "hash_ejemplo_002", fecha_registro: ISODate("2026-02-15T00:00:00Z"), estado: "Activo", id_tipousuario: 2 },
  { id_usuario: 3, nombres: "Andrés", apellidos: "Gutiérrez Pérez", correo: "andres@gmail.com", contrasena: "hash_ejemplo_003", fecha_registro: ISODate("2026-03-20T00:00:00Z"), estado: "Activo", id_tipousuario: 1 },
  { id_usuario: 15, nombres: "Ana", apellidos: "Torres Ruiz", correo: "ana.torres@earthcheck.pe", contrasena: "hash_demo_123", fecha_registro: ISODate("2026-10-02T00:00:00Z"), estado: "Activo", id_tipousuario: 1 },
  { id_usuario: 22, nombres: "Carlos", apellidos: "Blancas Chávez", correo: "carlos.blancas@earthcheck.pe", contrasena: "hash_demo_456", fecha_registro: ISODate("2026-10-15T00:00:00Z"), estado: "Activo", id_tipousuario: 2 }
]);
db.Ubicacion.insertMany([
  { id_ubicacion: 1, latitud: -12, longitud: -77, id_ubigeo: 1, id_tipo_suelo: 3 },
  { id_ubicacion: 2, latitud: -12, longitud: -77, id_ubigeo: 2, id_tipo_suelo: 4 },
  { id_ubicacion: 3, latitud: -12, longitud: -77, id_ubigeo: 3, id_tipo_suelo: 1 },
  { id_ubicacion: 101, latitud: -11.9908, longitud: -77.0547, id_ubigeo: 150112, id_tipo_suelo: 3 },
  { id_ubicacion: 102, latitud: -12.0566, longitud: -77.1181, id_ubigeo: 70101, id_tipo_suelo: 3 }
]);
db.Vivienda.insertMany([
  { id_vivienda: 1, tipo_inmueble: "Casa", direccion: "Jr. Los Pinos 245", fecha_registro: ISODate("2026-10-02T00:00:00Z"), estado: "Activa", id_usuario: 15, id_ubicacion: 101 },
  { id_vivienda: 2, tipo_inmueble: "Departamento", direccion: "Av. Sáenz Peña 510 Dpto 302", fecha_registro: ISODate("2026-10-15T00:00:00Z"), estado: "Activa", id_usuario: 22, id_ubicacion: 102 }
]);
db.Caracteristica_Vivienda.insertMany([
  { id_caracteristica: 1, material_construccion: "Ladrillo", antiguedad_anios: 35, numero_pisos: 3, fecha_registro: ISODate("2026-10-02T00:00:00Z"), id_vivienda: 1, id_tipo_estructura: 2 },
  { id_caracteristica: 2, material_construccion: "Concreto y ladrillo", antiguedad_anios: 18, numero_pisos: 5, fecha_registro: ISODate("2026-10-15T00:00:00Z"), id_vivienda: 2, id_tipo_estructura: 1 }
]);
db.Evaluacion_Riesgo.insertMany([
  { id_evaluacion: 10, puntaje_riesgo: 73, nivel_riesgo: "Alto", puntaje_estructura: 70, puntaje_suelo: 85, puntaje_defectos: 80, puntaje_material: 60, puntaje_antiguedad: 75, puntaje_configuracion: 65, fecha_evaluacion: ISODate("2026-11-12T00:00:00Z"), observaciones: "Vivienda con autoconstrucción y grieta relevante; resultado referencial.", id_vivienda: 1 },
  { id_evaluacion: 11, puntaje_riesgo: 42, nivel_riesgo: "Moderado", puntaje_estructura: 45, puntaje_suelo: 40, puntaje_defectos: 35, puntaje_material: 40, puntaje_antiguedad: 45, puntaje_configuracion: 45, fecha_evaluacion: ISODate("2026-11-18T00:00:00Z"), observaciones: "Riesgo moderado; revisar objetos elevados y ruta de salida; resultado referencial.", id_vivienda: 2 }
]);
db.Defecto.insertMany([
  { id_defecto: 1, descripcion: "Grieta diagonal en muro del segundo piso", severidad: "Grave", ubicacion_defecto: "Dormitorio principal", fecha_reporte: ISODate("2026-10-02T00:00:00Z"), id_vivienda: 1, id_tipo_defecto: 1 },
  { id_defecto: 2, descripcion: "Humedad en la base del muro", severidad: "Moderada", ubicacion_defecto: "Cocina", fecha_reporte: ISODate("2026-10-02T00:00:00Z"), id_vivienda: 1, id_tipo_defecto: 2 },
  { id_defecto: 3, descripcion: "Fisura leve cerca de ventana", severidad: "Leve", ubicacion_defecto: "Sala", fecha_reporte: ISODate("2026-10-16T00:00:00Z"), id_vivienda: 2, id_tipo_defecto: 1 }
]);
db.Reporte_Danio.insertMany([
  { id_reporte_danio: 1, tipo_danio: "Fisura", descripcion: "Fisura en marco de puerta tras sismo leve", severidad: "Leve", fecha_reporte: ISODate("2026-11-10T00:00:00Z"), evidencia_url: "https://earthcheck.pe/fotos/v1-r1.jpg", id_vivienda: 1, id_evaluacion: 10 },
  { id_reporte_danio: 2, tipo_danio: "Desprendimiento de pintura", descripcion: "Pequeño desprendimiento en esquina superior", severidad: "Leve", fecha_reporte: ISODate("2026-11-19T00:00:00Z"), evidencia_url: "https://earthcheck.pe/fotos/v2-r1.jpg", id_vivienda: 2, id_evaluacion: 11 }
]);
db.Evaluacion_Recomendacion.insertMany([
  { id_evaluacion_rec: 1, estado: "Pendiente", id_evaluacion: 10, id_cat_recomendacion: 1 },
  { id_evaluacion_rec: 2, estado: "Aplicado", id_evaluacion: 10, id_cat_recomendacion: 2 },
  { id_evaluacion_rec: 3, estado: "Pendiente", id_evaluacion: 11, id_cat_recomendacion: 3 }
]);
db.Medida_Prevencion.insertMany([
  { id_medida: 1, etapa: "Antes", titulo: "Preparar mochila de emergencia", descripcion: "Incluir agua, linterna, botiquín y copias de documentos", prioridad: "Alta", id_evaluacion: 10 },
  { id_medida: 2, etapa: "Durante", titulo: "Ubicarse en zona segura", descripcion: "Mantener la calma y alejarse de vidrios y muebles inestables", prioridad: "Alta", id_evaluacion: 10 },
  { id_medida: 3, etapa: "Después", titulo: "Revisar daños y fugas", descripcion: "Verificar grietas nuevas y no encender fósforos si hay olor a gas", prioridad: "Media", id_evaluacion: 11 }
]);
db.Ruta_Evacuacion.insertMany([
  { id_ruta: 1, punto_inicio: "Dormitorio segundo piso", punto_final: "Parque frente a la vivienda", descripcion: "Bajar por escalera principal y salir por puerta de sala", prioridad: "Principal", id_evaluacion: 10 },
  { id_ruta: 2, punto_inicio: "Sala departamento", punto_final: "Zona abierta exterior", descripcion: "Usar escalera de evacuación sin ascensor", prioridad: "Principal", id_evaluacion: 11 }
]);
db.Zona_Segura.insertMany([
  { id_zona_segura: 1, nombre_zona: "Junto a columna principal de la sala", descripcion: "Alejada de ventanas, espejos y muebles altos", nivel_seguridad: "Alto", id_evaluacion: 10 },
  { id_zona_segura: 2, nombre_zona: "Muro estructural junto al pasillo", descripcion: "Zona libre de objetos colgantes o pesados", nivel_seguridad: "Alto", id_evaluacion: 11 }
]);

// 4) Consultas
// Listado de cada colección
db.Tipo_Estructura.find();
db.Tipo_Suelo.find();
db.Tipo_Defecto.find();
db.Tipo_Usuario.find();
db.Ubigeo.find();
db.Catalogo_Recomendacion.find();
db.Usuario.find();
db.Ubicacion.find();
db.Vivienda.find();
db.Caracteristica_Vivienda.find();
db.Evaluacion_Riesgo.find();
db.Defecto.find();
db.Reporte_Danio.find();
db.Evaluacion_Recomendacion.find();
db.Medida_Prevencion.find();
db.Ruta_Evacuacion.find();
db.Zona_Segura.find();

// Consulta A (RF-03 a RF-06): perfil completo de una vivienda reuniendo sus colecciones
db.Vivienda.aggregate([
  { $match: { id_vivienda: 1 } },
  { $lookup: { from: "Usuario", localField: "id_usuario", foreignField: "id_usuario", as: "usuario" } },
  { $lookup: { from: "Ubicacion", localField: "id_ubicacion", foreignField: "id_ubicacion", as: "ubicacion" } },
  { $lookup: { from: "Ubigeo", localField: "ubicacion.id_ubigeo", foreignField: "id_ubigeo", as: "ubigeo" } },
  { $lookup: { from: "Tipo_Suelo", localField: "ubicacion.id_tipo_suelo", foreignField: "id_tipo_suelo", as: "suelo" } },
  { $lookup: { from: "Caracteristica_Vivienda", localField: "id_vivienda", foreignField: "id_vivienda", as: "caracteristicas" } },
  { $lookup: { from: "Defecto", localField: "id_vivienda", foreignField: "id_vivienda", as: "defectos" } },
  { $project: { _id: 0, id_vivienda: 1, direccion: 1, tipo_inmueble: 1,
      usuario: { $concat: [{ $first: "$usuario.nombres" }, " ", { $first: "$usuario.apellidos" }] },
      distrito: { $first: "$ubigeo.distrito" }, tipo_suelo: { $first: "$suelo.nombre" },
      antiguedad_anios: { $first: "$caracteristicas.antiguedad_anios" },
      numero_pisos: { $first: "$caracteristicas.numero_pisos" },
      defectos: { descripcion: 1, severidad: 1 } } }
]);
// Consulta B (RF-07, RF-10 a RF-12): última evaluación de cada vivienda con su plan de preparación
db.Evaluacion_Riesgo.aggregate([
  { $sort: { fecha_evaluacion: -1 } },
  { $group: { _id: "$id_vivienda", evaluacion: { $first: "$$ROOT" } } },
  { $replaceRoot: { newRoot: "$evaluacion" } },
  { $lookup: { from: "Zona_Segura", localField: "id_evaluacion", foreignField: "id_evaluacion", as: "zonas_seguras" } },
  { $lookup: { from: "Ruta_Evacuacion", localField: "id_evaluacion", foreignField: "id_evaluacion", as: "rutas" } },
  { $lookup: { from: "Medida_Prevencion", localField: "id_evaluacion", foreignField: "id_evaluacion", as: "medidas" } },
  { $project: { _id: 0, id_vivienda: 1, puntaje_riesgo: 1, nivel_riesgo: 1,
      zonas_seguras: "$zonas_seguras.nombre_zona", rutas: "$rutas.punto_final",
      medidas: { etapa: 1, titulo: 1 } } },
  { $sort: { puntaje_riesgo: -1 } }
]);
// Consulta C (RF-09): recomendaciones pendientes con su título del catálogo
db.Evaluacion_Recomendacion.aggregate([
  { $match: { estado: "Pendiente" } },
  { $lookup: { from: "Catalogo_Recomendacion", localField: "id_cat_recomendacion", foreignField: "id_cat_recomendacion", as: "rec" } },
  { $lookup: { from: "Evaluacion_Riesgo", localField: "id_evaluacion", foreignField: "id_evaluacion", as: "ev" } },
  { $project: { _id: 0, id_vivienda: { $first: "$ev.id_vivienda" }, titulo: { $first: "$rec.titulo" },
      prioridad: { $first: "$rec.prioridad" }, estado: 1 } },
  { $sort: { prioridad: 1, id_vivienda: 1 } }
]);
// Consulta D (RF-15): viviendas y puntaje promedio por distrito
db.Evaluacion_Riesgo.aggregate([
  { $lookup: { from: "Vivienda", localField: "id_vivienda", foreignField: "id_vivienda", as: "v" } },
  { $lookup: { from: "Ubicacion", localField: "v.id_ubicacion", foreignField: "id_ubicacion", as: "u" } },
  { $lookup: { from: "Ubigeo", localField: "u.id_ubigeo", foreignField: "id_ubigeo", as: "g" } },
  { $group: { _id: { $first: "$g.distrito" }, viviendas: { $addToSet: "$id_vivienda" },
      puntaje_promedio: { $avg: "$puntaje_riesgo" } } },
  { $project: { _id: 0, distrito: "$_id", viviendas: { $size: "$viviendas" }, puntaje_promedio: { $round: ["$puntaje_promedio", 2] } } },
  { $sort: { puntaje_promedio: -1 } }
]);
