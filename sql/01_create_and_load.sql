-- Earthcheck: base de datos relacional (SQL Server)
-- Crea la base, las 17 tablas con sus restricciones y carga los datos de prueba.

IF DB_ID('Earthcheck') IS NULL
    CREATE DATABASE Earthcheck;
GO
USE Earthcheck;
GO

-- 1) Tablas con clave primaria, restricciones CHECK, UNIQUE y claves foráneas
CREATE TABLE Tipo_Usuario (
    id_tipousuario INT NOT NULL,
    nombre_rol VARCHAR(50) NOT NULL,
    descripcion VARCHAR(300) NOT NULL,
    CONSTRAINT PK_Tipo_Usuario PRIMARY KEY (id_tipousuario),
    CONSTRAINT CK_Tipo_Usuario_1 CHECK (nombre_rol IN ('Propietario', 'Inquilino', 'Administrador'))
);
CREATE TABLE Tipo_Suelo (
    id_tipo_suelo INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(500) NOT NULL,
    CONSTRAINT PK_Tipo_Suelo PRIMARY KEY (id_tipo_suelo)
);
CREATE TABLE Tipo_Estructura (
    id_tipo_estructura INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(500) NOT NULL,
    CONSTRAINT PK_Tipo_Estructura PRIMARY KEY (id_tipo_estructura)
);
CREATE TABLE Tipo_Defecto (
    id_tipo_defecto INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    descripcion VARCHAR(500) NOT NULL,
    CONSTRAINT PK_Tipo_Defecto PRIMARY KEY (id_tipo_defecto)
);
CREATE TABLE Ubigeo (
    id_ubigeo INT NOT NULL,
    departamento VARCHAR(100) NOT NULL,
    provincia VARCHAR(100) NOT NULL,
    distrito VARCHAR(100) NOT NULL,
    CONSTRAINT PK_Ubigeo PRIMARY KEY (id_ubigeo)
);
CREATE TABLE Catalogo_Recomendacion (
    id_cat_recomendacion INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descripcion VARCHAR(1000) NOT NULL,
    prioridad VARCHAR(20) NOT NULL,
    CONSTRAINT PK_Catalogo_Recomendacion PRIMARY KEY (id_cat_recomendacion),
    CONSTRAINT CK_Catalogo_Recomendacion_1 CHECK (prioridad IN ('Alta', 'Media', 'Baja'))
);
CREATE TABLE Usuario (
    id_usuario INT NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    correo VARCHAR(254) NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    fecha_registro DATE NOT NULL,
    estado VARCHAR(20) NOT NULL,
    id_tipousuario INT NOT NULL,
    CONSTRAINT PK_Usuario PRIMARY KEY (id_usuario),
    CONSTRAINT UQ_Usuario_correo UNIQUE (correo),
    CONSTRAINT CK_Usuario_1 CHECK (estado IN ('Activo', 'Inactivo')),
    CONSTRAINT CK_Usuario_2 CHECK (correo LIKE '%_@_%'),
    CONSTRAINT FK_Usuario_Tipo_Usuario FOREIGN KEY (id_tipousuario) REFERENCES Tipo_Usuario (id_tipousuario)
);
CREATE TABLE Ubicacion (
    id_ubicacion INT NOT NULL,
    latitud DECIMAL(9,6) NOT NULL,
    longitud DECIMAL(9,6) NOT NULL,
    id_ubigeo INT NOT NULL,
    id_tipo_suelo INT NOT NULL,
    CONSTRAINT PK_Ubicacion PRIMARY KEY (id_ubicacion),
    CONSTRAINT CK_Ubicacion_1 CHECK (latitud BETWEEN -90 AND 90),
    CONSTRAINT CK_Ubicacion_2 CHECK (longitud BETWEEN -180 AND 180),
    CONSTRAINT FK_Ubicacion_Ubigeo FOREIGN KEY (id_ubigeo) REFERENCES Ubigeo (id_ubigeo),
    CONSTRAINT FK_Ubicacion_Tipo_Suelo FOREIGN KEY (id_tipo_suelo) REFERENCES Tipo_Suelo (id_tipo_suelo)
);
CREATE TABLE Vivienda (
    id_vivienda INT NOT NULL,
    tipo_inmueble VARCHAR(50) NOT NULL,
    direccion VARCHAR(250) NOT NULL,
    fecha_registro DATE NOT NULL,
    estado VARCHAR(20) NOT NULL,
    id_usuario INT NOT NULL,
    id_ubicacion INT NOT NULL,
    CONSTRAINT PK_Vivienda PRIMARY KEY (id_vivienda),
    CONSTRAINT UQ_Vivienda_id_ubicacion UNIQUE (id_ubicacion),
    CONSTRAINT CK_Vivienda_1 CHECK (tipo_inmueble IN ('Casa', 'Departamento')),
    CONSTRAINT CK_Vivienda_2 CHECK (estado IN ('Activa', 'Inactiva')),
    CONSTRAINT FK_Vivienda_Usuario FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario),
    CONSTRAINT FK_Vivienda_Ubicacion FOREIGN KEY (id_ubicacion) REFERENCES Ubicacion (id_ubicacion)
);
CREATE TABLE Caracteristica_Vivienda (
    id_caracteristica INT NOT NULL,
    material_construccion VARCHAR(100) NOT NULL,
    antiguedad_anios INT NOT NULL,
    numero_pisos INT NOT NULL,
    fecha_registro DATE NOT NULL,
    id_vivienda INT NOT NULL,
    id_tipo_estructura INT NOT NULL,
    CONSTRAINT PK_Caracteristica_Vivienda PRIMARY KEY (id_caracteristica),
    CONSTRAINT UQ_Caracteristica_Vivienda_id_vivienda UNIQUE (id_vivienda),
    CONSTRAINT CK_Caracteristica_Vivienda_1 CHECK (antiguedad_anios BETWEEN 0 AND 300),
    CONSTRAINT CK_Caracteristica_Vivienda_2 CHECK (numero_pisos BETWEEN 1 AND 50),
    CONSTRAINT FK_Caracteristica_Vivienda_Vivienda FOREIGN KEY (id_vivienda) REFERENCES Vivienda (id_vivienda),
    CONSTRAINT FK_Caracteristica_Vivienda_Tipo_Estructura FOREIGN KEY (id_tipo_estructura) REFERENCES Tipo_Estructura (id_tipo_estructura)
);
CREATE TABLE Evaluacion_Riesgo (
    id_evaluacion INT NOT NULL,
    puntaje_riesgo DECIMAL(5,2) NOT NULL,
    nivel_riesgo VARCHAR(30) NOT NULL,
    puntaje_estructura DECIMAL(5,2) NOT NULL,
    puntaje_suelo DECIMAL(5,2) NOT NULL,
    puntaje_defectos DECIMAL(5,2) NOT NULL,
    puntaje_material DECIMAL(5,2) NOT NULL,
    puntaje_antiguedad DECIMAL(5,2) NOT NULL,
    puntaje_configuracion DECIMAL(5,2) NOT NULL,
    fecha_evaluacion DATE NOT NULL,
    observaciones VARCHAR(1000) NOT NULL,
    id_vivienda INT NOT NULL,
    CONSTRAINT PK_Evaluacion_Riesgo PRIMARY KEY (id_evaluacion),
    CONSTRAINT CK_Evaluacion_Riesgo_1 CHECK (nivel_riesgo IN ('Bajo', 'Moderado', 'Alto', 'Muy alto')),
    CONSTRAINT CK_Evaluacion_Riesgo_2 CHECK (puntaje_riesgo BETWEEN 0 AND 100),
    CONSTRAINT CK_Evaluacion_Riesgo_3 CHECK (puntaje_estructura BETWEEN 0 AND 100),
    CONSTRAINT CK_Evaluacion_Riesgo_4 CHECK (puntaje_suelo BETWEEN 0 AND 100),
    CONSTRAINT CK_Evaluacion_Riesgo_5 CHECK (puntaje_defectos BETWEEN 0 AND 100),
    CONSTRAINT CK_Evaluacion_Riesgo_6 CHECK (puntaje_material BETWEEN 0 AND 100),
    CONSTRAINT CK_Evaluacion_Riesgo_7 CHECK (puntaje_antiguedad BETWEEN 0 AND 100),
    CONSTRAINT CK_Evaluacion_Riesgo_8 CHECK (puntaje_configuracion BETWEEN 0 AND 100),
    CONSTRAINT FK_Evaluacion_Riesgo_Vivienda FOREIGN KEY (id_vivienda) REFERENCES Vivienda (id_vivienda)
);
CREATE TABLE Defecto (
    id_defecto INT NOT NULL,
    descripcion VARCHAR(500) NOT NULL,
    severidad VARCHAR(20) NOT NULL,
    ubicacion_defecto VARCHAR(150) NOT NULL,
    fecha_reporte DATE NOT NULL,
    id_vivienda INT NOT NULL,
    id_tipo_defecto INT NOT NULL,
    CONSTRAINT PK_Defecto PRIMARY KEY (id_defecto),
    CONSTRAINT CK_Defecto_1 CHECK (severidad IN ('Leve', 'Moderada', 'Grave')),
    CONSTRAINT FK_Defecto_Vivienda FOREIGN KEY (id_vivienda) REFERENCES Vivienda (id_vivienda),
    CONSTRAINT FK_Defecto_Tipo_Defecto FOREIGN KEY (id_tipo_defecto) REFERENCES Tipo_Defecto (id_tipo_defecto)
);
CREATE TABLE Reporte_Danio (
    id_reporte_danio INT NOT NULL,
    tipo_danio VARCHAR(100) NOT NULL,
    descripcion VARCHAR(1000) NOT NULL,
    severidad VARCHAR(20) NOT NULL,
    fecha_reporte DATE NOT NULL,
    evidencia_url VARCHAR(2048) NOT NULL,
    id_vivienda INT NOT NULL,
    id_evaluacion INT NOT NULL,
    CONSTRAINT PK_Reporte_Danio PRIMARY KEY (id_reporte_danio),
    CONSTRAINT CK_Reporte_Danio_1 CHECK (severidad IN ('Leve', 'Moderada', 'Grave')),
    CONSTRAINT CK_Reporte_Danio_2 CHECK (evidencia_url LIKE 'http%://%'),
    CONSTRAINT FK_Reporte_Danio_Vivienda FOREIGN KEY (id_vivienda) REFERENCES Vivienda (id_vivienda),
    CONSTRAINT FK_Reporte_Danio_Evaluacion_Riesgo FOREIGN KEY (id_evaluacion) REFERENCES Evaluacion_Riesgo (id_evaluacion)
);
CREATE TABLE Evaluacion_Recomendacion (
    id_evaluacion_rec INT NOT NULL,
    estado VARCHAR(30) NOT NULL,
    id_evaluacion INT NOT NULL,
    id_cat_recomendacion INT NOT NULL,
    CONSTRAINT PK_Evaluacion_Recomendacion PRIMARY KEY (id_evaluacion_rec),
    CONSTRAINT CK_Evaluacion_Recomendacion_1 CHECK (estado IN ('Pendiente', 'Aplicado')),
    CONSTRAINT FK_Evaluacion_Recomendacion_Evaluacion_Riesgo FOREIGN KEY (id_evaluacion) REFERENCES Evaluacion_Riesgo (id_evaluacion),
    CONSTRAINT FK_Evaluacion_Recomendacion_Catalogo_Recomendacion FOREIGN KEY (id_cat_recomendacion) REFERENCES Catalogo_Recomendacion (id_cat_recomendacion)
);
CREATE TABLE Medida_Prevencion (
    id_medida INT NOT NULL,
    etapa VARCHAR(30) NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descripcion VARCHAR(1000) NOT NULL,
    prioridad VARCHAR(20) NOT NULL,
    id_evaluacion INT NOT NULL,
    CONSTRAINT PK_Medida_Prevencion PRIMARY KEY (id_medida),
    CONSTRAINT CK_Medida_Prevencion_1 CHECK (etapa IN ('Antes', 'Durante', 'Después')),
    CONSTRAINT CK_Medida_Prevencion_2 CHECK (prioridad IN ('Alta', 'Media', 'Baja')),
    CONSTRAINT FK_Medida_Prevencion_Evaluacion_Riesgo FOREIGN KEY (id_evaluacion) REFERENCES Evaluacion_Riesgo (id_evaluacion)
);
CREATE TABLE Ruta_Evacuacion (
    id_ruta INT NOT NULL,
    punto_inicio VARCHAR(200) NOT NULL,
    punto_final VARCHAR(200) NOT NULL,
    descripcion VARCHAR(1000) NOT NULL,
    prioridad VARCHAR(20) NOT NULL,
    id_evaluacion INT NOT NULL,
    CONSTRAINT PK_Ruta_Evacuacion PRIMARY KEY (id_ruta),
    CONSTRAINT CK_Ruta_Evacuacion_1 CHECK (prioridad IN ('Principal', 'Alterna')),
    CONSTRAINT FK_Ruta_Evacuacion_Evaluacion_Riesgo FOREIGN KEY (id_evaluacion) REFERENCES Evaluacion_Riesgo (id_evaluacion)
);
CREATE TABLE Zona_Segura (
    id_zona_segura INT NOT NULL,
    nombre_zona VARCHAR(150) NOT NULL,
    descripcion VARCHAR(1000) NOT NULL,
    nivel_seguridad VARCHAR(30) NOT NULL,
    id_evaluacion INT NOT NULL,
    CONSTRAINT PK_Zona_Segura PRIMARY KEY (id_zona_segura),
    CONSTRAINT CK_Zona_Segura_1 CHECK (nivel_seguridad IN ('Alto', 'Medio', 'Bajo')),
    CONSTRAINT FK_Zona_Segura_Evaluacion_Riesgo FOREIGN KEY (id_evaluacion) REFERENCES Evaluacion_Riesgo (id_evaluacion)
);
GO

