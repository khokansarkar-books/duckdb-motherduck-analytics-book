-- Chapter 5 hands-on lab: Data Types and Semi-Structured Data
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Run from the marigold-market/work folder:  duckdb marigold.duckdb < ../labs/ch05-lab.sql
-- or with python ../run_all.py --chapter 5


-- Step 1. Create a JSON product feed.
-- ------------------------------------------------------------
COPY (
    SELECT
        i AS product_id,
        ['Snake plant', 'Fern', 'Cactus', 'Monstera', 'Peace lily'][1 + i % 5] || ' ' || i AS name,
        CASE WHEN i % 2 = 0 THEN ['indoor', 'low-light'] ELSE ['outdoor'] END AS tags,
        {'height': 20 + i % 80, 'pot': 10 + i % 20} AS size,
        MAP {'light': ['shade', 'sun', 'partial'][1 + i % 3]} AS care
    FROM range(1, 1001) AS t(i)
) TO 'products.json' (FORMAT json);


-- Step 2. Read it back and check the types.
-- ------------------------------------------------------------
DESCRIBE FROM read_json('products.json');

CREATE OR REPLACE TABLE products AS FROM read_json('products.json');


-- Step 3. Query the nested fields.
-- ------------------------------------------------------------
SELECT tag,
       count(*) AS products,
       round(avg(size.height), 1) AS avg_height_cm
FROM (SELECT unnest(tags) AS tag, size FROM products)
GROUP BY ALL
ORDER BY products DESC;

SELECT care.light AS light, count(*) FROM products GROUP BY ALL;


-- Step 4. Store events as VARIANT.
-- ------------------------------------------------------------
CREATE OR REPLACE TABLE events AS
SELECT i AS event_id,
       CASE WHEN i % 10 = 0
            THEN {'type': 'cart', 'page': '/p/' || (i % 1000), 'ms': i % 900, 'qty': 1 + i % 3}::VARIANT
            ELSE {'type': 'view', 'page': '/p/' || (i % 1000), 'ms': i % 900}::VARIANT
       END AS data
FROM range(1, 100001) AS t(i);

SELECT data.type::VARCHAR AS event_type,
       count(*) AS events,
       round(avg(data.ms::INTEGER), 1) AS avg_ms
FROM events
GROUP BY ALL;

SELECT variant_typeof(data), count(*) FROM events GROUP BY ALL;


-- Step 5. See the shredding.
-- ------------------------------------------------------------
CHECKPOINT;

-- column_path shows positions, not field names: the shredded fields are the
-- typed segments (VARCHAR, BIGINT) under [1, 2, ...]. See ERRATA.md.
SELECT DISTINCT column_path, segment_type
FROM pragma_storage_info('events')
WHERE column_name = 'data'
ORDER BY column_path;


-- Step 6. Place sellers in delivery zones.
-- ------------------------------------------------------------
INSTALL spatial;
LOAD spatial;

CREATE OR REPLACE TABLE sellers_geo AS
SELECT seller_id,
       ST_Point(72.805 + (seller_id / 400.0) * 0.187,
                19.005 + ((seller_id * 7) % 20) * 0.009) AS location  -- longitude, latitude
FROM sellers
WHERE country = 'IN';

CREATE OR REPLACE TABLE delivery_zones AS
SELECT * FROM (VALUES
    ('West',  ST_GeomFromText('POLYGON((72.80 19.00, 72.90 19.00, 72.90 19.10, 72.80 19.10, 72.80 19.00))')),
    ('East',  ST_GeomFromText('POLYGON((72.90 19.00, 73.00 19.00, 73.00 19.10, 72.90 19.10, 72.90 19.00))'))
) AS t(zone_name, area);

SELECT coalesce(z.zone_name, 'outside') AS zone, count(*) AS sellers
FROM sellers_geo AS s
LEFT JOIN delivery_zones AS z
  ON s.location && z.area AND ST_Contains(z.area, s.location)
GROUP BY ALL
ORDER BY zone;

