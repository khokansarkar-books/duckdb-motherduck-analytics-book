-- Mastering DuckDB and MotherDuck, Section 10 Hands-on lab
-- Listing 1 of 8 in this lab, as printed in the book.
-- Needs: the quack extension (a DuckDB Quack server).

-- duckdb marigold.duckdb
CALL quack_serve('quack:localhost', token = 'marigold-lab');
