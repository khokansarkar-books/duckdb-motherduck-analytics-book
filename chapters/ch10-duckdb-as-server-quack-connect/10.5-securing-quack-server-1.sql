-- Mastering DuckDB and MotherDuck, Section 10.5 Securing a Quack server
-- Listing 1 of 2 in this section, as printed in the book.
-- Needs: the quack extension (a DuckDB Quack server).

ATTACH 'quack:db.marigold.internal' AS mg (TYPE quack);   -- HTTPS by default for non-local hosts
