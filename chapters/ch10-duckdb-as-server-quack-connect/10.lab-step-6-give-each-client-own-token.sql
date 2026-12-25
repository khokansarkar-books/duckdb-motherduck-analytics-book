-- Mastering DuckDB and MotherDuck, Section 10 Hands-on lab
-- Listing 7 of 8 in this lab, as printed in the book.
-- Needs: the quack extension (a DuckDB Quack server).

ATTACH 'quack:localhost' AS mg2 (TOKEN 'tok-analysts-7f3a');   -- works
ATTACH 'quack:localhost' AS mg3 (TOKEN 'marigold-lab');        -- Authentication failed