-- 2) Datos de prueba
INSERT INTO Tipo_Usuario (id_tipousuario, nombre_rol, descripcion) VALUES
    (1, N'Propietario', N'Usuario propietario de una vivienda registrada en la aplicación.'),
    (2, N'Inquilino', N'Usuario que alquila y reside en una vivienda.'),
    (3, N'Administrador', N'Usuario encargado de gestionar y supervisar la plataforma.');
INSERT INTO Tipo_Suelo (id_tipo_suelo, nombre, descripcion) VALUES
    (1, N'Rocoso', N'Suelo compuesto principalmente por roca, generalmente presenta buena capacidad de soporte.'),
    (2, N'Gravoso', N'Suelo compuesto por gravas y partículas gruesas.'),
    (3, N'Arenoso', N'Suelo compuesto principalmente por arena, puede presentar riesgo de licuefacción dependiendo de sus condiciones.'),
    (4, N'Arcilloso', N'Suelo compuesto por partículas finas de arcilla.'),
    (5, N'Relleno artificial', N'Terreno formado por materiales de relleno que pueden presentar asentamientos y baja estabilidad.');
INSERT INTO Tipo_Estructura (id_tipo_estructura, nombre, descripcion) VALUES
    (1, N'Albañilería confinada', N'Construcción con muros de ladrillo reforzados con columnas y vigas de concreto.'),
    (2, N'Concreto armado', N'Estructura construida con columnas, vigas y losas de concreto reforzado con acero.'),
    (3, N'Adobe', N'Construcción tradicional con bloques de tierra compactada.'),
    (4, N'Albañilería no confinada', N'Construcción de muros de ladrillo sin confinamiento estructural adecuado.');
