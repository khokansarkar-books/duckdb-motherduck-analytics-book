-- Mastering DuckDB and MotherDuck, Section 12 Hands-on lab
-- Listing 2 of 6 in this lab, as printed in the book.
-- Needs: the delta extension.

ATTACH 'delta_daily_sales' AS delta_daily_sales (TYPE delta);

INSERT INTO delta_daily_sales
FROM marts.fct_daily_sales WHERE order_date >= DATE '2026-12-01';

SELECT max(order_date) FROM delta_scan('delta_daily_sales');
