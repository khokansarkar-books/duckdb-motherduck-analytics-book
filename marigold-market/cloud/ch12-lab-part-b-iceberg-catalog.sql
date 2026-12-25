-- Chapter 12 hands-on lab, Part B: Iceberg through a REST catalog.
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Needs: an Iceberg REST catalog (the book uses Cloudflare R2 Data Catalog) and
-- marts.fct_daily_sales from the Chapter 9 lab. Run in:  duckdb marigold.duckdb
-- Replace the <placeholders> first. Not tested by run_all.py (needs a cloud account).

-- Part B, step 1. Attach your catalog.
-- ------------------------------------------------------------
CREATE SECRET r2_catalog (TYPE iceberg, TOKEN '<your API token>');
ATTACH '<your warehouse name>' AS lakecat (TYPE iceberg, URI '<your catalog URI>');
CREATE SCHEMA IF NOT EXISTS lakecat.marigold;


-- Part B, step 2. Create, load and change a table.
-- ------------------------------------------------------------
CREATE TABLE lakecat.marigold.daily_sales
PARTITIONED BY (month(order_date)) AS
FROM marts.fct_daily_sales;

UPDATE lakecat.marigold.daily_sales SET revenue = revenue * 1.1
WHERE seller_id = 7 AND order_date >= DATE '2026-12-01';

FROM iceberg_snapshots(lakecat.marigold.daily_sales);


-- Part B, step 3. Time travel and compare.
-- ------------------------------------------------------------
SELECT
    (SELECT sum(revenue) FROM lakecat.marigold.daily_sales WHERE seller_id = 7) AS now,
    (SELECT sum(revenue) FROM lakecat.marigold.daily_sales AT (VERSION => <first snapshot id>)
     WHERE seller_id = 7) AS before_update;