INSERT INTO Tipo_Defecto (id_tipo_defecto, nombre, descripcion) VALUES
    (1, N'Grietas en muros', N'Fisuras o grietas presentes en paredes de la vivienda.'),
    (2, N'Humedad', N'Presencia de humedad que puede deteriorar los materiales de construcción.'),
    (3, N'Columnas debilitadas', N'Columnas con deterioro, fisuras o daños que pueden comprometer su resistencia.'),
    (4, N'Asentamiento', N'Hundimiento o desplazamiento de partes de la cimentación.'),
    (5, N'Techo deteriorado', N'Deterioro o debilitamiento de los elementos que conforman el techo.');
INSERT INTO Ubigeo (id_ubigeo, departamento, provincia, distrito) VALUES
    (1, N'Lima', N'Lima', N'Magdalena del Mar'),
    (2, N'Lima', N'Lima', N'San Miguel'),
    (3, N'Lima', N'Lima', N'Miraflores');
INSERT INTO Catalogo_Recomendacion (id_cat_recomendacion, titulo, descripcion, prioridad) VALUES
    (1, N'Reforzar muros estructurales', N'Solicitar una evaluación profesional para determinar la necesidad de reforzar los muros de la vivienda.', N'Alta'),
    (2, N'Evaluar columnas y vigas', N'Contratar un especialista para verificar la resistencia y el estado de las columnas y vigas.', N'Alta'),
    (3, N'Asegurar muebles', N'Fijar estantes, armarios y muebles altos a las paredes para evitar que se desplomen durante un sismo.', N'Media'),
    (4, N'Preparar mochila de emergencia', N'Contar con agua, alimentos no perecibles, linterna, radio, botiquín y documentos importantes.', N'Alta'),
    (5, N'Identificar zonas seguras', N'Reconocer las zonas estructuralmente seguras y las rutas de evacuación de la vivienda.', N'Alta'),
    (6, N'Revisar instalaciones eléctricas', N'Verificar las conexiones eléctricas y corregir instalaciones deterioradas para reducir riesgos.', N'Media');
