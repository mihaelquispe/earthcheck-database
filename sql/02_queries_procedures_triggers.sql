USE Earthcheck;
GO

-- Lopez Diaz, Gael Dario | Consulta 1. Perfil de riesgo de cada vivienda (consulta multitabla)
SELECT v.id_vivienda, v.direccion, ug.distrito,
       ts.nombre AS tipo_suelo, te.nombre AS tipo_estructura,
       e.puntaje_riesgo, e.nivel_riesgo
FROM Vivienda v
JOIN Ubicacion ub ON ub.id_ubicacion = v.id_ubicacion
JOIN Ubigeo ug ON ug.id_ubigeo = ub.id_ubigeo
JOIN Tipo_Suelo ts ON ts.id_tipo_suelo = ub.id_tipo_suelo
JOIN Caracteristica_Vivienda c ON c.id_vivienda = v.id_vivienda
JOIN Tipo_Estructura te ON te.id_tipo_estructura = c.id_tipo_estructura
JOIN Evaluacion_Riesgo e ON e.id_vivienda = v.id_vivienda
ORDER BY e.puntaje_riesgo DESC;
GO

-- Lopez Diaz, Gael Dario | Consulta 2. Defectos registrados por tipo (GROUP BY y HAVING)
SELECT td.nombre AS tipo_defecto,
       COUNT(d.id_defecto) AS total_defectos,
       SUM(CASE WHEN d.severidad = 'Alta' THEN 1 ELSE 0 END) AS defectos_alta
FROM Tipo_Defecto td
LEFT JOIN Defecto d ON d.id_tipo_defecto = td.id_tipo_defecto
GROUP BY td.nombre
HAVING COUNT(d.id_defecto) >= 1
ORDER BY total_defectos DESC;
GO

-- Lopez Diaz, Gael Dario | Consulta 3. Función fn_ClasificarRiesgo (función escalar con IF-ELSE)
CREATE FUNCTION dbo.fn_ClasificarRiesgo (@puntaje DECIMAL(18,0))
RETURNS VARCHAR(30)
AS
BEGIN
    DECLARE @nivel VARCHAR(30);
    IF @puntaje >= 70
        SET @nivel = 'Alto';
    ELSE IF @puntaje >= 40
        SET @nivel = 'Medio';
    ELSE
        SET @nivel = 'Bajo';
    RETURN @nivel;
END;
GO
SELECT id_evaluacion, puntaje_riesgo, nivel_riesgo AS nivel_registrado,
       dbo.fn_ClasificarRiesgo(puntaje_riesgo) AS nivel_calculado
FROM Evaluacion_Riesgo;
GO

-- Quispe Flores, Mihael Rosmel | Consulta 4. Viviendas con riesgo mayor al promedio (subconsulta)
SELECT v.id_vivienda, v.direccion, e.puntaje_riesgo, e.nivel_riesgo
FROM Vivienda v
JOIN Evaluacion_Riesgo e ON e.id_vivienda = v.id_vivienda
WHERE e.puntaje_riesgo > (SELECT AVG(puntaje_riesgo)
                          FROM Evaluacion_Riesgo)
ORDER BY e.puntaje_riesgo DESC;
GO

-- Quispe Flores, Mihael Rosmel | Consulta 5. Procedimiento sp_ReporteRiesgoVivienda (IF, subconsultas y manejo de errores)
CREATE PROCEDURE sp_ReporteRiesgoVivienda
    @id_vivienda INT
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM Vivienda WHERE id_vivienda = @id_vivienda)
            RAISERROR('La vivienda indicada no existe.', 16, 1);

        SELECT v.id_vivienda, v.direccion, e.fecha_evaluacion,
               e.puntaje_riesgo, e.nivel_riesgo,
               (SELECT COUNT(*) FROM Defecto d
                WHERE d.id_vivienda = v.id_vivienda) AS total_defectos,
               (SELECT COUNT(*) FROM Medida_Prevencion m
                WHERE m.id_evaluacion = e.id_evaluacion) AS total_medidas
        FROM Vivienda v
        JOIN Evaluacion_Riesgo e ON e.id_vivienda = v.id_vivienda
        WHERE v.id_vivienda = @id_vivienda;
    END TRY
    BEGIN CATCH
        SELECT ERROR_NUMBER() AS numero_error,
               ERROR_MESSAGE() AS mensaje_error;
    END CATCH
END;
GO
EXEC sp_ReporteRiesgoVivienda @id_vivienda = 1;   -- vivienda existente
EXEC sp_ReporteRiesgoVivienda @id_vivienda = 99;  -- vivienda inexistente
GO

