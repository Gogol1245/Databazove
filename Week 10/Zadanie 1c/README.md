# MovieLens dbt

A MovieLens projekt bronze forrásokból építi fel a silver staging modelleket és a gold dimenziós modellt.

## Futtatás

1. Töltsd be a CSV fájlokat PostgreSQL-be az `1_ingestion.sql` segítségével.
2. Állítsd be a dbt PostgreSQL profilt.
3. Futtasd: `dbt run`.

A bemeneti CSV-k a `data/` mappában vannak. A `target/`, `logs/`, `dbt_packages/` és titkos `.env` fájlok nincsenek verziózva.