INSERT INTO Usuario (id_usuario, nombres, apellidos, correo, contrasena, fecha_registro, estado, id_tipousuario) VALUES
    (1, N'Carlos', N'Ramírez Torres', N'carlos@gmail.com', N'hash_ejemplo_001', '2026-01-10', N'Activo', 1),
    (2, N'Lucía', N'Fernández Soto', N'lucia@gmail.com', N'hash_ejemplo_002', '2026-02-15', N'Activo', 2),
    (3, N'Andrés', N'Gutiérrez Pérez', N'andres@gmail.com', N'hash_ejemplo_003', '2026-03-20', N'Activo', 1);
INSERT INTO Ubicacion (id_ubicacion, latitud, longitud, id_ubigeo, id_tipo_suelo) VALUES
    (1, -12.091, -77.0716, 1, 3),
    (2, -12.0776, -77.0868, 2, 4),
    (3, -12.1219, -77.0296, 3, 1);
INSERT INTO Vivienda (id_vivienda, tipo_inmueble, direccion, fecha_registro, estado, id_usuario, id_ubicacion) VALUES
    (1, N'Casa', N'Av. Brasil 3500, Magdalena del Mar', '2026-01-12', N'Activa', 1, 1),
    (2, N'Departamento', N'Av. La Marina 2200, San Miguel', '2026-02-18', N'Activa', 2, 2),
    (3, N'Casa', N'Calle Schell 450, Miraflores', '2026-03-22', N'Activa', 3, 3);