-- Quispe Flores, Mihael Rosmel | Consulta 6. Procedimiento sp_ReporteRecomendaciones (cursor e IF-ELSE)
CREATE PROCEDURE sp_ReporteRecomendaciones
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @id_eval INT, @titulo VARCHAR(150),
            @prioridad VARCHAR(20), @estado VARCHAR(30),
            @por_atender INT = 0;

    DECLARE cur_rec CURSOR FOR
        SELECT er.id_evaluacion, c.titulo, c.prioridad, er.estado
        FROM Evaluacion_Recomendacion er
        JOIN Catalogo_Recomendacion c
             ON c.id_cat_recomendacion = er.id_cat_recomendacion
        ORDER BY er.id_evaluacion;

    OPEN cur_rec;
    FETCH NEXT FROM cur_rec INTO @id_eval, @titulo, @prioridad, @estado;
    WHILE @@FETCH_STATUS = 0
    BEGIN
        IF @estado = 'Completada'
            PRINT 'Evaluación ' + CAST(@id_eval AS VARCHAR(10)) + ': "'
                  + @titulo + '" ya fue completada.';
        ELSE IF @prioridad = 'Alta'
        BEGIN
            PRINT 'Evaluación ' + CAST(@id_eval AS VARCHAR(10)) + ': "'
                  + @titulo + '" (' + @estado + ') es URGENTE.';
            SET @por_atender = @por_atender + 1;
        END
        ELSE
        BEGIN
            PRINT 'Evaluación ' + CAST(@id_eval AS VARCHAR(10)) + ': "'
                  + @titulo + '" está ' + LOWER(@estado) + '.';
            SET @por_atender = @por_atender + 1;
        END
        FETCH NEXT FROM cur_rec INTO @id_eval, @titulo, @prioridad, @estado;
    END
    CLOSE cur_rec;
    DEALLOCATE cur_rec;
    PRINT 'Total de recomendaciones por atender: '
          + CAST(@por_atender AS VARCHAR(10));
END;
GO
EXEC sp_ReporteRecomendaciones;
GO

-- Valdivia Barrantes, Maria Luisa | Consulta 7. Trigger histórico tr_HistorialEvaluacion
CREATE TABLE Historial_Evaluacion (
    id_historial     INT IDENTITY(1,1) PRIMARY KEY,
    id_evaluacion    INT NOT NULL,
    puntaje_anterior DECIMAL(18,0) NOT NULL,
    puntaje_nuevo    DECIMAL(18,0) NOT NULL,
    nivel_anterior   VARCHAR(30) NOT NULL,
    nivel_nuevo      VARCHAR(30) NOT NULL,
    fecha_cambio     DATETIME NOT NULL DEFAULT GETDATE(),
    usuario_bd       VARCHAR(128) NOT NULL DEFAULT SUSER_SNAME()
);
GO
CREATE TRIGGER tr_HistorialEvaluacion
ON Evaluacion_Riesgo
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    INSERT INTO Historial_Evaluacion (id_evaluacion, puntaje_anterior,
                puntaje_nuevo, nivel_anterior, nivel_nuevo)
    SELECT d.id_evaluacion, d.puntaje_riesgo, i.puntaje_riesgo,
           d.nivel_riesgo, i.nivel_riesgo
    FROM deleted d
    JOIN inserted i ON i.id_evaluacion = d.id_evaluacion
    WHERE d.puntaje_riesgo <> i.puntaje_riesgo
       OR d.nivel_riesgo <> i.nivel_riesgo;
END;
GO
UPDATE Evaluacion_Riesgo
SET puntaje_riesgo = 72, nivel_riesgo = 'Alto'
WHERE id_evaluacion = 2;

SELECT * FROM Historial_Evaluacion;
GO

-- Valdivia Barrantes, Maria Luisa | Consulta 8. Trigger de control tr_ControlSeveridadDefecto
CREATE TRIGGER tr_ControlSeveridadDefecto
ON Defecto
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    IF EXISTS (SELECT 1 FROM inserted
               WHERE severidad NOT IN ('Alta', 'Media', 'Baja'))
    BEGIN
        ROLLBACK TRANSACTION;
        RAISERROR('Severidad no válida. Use Alta, Media o Baja.', 16, 1);
    END
END;
GO
BEGIN TRY
    INSERT INTO Defecto (id_defecto, descripcion, severidad, ubicacion_defecto,
                         fecha_reporte, id_vivienda, id_tipo_defecto)
    VALUES (4, 'Prueba de control', 'Crítica', 'Cocina', '2026-11-30', 1, 1);
END TRY
BEGIN CATCH
    SELECT ERROR_MESSAGE() AS mensaje_error;
END CATCH;

SELECT * FROM Defecto;   -- el defecto 4 no se registró
GO

-- Valdivia Barrantes, Maria Luisa | Consulta 9. Función fn_PlanPrevencionVivienda (función con valores de tabla)
CREATE FUNCTION dbo.fn_PlanPrevencionVivienda (@id_vivienda INT)
RETURNS TABLE
AS
RETURN (
    SELECT e.id_vivienda, e.nivel_riesgo, m.etapa,
           m.titulo, m.prioridad
    FROM Evaluacion_Riesgo e
    JOIN Medida_Prevencion m ON m.id_evaluacion = e.id_evaluacion
    WHERE e.id_vivienda = @id_vivienda
);
GO
SELECT * FROM dbo.fn_PlanPrevencionVivienda(1);
GO