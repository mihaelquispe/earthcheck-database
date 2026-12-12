# Earthcheck — Relational and NoSQL Database Design

Database design and implementation for **Earthcheck**, the product of the startup **SeismSafe**: a service that helps homeowners and tenants in Lima, Peru, assess the **seismic risk of their homes** and get recommendations, prevention measures, evacuation routes, and safe zones.

The same domain was implemented twice to compare both approaches:

- **Relational:** SQL Server, 17 tables normalized to third normal form (3NF), with primary keys, foreign keys, `CHECK` and `UNIQUE` constraints, test data, queries, stored procedures, functions, and triggers.
- **NoSQL:** MongoDB Atlas, 17 collections with server-side `$jsonSchema` validation, indexes, test data, and aggregation queries (`$lookup`, `$group`, `$unwind`, `$project`).

Based on a project for the *Database Design* course (1ASI0400) at Universidad Peruana de Ciencias Aplicadas (UPC), 2026.

![Physical entity-relationship diagram](docs/diagrams/er-physical.png)

## What this version includes

This project started as a course assignment at UPC. This repository is my reworked version, where I reviewed the whole design and fixed the inconsistencies between the relational and the NoSQL models:

- **One source of truth for the business rules.** Both databases now accept exactly the same values (risk levels, severities, statuses, priorities, evacuation stages), enforced with `CHECK` constraints in SQL Server and `$jsonSchema` validators in MongoDB.
- **Identical test data in both databases**, with every reference resolving to an existing record (no orphan IDs).
- **Correct data types:** coordinates stored as `DECIMAL(9,6)` (they were being rounded to whole degrees) and scores as `DECIMAL(5,2)` with a 0–100 range.
- **Uniqueness rules aligned:** one location per home, one characteristics record per home, and unique user e-mails in both models.
- **Self-contained scripts:** the SQL script creates the database, tables, keys, constraints and data in one run; the MongoDB script creates validated collections, loads data and builds indexes.
- **Consistent risk scale** used by the classification function and the data: Low (0–29), Moderate (30–49), High (50–79), Very high (80–100).
- **A trigger for a rule a `CHECK` cannot express:** a defect cannot be reported before the home was registered.

The scripts were validated by loading the schema and data into a test engine: every constraint, foreign key and unique rule accepts the test data and rejects invalid rows.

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
  01_create_and_load.sql              Database, tables, keys, constraints and test data (SQL Server)
  02_queries_procedures_triggers.sql  9 queries: joins, GROUP BY/HAVING, subqueries,
                                      stored procedures, functions and triggers
mongodb/
  01_create_and_load.js               17 collections with $jsonSchema validation, data and indexes
  02_queries.js                       6 queries with find() and the aggregation framework
docs/
  diagrams/                           Logical ER, physical ER and MongoDB document model
```

## How to run

**SQL Server** (SQL Server Management Studio or Azure Data Studio):

1. Run `sql/01_create_and_load.sql` (it creates the `Earthcheck` database if it does not exist).
2. Run `sql/02_queries_procedures_triggers.sql`.

**MongoDB** (`mongosh` connected to a local server or MongoDB Atlas):

1. Run `mongodb/01_create_and_load.js` (it creates the `Earthcheck` database with `use`).
2. Run `mongodb/02_queries.js`.

## Diagrams

| Logical ER | MongoDB document model |
|---|---|
| ![Logical ER diagram](docs/diagrams/er-logical.png) | ![MongoDB document model](docs/diagrams/mongodb-document-model.png) |