INSERT INTO Caracteristica_Vivienda (id_caracteristica, material_construccion, antiguedad_anios, numero_pisos, fecha_registro, id_vivienda, id_tipo_estructura) VALUES
    (1, N'Ladrillo y concreto', 25, 3, '2026-01-15', 1, 1),
    (2, N'Concreto armado', 12, 5, '2026-02-20', 2, 2),
    (3, N'Ladrillo y concreto', 8, 2, '2026-03-25', 3, 1);
INSERT INTO Evaluacion_Riesgo (id_evaluacion, puntaje_riesgo, nivel_riesgo, puntaje_estructura, puntaje_suelo, puntaje_defectos, puntaje_material, puntaje_antiguedad, puntaje_configuracion, fecha_evaluacion, observaciones, id_vivienda) VALUES
    (1, 75.00, N'Alto', 80.00, 70.00, 75.00, 80.00, 65.00, 75.00, '2026-04-01', N'La vivienda presenta condiciones que requieren atención estructural.', 1),
    (2, 45.00, N'Moderado', 50.00, 40.00, 45.00, 50.00, 35.00, 50.00, '2026-04-05', N'Se recomienda realizar mantenimiento preventivo.', 2),
    (3, 25.00, N'Bajo', 25.00, 20.00, 30.00, 25.00, 20.00, 30.00, '2026-04-10', N'La vivienda presenta condiciones generales favorables.', 3);
