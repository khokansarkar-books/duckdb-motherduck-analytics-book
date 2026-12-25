-- Mastering DuckDB and MotherDuck, Section 10 Hands-on lab
-- Listing 2 of 8 in this lab, as printed in the book.
-- Needs: the quack extension (a DuckDB Quack server).

ATTACH 'quack:localhost' AS mg (TOKEN 'marigold-lab');
SHOW ALL TABLES;

SELECT country, sum(revenue) AS revenue
FROM mg.marts.fct_daily_sales
GROUP BY ALL
ORDER BY revenue DESC
LIMIT 5;
