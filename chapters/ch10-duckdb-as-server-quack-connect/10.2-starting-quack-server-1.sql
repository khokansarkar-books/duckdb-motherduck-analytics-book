-- Mastering DuckDB and MotherDuck, Section 10.2 Starting a Quack server
-- Listing 1 of 2 in this section, as printed in the book.
-- Needs: the quack extension (a DuckDB Quack server).

-- duckdb marigold.duckdb
CALL quack_serve('quack:localhost', token = 'marigold-lab');
