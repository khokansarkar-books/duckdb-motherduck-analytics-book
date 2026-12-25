-- Chapter 6 hands-on lab: Reading and Writing Files at Scale
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Run from the marigold-market/work folder:  duckdb marigold.duckdb < ../labs/ch06-lab.sql
-- or with python ../run_all.py --chapter 6


-- Step 1. Write a partitioned dataset.
-- ------------------------------------------------------------
COPY (
    SELECT *, year(order_date) AS year, month(order_date) AS month
    FROM orders_tbl
)
TO 'orders_lake'
(FORMAT parquet,
 COMPRESSION zstd,
 PARTITION_BY (year, month),
 ORDER_BY (order_date),
 OVERWRITE_OR_IGNORE);


-- Step 2. Look at what was written.
-- ------------------------------------------------------------
SELECT file FROM glob('orders_lake/**/*.parquet') ORDER BY file;


-- Step 3. Prove that pruning works.
-- ------------------------------------------------------------
SELECT DISTINCT filename
FROM read_parquet('orders_lake/*/*/*.parquet', hive_partitioning = true, filename = true)
WHERE year = 2026 AND month = 12;


-- Step 4. Create a messy CSV.
-- ------------------------------------------------------------
COPY (
    SELECT line FROM (VALUES
        ('seller_id;joined_on;rating'),
        ('7;03/11/2025;4.6'),
        ('9;14/02/2026;n/a'),
        ('12;30/02/2026;4.1'),
        ('15;01/06/2026;4.8;extra'),
        ('21;12/12/2026;3.9')
    ) AS t(line)
) TO 'sellers_raw.csv' (HEADER false);


-- Step 5. See what the sniffer makes of it.
-- ------------------------------------------------------------
FROM sniff_csv('sellers_raw.csv');


-- Step 6. Load the good rows and keep the bad ones.
-- ------------------------------------------------------------
CREATE OR REPLACE TABLE sellers_ext AS
FROM read_csv('sellers_raw.csv',
    delim = ';',
    header = true,
    dateformat = '%d/%m/%Y',
    nullstr = 'n/a',
    types = {'seller_id': 'INTEGER', 'joined_on': 'DATE', 'rating': 'DECIMAL(3, 1)'},   -- ERRATA: joined_on added
    store_rejects = true);

FROM sellers_ext;
SELECT line, column_name, error_type, csv_line FROM reject_errors;

