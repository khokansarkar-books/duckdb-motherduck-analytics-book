-- Mastering DuckDB and MotherDuck, Section 4 Hands-on lab
-- Listing 6 of 6 in this lab, as printed in the book.

CREATE OR REPLACE TABLE cancelled_lines AS FROM order_lines LIMIT 0;

WITH moved AS MATERIALIZED (
    DELETE FROM order_lines WHERE status = 'cancelled' RETURNING *
)
INSERT INTO cancelled_lines SELECT * FROM moved;

SELECT (SELECT count(*) FROM order_lines) AS remaining,
       (SELECT count(*) FROM cancelled_lines) AS archived;