INSERT INTO Defecto (id_defecto, descripcion, severidad, ubicacion_defecto, fecha_reporte, id_vivienda, id_tipo_defecto) VALUES
    (1, N'Grietas visibles en una pared principal.', N'Grave', N'Sala principal', '2026-04-02', 1, 1),
    (2, N'Presencia de humedad en una pared interior.', N'Moderada', N'Dormitorio', '2026-04-06', 2, 2),
    (3, N'Fisuras en una columna de soporte.', N'Grave', N'Primer piso', '2026-04-11', 3, 3);
INSERT INTO Reporte_Danio (id_reporte_danio, tipo_danio, descripcion, severidad, fecha_reporte, evidencia_url, id_vivienda, id_evaluacion) VALUES
    (1, N'Grietas', N'Se reportan grietas en paredes después de una inspección.', N'Grave', '2026-04-12', N'https://ejemplo.com/evidencia1', 1, 1),
    (2, N'Humedad', N'Se observa humedad en una pared del dormitorio.', N'Moderada', '2026-04-13', N'https://ejemplo.com/evidencia2', 2, 2),
    (3, N'Fisuras', N'Se identifican fisuras pequeñas en una columna.', N'Leve', '2026-04-14', N'https://ejemplo.com/evidencia3', 3, 3);
INSERT INTO Evaluacion_Recomendacion (id_evaluacion_rec, estado, id_evaluacion, id_cat_recomendacion) VALUES
    (1, N'Pendiente', 1, 1),
    (2, N'Pendiente', 2, 3),
    (3, N'Aplicado', 3, 5);
INSERT INTO Medida_Prevencion (id_medida, etapa, titulo, descripcion, prioridad, id_evaluacion) VALUES
    (1, N'Antes', N'Preparar mochila de emergencia', N'Organizar agua, alimentos, linterna, radio y botiquín.', N'Alta', 1),
    (2, N'Durante', N'Identificar zonas seguras', N'Ubicarse en zonas seguras y protegerse durante el sismo.', N'Alta', 2),
    (3, N'Después', N'Verificar daños estructurales', N'Revisar posibles daños antes de volver a utilizar la vivienda.', N'Media', 3);
INSERT INTO Ruta_Evacuacion (id_ruta, punto_inicio, punto_final, descripcion, prioridad, id_evaluacion) VALUES
    (1, N'Sala principal', N'Puerta de salida', N'Desplazarse por el pasillo evitando ventanas y objetos que puedan caer.', N'Principal', 1),
    (2, N'Dormitorio', N'Patio exterior', N'Utilizar el pasillo principal para llegar al patio.', N'Alterna', 2),
    (3, N'Segundo piso', N'Escalera de evacuacion', N'Dirigirse hacia la escalera una vez que sea seguro evacuar.', N'Principal', 3);
INSERT INTO Zona_Segura (id_zona_segura, nombre_zona, descripcion, nivel_seguridad, id_evaluacion) VALUES
    (1, N'Zona segura interior', N'Area identificada lejos de ventanas y objetos que puedan caer.', N'Alto', 1),
    (2, N'Patio central', N'Espacio abierto dentro de la propiedad.', N'Alto', 2),
    (3, N'Area libre exterior', N'Espacio despejado alejado de estructuras y postes.', N'Alto', 3);
GO
