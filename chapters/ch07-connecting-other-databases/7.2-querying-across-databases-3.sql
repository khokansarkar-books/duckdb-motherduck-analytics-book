-- Mastering DuckDB and MotherDuck, Section 7.2 Querying across databases
-- Listing 3 of 4 in this section, as printed in the book.
-- Needs: a PostgreSQL server.

CONNECT 'postgres:dbname=seller_portal host=db.marigold.internal';
SELECT count(*) FROM inventory;   -- runs on the PostgreSQL server
DISCONNECT;
