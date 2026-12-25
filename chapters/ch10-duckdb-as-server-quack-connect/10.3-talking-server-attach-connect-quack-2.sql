-- Mastering DuckDB and MotherDuck, Section 10.3 Talking to a server: ATTACH, CONNECT and quack_query
-- Listing 2 of 5 in this section, as printed in the book.

CONNECT mg;

SELECT country, sum(revenue) AS revenue
FROM marts.fct_daily_sales
GROUP BY ALL;

DISCONNECT;          -- back to the local database
