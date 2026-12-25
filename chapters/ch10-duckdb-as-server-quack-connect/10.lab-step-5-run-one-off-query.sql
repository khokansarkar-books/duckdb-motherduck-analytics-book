-- Mastering DuckDB and MotherDuck, Section 10 Hands-on lab
-- Listing 6 of 8 in this lab, as printed in the book.
-- Needs: the quack extension (a DuckDB Quack server).

FROM quack_query('quack:localhost', 'SELECT count(*) AS events FROM app_events', token = 'marigold-lab');
