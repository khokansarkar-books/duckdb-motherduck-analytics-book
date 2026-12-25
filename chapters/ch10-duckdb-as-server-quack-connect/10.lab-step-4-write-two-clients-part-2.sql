-- Mastering DuckDB and MotherDuck, Section 10 Hands-on lab
-- Listing 5 of 8 in this lab, as printed in the book.
-- Needs: the quack extension (a DuckDB Quack server).

ATTACH 'quack:localhost' AS mg (TOKEN 'marigold-lab');
INSERT INTO mg.main.app_events (service, event)
SELECT 'search', 'query_run' FROM range(500);

SELECT service, count(*) FROM mg.main.app_events GROUP BY ALL;
