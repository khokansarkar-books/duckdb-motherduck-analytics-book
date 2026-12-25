-- Mastering DuckDB and MotherDuck, Section 10.3 Talking to a server: ATTACH, CONNECT and quack_query
-- Listing 3 of 5 in this section, as printed in the book.
-- Needs: the quack extension (a DuckDB Quack server).

FROM quack_query('quack:localhost', 'SELECT count(*) FROM sellers', token = 'marigold-lab');
