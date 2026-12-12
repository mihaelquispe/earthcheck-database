USE [Earthcheck]
GO
/****** Objeto: Table [dbo].[Caracteristica_Vivienda] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Caracteristica_Vivienda](
	[id_caracteristica] [int] NOT NULL,
	[material_construccion] [varchar](100) NOT NULL,
	[antiguedad_anios] [int] NOT NULL,
	[numero_pisos] [int] NOT NULL,
	[fecha_registro] [date] NOT NULL,
	[id_vivienda] [int] NOT NULL,
	[id_tipo_estructura] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_caracteristica] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Catalogo_Recomendacion] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Catalogo_Recomendacion](
	[id_cat_recomendacion] [int] NOT NULL,
	[titulo] [varchar](150) NOT NULL,
	[descripcion] [varchar](1000) NOT NULL,
	[prioridad] [varchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_cat_recomendacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Defecto] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Defecto](
	[id_defecto] [int] NOT NULL,
	[descripcion] [varchar](500) NOT NULL,
	[severidad] [varchar](20) NOT NULL,
	[ubicacion_defecto] [varchar](150) NOT NULL,
	[fecha_reporte] [date] NOT NULL,
	[id_vivienda] [int] NOT NULL,
	[id_tipo_defecto] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_defecto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Evaluacion_Recomendacion] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Evaluacion_Recomendacion](
	[id_evaluacion_rec] [int] NOT NULL,
	[estado] [varchar](30) NOT NULL,
	[id_evaluacion] [int] NOT NULL,
	[id_cat_recomendacion] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_evaluacion_rec] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Evaluacion_Riesgo] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Evaluacion_Riesgo](
	[id_evaluacion] [int] NOT NULL,
	[puntaje_riesgo] [decimal](18, 0) NOT NULL,
	[nivel_riesgo] [varchar](30) NOT NULL,
	[puntaje_estructura] [decimal](18, 0) NOT NULL,
	[puntaje_suelo] [decimal](18, 0) NOT NULL,
	[puntaje_defectos] [decimal](18, 0) NOT NULL,
	[puntaje_material] [decimal](18, 0) NOT NULL,
	[puntaje_antiguedad] [decimal](18, 0) NOT NULL,
	[puntaje_configuracion] [decimal](18, 0) NOT NULL,
	[fecha_evaluacion] [date] NOT NULL,
	[observaciones] [varchar](1000) NOT NULL,
	[id_vivienda] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_evaluacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Medida_Prevencion] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Medida_Prevencion](
	[id_medida] [int] NOT NULL,
	[etapa] [varchar](30) NOT NULL,
	[titulo] [varchar](150) NOT NULL,
	[descripcion] [varchar](1000) NOT NULL,
	[prioridad] [varchar](20) NOT NULL,
	[id_evaluacion] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_medida] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Reporte_Danio] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Reporte_Danio](
	[id_reporte_danio] [int] NOT NULL,
	[tipo_danio] [varchar](100) NOT NULL,
	[descripcion] [varchar](1000) NOT NULL,
	[severidad] [varchar](20) NOT NULL,
	[fecha_reporte] [date] NOT NULL,
	[evidencia_url] [varchar](2048) NOT NULL,
	[id_vivienda] [int] NOT NULL,
	[id_evaluacion] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_reporte_danio] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Ruta_Evacuacion] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Ruta_Evacuacion](
	[id_ruta] [int] NOT NULL,
	[punto_inicio] [varchar](200) NOT NULL,
	[punto_final] [varchar](200) NOT NULL,
	[descripcion] [varchar](1000) NOT NULL,
	[prioridad] [varchar](20) NOT NULL,
	[id_evaluacion] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_ruta] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Tipo_Defecto] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tipo_Defecto](
	[id_tipo_defecto] [int] NOT NULL,
	[nombre] [varchar](100) NOT NULL,
	[descripcion] [varchar](500) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_tipo_defecto] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Tipo_Estructura] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tipo_Estructura](
	[id_tipo_estructura] [int] NOT NULL,
	[nombre] [varchar](100) NOT NULL,
	[descripcion] [varchar](500) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_tipo_estructura] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Tipo_Suelo] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tipo_Suelo](
	[id_tipo_suelo] [int] NOT NULL,
	[nombre] [varchar](100) NOT NULL,
	[descripcion] [varchar](500) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_tipo_suelo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Tipo_usuario] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Tipo_usuario](
	[id_tipousuario] [int] NOT NULL,
	[nombre_rol] [varchar](50) NOT NULL,
	[descripcion] [varchar](300) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_tipousuario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Ubicacion] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Ubicacion](
	[id_ubicacion] [int] NOT NULL,
	[latitud] [decimal](18, 0) NOT NULL,
	[longitud] [decimal](18, 0) NOT NULL,
	[id_ubigeo] [int] NOT NULL,
	[id_tipo_suelo] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_ubicacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Ubigeo] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Ubigeo](
	[id_ubigeo] [int] NOT NULL,
	[departamento] [varchar](100) NOT NULL,
	[provincia] [varchar](100) NOT NULL,
	[distrito] [varchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_ubigeo] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Usuario] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Usuario](
	[id_usuario] [int] NOT NULL,
	[nombres] [varchar](100) NOT NULL,
	[apellidos] [varchar](100) NOT NULL,
	[correo] [varchar](254) NOT NULL,
	[contrasena] [varchar](255) NOT NULL,
	[fecha_registro] [date] NOT NULL,
	[estado] [varchar](20) NOT NULL,
	[id_tipousuario] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_usuario] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[VIvienda] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[VIvienda](
	[id_vivienda] [int] NOT NULL,
	[tipo_inmueble] [varchar](50) NOT NULL,
	[direccion] [varchar](250) NOT NULL,
	[fecha_registro] [date] NOT NULL,
	[estado] [varchar](20) NOT NULL,
	[id_usuario] [int] NOT NULL,
	[id_ubicacion] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_vivienda] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Objeto: Table [dbo].[Zona_Segura] Fecha de script: 30/11/2026 11:22:14 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Zona_Segura](
	[id_zona_segura] [int] NOT NULL,
	[nombre_zona] [varchar](150) NOT NULL,
	[descripcion] [varchar](1000) NOT NULL,
	[nivel_seguridad] [varchar](30) NOT NULL,
	[id_evaluacion] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id_zona_segura] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
INSERT [dbo].[Caracteristica_Vivienda] ([id_caracteristica], [material_construccion], [antiguedad_anios], [numero_pisos], [fecha_registro], [id_vivienda], [id_tipo_estructura]) VALUES (1, N'Ladrillo y concreto', 25, 3, CAST(N'2026-01-15' AS Date), 1, 1)
INSERT [dbo].[Caracteristica_Vivienda] ([id_caracteristica], [material_construccion], [antiguedad_anios], [numero_pisos], [fecha_registro], [id_vivienda], [id_tipo_estructura]) VALUES (2, N'Concreto armado', 12, 5, CAST(N'2026-02-20' AS Date), 2, 2)
INSERT [dbo].[Caracteristica_Vivienda] ([id_caracteristica], [material_construccion], [antiguedad_anios], [numero_pisos], [fecha_registro], [id_vivienda], [id_tipo_estructura]) VALUES (3, N'Ladrillo y concreto', 8, 2, CAST(N'2026-03-25' AS Date), 3, 1)
GO
INSERT [dbo].[Catalogo_Recomendacion] ([id_cat_recomendacion], [titulo], [descripcion], [prioridad]) VALUES (1, N'Reforzar muros estructurales', N'Solicitar una evaluación profesional para determinar la necesidad de reforzar los muros de la vivienda.', N'Alta')
INSERT [dbo].[Catalogo_Recomendacion] ([id_cat_recomendacion], [titulo], [descripcion], [prioridad]) VALUES (2, N'Evaluar columnas y vigas', N'Contratar un especialista para verificar la resistencia y el estado de las columnas y vigas.', N'Alta')
INSERT [dbo].[Catalogo_Recomendacion] ([id_cat_recomendacion], [titulo], [descripcion], [prioridad]) VALUES (3, N'Asegurar muebles', N'Fijar estantes, armarios y muebles altos a las paredes para evitar que se desplomen durante un sismo.', N'Media')
INSERT [dbo].[Catalogo_Recomendacion] ([id_cat_recomendacion], [titulo], [descripcion], [prioridad]) VALUES (4, N'Preparar mochila de emergencia', N'Contar con agua, alimentos no perecibles, linterna, radio, botiquín y documentos importantes.', N'Alta')
INSERT [dbo].[Catalogo_Recomendacion] ([id_cat_recomendacion], [titulo], [descripcion], [prioridad]) VALUES (5, N'Identificar zonas seguras', N'Reconocer las zonas estructuralmente seguras y las rutas de evacuación de la vivienda.', N'Alta')
INSERT [dbo].[Catalogo_Recomendacion] ([id_cat_recomendacion], [titulo], [descripcion], [prioridad]) VALUES (6, N'Revisar instalaciones eléctricas', N'Verificar las conexiones eléctricas y corregir instalaciones deterioradas para reducir riesgos.', N'Media')
GO
INSERT [dbo].[Defecto] ([id_defecto], [descripcion], [severidad], [ubicacion_defecto], [fecha_reporte], [id_vivienda], [id_tipo_defecto]) VALUES (1, N'Grietas visibles en una pared principal.', N'Alta', N'Sala principal', CAST(N'2026-04-02' AS Date), 1, 1)
INSERT [dbo].[Defecto] ([id_defecto], [descripcion], [severidad], [ubicacion_defecto], [fecha_reporte], [id_vivienda], [id_tipo_defecto]) VALUES (2, N'Presencia de humedad en una pared interior.', N'Media', N'Dormitorio', CAST(N'2026-04-06' AS Date), 2, 2)
INSERT [dbo].[Defecto] ([id_defecto], [descripcion], [severidad], [ubicacion_defecto], [fecha_reporte], [id_vivienda], [id_tipo_defecto]) VALUES (3, N'Fisuras en una columna de soporte.', N'Alta', N'Primer piso', CAST(N'2026-04-11' AS Date), 3, 3)
GO
INSERT [dbo].[Evaluacion_Recomendacion] ([id_evaluacion_rec], [estado], [id_evaluacion], [id_cat_recomendacion]) VALUES (1, N'Pendiente', 1, 1)
INSERT [dbo].[Evaluacion_Recomendacion] ([id_evaluacion_rec], [estado], [id_evaluacion], [id_cat_recomendacion]) VALUES (2, N'En proceso', 2, 3)
INSERT [dbo].[Evaluacion_Recomendacion] ([id_evaluacion_rec], [estado], [id_evaluacion], [id_cat_recomendacion]) VALUES (3, N'Completada', 3, 5)
GO
INSERT [dbo].[Evaluacion_Riesgo] ([id_evaluacion], [puntaje_riesgo], [nivel_riesgo], [puntaje_estructura], [puntaje_suelo], [puntaje_defectos], [puntaje_material], [puntaje_antiguedad], [puntaje_configuracion], [fecha_evaluacion], [observaciones], [id_vivienda]) VALUES (1, CAST(75 AS Decimal(18, 0)), N'Alto', CAST(80 AS Decimal(18, 0)), CAST(70 AS Decimal(18, 0)), CAST(75 AS Decimal(18, 0)), CAST(80 AS Decimal(18, 0)), CAST(65 AS Decimal(18, 0)), CAST(75 AS Decimal(18, 0)), CAST(N'2026-04-01' AS Date), N'La vivienda presenta condiciones que requieren atención estructural.', 1)
INSERT [dbo].[Evaluacion_Riesgo] ([id_evaluacion], [puntaje_riesgo], [nivel_riesgo], [puntaje_estructura], [puntaje_suelo], [puntaje_defectos], [puntaje_material], [puntaje_antiguedad], [puntaje_configuracion], [fecha_evaluacion], [observaciones], [id_vivienda]) VALUES (2, CAST(45 AS Decimal(18, 0)), N'Medio', CAST(50 AS Decimal(18, 0)), CAST(40 AS Decimal(18, 0)), CAST(45 AS Decimal(18, 0)), CAST(50 AS Decimal(18, 0)), CAST(35 AS Decimal(18, 0)), CAST(50 AS Decimal(18, 0)), CAST(N'2026-04-05' AS Date), N'Se recomienda realizar mantenimiento preventivo.', 2)
INSERT [dbo].[Evaluacion_Riesgo] ([id_evaluacion], [puntaje_riesgo], [nivel_riesgo], [puntaje_estructura], [puntaje_suelo], [puntaje_defectos], [puntaje_material], [puntaje_antiguedad], [puntaje_configuracion], [fecha_evaluacion], [observaciones], [id_vivienda]) VALUES (3, CAST(25 AS Decimal(18, 0)), N'Bajo', CAST(25 AS Decimal(18, 0)), CAST(20 AS Decimal(18, 0)), CAST(30 AS Decimal(18, 0)), CAST(25 AS Decimal(18, 0)), CAST(20 AS Decimal(18, 0)), CAST(30 AS Decimal(18, 0)), CAST(N'2026-04-10' AS Date), N'La vivienda presenta condiciones generales favorables.', 3)
GO
INSERT [dbo].[Medida_Prevencion] ([id_medida], [etapa], [titulo], [descripcion], [prioridad], [id_evaluacion]) VALUES (1, N'Antes', N'Preparar mochila de emergencia', N'Organizar agua, alimentos, linterna, radio y botiquín.', N'Alta', 1)
INSERT [dbo].[Medida_Prevencion] ([id_medida], [etapa], [titulo], [descripcion], [prioridad], [id_evaluacion]) VALUES (2, N'Durante', N'Identificar zonas seguras', N'Ubicarse en zonas seguras y protegerse durante el sismo.', N'Alta', 2)
INSERT [dbo].[Medida_Prevencion] ([id_medida], [etapa], [titulo], [descripcion], [prioridad], [id_evaluacion]) VALUES (3, N'Despues', N'Verificar daños estructurales', N'Revisar posibles daños antes de volver a utilizar la vivienda.', N'Media', 3)
GO
INSERT [dbo].[Reporte_Danio] ([id_reporte_danio], [tipo_danio], [descripcion], [severidad], [fecha_reporte], [evidencia_url], [id_vivienda], [id_evaluacion]) VALUES (1, N'Grietas', N'Se reportan grietas en paredes después de una inspección.', N'Alta', CAST(N'2026-04-12' AS Date), N'https://ejemplo.com/evidencia1', 1, 1)
INSERT [dbo].[Reporte_Danio] ([id_reporte_danio], [tipo_danio], [descripcion], [severidad], [fecha_reporte], [evidencia_url], [id_vivienda], [id_evaluacion]) VALUES (2, N'Humedad', N'Se observa humedad en una pared del dormitorio.', N'Media', CAST(N'2026-04-13' AS Date), N'https://ejemplo.com/evidencia2', 2, 2)
INSERT [dbo].[Reporte_Danio] ([id_reporte_danio], [tipo_danio], [descripcion], [severidad], [fecha_reporte], [evidencia_url], [id_vivienda], [id_evaluacion]) VALUES (3, N'Fisuras', N'Se identifican fisuras pequeñas en una columna.', N'Baja', CAST(N'2026-04-14' AS Date), N'https://ejemplo.com/evidencia3', 3, 3)
GO
INSERT [dbo].[Ruta_Evacuacion] ([id_ruta], [punto_inicio], [punto_final], [descripcion], [prioridad], [id_evaluacion]) VALUES (1, N'Sala principal', N'Puerta de salida', N'Desplazarse por el pasillo evitando ventanas y objetos que puedan caer.', N'Alta', 1)
INSERT [dbo].[Ruta_Evacuacion] ([id_ruta], [punto_inicio], [punto_final], [descripcion], [prioridad], [id_evaluacion]) VALUES (2, N'Dormitorio', N'Patio exterior', N'Utilizar el pasillo principal para llegar al patio.', N'Media', 2)
INSERT [dbo].[Ruta_Evacuacion] ([id_ruta], [punto_inicio], [punto_final], [descripcion], [prioridad], [id_evaluacion]) VALUES (3, N'Segundo piso', N'Escalera de evacuacion', N'Dirigirse hacia la escalera una vez que sea seguro evacuar.', N'Alta', 3)
GO
INSERT [dbo].[Tipo_Defecto] ([id_tipo_defecto], [nombre], [descripcion]) VALUES (1, N'Grietas en muros', N'Fisuras o grietas presentes en paredes de la vivienda.')
INSERT [dbo].[Tipo_Defecto] ([id_tipo_defecto], [nombre], [descripcion]) VALUES (2, N'Humedad', N'Presencia de humedad que puede deteriorar los materiales de construcción.')
INSERT [dbo].[Tipo_Defecto] ([id_tipo_defecto], [nombre], [descripcion]) VALUES (3, N'Columnas debilitadas', N'Columnas con deterioro, fisuras o daños que pueden comprometer su resistencia.')
INSERT [dbo].[Tipo_Defecto] ([id_tipo_defecto], [nombre], [descripcion]) VALUES (4, N'Asentamiento', N'Hundimiento o desplazamiento de partes de la cimentación.')
INSERT [dbo].[Tipo_Defecto] ([id_tipo_defecto], [nombre], [descripcion]) VALUES (5, N'Techo deteriorado', N'Deterioro o debilitamiento de los elementos que conforman el techo.')
GO
INSERT [dbo].[Tipo_Estructura] ([id_tipo_estructura], [nombre], [descripcion]) VALUES (1, N'Albañilería confinada', N'Construcción con muros de ladrillo reforzados con columnas y vigas de concreto.')
INSERT [dbo].[Tipo_Estructura] ([id_tipo_estructura], [nombre], [descripcion]) VALUES (2, N'Concreto armado', N'Estructura construida con columnas, vigas y losas de concreto reforzado con acero.')
INSERT [dbo].[Tipo_Estructura] ([id_tipo_estructura], [nombre], [descripcion]) VALUES (3, N'Adobe', N'Construcción tradicional con bloques de tierra compactada.')
INSERT [dbo].[Tipo_Estructura] ([id_tipo_estructura], [nombre], [descripcion]) VALUES (4, N'Albañilería no confinada', N'Construcción de muros de ladrillo sin confinamiento estructural adecuado.')
GO
INSERT [dbo].[Tipo_Suelo] ([id_tipo_suelo], [nombre], [descripcion]) VALUES (1, N'Rocoso', N'Suelo compuesto principalmente por roca, generalmente presenta buena capacidad de soporte.')
INSERT [dbo].[Tipo_Suelo] ([id_tipo_suelo], [nombre], [descripcion]) VALUES (2, N'Gravoso', N'Suelo compuesto por gravas y partículas gruesas.')
INSERT [dbo].[Tipo_Suelo] ([id_tipo_suelo], [nombre], [descripcion]) VALUES (3, N'Arenoso', N'Suelo compuesto principalmente por arena, puede presentar riesgo de licuefacción dependiendo de sus condiciones.')
INSERT [dbo].[Tipo_Suelo] ([id_tipo_suelo], [nombre], [descripcion]) VALUES (4, N'Arcilloso', N'Suelo compuesto por partículas finas de arcilla.')
INSERT [dbo].[Tipo_Suelo] ([id_tipo_suelo], [nombre], [descripcion]) VALUES (5, N'Relleno artificial', N'Terreno formado por materiales de relleno que pueden presentar asentamientos y baja estabilidad.')
GO
INSERT [dbo].[Tipo_usuario] ([id_tipousuario], [nombre_rol], [descripcion]) VALUES (1, N'Propietario', N'Usuario propietario de una vivienda registrada en la aplicación.')
INSERT [dbo].[Tipo_usuario] ([id_tipousuario], [nombre_rol], [descripcion]) VALUES (2, N'Inquilino', N'Usuario que alquila y reside en una vivienda.')
INSERT [dbo].[Tipo_usuario] ([id_tipousuario], [nombre_rol], [descripcion]) VALUES (3, N'Administrador', N'Usuario encargado de gestionar y supervisar la plataforma.')
GO
INSERT [dbo].[Ubicacion] ([id_ubicacion], [latitud], [longitud], [id_ubigeo], [id_tipo_suelo]) VALUES (1, CAST(-12 AS Decimal(18, 0)), CAST(-77 AS Decimal(18, 0)), 1, 3)
INSERT [dbo].[Ubicacion] ([id_ubicacion], [latitud], [longitud], [id_ubigeo], [id_tipo_suelo]) VALUES (2, CAST(-12 AS Decimal(18, 0)), CAST(-77 AS Decimal(18, 0)), 2, 4)
INSERT [dbo].[Ubicacion] ([id_ubicacion], [latitud], [longitud], [id_ubigeo], [id_tipo_suelo]) VALUES (3, CAST(-12 AS Decimal(18, 0)), CAST(-77 AS Decimal(18, 0)), 3, 1)
GO
INSERT [dbo].[Ubigeo] ([id_ubigeo], [departamento], [provincia], [distrito]) VALUES (1, N'Lima', N'Lima', N'Magdalena del Mar')
INSERT [dbo].[Ubigeo] ([id_ubigeo], [departamento], [provincia], [distrito]) VALUES (2, N'Lima', N'Lima', N'San Miguel')
INSERT [dbo].[Ubigeo] ([id_ubigeo], [departamento], [provincia], [distrito]) VALUES (3, N'Lima', N'Lima', N'Miraflores')
GO
INSERT [dbo].[Usuario] ([id_usuario], [nombres], [apellidos], [correo], [contrasena], [fecha_registro], [estado], [id_tipousuario]) VALUES (1, N'Carlos', N'Ramírez Torres', N'carlos@gmail.com', N'hash_ejemplo_001', CAST(N'2026-01-10' AS Date), N'Activo', 1)
INSERT [dbo].[Usuario] ([id_usuario], [nombres], [apellidos], [correo], [contrasena], [fecha_registro], [estado], [id_tipousuario]) VALUES (2, N'Lucía', N'Fernández Soto', N'lucia@gmail.com', N'hash_ejemplo_002', CAST(N'2026-02-15' AS Date), N'Activo', 2)
INSERT [dbo].[Usuario] ([id_usuario], [nombres], [apellidos], [correo], [contrasena], [fecha_registro], [estado], [id_tipousuario]) VALUES (3, N'Andrés', N'Gutiérrez Pérez', N'andres@gmail.com', N'hash_ejemplo_003', CAST(N'2026-03-20' AS Date), N'Activo', 1)
GO
INSERT [dbo].[VIvienda] ([id_vivienda], [tipo_inmueble], [direccion], [fecha_registro], [estado], [id_usuario], [id_ubicacion]) VALUES (1, N'Casa', N'Av. Brasil 3500, Magdalena del Mar', CAST(N'2026-01-12' AS Date), N'Activa', 1, 1)
INSERT [dbo].[VIvienda] ([id_vivienda], [tipo_inmueble], [direccion], [fecha_registro], [estado], [id_usuario], [id_ubicacion]) VALUES (2, N'Departamento', N'Av. La Marina 2200, San Miguel', CAST(N'2026-02-18' AS Date), N'Activa', 2, 2)
INSERT [dbo].[VIvienda] ([id_vivienda], [tipo_inmueble], [direccion], [fecha_registro], [estado], [id_usuario], [id_ubicacion]) VALUES (3, N'Casa', N'Calle Schell 450, Miraflores', CAST(N'2026-03-22' AS Date), N'Activa', 3, 3)
GO
INSERT [dbo].[Zona_Segura] ([id_zona_segura], [nombre_zona], [descripcion], [nivel_seguridad], [id_evaluacion]) VALUES (1, N'Zona segura interior', N'Area identificada lejos de ventanas y objetos que puedan caer.', N'Alta', 1)
INSERT [dbo].[Zona_Segura] ([id_zona_segura], [nombre_zona], [descripcion], [nivel_seguridad], [id_evaluacion]) VALUES (2, N'Patio central', N'Espacio abierto dentro de la propiedad.', N'Alta', 2)
INSERT [dbo].[Zona_Segura] ([id_zona_segura], [nombre_zona], [descripcion], [nivel_seguridad], [id_evaluacion]) VALUES (3, N'Area libre exterior', N'Espacio despejado alejado de estructuras y postes.', N'Alta', 3)
GO
/****** Objeto: Index [UQ_VIvienda_id_ubicacion] Fecha de script: 30/11/2026 11:22:14 ******/
ALTER TABLE [dbo].[VIvienda] ADD  CONSTRAINT [UQ_VIvienda_id_ubicacion] UNIQUE NONCLUSTERED 
(
	[id_ubicacion] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Caracteristica_Vivienda]  WITH CHECK ADD  CONSTRAINT [FK_Tipo_Estructura_TO_Caracteristica_Vivienda] FOREIGN KEY([id_tipo_estructura])
