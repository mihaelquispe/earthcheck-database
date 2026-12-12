# Earthcheck — Relational and NoSQL Database Design

Database design and implementation for **Earthcheck**, the product of the startup **SeismSafe**: a service that helps homeowners and tenants in Lima, Peru, assess the **seismic risk of their homes** and get recommendations, prevention measures, evacuation routes, and safe zones.

The same domain was implemented twice to compare both approaches:

- **Relational:** SQL Server, 17 tables normalized to third normal form (3NF), with primary keys, foreign keys, a unique constraint, test data, queries, stored procedures, functions, and triggers.
- **NoSQL:** MongoDB Atlas, 17 collections with server-side `$jsonSchema` validation, indexes, test data, and aggregation queries (`$lookup`, `$group`, `$unwind`, `$project`).

Team project (3 members) for the *Database Design* course (1ASI0400) at Universidad Peruana de Ciencias Aplicadas (UPC), 2026.

![Physical entity-relationship diagram](docs/diagrams/er-physical.png)

## My contributions

- Implemented the **physical model in SQL Server**: tables, primary and foreign keys, constraints, and test data load.
- Ran and documented the **verification queries** for each of the 17 tables ([results](docs/sql-results)).
- SQL Server: query of homes with above-average risk (subquery), stored procedure `sp_ReporteRiesgoVivienda` (IF, subqueries, and `TRY...CATCH` error handling), and stored procedure `sp_ReporteRecomendaciones` (cursor and IF-ELSE).
- MongoDB: aggregation joining each home with its risk assessment (`$lookup`, `$unwind`, `$project`) and pending recommendations with their catalog title and priority.

## Data model

| Area | Tables / collections |
|---|---|
| Users | `Usuario`, `Tipo_Usuario` |
| Homes and location | `Vivienda`, `Caracteristica_Vivienda`, `Ubicacion`, `Ubigeo`, `Tipo_Suelo`, `Tipo_Estructura` |
| Risk assessment | `Evaluacion_Riesgo`, `Defecto`, `Tipo_Defecto`, `Reporte_Danio` |
| Recommendations and emergency plan | `Catalogo_Recomendacion`, `Evaluacion_Recomendacion`, `Medida_Prevencion`, `Ruta_Evacuacion`, `Zona_Segura` |

`Vivienda` (home) is the central entity. Each home can have several risk assessments, and each assessment has its own recommendations, prevention measures, evacuation routes, and safe zones.

## Repository structure

```
sql/
  01_create_and_load.sql              Tables, test data, keys and constraints (SQL Server)
  02_queries_procedures_triggers.sql  9 queries: joins, GROUP BY/HAVING, subqueries,
                                      stored procedures, functions and triggers
mongodb/
  01_create_and_load.js               17 collections with $jsonSchema validation, data and indexes
  02_queries.js                       6 queries with find() and the aggregation framework
docs/
  diagrams/                           Logical ER, physical ER and MongoDB document model
  sql-results/                        Verification query results for each table
```

## How to run

**SQL Server** (SQL Server Management Studio or Azure Data Studio):

1. Create the database: `CREATE DATABASE Earthcheck;`
2. Run `sql/01_create_and_load.sql`, then `sql/02_queries_procedures_triggers.sql`.

**MongoDB** (`mongosh` connected to a local server or MongoDB Atlas):

1. Run `mongodb/01_create_and_load.js` (it switches to the database with `use`).
2. Run `mongodb/02_queries.js`.

## Diagrams

| Logical ER | MongoDB document model |
|---|---|
| ![Logical ER diagram](docs/diagrams/er-logical.png) | ![MongoDB document model](docs/diagrams/mongodb-document-model.png) |

## Team

Gael Darío López Díaz · Mihael Rosmel Quispe Flores · María Luisa Valdivia Barrantes
