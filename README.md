# Taxi Service Management Database

A university database-course project implemented in PostgreSQL.

## Project goal

Model the core data of a taxi service: passengers request rides, drivers receive offers, accepted rides are assigned to a vehicle, and rides can be completed, cancelled, paid for, and reviewed.

This is a **database project**, not a production taxi application. Driver matching, GPS tracking, notifications, authentication, and payment processing are outside the implementation scope.

## Technology

- PostgreSQL 14+
- SQL
- Mermaid ER diagram (in `docs/database-design.md`)

## Repository structure

## Repository structure

```text
taxi-service-database/
├── README.md
├── requirements.md
├── backups/
│   └── taxi_service.backup
├── sql/
│   ├── 01_schema.sql
│   ├── 02_seed_data.sql
│   ├── 03_views.sql
│   └── queries/
│       └── 04_example_queries.sql
├── docs/
│   ├── database-design.md
│   ├── data-dictionary.md
│   ├── scope-and-decisions.md
│   └── transactions-indexing-backup.md
├── tests/
│   ├── 05_validation_queries.sql
│   └── test-cases.md
└── evidence/
    └── oracle_coursework/
        └── certificate.pdf
```

## Setup

Create an empty database, for example:

```bash
createdb taxi_service_db
```

Run the scripts in this order:

```bash
psql -d taxi_service_db -f sql/01_schema.sql
psql -d taxi_service_db -f sql/02_seed_data.sql
psql -d taxi_service_db -f sql/03_views.sql
```

Run example queries:

```bash
psql -d taxi_service_db -f sql/queries/04_example_queries.sql
```

Run validation queries:

```bash
psql -d taxi_service_db -f tests/05_validation_queries.sql
```

The validation queries are designed to return zero rows for the listed integrity checks. Some sections also show useful summary counts.

## Resetting the database

The schema script starts by dropping the project's tables, views, and trigger functions if they already exist. It is intended for a dedicated project database, not a database containing unrelated data.

To rebuild:

```bash
psql -d taxi_service_db -f sql/01_schema.sql
psql -d taxi_service_db -f sql/02_seed_data.sql
psql -d taxi_service_db -f sql/03_views.sql
```

## Oracle coursework evidence

The `evidence/oracle_coursework/` folder contains an exported Oracle University progress and history report documenting completed coursework and achievements.

This is coursework completion evidence, not a professional Oracle certification.

## Backup and restore

A PostgreSQL database backup is included in `backups/taxi_service.backup`.

The backup was created after executing and testing the project SQL scripts. It can be restored into a separate PostgreSQL database using pgAdmin or `pg_restore`.

The transaction, indexing, and backup/restore demonstrations are documented in `docs/transactions-indexing-backup.md`.

## Important limitations

- Driver matching is represented through sample `ride_offers`; no matching algorithm is implemented.
- A ride is assigned a driver and vehicle when accepted. The selected vehicle must belong to that driver and match the requested category.
- The 15-minute no-show rule is documented as a business rule but is not automatically timed by PostgreSQL.
- Payment amounts are stored; payment processing and fare calculation are not implemented.
- Status history is recorded automatically when a ride is inserted or its status changes.
- The schema demonstrates relational integrity, constraints, indexes, a trigger, views, and reporting queries without attempting to model every production edge case.
- Vehicle categories are treated as immutable after registration in this project.

## Defense preparation

The repository should be understood, not memorized. Be ready to explain:
1. The main entities and their relationships.
2. Why primary and foreign keys are used.
3. How the composite foreign key on `rides` checks driver/vehicle/category consistency.
4. How partial unique indexes limit active rides.
5. How status history is populated.
6. What the views and example queries report.
7. Which operational rules are deliberately outside the database scope.
