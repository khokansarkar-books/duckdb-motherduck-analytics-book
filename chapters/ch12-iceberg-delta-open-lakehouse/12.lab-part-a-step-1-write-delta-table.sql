-- Mastering DuckDB and MotherDuck, Section 12 Hands-on lab
-- Listing 1 of 6 in this lab, as printed in the book.
-- Needs: the delta extension.

COPY (FROM marts.fct_daily_sales WHERE order_date < DATE '2026-12-01')
TO 'delta_daily_sales' (FORMAT delta);

SELECT count(*), max(order_date) FROM delta_scan('delta_daily_sales');
