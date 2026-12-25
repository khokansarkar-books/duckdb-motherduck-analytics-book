-- Mastering DuckDB and MotherDuck, Section 10.3 Talking to a server: ATTACH, CONNECT and quack_query
-- Listing 1 of 5 in this section, as printed in the book.
-- Needs: the quack extension (a DuckDB Quack server).

ATTACH 'quack:localhost' AS mg (TOKEN 'marigold-lab');

SELECT country, count(*) AS sellers
FROM mg.main.sellers
GROUP BY ALL
ORDER BY sellers DESC;
