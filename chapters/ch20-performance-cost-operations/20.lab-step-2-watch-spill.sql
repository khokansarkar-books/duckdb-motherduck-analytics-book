-- Mastering DuckDB and MotherDuck, Section 20 Hands-on lab
-- Listing 1 of 3 in this lab, as printed in the book.

CREATE OR REPLACE TABLE big AS
SELECT i AS id, i % 5_000_000 AS k, random() AS v FROM range(50_000_000) t(i);

SET memory_limit = '300MB';
SET temp_directory = 'duckdb_tmp/';
.timer on
SELECT k, sum(v) FROM big GROUP BY k ORDER BY 2 DESC LIMIT 5;

RESET memory_limit;
SELECT k, sum(v) FROM big GROUP BY k ORDER BY 2 DESC LIMIT 5;
