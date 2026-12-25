-- Mastering DuckDB and MotherDuck, Section 20 Hands-on lab
-- Listing 2 of 3 in this lab, as printed in the book.

CREATE OR REPLACE TABLE big_sorted AS FROM big ORDER BY k;
EXPLAIN ANALYZE SELECT sum(v) FROM big WHERE k BETWEEN 1000 AND 1100;
EXPLAIN ANALYZE SELECT sum(v) FROM big_sorted WHERE k BETWEEN 1000 AND 1100;
