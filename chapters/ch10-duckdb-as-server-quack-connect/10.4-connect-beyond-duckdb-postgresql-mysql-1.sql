-- Mastering DuckDB and MotherDuck, Section 10.4 CONNECT beyond DuckDB: PostgreSQL and MySQL
-- Listing 1 of 2 in this section, as printed in the book.
-- Needs: a PostgreSQL server.

ATTACH 'dbname=marigold_ops host=localhost' AS ops (TYPE postgres);

CONNECT ops;
SELECT status, count(*) AS orders
FROM public.orders
GROUP BY status;      -- runs inside PostgreSQL; only a few rows come back
DISCONNECT;
