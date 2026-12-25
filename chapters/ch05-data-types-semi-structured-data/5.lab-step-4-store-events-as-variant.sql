-- Mastering DuckDB and MotherDuck, Section 5 Hands-on lab
-- Listing 5 of 7 in this lab, as printed in the book.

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