REFERENCES [dbo].[Tipo_Estructura] ([id_tipo_estructura])
GO
ALTER TABLE [dbo].[Caracteristica_Vivienda] CHECK CONSTRAINT [FK_Tipo_Estructura_TO_Caracteristica_Vivienda]
GO
ALTER TABLE [dbo].[Caracteristica_Vivienda]  WITH CHECK ADD  CONSTRAINT [FK_VIvienda_TO_Caracteristica_Vivienda] FOREIGN KEY([id_vivienda])
REFERENCES [dbo].[VIvienda] ([id_vivienda])
GO
ALTER TABLE [dbo].[Caracteristica_Vivienda] CHECK CONSTRAINT [FK_VIvienda_TO_Caracteristica_Vivienda]
GO
ALTER TABLE [dbo].[Defecto]  WITH CHECK ADD  CONSTRAINT [FK_Tipo_Defecto_TO_Defecto] FOREIGN KEY([id_tipo_defecto])
REFERENCES [dbo].[Tipo_Defecto] ([id_tipo_defecto])
GO
ALTER TABLE [dbo].[Defecto] CHECK CONSTRAINT [FK_Tipo_Defecto_TO_Defecto]
GO
ALTER TABLE [dbo].[Defecto]  WITH CHECK ADD  CONSTRAINT [FK_VIvienda_TO_Defecto] FOREIGN KEY([id_vivienda])
REFERENCES [dbo].[VIvienda] ([id_vivienda])
GO
ALTER TABLE [dbo].[Defecto] CHECK CONSTRAINT [FK_VIvienda_TO_Defecto]
GO
ALTER TABLE [dbo].[Evaluacion_Recomendacion]  WITH CHECK ADD  CONSTRAINT [FK_Catalogo_Recomendacion_TO_Evaluacion_Recomendacion] FOREIGN KEY([id_cat_recomendacion])
REFERENCES [dbo].[Catalogo_Recomendacion] ([id_cat_recomendacion])
GO
ALTER TABLE [dbo].[Evaluacion_Recomendacion] CHECK CONSTRAINT [FK_Catalogo_Recomendacion_TO_Evaluacion_Recomendacion]
GO
ALTER TABLE [dbo].[Evaluacion_Recomendacion]  WITH CHECK ADD  CONSTRAINT [FK_Evaluacion_Riesgo_TO_Evaluacion_Recomendacion] FOREIGN KEY([id_evaluacion])
REFERENCES [dbo].[Evaluacion_Riesgo] ([id_evaluacion])
GO
ALTER TABLE [dbo].[Evaluacion_Recomendacion] CHECK CONSTRAINT [FK_Evaluacion_Riesgo_TO_Evaluacion_Recomendacion]
GO
ALTER TABLE [dbo].[Evaluacion_Riesgo]  WITH CHECK ADD  CONSTRAINT [FK_VIvienda_TO_Evaluacion_Riesgo] FOREIGN KEY([id_vivienda])
REFERENCES [dbo].[VIvienda] ([id_vivienda])
GO
ALTER TABLE [dbo].[Evaluacion_Riesgo] CHECK CONSTRAINT [FK_VIvienda_TO_Evaluacion_Riesgo]
GO
ALTER TABLE [dbo].[Medida_Prevencion]  WITH CHECK ADD  CONSTRAINT [FK_Evaluacion_Riesgo_TO_Medida_Prevencion] FOREIGN KEY([id_evaluacion])
REFERENCES [dbo].[Evaluacion_Riesgo] ([id_evaluacion])
GO
ALTER TABLE [dbo].[Medida_Prevencion] CHECK CONSTRAINT [FK_Evaluacion_Riesgo_TO_Medida_Prevencion]
GO
ALTER TABLE [dbo].[Reporte_Danio]  WITH CHECK ADD  CONSTRAINT [FK_Evaluacion_Riesgo_TO_Reporte_Danio] FOREIGN KEY([id_evaluacion])
REFERENCES [dbo].[Evaluacion_Riesgo] ([id_evaluacion])
GO
ALTER TABLE [dbo].[Reporte_Danio] CHECK CONSTRAINT [FK_Evaluacion_Riesgo_TO_Reporte_Danio]
GO
ALTER TABLE [dbo].[Reporte_Danio]  WITH CHECK ADD  CONSTRAINT [FK_VIvienda_TO_Reporte_Danio] FOREIGN KEY([id_vivienda])
REFERENCES [dbo].[VIvienda] ([id_vivienda])
GO
ALTER TABLE [dbo].[Reporte_Danio] CHECK CONSTRAINT [FK_VIvienda_TO_Reporte_Danio]
GO
ALTER TABLE [dbo].[Ruta_Evacuacion]  WITH CHECK ADD  CONSTRAINT [FK_Evaluacion_Riesgo_TO_Ruta_Evacuacion] FOREIGN KEY([id_evaluacion])
REFERENCES [dbo].[Evaluacion_Riesgo] ([id_evaluacion])
GO
ALTER TABLE [dbo].[Ruta_Evacuacion] CHECK CONSTRAINT [FK_Evaluacion_Riesgo_TO_Ruta_Evacuacion]
GO
ALTER TABLE [dbo].[Ubicacion]  WITH CHECK ADD  CONSTRAINT [FK_Tipo_Suelo_TO_Ubicación] FOREIGN KEY([id_tipo_suelo])
REFERENCES [dbo].[Tipo_Suelo] ([id_tipo_suelo])
GO
ALTER TABLE [dbo].[Ubicacion] CHECK CONSTRAINT [FK_Tipo_Suelo_TO_Ubicación]
GO
ALTER TABLE [dbo].[Ubicacion]  WITH CHECK ADD  CONSTRAINT [FK_Ubigeo_TO_Ubicación] FOREIGN KEY([id_ubigeo])
REFERENCES [dbo].[Ubigeo] ([id_ubigeo])
GO
ALTER TABLE [dbo].[Ubicacion] CHECK CONSTRAINT [FK_Ubigeo_TO_Ubicación]
GO
ALTER TABLE [dbo].[Usuario]  WITH CHECK ADD  CONSTRAINT [FK_Tipo_usuario_TO_Usuario] FOREIGN KEY([id_tipousuario])
REFERENCES [dbo].[Tipo_usuario] ([id_tipousuario])
GO
ALTER TABLE [dbo].[Usuario] CHECK CONSTRAINT [FK_Tipo_usuario_TO_Usuario]
GO
ALTER TABLE [dbo].[VIvienda]  WITH CHECK ADD  CONSTRAINT [FK_Ubicación_TO_VIvienda] FOREIGN KEY([id_ubicacion])
REFERENCES [dbo].[Ubicacion] ([id_ubicacion])
GO
ALTER TABLE [dbo].[VIvienda] CHECK CONSTRAINT [FK_Ubicación_TO_VIvienda]
GO
ALTER TABLE [dbo].[VIvienda]  WITH CHECK ADD  CONSTRAINT [FK_Usuario_TO_VIvienda] FOREIGN KEY([id_usuario])
REFERENCES [dbo].[Usuario] ([id_usuario])
GO
ALTER TABLE [dbo].[VIvienda] CHECK CONSTRAINT [FK_Usuario_TO_VIvienda]
GO
ALTER TABLE [dbo].[Zona_Segura]  WITH CHECK ADD  CONSTRAINT [FK_Evaluacion_Riesgo_TO_Zona_Segura] FOREIGN KEY([id_evaluacion])
REFERENCES [dbo].[Evaluacion_Riesgo] ([id_evaluacion])
GO
ALTER TABLE [dbo].[Zona_Segura] CHECK CONSTRAINT [FK_Evaluacion_Riesgo_TO_Zona_Segura]
GO
